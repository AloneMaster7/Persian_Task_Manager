# Changelog

All notable changes to Persian Task Manager are documented here.

## [1.4.1] - 2026-12-03

### Fixed
- Fixed executable icon embedding: `build.bat` now compiles `app_icon.rc` with UCRT64 `windres` and links the generated resource object into the executable.
- The embedded icon resource (ID 101) is used by the main window, secondary windows, and System Tray.
- The build now stops with a clear error if `icon.ico`, `app_icon.rc`, or the required resource compiler is missing, instead of silently producing an executable with the generic Windows icon.
- Updated the build script to isolate the UCRT64 toolchain and keep compiler/resource DLL lookup consistent.

## [1.4.0] - 2026-12-03

### Added
- Automatic saving after task creation, editing, moving to Trash, restoration, and permanent deletion.
- A Trash tab for soft-deleted tasks, with restore and permanent-delete actions.
- Per-task progress from 0% to 100%, displayed with a blue progress bar and editable through the task editor.

### Changed
- Removed the manual Save button from the main interface.
- Migrated persisted task data to the `TASKS02` format while retaining support for loading the previous `TASKS01` format.

### Retained
- A–E task categories, task editing, native Win32 interface, System Tray, Windows startup setting, and About window.

## Roadmap

- A local application API is planned for a future release.
- Authentication and authorization for API clients are planned to be introduced with the future API. Neither feature is included in v1.4.1.
