# AI World Bank Project Controllers (AWBPC) - Flutter

This repository now uses a **clean Flutter foundation** (replacing the previous React/Node setup).

## What is ready
- Flutter dashboard-style app shell.
- PCSN-ordered workflow navigation (drawer + dashboard cards).
- Placeholder screen for each PCSN stage.
- PCSN shown as main workflow sequence.
- Technical Module ID shown only as small reference text.
- Local/static data only (no paid APIs, no backend).

## PCSN Order
PCSN-00, PCSN-01, PCSN-02, PCSN-03, PCSN-04, PCSN-05, PCSN-06, PCSN-07, PCSN-08, PCSN-09, PCSN-10, PCSN-11, PCSN-12A, PCSN-12B, PCSN-12C, PCSN-13, PCSN-14, PCSN-15, PCSN-16, PCSN-CTRL.

## Baby steps to run locally
1. Install Flutter SDK from: https://docs.flutter.dev/get-started/install
2. Open terminal in this folder.
3. Run:
   ```bash
   flutter pub get
   flutter run
   ```
4. Choose Chrome, Windows, or Android emulator when prompted.

## Push this code to your GitHub repo
Replace `<YOUR_REPO_URL>` with your repo URL:
```bash
git add .
git commit -m "Initialize AWBPC clean Flutter foundation"
git branch -M main
git remote add origin <YOUR_REPO_URL>
git push -u origin main
```

If `origin` already exists:
```bash
git remote set-url origin <YOUR_REPO_URL>
git push -u origin main
```

## Next step
Step 2 should add PCSN data model enhancements, stage status engine, and local mock project store in Flutter.
