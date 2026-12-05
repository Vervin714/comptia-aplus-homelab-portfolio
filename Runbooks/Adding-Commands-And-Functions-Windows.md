# 🛠️ Adding Custom Commands & Functions in Windows PowerShell

## 1. PowerShell Execution Policy (Prerequisite)
* **Allow local signed/custom scripts for the current user:**
  `Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser`

## 2. Creating Persistent Aliases & Functions (`$PROFILE`)
* **Check if your PowerShell Profile script exists (create if missing):**
  `if (!(Test-Path -Path $PROFILE)) { New-Item -ItemType File -Path $PROFILE -Force }`
* **Open your PowerShell Profile in Notepad:**
  `notepad $PROFILE`

## 3. Useful Portfolio & Lab Helper Functions
Add these functions to `$PROFILE` to run them from any terminal window:

```powershell
function Sync-Portfolio {
    param([string]\$Message = "Update study notes and lab tickets")
    git -C C:\APlus-Portfolio add -A
    git -C C:\APlus-Portfolio commit -m \$Message
    git -C C:\APlus-Portfolio push
}

function Get-GatewayIP {
    (Get-NetRoute -DestinationPrefix "0.0.0.0/0" | Select-Object -First 1).NextHop
}
```

## 4. Reloading `$PROFILE` Immediately
* **Apply changes without restarting PowerShell:**
  `. $PROFILE`
