# 🗂️ Automated Backup Script

A bash script that automatically backs up any folder, compresses it into a timestamped `.tar.gz` file, logs all activity, and cleans up old backups.

## ✨ Features
- Timestamped backups using tar and gzip
- Activity logging to a .log file
- Auto-cleanup (keeps last 5 backups)
- Schedulable with cron for full automation

## 🚀 Usage
chmod +x backup.sh
./backup.sh

## ⏰ Schedule with Cron (daily at 10 AM)
0 10 * * * /home/YOUR_USERNAME/backup-project/backup.sh

## ⚙️ Configuration
Edit the top of backup.sh to set your own source folder and backup location.
