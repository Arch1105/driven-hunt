using System;
using System.IO;
using System.Text;
using System.Threading;
using System.Runtime.InteropServices;

// Stays running beside the game and passes lines to NVDA.
// Input lines: "S<text>" speak now (interrupt), "Q<text>" queue, "X" stop speech, "P" ping.
// Replies "1" (NVDA took it) or "0" (NVDA is not running) for each line.
class NvdaBridge
{
    [DllImport("nvdaControllerClient64.dll")] static extern int nvdaController_testIfRunning();
    [DllImport("nvdaControllerClient64.dll", CharSet = CharSet.Unicode)] static extern int nvdaController_speakText(string text);
    [DllImport("nvdaControllerClient64.dll")] static extern int nvdaController_cancelSpeech();

    static int Main()
    {
        var input = new StreamReader(Console.OpenStandardInput(), new UTF8Encoding(false));
        var output = new StreamWriter(Console.OpenStandardOutput(), new UTF8Encoding(false));
        output.AutoFlush = true;
        string line;
        while ((line = input.ReadLine()) != null)
        {
            if (line.Length == 0) continue;
            int r = nvdaController_testIfRunning();
            if (r == 0)
            {
                char c = line[0];
                string text = line.Substring(1);
                if (c == 'S' || c == 'X') nvdaController_cancelSpeech();
                if ((c == 'S' || c == 'Q') && text.Length > 0) r = nvdaController_speakText(text);
            }
            output.WriteLine(r == 0 ? "1" : "0");
        }
        return 0;
    }
}
