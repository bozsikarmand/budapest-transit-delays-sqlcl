[English](README.md) · **Magyar**

# Budapest Transit Delays: SQLcl Projects és CI/CD

A [budapest-transit-delays-apex](https://github.com/bozsikarmand/budapest-transit-delays-apex)
Oracle APEX-alkalmazása SQLcl-projektként kezelve. Az adatbázisséma és az
APEX-app forrásként él gitben. Minden változás feature-ágon és verziózott
kiadáson megy át, a telepítést Liquibase végzi. A CI minden commitot üres
adatbázison bizonyít.

Maga az alkalmazás percenként gyűjti a BKK valós idejű adatait, és megmutatja,
mely járatok, mikor és hol késnek. Ez a repó arról szól, hogyan változik és
hogyan kerül ki az alkalmazás, nem magáról az alkalmazásról.

## Állapot

2026. december. Kiadások: **1.0.0** (a futó alkalmazás kiinduló állapota),
**1.1.0** (egy javítás a teljes életcikluson végigvezetve, lásd lent),
**1.2.0** (heti PDF-riport APEX Office Printtel),
**1.2.1** (az első javítása: az AOP-hívás és a számformátum),
**1.2.2** (az ismétlődő késésriasztások és a következő órai előrejelzés javítása),
**1.2.3** (3 napnál kevesebb előzményből nincs várható pontszám),
**1.2.4** (a hibás késések kimaradnak, javított szolgáltatásinap-kezdet) és
**1.2.5** (a kezdőlapon az egész percek „1,0” alakúak, nem „1,”).

## Mit ellenőriz a CI minden pushnál

A `scripts/ci.sh`-t a `.github/workflows/ci.yml` futtatja:

1. **Friss telepítés.** Nulláról elindítja az Oracle Database Free 23.26-ot,
   az ORDS 26.3-at és az APEX 26.2-t. A commitból épített artefaktumot üres
   sémára telepíti. Utána lefuttatja a PL/SQL-tesztkészletet (85 teszt, és ahol telepítve van, az AOP-hívás tesztje), és
   HTTP-n ellenőrzi, hogy az app kezdőlapja 200-at ad.
2. **Frissítés.** Telepíti az előző kiadás tagjét, majd rá a commitot.
   Ugyanazok a tesztek és a smoke-teszt futnak.
3. **Drift.** A frissített sémát `project export`-tal kiexportálja, és hibát
   jelez, ha az `src/` megváltozik. A kiadási előzményekből felépített
   adatbázisnak egyeznie kell a gitben lévő forrással.

Az ellenőrzésen átment `v*` tagből GitHub Release lesz az artefaktum-zippel és
annak SHA-256 ellenőrzőösszegével. Az első CI-futás 20–30 perc, ennek nagy
része az APEX telepítése. A telepítések és az ellenőrzések nagyjából 3 percet
vesznek igénybe.

## Gyors indítás

Kell: Docker Compose v2-vel (vagy Podman), bash, kb. 20 GB lemez, 4 GB RAM.
A hoston SQLcl csak a `project` parancsokhoz és a `scripts/ci.sh`-hoz kell.

```bash
./run.sh up                 # Oracle Free + ORDS; első futáskor APEX-telepítés (15-30 perc)
./run.sh install            # KFG létrehozása, artefaktum a dist/-ből, telepítés
./run.sh test               # PL/SQL-tesztek
./run.sh demo               # szintetikus demóadat, BKK-kulcs nélkül
```

App: http://localhost:8201/ords/r/kfg/kesfig/ (nyilvános, nincs belépés).

- `./run.sh install artifact/<név>.zip` egy adott artefaktumot telepít,
  például a GitHub Release-ből letöltöttet.
- `./run.sh reset` törli a KFG-sémát és -workspace-t.
- `scripts/ci.sh` helyben futtatja a CI-ellenőrzéseket. Újra létrehozza a sémát.

## Heti PDF-riport (APEX Office Print)

A 11-es oldal (navigációs sáv, „Heti riport (PDF)”) az utolsó hét lezárt nap
vonalankénti összesítését tölti le PDF-ben. Az APEX Office Print (AOP)
készíti egy Word-sablonból és egy SQL-adatforrásból (`kfg_report`).

Az AOP a United Codes kereskedelmi terméke. A kódja nincs benne sem a
repóban, sem a kiadásokban:

```bash
scripts/install_aop.sh ~/Downloads/aop_cloud_vXX/vXX   # a saját AOP-letöltésed (benne db/)
echo 'AOP_API_KEY=...' >> .env                          # kulcs az apexofficeprint.com-ról
./run.sh install                                        # eltárolja a kulcsot, titkosnak jelölve
```

- **A séma nem függ az AOP-tól.** A `kfg_report` dinamikus SQL-lel hívja az
  AOP-t, így minden lefordul nélküle is. AOP vagy kulcs nélkül a 11-es oldal
  üzenetet mutat. A CI AOP nélkül fut; az AOP-hívás tesztje ott kimarad.
- **Naponta egy generálás.** Az app nyilvános, az ingyenes AOP-csomagnak
  pedig havi nyomtatási kerete van. A nap első kérése generálja a PDF-et, a
  többi a `kfg_report_cache`-ből kapja.
- **A sablon base64 szöveg.** A `scripts/make_report_template.py` építi a
  Word-sablont, és base64-kódolva az app statikus fájljaként tárolja. A SQLcl
  26.3 `project stage` parancsa szövegként olvassa a megváltozott
  APEXLang-fájlokat, és bináris fájlon elhasal.
- **Az AOP kimarad a gitből.** Az exportszűrő kihagyja az `AOP%` objektumokat.

## A repó felépítése

| Útvonal | Tartalom |
|---|---|
| `src/database/kfg/` | Forrás: objektumonként egy fájl (táblák, csomagok, nézetek, jobok…) és az APEX-app APEXlangban (`apex_apps/`) |
| `dist/releases/<verzió>/` | Kiadott changesetek, kiadás után változatlanok |
| `dist/releases/next/` | Stage-elt, még ki nem adott változások (ha nincs ilyen, a mappa sincs) |
| `dist/install.sql` | Az artefaktum belépési pontja: `lb update` a `main.changelog.xml`-re |
| `.dbtools/` | SQLcl-projektbeállítások és exportszűrők |
| `tests/` | PL/SQL-tesztcsomagok; csak a tesztfutás telepíti őket, kiadásba nem kerülnek |
| `docker/`, `run.sh` | Helyi környezet, előkészítés és telepítés |
| `scripts/ci.sh` | A CI-ellenőrzések |

## Egy változtatás menete

A teljes életciklus az 1.1.0-s kiadás példáján a
[docs/workflow.md](docs/workflow.md) fájlban van (angolul). Röviden:

```text
git switch -c my-change
  a fejlesztői séma módosítása (SQL, az apphoz App Builder)
  project export                 -> változik az src/, commit
  project stage                  -> dist/releases/next/changes/my-change/
  project stage add-custom ...   -> adatváltozások, kézzel írva
  commit, merge a main-be
project release -version X.Y.Z   -> dist/releases/X.Y.Z/
git tag vX.Y.Z, push             -> CI, majd GitHub Release
```

## Döntések

- **A seedek custom changesetek, nem DML-exportok.** A `kfg_config` titkosnak
  jelölt sorban tárolja a BKK API-kulcsot, a DML-export pedig nem tud sorokat
  kihagyni. A seed-szkriptek MERGE-öt használnak, így biztonságosan
  újrafuttathatók.
- **A SYS-jogosultságok nincsenek exportálva.** A KFG felhasználó, a
  rendszerjogai, a hálózati ACL és az APEX-workspace előkészítés. Ezeket a
  `docker/sys_setup.sql` állítja be telepítés előtt; az exportszűrő kihagyja őket.
- **Az ütemezett jobok kikapcsolva kerülnek ki.** A telepítés soha nem indít
  külső API-hívásokat. Ahol kell, a `scripts/enable_jobs.sql` bekapcsolja őket.
- **Minden SQLcl-munkamenet UTC-ben fut.** A jobok kezdési ideje időzóna
  nélküli timestampként exportálódik. Ha a telepítés és az export más zónában
  futott, az értékek a zónaeltéréssel elcsúsztak; ezt a drift-ellenőrzés
  találta meg.
- **A környezetfüggő értékek kimaradnak a kiadásból.** Az ntfy-témát és az
  API-kulcsokat (BKK, Groq, AOP) telepítés után állítja be a `docker/post_deploy.sql` és a
  `docker/set_keys.sql` a `.env`-ből.

## MI-támogatott változtatások

A repót Claude Code-dal építettem. Az ágens futtatta a SQLcl-t, írta a
changeseteket és a CI-t, és hibázott is; ezeket a fenti ellenőrzések még
pusholás előtt elkapták. A szabályokat, amelyek szerint dolgozik, és a
példákat a [docs/workflow.md](docs/workflow.md#ai-assisted-work) írja le.

## Licenc

A repóban nincs licencfájl. A közlekedési adatok forrása a BKK OpenData
(CC BY 4.0).

## Szerző

Bozsik Armand Viktor
