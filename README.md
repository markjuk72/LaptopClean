# Windows Profile Cleanup Scripts

This repository contains two PowerShell scripts designed to securely clean up user profiles and history on Windows machines. These are useful for scenarios like handing back a company laptop when an executive leaves, ensuring sensitive data and usage history are permanently removed while optionally retaining the user account.

**Important Warning:**  
These scripts delete data permanently and make it unrecoverable. Always back up important files before running them. Test on a non-production machine first. The free space wipe step can take hours depending on drive size.

## Scripts Overview

### 1. CleanUserProfile.ps1
- **Purpose:** Completely removes a specific user's profile, including all associated history, files, and data. Intended for administrators to clean a laptop after a user has logged off. This deletes the entire `C:\Users\<Username>` folder and related registry entries, then wipes free space for forensic unrecoverability.
- **Use Case:** Senior executive leaving; hand back a "very clean" laptop by erasing their profile entirely.
- **Requirements:** Run as Administrator; target user must not be logged in.

### 2. CleanMyProfile.ps1
- **Purpose:** Clears usage history (e.g., temp files, recent items, browser caches, PowerShell history, registry entries) while retaining the basic user profile and account. Can be run by the user themselves without admin rights. Ends with a free space wipe for permanent deletion.
- **Use Case:** User wants to clean their own history before handover, keeping the account functional.
- **Requirements:** Run as the current user; close all applications first to avoid file locks.

## Installation
No installation required. These are standalone PowerShell scripts. Ensure PowerShell is enabled on your Windows machine (default on Windows 10+).

1. Download the scripts from this repository.
2. Open PowerShell and navigate to the script directory.

## Usage Instructions

### Running CleanUserProfile.ps1
1. Log off the target user or restart the machine.
2. Open PowerShell as Administrator.
3. Run the script with the username parameter: 

```
.\CleanUserProfile.ps1 -Username "ExecutiveUsername"
```

4. The script will delete the profile and wipe free space on C:\ (adjust the drive in the script if needed).

### Running CleanMyProfile.ps1
1. Close all browsers and applications.
2. Open PowerShell as the current user (no admin needed).
3. Run the script:

```
 .\CleanMyProfile.ps1
```

4. It will clear history items and wipe free space on C:\ (adjust the drive in the script if needed).

## Customization
- **Drive Selection:** Both scripts default to C:\ for free space wiping. Edit the `-Drive` parameter in the `Wipe-FreeSpace` function if your data is on another drive.
- **Additional Cleanup:** For specific apps or browsers, add custom `Remove-Item` commands to the scripts.
- **Error Handling:** Scripts include basic try-catch; check output for issues.

## Notes
- These scripts use built-in Windows tools like `cipher.exe` for secure wiping (overwrites free space with multiple passes: 0x00, 0xFF, random data).
- Not foolproof against advanced forensics (e.g., if data was backed up elsewhere), but effective for standard scenarios.
- For questions or issues, open an issue in this repository.

## License
MIT License - Feel free to use and modify.