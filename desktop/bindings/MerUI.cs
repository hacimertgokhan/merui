using System.Runtime.InteropServices;

namespace MerUI;

public static class Desktop
{
    private const string Lib = "merui";
    [DllImport(Lib, EntryPoint = "mer_version")] public static extern uint Version();
    [DllImport(Lib, EntryPoint = "mer_open")] public static extern int Open([MarshalAs(UnmanagedType.LPUTF8Str)] string title);
    [DllImport(Lib, EntryPoint = "mer_card")] public static extern int Card([MarshalAs(UnmanagedType.LPUTF8Str)] string title, [MarshalAs(UnmanagedType.LPUTF8Str)] string subtitle, int style);
    [DllImport(Lib, EntryPoint = "mer_end_card")] public static extern int EndCard();
    [DllImport(Lib, EntryPoint = "mer_badge")] public static extern int Badge([MarshalAs(UnmanagedType.LPUTF8Str)] string text, int tone);
    [DllImport(Lib, EntryPoint = "mer_profile")] public static extern int Profile([MarshalAs(UnmanagedType.LPUTF8Str)] string initials, [MarshalAs(UnmanagedType.LPUTF8Str)] string name, [MarshalAs(UnmanagedType.LPUTF8Str)] string detail);
    [DllImport(Lib, EntryPoint = "mer_banner")] public static extern int Banner([MarshalAs(UnmanagedType.LPUTF8Str)] string title, [MarshalAs(UnmanagedType.LPUTF8Str)] string message, int tone);
    [DllImport(Lib, EntryPoint = "mer_stat")] public static extern int Stat([MarshalAs(UnmanagedType.LPUTF8Str)] string title, [MarshalAs(UnmanagedType.LPUTF8Str)] string amount, [MarshalAs(UnmanagedType.LPUTF8Str)] string detail);
    [DllImport(Lib, EntryPoint = "mer_detail")] public static extern int Detail([MarshalAs(UnmanagedType.LPUTF8Str)] string title, [MarshalAs(UnmanagedType.LPUTF8Str)] string content);
    [DllImport(Lib, EntryPoint = "mer_modal")] public static extern int Modal([MarshalAs(UnmanagedType.LPUTF8Str)] string trigger, [MarshalAs(UnmanagedType.LPUTF8Str)] string title, [MarshalAs(UnmanagedType.LPUTF8Str)] string message, [MarshalAs(UnmanagedType.LPUTF8Str)] string confirm);
    [DllImport(Lib, EntryPoint = "mer_toast")] public static extern int Toast([MarshalAs(UnmanagedType.LPUTF8Str)] string trigger, [MarshalAs(UnmanagedType.LPUTF8Str)] string message);
    [DllImport(Lib, EntryPoint = "mer_tooltip")] public static extern int Tooltip(int handle, [MarshalAs(UnmanagedType.LPUTF8Str)] string message);
    [DllImport(Lib, EntryPoint = "mer_tabs")] public static extern int Tabs([MarshalAs(UnmanagedType.LPUTF8Str)] string items, [MarshalAs(UnmanagedType.LPUTF8Str)] string pages, int index);
    [DllImport(Lib, EntryPoint = "mer_sidebar")] public static extern int Sidebar([MarshalAs(UnmanagedType.LPUTF8Str)] string items, [MarshalAs(UnmanagedType.LPUTF8Str)] string pages, int index);
    [DllImport(Lib, EntryPoint = "mer_table")] public static extern int Table([MarshalAs(UnmanagedType.LPUTF8Str)] string headers, [MarshalAs(UnmanagedType.LPUTF8Str)] string rows, int index);
    [DllImport(Lib, EntryPoint = "mer_date_picker")] public static extern int DatePicker([MarshalAs(UnmanagedType.LPUTF8Str)] string title, int date);
    [DllImport(Lib, EntryPoint = "mer_calendar")] public static extern int Calendar(int date);
    [DllImport(Lib, EntryPoint = "mer_context_menu")] public static extern int ContextMenu([MarshalAs(UnmanagedType.LPUTF8Str)] string trigger, [MarshalAs(UnmanagedType.LPUTF8Str)] string items);
    [DllImport(Lib, EntryPoint = "mer_popover")] public static extern int Popover([MarshalAs(UnmanagedType.LPUTF8Str)] string trigger, [MarshalAs(UnmanagedType.LPUTF8Str)] string title, [MarshalAs(UnmanagedType.LPUTF8Str)] string message);
    [DllImport(Lib, EntryPoint = "mer_toolbar")] public static extern int Toolbar([MarshalAs(UnmanagedType.LPUTF8Str)] string items);
    [DllImport(Lib, EntryPoint = "mer_accordion")] public static extern int Accordion([MarshalAs(UnmanagedType.LPUTF8Str)] string title, [MarshalAs(UnmanagedType.LPUTF8Str)] string message, int expanded);
    [DllImport(Lib, EntryPoint = "mer_heading")] public static extern int Heading([MarshalAs(UnmanagedType.LPUTF8Str)] string text);
    [DllImport(Lib, EntryPoint = "mer_label")] public static extern int Label([MarshalAs(UnmanagedType.LPUTF8Str)] string text);
    [DllImport(Lib, EntryPoint = "mer_button")] public static extern int Button([MarshalAs(UnmanagedType.LPUTF8Str)] string text);
    [DllImport(Lib, EntryPoint = "mer_check")] public static extern int Check([MarshalAs(UnmanagedType.LPUTF8Str)] string text, int on);
    [DllImport(Lib, EntryPoint = "mer_progress")] public static extern int Progress(int percent);
    [DllImport(Lib, EntryPoint = "mer_divider")] public static extern int Divider();
    [DllImport(Lib, EntryPoint = "mer_section")] public static extern int Section([MarshalAs(UnmanagedType.LPUTF8Str)] string title);
    [DllImport(Lib, EntryPoint = "mer_secondary")] public static extern int Secondary([MarshalAs(UnmanagedType.LPUTF8Str)] string title);
    [DllImport(Lib, EntryPoint = "mer_input")] public static extern int Input([MarshalAs(UnmanagedType.LPUTF8Str)] string placeholder);
    [DllImport(Lib, EntryPoint = "mer_search")] public static extern int Search([MarshalAs(UnmanagedType.LPUTF8Str)] string placeholder);
    [DllImport(Lib, EntryPoint = "mer_password")] public static extern int Password([MarshalAs(UnmanagedType.LPUTF8Str)] string placeholder);
    [DllImport(Lib, EntryPoint = "mer_toggle")] public static extern int Toggle([MarshalAs(UnmanagedType.LPUTF8Str)] string title, int on);
    [DllImport(Lib, EntryPoint = "mer_slider")] public static extern int Slider([MarshalAs(UnmanagedType.LPUTF8Str)] string title, int percent);
    [DllImport(Lib, EntryPoint = "mer_select")] public static extern int Select([MarshalAs(UnmanagedType.LPUTF8Str)] string title, [MarshalAs(UnmanagedType.LPUTF8Str)] string items, int index);
    [DllImport(Lib, EntryPoint = "mer_segments")] public static extern int Segments([MarshalAs(UnmanagedType.LPUTF8Str)] string items, int index);
    [DllImport(Lib, EntryPoint = "mer_value")] public static extern int Value(int id);
    [DllImport(Lib, EntryPoint = "mer_set_value")] public static extern int SetValue(int id, int value);
    [DllImport(Lib, EntryPoint = "mer_theme")] public static extern int Theme(int mode);
    [DllImport(Lib, EntryPoint = "mer_read")] private static extern int ReadBytes(int id, [Out] byte[] buffer, nuint capacity);
    public static int Read(int id, byte[] buffer) => ReadBytes(id, buffer, (nuint)buffer.Length);
    [DllImport(Lib, EntryPoint = "mer_next")] public static extern int Next();
    [DllImport(Lib, EntryPoint = "mer_checked")] public static extern int Checked(int id);
    [DllImport(Lib, EntryPoint = "mer_set_text")] public static extern int SetText(int id, [MarshalAs(UnmanagedType.LPUTF8Str)] string text);
    [DllImport(Lib, EntryPoint = "mer_set_progress")] public static extern int SetProgress(int id, int percent);
    [DllImport(Lib, EntryPoint = "mer_enable")] public static extern int Enable(int id, int enabled);
    [DllImport(Lib, EntryPoint = "mer_close")] public static extern void Close();
}
