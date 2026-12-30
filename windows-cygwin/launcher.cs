// ESP-r.exe: starts ESP-r on Windows without a console window.
//   ESP-r.exe [module] [options]   a module of ESP-r (default prj)
//   ESP-r.exe --terminal           a Cygwin terminal with ESP-r in its path
// Each user session has its own X server: display number = number of the Windows
// session. It is stopped when the last ESP-r program of the session is closed; with the
// last Cygwin process, Windows also deletes the shared memory of Cygwin.
// Only files of the installation folder (read-only for users) are started, by full path.
// Compiled by build_installer.ps1 with the C# 5 compiler of Windows.
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Reflection;
using System.Runtime.InteropServices;
using System.Text;
using System.Threading;
using System.Windows.Forms;

[assembly: AssemblyTitle("ESP-r for Windows (X11 edition)")]
[assembly: AssemblyProduct("ESP-r for Windows (X11 edition)")]
[assembly: AssemblyCompany("ESRU")]

static class EspR {
  static readonly string Root = AppDomain.CurrentDomain.BaseDirectory;
  static readonly string Cyg = Path.Combine(Root, "cygwin") + "\\";
  static readonly int Session = Process.GetCurrentProcess().SessionId;

  [DllImport("kernel32.dll", SetLastError = true)] static extern IntPtr OpenProcess(uint access, bool inherit, int pid);
  [DllImport("kernel32.dll")] static extern bool CloseHandle(IntPtr h);
  [DllImport("kernel32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
  static extern bool QueryFullProcessImageNameW(IntPtr h, uint flags, StringBuilder name, ref int size);

  // Path of a program; empty if it belongs to somebody else
  static string PathOf(Process p) {
    IntPtr h = OpenProcess(0x1000, false, p.Id);   // PROCESS_QUERY_LIMITED_INFORMATION
    if (h == IntPtr.Zero) return "";
    try {
      StringBuilder s = new StringBuilder(1024); int n = s.Capacity;
      return QueryFullProcessImageNameW(h, 0, s, ref n) ? s.ToString() : "";
    } finally { CloseHandle(h); }
  }

  // Programs of this installation in this session: the X server, or all the others
  static List<Process> Running(bool xserver) {
    List<Process> r = new List<Process>();
    foreach (Process p in Process.GetProcesses()) {
      try {
        if (p.SessionId != Session) continue;
        if (xserver != p.ProcessName.Equals("XWin", StringComparison.OrdinalIgnoreCase)) continue;
        if (PathOf(p).StartsWith(Cyg, StringComparison.OrdinalIgnoreCase)) r.Add(p);
      } catch (InvalidOperationException) { }      // it has just ended
    }
    return r;
  }

  static Process Start(string program, string args) {
    ProcessStartInfo i = new ProcessStartInfo(Cyg + "bin\\" + program, args);
    i.UseShellExecute = false; i.CreateNoWindow = true; i.WorkingDirectory = Cyg + "bin";
    i.EnvironmentVariables["PATH"] = Cyg + "bin;" + Environment.SystemDirectory;
    i.EnvironmentVariables["DISPLAY"] = ":" + Session;
    i.EnvironmentVariables["CYGWIN"] = "nodosfilewarning";
    return Process.Start(i);
  }

  static string Quote(string a) {
    if (a.Length > 0 && a.IndexOfAny(new char[] { ' ', '\t', '"' }) < 0) return a;
    return "\"" + a.Replace("\"", "\\\"") + "\"";
  }

  static string Socket { get { return Path.Combine(Path.GetTempPath(), ".X11-unix\\X" + Session); } }
  static void ForgetServer() {
    try { File.Delete(Socket); File.Delete(Path.Combine(Path.GetTempPath(), ".X" + Session + "-lock")); }
    catch (IOException) { } catch (UnauthorizedAccessException) { }
  }

  static void StartServer() {
    if (Running(true).Count > 0) return;
    ForgetServer();
    Process x = Start("XWin.exe", ":" + Session + " -multiwindow -nolisten tcp -noprimary -notrayicon -silent-dup-error -logfile /tmp/esp-r-xwin.log");
    for (int i = 0; i < 300; i++) {
      if (File.Exists(Socket)) { Thread.Sleep(300); return; }
      if (x.HasExited) break;
      Thread.Sleep(100);
    }
    throw new Exception("The X server did not start. See " + Path.Combine(Path.GetTempPath(), "esp-r-xwin.log"));
  }

  [STAThread]
  static int Main(string[] args) {
    using (Mutex m = new Mutex(false, "Local\\ESP-r-xserver")) {
      bool mine = false;
      try {
        try { mine = m.WaitOne(60000); } catch (AbandonedMutexException) { mine = true; }
        StartServer();
        StringBuilder a = new StringBuilder("/etc/esp-r/start.sh");
        if (args.Length == 0) a.Append(" prj");
        foreach (string s in args) a.Append(' ').Append(Quote(s));
        Start("bash.exe", a.ToString());
        Thread.Sleep(1000);
      } catch (Exception e) {
        MessageBox.Show(e.Message, "ESP-r", MessageBoxButtons.OK, MessageBoxIcon.Error);
        return 1;
      } finally { if (mine) m.ReleaseMutex(); }

      // One ESP-r.exe per session waits for the last ESP-r program, then stops the X server
      Mutex watch = new Mutex(false, "Local\\ESP-r-watch");
      try { if (!watch.WaitOne(3000)) return 0; } catch (AbandonedMutexException) { }
      for (int idle = 0; ; ) {
        Thread.Sleep(1500);
        idle = Running(false).Count == 0 ? idle + 1 : 0;
        if (idle < 3) continue;
        try { mine = m.WaitOne(0); } catch (AbandonedMutexException) { mine = true; }
        if (!mine) { idle = 0; continue; }           // another ESP-r is starting
        try {
          if (Running(false).Count > 0) { idle = 0; continue; }
          foreach (Process p in Running(true)) { try { p.Kill(); p.WaitForExit(5000); } catch (Exception) { } }
          ForgetServer();
          return 0;
        } finally { m.ReleaseMutex(); }
      }
    }
  }
}
