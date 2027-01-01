using MerUI;

if (Desktop.Version() != 1) return 1;
if (System.Array.IndexOf(args, "--smoke") >= 0) return 0;
if (Desktop.Open("MerUI for C#") == 0) return 1;
try
{
    Desktop.Heading("Editor preferences");
    var option = Desktop.Check("Show line numbers", 1);
    var label = Desktop.Label("Line numbers are visible.");
    int action;
    while ((action = Desktop.Next()) != 0)
        if (action == option)
            Desktop.SetText(label, Desktop.Checked(option) != 0
                ? "Line numbers are visible." : "Line numbers are hidden.");
}
finally { Desktop.Close(); }
return 0;
