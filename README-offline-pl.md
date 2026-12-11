# OCPP.Core – wersja offline z polskim interfejsem

Gałąź `offline-pl` to [OCPP.Core](https://github.com/dallmann-consulting/OCPP.Core) z trzema zmianami w panelu (OCPP.Core.Management):

1. **Praca bez internetu** – Bootstrap 4.5.3, bootstrap-datepicker 1.9.0 i Font Awesome Free 6.7.2 są w `wwwroot/lib`, a `_Layout.cshtml` ładuje je lokalnie zamiast z CDN.
2. **Polski interfejs** – pliki `Resources/*.pl.resx`, język `pl` w `Startup.cs` (domyślny; język wybierany według przeglądarki).
3. **Odświeżanie przeglądu** – kafelki na stronie głównej odświeżają się co 10 s bez przeładowania strony (`Views/Home/Index.cshtml`, zmienna `intervalMs`).

Serwer OCPP (OCPP.Core.Server) nie jest zmieniony.

## Wersja bazowa
Gałąź jest zbudowana na tagu `V1.9.0`. Przy nowym wydaniu: `git fetch upstream --tags` i `git rebase --onto <nowy-tag> V1.9.0 offline-pl`, potem uzupełnienie tłumaczeń o nowe teksty.

## Budowanie
```
dotnet publish OCPP.Core.Server\OCPP.Core.Server.csproj -c Release -o <katalog>\OCPP.Core.Server
dotnet publish OCPP.Core.Management\OCPP.Core.Management.csproj -c Release -o <katalog>\OCPP.Core.Management
```
Wymaga .NET 10 SDK. Konfiguracja i uruchomienie jak w [Installation.md](Installation.md).

Licencja: GPL-3.0, jak projekt oryginalny. Dołączone biblioteki mają własne licencje (MIT, Apache 2.0, licencje Font Awesome Free – `wwwroot/lib/fontawesome/LICENSE.txt`).
