#!/data/data/com.termux/files/usr/bin/bash

echo "================================"
echo "   J-SOFTWARE ENGINEER BACKUP"
echo "================================"

cd "$HOME/J-Software-Engineer-" || exit 1

echo "Checking project changes..."

git add -A

if git diff --cached --quiet; then
    echo "No new changes to back up."
    exit 0
fi

git commit -m "Automatic backup: $(date)"

if [ $? -ne 0 ]; then
    echo "Backup commit failed!"
    exit 1
fi

echo "Uploading to GitHub..."

if git push origin main; then
    echo "BACKUP SUCCESSFUL!"
else
    echo "UPLOAD FAILED. Your local commit is preserved."
    exit 1
fi

echo "================================"
echo "BACKUP PROCESS COMPLETED"
echo "================================"
