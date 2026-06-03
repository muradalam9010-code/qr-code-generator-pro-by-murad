Option Explicit
Dim objShell, strDesktopPath, objShortcut, strAppPath

Set objShell = CreateObject("WScript.Shell")

' Get the current script's directory
strAppPath = Replace(WScript.ScriptFullName, "create-shortcut.vbs", "")
strAppPath = Replace(strAppPath, "/" , "\")

' Get desktop path
strDesktopPath = objShell.SpecialFolders("Desktop")

' Create shortcut
Set objShortcut = objShell.CreateShortcut(strDesktopPath & "\QR Code Generator.lnk")

objShortcut.TargetPath = "cmd.exe"
objShortcut.Arguments = "/c """ & strAppPath & "start-app.bat"""
objShortcut.WorkingDirectory = strAppPath
objShortcut.WindowStyle = 1  ' Normal window
objShortcut.IconLocation = "cmd.exe,0"
objShortcut.Description = "Launch QR Code Generator Pro - Open in browser"

objShortcut.Save

' Also create a shortcut in the app directory for easy access
Set objShortcut = objShell.CreateShortcut(strAppPath & "QR Code Generator.lnk")

objShortcut.TargetPath = "cmd.exe"
objShortcut.Arguments = "/c start-app.bat"
objShortcut.WorkingDirectory = strAppPath
objShortcut.WindowStyle = 1
objShortcut.IconLocation = "cmd.exe,0"
objShortcut.Description = "Launch QR Code Generator Pro"

objShortcut.Save

WScript.Echo "✓ Shortcuts created successfully!" & vbCrLf & vbCrLf & _
            "Desktop:  QR Code Generator.lnk" & vbCrLf & _
            "App Folder: QR Code Generator.lnk" & vbCrLf & vbCrLf & _
            "You can now click either shortcut to launch the application."
