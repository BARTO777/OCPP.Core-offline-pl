OCPP.Core z polskim interfejsem, przygotowany do pracy bez internetu (izolowana sieć OT).
Zbudowany z gałęzi `offline-pl` na bazie oryginalnego wydania OCPP.Core V1.9.0.

### Co pobrać
**`OCPP.Core-offline-pl-…-win-x64.zip`** – gotowa paczka dla Windows 64-bit:
- `OCPP.Core.Server` – serwer OCPP (port 8081),
- `OCPP.Core.Management` – panel WWW po polsku (port 8082),
- `SQLite` – pusta baza danych (już włączona w `appsettings.json` obu programów),
- `Simulators` – symulatory stacji do testów,
- `CZYTAJ-MNIE.txt` – instrukcja pierwszego uruchomienia krok po kroku.

Programy zawierają wbudowane środowisko .NET 10 – nie trzeba instalować .NET ani Hosting Bundle.

Plik `.sha256` zawiera sumę kontrolną ZIP-a. Sprawdzenie w PowerShell:
```
Get-FileHash .\OCPP.Core-offline-pl-…-win-x64.zip -Algorithm SHA256
```

### Zmiany względem oryginału
- panel działa bez internetu (biblioteki Bootstrap, datepicker, Font Awesome lokalnie zamiast z CDN),
- polskie tłumaczenie panelu,
- automatyczne odświeżanie kafelków na stronie przeglądu,
- poprawiony symulator OCPP 1.6 z dwoma złączami.

Szczegóły: `README-offline-pl.md`. Licencja GPL-3.0, kod źródłowy w tym repozytorium.
