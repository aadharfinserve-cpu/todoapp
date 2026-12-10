# My To-Do List

A single-page to-do app that runs in the browser, plus a Windows reminder.

**Live app:** https://aadharfinserve-cpu.github.io/todoapp/

Tasks are saved in the browser of whoever opens it — every visitor has their own private list.

## Files

| File | What it is |
|------|------------|
| `index.html` | Entry page for GitHub Pages; forwards to `todo.html`. |
| `todo.html` | The app: tasks, due dates, categories, search, checklist, light/dark theme, backup/restore. Tasks are saved in the browser (localStorage). |
| `todo-reminder.ps1` | Pop-up reminder that opens the app. Run every 2 hours by the Windows Task Scheduler task **To-Do List Reminder**. |
| `todo-icon.ico` | Icon for the desktop shortcut. |

## Setup on this computer

- **Desktop shortcut** `My To-Do List` opens the app in a Chrome app window:
  `chrome.exe --app="file:///C:/Users/Admin/Downloads/todo.html"`
- **Reminder** (Task Scheduler → *To-Do List Reminder*) runs:
  `powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "C:\Users\Admin\Downloads\todo-reminder.ps1"`

These files must stay in this folder, or the shortcut and reminder stop working.

## Your tasks are not in Git

Git tracks the app's code, not your task list. Tasks live in Chrome's storage —
use **Export backup** in the app to save them to a file.

## Version control note

This repository sits in the Downloads folder. `.gitignore` ignores everything
except the files listed above, so other downloads are never added. To track a new
app file, add a `!filename` line to `.gitignore`.
