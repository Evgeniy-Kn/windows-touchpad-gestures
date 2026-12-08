# Добавляет «Жесты тачпада» в автозагрузку (ярлык в shell:startup) и (пере)запускает. Обычно вызывается из Запуск.cmd.
# Удалить из автозагрузки: удалить ярлык «Жесты тачпада.lnk» из папки shell:startup.
$ErrorActionPreference = 'Stop'
$script = Join-Path $PSScriptRoot 'touchpad_gestures.pyw'
$pythonw = (Get-Command pyw -ErrorAction SilentlyContinue).Source
if (-not $pythonw) { throw 'Не найден Python. Установите Python 3.10+: https://www.python.org/downloads/' }
$lnk = Join-Path ([Environment]::GetFolderPath('Startup')) 'Жесты тачпада.lnk'

$s = (New-Object -ComObject WScript.Shell).CreateShortcut($lnk)
$s.TargetPath = $pythonw
$s.Arguments = "`"$script`""
$s.WorkingDirectory = $PSScriptRoot
$s.Save()

# старая копия держит сочетание клавиш — без остановки новая не запустится
Get-CimInstance Win32_Process -Filter "Name like 'python%'" | Where-Object CommandLine -match 'touchpad_gestures' |
    ForEach-Object { Stop-Process -Id $_.ProcessId -Force }
Start-Process $pythonw "`"$script`""
"Готово: $lnk"
