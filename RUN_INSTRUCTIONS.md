# 🚗 Drive Saathi - How to Run

## ⚠️ IMPORTANT: Folder Location

Your project is at: `C:\Users\ASUS\OneDrive\Desktop\drive-saathi`

**You are currently in the `mobile` subfolder.**

---

## Backend Setup (Windows PowerShell)

```
powershell
# First, go back to the root folder
cd ..
# Or use full path:
# cd C:\Users\ASUS\OneDrive\Desktop\drive-saathi

# Then:
cd backend
pip install -r requirements.txt
python run.py
```

---

## Mobile Setup (Windows PowerShell)

```
powershell
# You should already be in the mobile folder
# If not, go to root first:
cd ..
cd mobile

flutter pub get
flutter run
```

---

## Quick Reference

| Action | Command |
|--------|---------|
| Go to root | `cd ..` |
| Go to backend | `cd backend` |
| Go to mobile | `cd mobile` |
| Install deps | `pip install -r requirements.txt` |
| Run backend | `python run.py` |
| Run mobile | `flutter run` |

---

## Troubleshooting

**Error: "Cannot find path...mobile\mobile"**
- This means you're already inside the `mobile` folder
- Use `cd ..` to go back to the root `drive-saathi` folder first

**Current folder check:**
```
powershell
pwd
```
This shows your current directory.
