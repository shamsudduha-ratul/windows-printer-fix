# 🖨️ Windows Printer Fix: One-Click Print Spooler Repair

A small batch script that fixes the most common Windows printing problems in one click: stuck print jobs, a frozen queue, and a Print Spooler that won't start.

Made by **Shamsudduha Sarkar Ratul** (ICT Manager) · [sarkarsab.xyz](https://sarkarsab.xyz/)

---

## ✨ What it does

| Step | Action |
|---|---|
| 1 | Stops the **Print Spooler** service |
| 2 | Deletes stuck print jobs from the spool folder |
| 3 | Sets the Spooler and related services to the correct startup type |
| 4 | Starts the required services again |
| 5 | Checks that the Spooler is actually running, and retries if not |
| 6 | Lists all installed printers with their driver, port and status |

It asks for **Administrator** permission automatically, so you don't need to right-click and choose "Run as administrator".

## 🚀 How to use

1. Download [`Printer_Fix.bat`](Printer_Fix.bat) (open the file on GitHub, then click **Download raw file**).
2. Double-click it.
3. Click **Yes** on the Administrator prompt.
4. Wait for **DONE!**, then try printing again.

> **Tip (বাংলায়):** প্রিন্টার "Printing..." দেখিয়ে আটকে থাকলে বা প্রিন্ট কমান্ড দিলেও কিছু না হলে এই ফাইলটা ডাবল ক্লিক করে চালান। Administrator permission চাইলে **Yes** দিন।

## 🖥️ Requirements

- Windows 10 or Windows 11 (the printer list in step 6 uses PowerShell's `Get-Printer`, which needs Windows 8 or later)
- An account with Administrator rights

## 🔍 Please read before running

Never run a script you haven't read. This one is short and plain text, so you can check it yourself. It only:

- stops and starts Windows services (`spooler`, `rpcss`)
- deletes files inside `C:\Windows\System32\spool\PRINTERS`
- changes the startup type of `spooler`, `rpcss` and `PrintNotify`
- lists your printers

It does **not** download anything, change your network settings, or send data anywhere.

Windows SmartScreen may show a warning for downloaded `.bat` files. That is normal for any unsigned script. Click **More info → Run anyway** only if you trust the source and have read the code.

## ❓ Still not printing?

If the script finishes but printing still fails, check:

- The printer is **on**, and the cable or Wi-Fi is connected
- The printer is not set to **Use Printer Offline**
- The printer driver is up to date (reinstall it if needed)

## ⚠️ Disclaimer

This script is provided as-is, without any warranty. Use it at your own risk. Any print jobs waiting in the queue will be deleted.

## 📄 License

Released under the [MIT License](LICENSE). You are free to use, copy and share it.

## 🤝 Contributing

Found a problem or have an idea to make it better? Open an [issue](../../issues) or send a pull request.
