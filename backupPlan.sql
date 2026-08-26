step1:Backup Plan

step2: DeleteFiles
strp type: CmdExec
cmd /c del  "\\10.10.10.44\bishare\dbbackup\datastorsrv\*.*" /s/q

step3: CopyFiles 
strp type: powershell
xcopy "D:\DBABACKUP\\datastorsrv" "\\10.10.10.44\bishare\dbbackup\datastorsrv" /E /I /Y