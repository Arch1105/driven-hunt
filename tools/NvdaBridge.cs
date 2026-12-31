using System;
using System.Collections.Generic;
using System.IO;
using System.Text;
using System.Threading;
using System.Runtime.InteropServices;

// Stays running beside the game and passes lines to NVDA.
// Input lines: "S<text>" speak now (interrupt), "Q<text>" queue, "X" stop speech, "P" ping.
// Only "P" is answered: "1" if NVDA is running, "0" if not. The game never reads any other answer, and
// unread answers fill the pipe after about 1365 lines, which used to silence NVDA and then freeze the game.
// Lines are read on one thread and spoken on another, so the game is never kept waiting, even if NVDA is stuck.
class NvdaBridge
{
    [DllImport("nvdaControllerClient64.dll")] static extern int nvdaController_testIfRunning();
    [DllImport("nvdaControllerClient64.dll", CharSet = CharSet.Unicode)] static extern int nvdaController_speakText(string text);
    [DllImport("nvdaControllerClient64.dll")] static extern int nvdaController_cancelSpeech();

    const int MostWaiting = 60;
    static readonly LinkedList<string> waiting = new LinkedList<string>();
    static StreamWriter output;

    static int Main()
    {
        var input = new StreamReader(Console.OpenStandardInput(), new UTF8Encoding(false));
        output = new StreamWriter(Console.OpenStandardOutput(), new UTF8Encoding(false));
        output.AutoFlush = true;
        var speaker = new Thread(Speak);
        speaker.IsBackground = true;
        speaker.Start();
        string line;
        while ((line = input.ReadLine()) != null)
        {
            if (line.Length == 0) continue;
            lock (waiting)
            {
                // Anything not yet spoken would be cut off by this anyway.
                if (line[0] == 'S' || line[0] == 'X') waiting.Clear();
                waiting.AddLast(line);
                if (waiting.Count > MostWaiting) waiting.RemoveFirst();
                Monitor.Pulse(waiting);
            }
        }
        // The game has closed. Give the last words a moment to be said, but never hang about.
        for (int i = 0; i < 20; i++)
        {
            lock (waiting) if (waiting.Count == 0) break;
            Thread.Sleep(50);
        }
        return 0;
    }

    static void Speak()
    {
        while (true)
        {
            string line;
            lock (waiting)
            {
                while (waiting.Count == 0) Monitor.Wait(waiting);
                line = waiting.First.Value;
                waiting.RemoveFirst();
            }
            char c = line[0];
            bool running = nvdaController_testIfRunning() == 0;
            if (c == 'P')
            {
                output.WriteLine(running ? "1" : "0");
                continue;
            }
            if (!running) continue;
            if (c == 'S' || c == 'X') nvdaController_cancelSpeech();
            if ((c == 'S' || c == 'Q') && line.Length > 1) nvdaController_speakText(line.Substring(1));
        }
    }
}
