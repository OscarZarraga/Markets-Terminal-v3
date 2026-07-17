' ============================================================
'  Markets Terminal - Windows silent launcher.
'  Created by Oscar Zarraga Perez
'  Released under the MIT License.
' ------------------------------------------------------------
'  Double-click this file. Any previous python.exe still bound
'  to port 8787 is killed first (so code changes always take
'  effect on relaunch), then a fresh Python server starts in
'  the background with NO console window and opens
'  http://127.0.0.1:8787/ in your browser.
' ============================================================

Dim fso, sh, scriptDir

Set fso = CreateObject("Scripting.FileSystemObject")
Set sh  = CreateObject("WScript.Shell")

scriptDir = fso.GetParentFolderName(WScript.ScriptFullName)
sh.CurrentDirectory = scriptDir

' ------------------------------------------------------------
' Kill any python.exe process holding port 8787. Without this,
' relaunching the terminal after a code change silently reuses
' the OLD server (new launch fails because the port is taken).
'
' `netstat -ano` finds the PID listening on 8787; `taskkill /PID`
' terminates it. Both commands run hidden (arg 3 = 0).
' ------------------------------------------------------------
On Error Resume Next

sh.Run "cmd /c for /f ""tokens=5"" %a in ('netstat -ano ^| findstr "":8787"" ^| findstr LISTENING') do taskkill /F /PID %a", 0, True

' Small wait so the OS releases the port before we rebind.
WScript.Sleep 400

' ------------------------------------------------------------
' Start the fresh Python server. Try `python` first, fall back
' to `py` (the Windows Python launcher). Third arg = 0 hides
' the console; fourth arg = False returns immediately so the
' server keeps running after this script exits.
' ------------------------------------------------------------
sh.Run "python markets_data_api.py --port 8787", 0, False
If Err.Number = 0 Then
    On Error Goto 0
    WScript.Quit 0
End If

Err.Clear
sh.Run "py markets_data_api.py --port 8787", 0, False
If Err.Number = 0 Then
    On Error Goto 0
    WScript.Quit 0
End If

On Error Goto 0
MsgBox "Python 3 was not found on your PATH." & vbCrLf & vbCrLf & _
       "Install it from python.org/downloads and tick" & vbCrLf & _
       """Add Python to PATH"" during installation, then" & vbCrLf & _
       "double-click this launcher again.", _
       vbCritical, "Markets Terminal"
