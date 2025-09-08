# 🛑 Disable Google Software Update on macOS

This simple shell script permanently **disables Google Software Update** on macOS. The script deletes the contents of the `GoogleSoftwareUpdate` folders and locks their permissions, preventing Google apps from reinstalling or updating this service.

-----

## 🔧 What the Script Does

  * Deletes all files and folders inside the `GoogleSoftwareUpdate` directories in both the system (`/Library`) and user (`~/Library`) paths.
  * Changes the ownership of these folders to **`nobody:nogroup`**.
  * Removes all permissions (`000`), so no user or process can read, write, or execute within these folders.
  * Applies the same restrictions to the parent `Google` folders in both directories.

This process effectively prevents Google applications like Chrome and Google Drive from running their auto-updater in the background.

-----

## ▶️ How to Run (macOS)

There's no need to clone or download the repository. Simply open **Terminal** and run one of the following commands:

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/nFluDev/Disable-Google-Updates/main/GoogleDoNotUpdateAnymore.sh)"
```

Or

```bash
sh -c "$(wget -qO- https://raw.githubusercontent.com/nFluDev/Disable-Google-Updates/main/GoogleDoNotUpdateAnymore.sh)"
```

-----

## ⚠️ Important Notes

  * The script requires `sudo` privileges for system-wide changes. You will be prompted for your password.
  * To re-enable Google updates, you will need to manually restore the folder ownership and permissions (e.g., `sudo chown root:wheel /Library/Google && sudo chmod 755 /Library/Google`).
  * It's recommended that you review the script's contents before running it.
  * **Tested on macOS Catalina and newer.**

-----

## ✅ Example Output

When the script completes successfully, you should see output similar to this:

```
🔹 Cleaning /Library/Google/GoogleSoftwareUpdate...
🔹 Cleaning ~/Library/Google/GoogleSoftwareUpdate...
🔹 Changing ownership and permissions...
✅ Google Software Update has been disabled.
```