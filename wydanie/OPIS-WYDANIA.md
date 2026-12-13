**English** · [Polski](#polski)

OCPP.Core prepared for networks **without internet access** (e.g. isolated OT networks), built from the `offline-pl` branch on top of the original OCPP.Core release V1.9.0.

### Changes compared to the original
- the management UI and the simulators work offline: Bootstrap, datepicker, Font Awesome, jQuery Validation and jQuery are included locally instead of loaded from a CDN,
- the overview, the connector list and the connector diagnostics refresh automatically; always 4 (or 2) tiles per row, so both connectors of a charge point stay together; a charge point without a connection is shown as a grey "Offline" tile, and an unreachable OCPP server is reported on the page and logged once,
- fixed OCPP 1.6 simulator with two connectors,
- charge report for billing: a transaction counts in the period in which it ended (no charging lost at the turn of a month), weeks Monday–Sunday, period in the export file names,
- server and management can run as Windows services (start with the system, restart after a failure; see `README.md`),
- Polish translation of the management UI (the language follows the browser: English, German or Polish; with Polish the CSV exports are UTF-8 and keep Polish letters),
- ready-to-run Windows package: the .NET 10 runtime is included (self-contained, nothing to install) and the SQLite connection is already activated in `appsettings.json`.

### Download
**`OCPP.Core.<version>.Offline.win-x64.SelfContained.zip`** – ready-to-run package for Windows 64-bit:
- `OCPP.Core.Server` – OCPP server (port 8081),
- `OCPP.Core.Management` – web management UI (port 8082),
- `SQLite` – empty database, already activated in `appsettings.json` of both programs,
- `Simulators` – charge point simulators for testing,
- `README.md` – description of the changes compared to the original.

First start: see "Quick run with published release" in [Installation.md](https://github.com/BARTO777/OCPP.Core-offline-pl/blob/offline-pl/Installation.md#quick-run-with-published-release) – the SQLite connection is already activated, so start `OCPP.Core.Server.exe` and `OCPP.Core.Management.exe` from their folders and open http://localhost:8082.

Both programs include the .NET 10 runtime – no need to install .NET or the Hosting Bundle.

The `.sha256` file contains the checksum of the ZIP. Check it in PowerShell:
```
Get-FileHash .\OCPP.Core.<version>.Offline.win-x64.SelfContained.zip -Algorithm SHA256
```

Details: `README.md` in the package (`README-offline-pl.md` in this repository). License GPL-3.0, source code in this repository.

---

## Polski

OCPP.Core przygotowany do pracy **bez dostępu do internetu** (np. izolowana sieć OT), zbudowany z gałęzi `offline-pl` na bazie oryginalnego wydania OCPP.Core V1.9.0.

### Zmiany względem oryginału
- panel i symulatory działają bez internetu: Bootstrap, datepicker, Font Awesome, jQuery Validation i jQuery są lokalnie zamiast z CDN,
- automatyczne odświeżanie przeglądu, listy złączy i diagnostyki złączy; zawsze 4 (lub 2) kafelki w rzędzie, więc oba złącza stacji są obok siebie; stacja bez połączenia ma szary kafelek „Offline”, a brak połączenia z serwerem OCPP jest pokazywany na stronie i zapisywany w logu raz,
- poprawiony symulator OCPP 1.6 z dwoma złączami,
- raport ładowania do rozliczeń: transakcja liczona w okresie, w którym się zakończyła (ładowanie na przełomie miesiąca nie ginie), tydzień od poniedziałku do niedzieli, okres w nazwach plików eksportu,
- serwer i panel mogą działać jako usługi Windows (start z systemem, ponowne uruchomienie po awarii; polecenia w `README.md`),
- polskie tłumaczenie panelu (język wybierany według przeglądarki: polski, angielski lub niemiecki; po polsku eksport CSV w UTF-8 z polskimi literami),
- gotowa paczka dla Windows: wbudowane środowisko .NET 10 (self-contained, nic nie trzeba instalować) i połączenie z SQLite już włączone w `appsettings.json`.

### Co pobrać
**`OCPP.Core.<wersja>.Offline.win-x64.SelfContained.zip`** – gotowa paczka dla Windows 64-bit:
- `OCPP.Core.Server` – serwer OCPP (port 8081),
- `OCPP.Core.Management` – panel WWW (port 8082),
- `SQLite` – pusta baza danych, już włączona w `appsettings.json` obu programów,
- `Simulators` – symulatory stacji do testów,
- `README.md` – opis zmian względem oryginału.

Pierwsze uruchomienie: rozdział „Quick run with published release” w [Installation.md](https://github.com/BARTO777/OCPP.Core-offline-pl/blob/offline-pl/Installation.md#quick-run-with-published-release) – połączenie z SQLite jest już włączone, więc wystarczy uruchomić `OCPP.Core.Server.exe` i `OCPP.Core.Management.exe` z ich folderów i otworzyć http://localhost:8082.

Programy zawierają wbudowane środowisko .NET 10 – nie trzeba instalować .NET ani Hosting Bundle.

Plik `.sha256` zawiera sumę kontrolną ZIP-a. Sprawdzenie w PowerShell:
```
Get-FileHash .\OCPP.Core.<wersja>.Offline.win-x64.SelfContained.zip -Algorithm SHA256
```

Szczegóły: `README.md` w paczce (`README-offline-pl.md` w tym repozytorium). Licencja GPL-3.0, kod źródłowy w tym repozytorium.
