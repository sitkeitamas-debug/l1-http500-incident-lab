# L1 Incident Triage Case Study: HTTP 500 Server Error

Gyakorlati L1 Application Support / Helpdesk esettanulmány egy valós webes bejelentkezési (SSO) hiba kivizsgálásáról, reprodukálásáról és L2-es eszkalációjáról.

![HTTP 500 Szerverhiba](Szerverhiba.png)

## 1. A bejelentett hiba (Tünet)
- **Jelenség:** Bejelentkezési kísérletnél a böngészőben `HIBA 500 – Upsz! Szerverhiba` oldal jelenik meg.
- **Környezet:** Mobil böngésző (Android / Brave), 4G+ mobilnet.
- **Érintett réteg:** Szerveroldali hitelesítési / webes alkalmazásréteg (HTTP 5xx).

## 2. L1-es diagnosztikai gondolkodásmód
- **Mit NEM csinálok:** Nem indítok AD-jelszóresetet és nem kliensoldali hálózati hibát keresek, mert a kérés eljutott a célkiszolgálóhoz, és maga a szerver küldte vissza az 500-as hibaoldalt.
- **Mit ellenőrzök L1-ként:**
  I. Kliensoldali szűrők/sütik kizárása (pl. Brave Shields / inkognitó mód teszt).
  II. Külső és belső elérhetőség, pontos HTTP státuszkód lekérdezése (`scripts/web-endpoint-check.ps1`).
  III. Incidens kiterjedésének felmérése (egyedi munkamenet-hiba vagy több felhasználót érintő leállás).

## 3. Tartalom
- `scripts/web-endpoint-check.ps1` – Gyors PowerShell HTTP státuszkód- és válaszidő-ellenőrző script.
- `docs/escalation-template.md` – Strukturált L2 eszkalációs hibajegy-sablon és ügyfélkommunikációs minta.
