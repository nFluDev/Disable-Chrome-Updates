Tabii ✅ Sana GitHub reposuna koyabileceğin bir **README.md** hazırladım. Bu dosya hem nasıl çalıştırılacağını gösteriyor hem de script’in ne işe yaradığını açıklıyor.

📄 `README.md`

````markdown
# 🛑 Disable Google Software Update on macOS

This repository provides a simple shell script to **disable Google Software Update** on macOS.  
The script removes the contents of the `GoogleSoftwareUpdate` folders and locks their permissions so that Google apps can’t reinstall or update the updater service.

---

## 🔧 What it does
- Deletes all contents inside:
  - `/Library/Google/GoogleSoftwareUpdate/`
  - `~/Library/Google/GoogleSoftwareUpdate/`
- Changes the ownership of these folders to `nobody:nogroup`
- Removes all permissions (`000`) so no user or process can read/write/execute inside them
- Applies the same restrictions to the parent `Google` folders in both `/Library` and `~/Library`

Effectively, this prevents Google applications (like Chrome, Google Drive, etc.) from running their auto-updater in the background.

---

## ▶️ How to run (macOS)

You don’t need to clone the repository or set file permissions manually.  
Just run this command in **Terminal**:

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/USER/REPO/BRANCH/disable_google_update.sh)"
````

Or

```bash
sh -c "$(wget -qO- https://raw.githubusercontent.com/nFluDev/Disable-Chrome-Updates/main/ChromeDoNotUpdateAnymore.sh)"
````
Replace:

* `USER` → your GitHub username
* `REPO` → the repository name
* `BRANCH` → usually `main` or `master`

Example:

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/nFluDev/Disable-Chrome-Updates/main/ChromeDoNotUpdateAnymore.sh)"
```

---

## ⚠️ Notes

* The script requires `sudo` for system-wide changes in `/Library`. You will be prompted for your password.
* If you ever want to re-enable Google updates, you’ll need to restore folder ownership and permissions manually (e.g., `sudo chown root:wheel /Library/Google && sudo chmod 755 /Library/Google`).
* Review the script before running to ensure you’re comfortable with what it does.
* Tested on **macOS Catalina and newer**.

---

## ✅ Example output

When run successfully, you should see messages like:

```
🔹 Cleaning /Library/Google/GoogleSoftwareUpdate...
🔹 Cleaning ~/Library/Google/GoogleSoftwareUpdate...
🔹 Changing ownership and permissions...
✅ Google Software Update has been disabled.
```
