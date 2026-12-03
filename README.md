# Persian Task Manager 1.4.1

A lightweight task manager for Windows, implemented in C++11 with the native Win32 API. This release is based on the no-API v1.4.0 application and fixes Windows executable icon embedding.

## Features

- **A–E priority categories:** organize tasks by consequence and importance.
- **Automatic saving:** creating, editing, moving to Trash, restoring, and permanently deleting tasks are saved without a manual Save button.
- **Trash tab:** soft-delete tasks, restore them later, or permanently remove selected items after confirmation.
- **Per-task progress:** every task has its own blue progress bar. Double-click a task to edit its title, category, and progress from 0% to 100%.
- **System Tray:** the application uses the small variant of the embedded application icon in the notification area. The existing tray menu can reopen the window, show About, or exit the application. Explorer restarts are handled by re-adding the tray icon.
- **Startup setting:** enable or disable per-user Windows startup from the Settings window.
- **Native Windows interface:** no Qt, Electron, .NET, or external UI framework is used.
- **Legacy data support:** existing `TASKS01` task files can be loaded and migrated to the current `TASKS02` format.

## Application icon (important)

Keep these files in the same directory:

```text
TaskManager.cpp
app_icon.rc
icon.ico
build.bat
```

`build.bat` compiles `app_icon.rc` with MSYS2 UCRT64 `windres` and links the resulting resource object into `PersianTaskManager.exe`. Resource ID `101` is then loaded by the application for both the window icon and the System Tray icon. This also embeds the icon in the executable so Windows Explorer can display it.

Use a valid Windows `.ico` file. A multi-size icon is recommended (for example 16, 24, 32, 48, 64, 128, and 256 pixels). The actual icon artwork is not included in this source bundle; place your own `icon.ico` beside `build.bat` before building.

## Build on Windows

1. Install MSYS2 and the **UCRT64** GCC toolchain.
2. Ensure these programs exist:
   - `C:\msys64\ucrt64\bin\g++.exe`
   - `C:\msys64\ucrt64\bin\windres.exe`
3. If `windres.exe` is missing, open the MSYS2 UCRT64 terminal and run:

   ```bash
   pacman -S --needed mingw-w64-ucrt-x86_64-binutils
   ```

4. Put `icon.ico` in the project folder.
5. Run `build.bat`.

The output is `PersianTaskManager.exe` in the project folder. The script deliberately restricts `PATH` to UCRT64 and Windows system directories to reduce DLL conflicts between MSYS2 environments.

The `build.sh` script is also provided for a compatible MSYS2 UCRT64 shell and performs the same resource-compilation step.

## Data and compatibility

Tasks are stored in `tasks.dat` beside the executable. The application needs write permission for that folder. Back up `tasks.dat` before replacing an older installation or running a format migration for the first time.

## Roadmap

The current release **does not include a public API or authentication system**. A local API and an authentication/authorization layer are planned for a future release. They are not available in this version and should not be assumed to protect or expose task data through an API.

## Technology

- C++11
- Native Win32 API and common controls
- MSYS2 UCRT64 / MinGW-w64 GCC toolchain
- Windows resource compiler (`windres`) for embedding `icon.ico`
