# L2 Eszkalációs Sablon & Ügyfélkommunikáció

## L2 / Alkalmazásüzemeltetési eszkalációs jegyzet
- **Összefoglaló:** HTTP 500 (Internal Server Error) a bejelentkezési (SSO) felületen
- **Érintett URL:** `https://login.example.net/...`
- **Hiba pontos ideje:** 19:43 (CET)
- **Kliens környezet:** Android, Brave böngésző, mobilinternet (4G+)
- **L1 által elvégzett ellenőrzések:**
  - Képernyőkép alapján HTTP 500 szerveroldali hiba megerősítve.
  - Inkognitó / szűrőmentes böngészős teszt elvégezve.
  - Endpoint státuszkód lekérdezve (`web-endpoint-check.ps1`).
- **Eszkaláció oka:** Szerveroldali alkalmazáshiba (HTTP 500), backend / autentikációs naplók (logok) vizsgálata szükséges.

## Válasz a bejelentőnek / ügyfélcsapatnak
> Köszönjük a jelzést és a képernyőképet! A hibaüzenet alapján (HTTP 500) a bejelentkezési szolgáltatás szerveroldalán lépett fel átmeneti működési hiba, nem a saját fiókoddal vagy internetkapcsolatoddal van gond.
> Az esetet minden szükséges technikai adattal továbbítottam az alkalmazásüzemeltetési csapatnak, és amint helyreáll a szolgáltatás, jelezem.
