# Reqres Robot Tests (Clean)

What’s fixed:
- TIMEOUT uses `10` (number) → avoids `could not convert string to float: '10s'`
- Replaced deprecated `[Return]` with `RETURN`
- Replaced deprecated `To Json` with `${resp.json()}`
- Helper keywords included (Create ReqRes Session, GET Users Page, etc.)
- Session uses `verify=False` to tolerate SSL interception

## Setup
```powershell
cd reqres-robot-tests-clean
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

## Run
```powershell
python -m robot -d results .\tests
```
