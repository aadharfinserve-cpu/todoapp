# Pops up a reminder to update the to-do list and opens it if you click Yes.
Add-Type -AssemblyName System.Windows.Forms

$todo = Join-Path $PSScriptRoot 'todo.html'

# Invisible top-most owner window so the pop-up appears above other apps
$owner = New-Object System.Windows.Forms.Form
$owner.TopMost = $true
$owner.ShowInTaskbar = $false
$owner.WindowState = 'Minimized'

$answer = [System.Windows.Forms.MessageBox]::Show(
    $owner,
    "Time to update your to-do list!`n`nAdd new tasks and mark finished ones as Done.`n`nOpen your to-do list now?",
    'To-Do Reminder',
    [System.Windows.Forms.MessageBoxButtons]::YesNo,
    [System.Windows.Forms.MessageBoxIcon]::Information
)
$owner.Dispose()

if ($answer -eq [System.Windows.Forms.DialogResult]::Yes) {
    # Open in the Chrome app window (same place as the desktop shortcut, so the same tasks show)
    $chrome = 'C:\Program Files\Google\Chrome\Application\chrome.exe'
    if (Test-Path $chrome) {
        $url = 'file:///' + ($todo -replace '\\', '/')
        Start-Process $chrome -ArgumentList "--app=`"$url`""
    } else {
        Start-Process $todo
    }
}
