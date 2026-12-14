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

2026. december. Kiadások: **1.0.0** (a futó alkalmazás kiinduló állapota) és
**1.1.0** (egy javítás a teljes életcikluson végigvezetve, lásd lent).

## Mit ellenőriz a CI minden pushnál

A `scripts/ci.sh`-t a `.github/workflows/ci.yml` futtatja:

1. **Friss telepítés.** Nulláról elindítja az Oracle Database Free 23.26-ot,
   az ORDS 26.3-at és az APEX 26.2-t. A commitból épített artefaktumot üres
   sémára telepíti. Utána lefuttatja a PL/SQL-tesztkészletet (71 teszt), és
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
  API-kulcsokat telepítés után állítja be a `docker/post_deploy.sql` és a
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
