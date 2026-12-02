' Research App Launcher
' Double-click this file to run the app
' Runs the batch file in a proper command window

Set WshShell = CreateObject("WScript.Shell")
Set FSO = CreateObject("Scripting.FileSystemObject")

' Get the directory where this script is located
scriptDir = FSO.GetParentFolderName(WScript.ScriptFullName)
batFile = scriptDir & "\run-all.bat"

' Check if batch file exists
If FSO.FileExists(batFile) Then
    ' Run the batch file in a new command window
    ' 1 = normal window, true = wait for completion (we don't wait)
    WshShell.Run "cmd /k """ & batFile & """", 1, False
Else
    MsgBox "Could not find run-all.bat in " & scriptDir, vbCritical, "Research App Launcher"
End If