' Creates a desktop shortcut to launch the Research App
' Run this once to create a "Research App" icon on your desktop

Set WshShell = CreateObject("WScript.Shell")
Set FSO = CreateObject("Scripting.FileSystemObject")

' Get paths
scriptDir = FSO.GetParentFolderName(WScript.ScriptFullName)
desktopDir = WshShell.SpecialFolders("Desktop")
launcherPath = scriptDir & "\launch.vbs"
shortcutPath = desktopDir & "\Research App.lnk"

' Check if launcher exists
If Not FSO.FileExists(launcherPath) Then
    MsgBox "Could not find launch.vbs in " & scriptDir, vbCritical, "Error"
    WScript.Quit
End If

' Create shortcut
Set shortcut = WshShell.CreateShortcut(shortcutPath)
shortcut.TargetPath = "wscript.exe"
shortcut.Arguments = """" & launcherPath & """"
shortcut.WorkingDirectory = scriptDir
shortcut.Description = "Research App - Document & Presentation Template Studio"
shortcut.IconLocation = scriptDir & "\public\next.svg, 0"
shortcut.Save

MsgBox "Desktop shortcut created!" & vbCrLf & vbCrLf & _
    "You can now double-click ""Research App"" on your desktop to start the app.", _
    vbInformation, "Success"