# new (backend) — Docker se chalao (one command)

## Chalana
- **Double-click:** `start.bat` (Windows) — Docker Desktop pehle chalu rakho.
- **Ya terminal se:** `docker compose up --build`

Phir browser me kholo: **http://localhost:8000/docs**

## Band karna
`Ctrl+C`, phir `docker compose down` (data volume me safe rehta hai jahan volume diya hai).

## Pehle .env banao (zaroori)
`MYSQL_ROOT_PASSWORD` me wahi password bharo jo backend code me hardcoded hai.

## Note
Frontend repo me khali git submodule hai, isliye Docker me sirf backend + MySQL hai.
Pehla start slow hoga (MySQL pehli baar setup hota hai).

> Note: Ye Docker files 23 Dec 2026 ko repo code padh kar taiyaar ki gayi hain, lekin
> build-test nahi hui hain (taiyaar karne wali machine par Docker nahi tha).
> Pehla laptop run hi asli verification hai — error aaye to poora error message bhej dena.
