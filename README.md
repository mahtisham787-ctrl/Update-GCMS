# GCMS - Gauge Calibration Management System

Offline Windows desktop software (Python + PySide6 + SQLite). Starts empty; migrate the Excel tracker with Administration > Import from Excel tracker,
or add gauges in *Gauge Master*. Everything can be exported to Excel / PDF.

Default login: `admin` / `admin123` (you must change it at first login).

## Run from source
    pip install -r requirements.txt
    python run_gcms.py
    python tests/test_gcms.py          # 27 automatic tests

## Build Setup.exe (Windows)
Double-click `build.bat` (needs Python 3.10-3.12; Inno Setup 6 for the Setup.exe).

## Layout
    gcms/rules.py      calibration rules (limits, GO/NO-GO difference, result, CP, due date, status)
    gcms/db.py         SQLite schema, audit log, login, backup / restore
    gcms/service.py    business logic + validation + permissions
    gcms/exporter.py   Excel export        gcms/pdf.py  PDF reports       gcms/reports.py  report definitions
    gcms/ui/           PySide6 screens
    tests/             unit tests + validate_against_excel.py
Data folder: `%APPDATA%\GCMS` (gcms.db, backups, exports).

## Get GaugeCalibration_Setup.exe
See docs/GCMS_Build_and_Install_Procedure.pdf. Fastest: GitHub Actions (`.github/workflows/build-windows.yml`)
builds, self-tests and installs it for you on a Windows machine in the cloud. Or run `build.bat` on a Windows PC.
Check any installed copy with:  GCMS.exe --selftest [--excel tracker.xlsx]

---
## Version 1.1.0
See `docs/CHANGES_v1.1.md`, `docs/EXCEL_SYNC_REPORT.md`, `docs/BACKUP_RESTORE_MIGRATION.md`, `docs/TEST_REPORT.md`.
Run tests: `python tests/test_gcms.py` and `python tests/test_gcms_v2.py`. Older user-guide PDFs are in `docs/previous_version`
(they describe 1.0 and are out of date).

Pictorial guide: docs/GCMS_Pictorial_User_Guide.pdf (rebuild: python tools/make_guide.py out.pdf <image folder>).
