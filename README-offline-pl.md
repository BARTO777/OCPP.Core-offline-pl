# OCPP.Core – offline & Polish edition

*Polska wersja opisu poniżej.*

Branch `offline-pl` is [OCPP.Core](https://github.com/dallmann-consulting/OCPP.Core) with these changes:

1. **Works without internet access** – the management UI no longer loads Bootstrap, Font Awesome, jQuery and the datepicker from CDNs. Bootstrap 4.5.3, bootstrap-datepicker 1.9.0, Font Awesome Free 6.7.2 and jQuery Validation 1.19.1 (the same versions as the original CDN links) are in `OCPP.Core.Management/wwwroot/lib`, and `_Layout.cshtml` references them locally. The simulators use a local copy of jQuery 3.3.1 (`Simulators/jquery-3.3.1.min.js`). Useful for isolated (OT) networks.
2. **Polish UI** – `Resources/*.pl.resx` (all 455 texts), `pl` added to the supported cultures in `Startup.cs` (the UI language follows the browser, fallback English as in the original), Polish datepicker locale, texts missing in the original resources added for Polish. With the Polish UI the CSV exports are written as UTF-8 (with BOM) so that Polish letters are kept; other languages keep ISO-8859-1.
3. **Auto-refreshing overview** – the tiles on the start page are refreshed every second without reloading the page (`wwwroot/js/autorefresh.js`, interval in `Views/Home/Index.cshtml`); paused while the browser tab is hidden. The routine log entries of the overview are written at Debug level (the missing API key warning only once), at startup the server and the panel show their addresses ("Now listening on ..."), and `ServerApiUrl` uses `127.0.0.1` instead of `localhost` (on Windows `localhost` is tried as IPv6 first, which delayed every request to the server by about 2 seconds).
   A charge point without a connection to the server (crossed-out link icon) is shown as a grey **Offline** tile instead of its last known status; with an unfinished transaction the tile adds "Charging in progress?" and the time since the start. The red "OCPP server" error message is refreshed together with the tiles (in the original it would appear only after reloading the page), and an unreachable server is logged once instead of with every refresh (plus one entry when it is back).
   The connector list and the connector diagnostics refresh themselves the same way (paused while a dialog is open); the script is `wwwroot/js/autorefresh.js`. Connector states (Available, Occupied, Unavailable, Faulted, Undefined) are shown translated in these views; the database keeps the original values.
   Layout: always 4 tiles per row on a wide screen and 2 on a medium one (`wwwroot/css/site.css`), so the two connectors of a charge point stay in one row; the footer of a tile always sits at its bottom edge; the top bar highlights the current page.
4. **Simulator fixes** – `Simulators/simple simulator1.6_multi_connector.html`: meter start/stop from the input field, stopping a transaction answered with `Invalid`, RemoteStopTransaction and MeterValues with the right transaction ID.
5. **Ready-to-run Windows release** – the release packages include the .NET 10 runtime (self-contained, no .NET installation needed on the target computer) and have the SQLite connection already activated in `appsettings.json` of both programs (script `wydanie/build-release.ps1`, source code unchanged).
6. **Charge report for billing** – a transaction is counted in the period in which it was finished (in the original a charging over midnight at the end of a period was missing in both reports, and a running transaction was counted with 0 kWh and never again); "Previous week" is Monday–Sunday; the export file names contain the period (e.g. `ChargeReport_2026-11-01_2026-11-30.xlsx`); the report is in the top bar for every logged-in user (in the original only in the admin menu).
7. **Windows service** – the server and the management can run as Windows services (`UseWindowsService`, package `Microsoft.Extensions.Hosting.WindowsServices`): they start with the system without a login, and Windows restarts them after a failure. Started as a service, the program uses its own directory as the working directory, so `appsettings.json` and relative paths work as with a manual start. Without effect when started manually (console) or on Linux. Example (PowerShell as administrator, adjust the path; the same for `OCPP.Core.Management`):
   ```
   New-Service -Name "OCPP.Core.Server" -BinaryPathName "C:\OCPP.Core\OCPP.Core.Server\OCPP.Core.Server.exe" -StartupType Automatic
   sc.exe failure "OCPP.Core.Server" reset= 86400 actions= restart/60000/restart/60000/restart/60000
   sc.exe failureflag "OCPP.Core.Server" 1
   Start-Service "OCPP.Core.Server"
   ```
   A service has no console window: for a log file add a `File` sink to the `Serilog` section of `appsettings.json`.

Apart from the Windows service support and the startup messages, the OCPP server (OCPP.Core.Server) is unchanged.

**Download:** ready-to-run Windows packages (self-contained, no .NET installation needed) are on the [Releases](https://github.com/BARTO777/OCPP.Core-offline-pl/releases) page, tagged `V<original version>-PL.<n>`, e.g. `V1.9.0-PL.1`. They are built by the GitHub Actions workflow `.github/workflows/release-offline-pl.yml` (Actions → "Wydanie offline-pl" → Run workflow); the same package can be built locally with `.\wydanie\build-release.ps1 -Version V1.9.0-PL.1`.

**Base version:** tag `V1.9.0`. **Build:** .NET 10 SDK,
```
dotnet publish OCPP.Core.Server/OCPP.Core.Server.csproj -c Release -o <dir>/OCPP.Core.Server
dotnet publish OCPP.Core.Management/OCPP.Core.Management.csproj -c Release -o <dir>/OCPP.Core.Management
```
Configuration and operation as described in [Installation.md](Installation.md).

License: GPL-3.0, like the original project. The bundled libraries keep their own licenses (MIT, Apache 2.0, Font Awesome Free – see `wwwroot/lib/fontawesome/LICENSE.txt`).

---

## Po polsku

Gałąź `offline-pl` to OCPP.Core ze zmianami:

1. **Praca bez internetu** – biblioteki panelu (Bootstrap, Font Awesome, kalendarz, walidacja formularzy) są w `wwwroot/lib` zamiast w CDN, a symulatory korzystają z lokalnej kopii jQuery.
2. **Polski interfejs** – pliki `Resources/*.pl.resx`; język panelu wynika z ustawień przeglądarki. Przy polskim interfejsie eksport CSV jest zapisywany w UTF-8, więc polskie litery zostają zachowane.
3. **Odświeżanie przeglądu** – kafelki odświeżają się co sekundę bez przeładowania strony (`wwwroot/js/autorefresh.js`, interwał w `Views/Home/Index.cshtml`). Rutynowe wpisy przeglądu trafiają do logu na poziomie Debug (ostrzeżenie o braku klucza API tylko raz), przy starcie serwer i panel pokazują swoje adresy („Now listening on …”), a `ServerApiUrl` używa `127.0.0.1` zamiast `localhost` (na Windows `localhost` jest najpierw próbowany jako IPv6, co opóźniało każde zapytanie do serwera o ok. 2 s).
   Stacja bez połączenia z serwerem (przekreślony łańcuch) ma szary kafelek **Offline** zamiast ostatniego znanego stanu; przy niezakończonej transakcji kafelek pokazuje „Ładowanie w toku?” i czas od startu. Czerwony komunikat o braku połączenia z serwerem OCPP odświeża się razem z kafelkami (wcześniej pokazywał się dopiero po przeładowaniu strony), a niedostępny serwer jest zapisywany w logu raz zamiast przy każdym odświeżeniu (oraz jeden wpis po odzyskaniu połączenia).
   Tak samo odświeżają się lista złączy i diagnostyka złączy (wstrzymane przy otwartym oknie dialogowym); skrypt `wwwroot/js/autorefresh.js`. Stany złączy (Available, Occupied, Unavailable, Faulted, Undefined) są w tych widokach przetłumaczone; baza zachowuje oryginalne wartości.
   Układ: zawsze 4 kafelki w rzędzie na szerokim ekranie i 2 na średnim (`wwwroot/css/site.css`), więc oba złącza jednej stacji są w jednym rzędzie; stopka kafelka zawsze leży przy jego dolnej krawędzi; górny pasek wyróżnia bieżącą stronę.
4. **Poprawki symulatora** OCPP 1.6 z dwoma złączami.
5. **Gotowa paczka dla Windows** – wydania zawierają wbudowane środowisko .NET 10 (self-contained, na komputerze docelowym nie trzeba instalować .NET) i mają już włączone połączenie z SQLite w `appsettings.json` obu programów (skrypt `wydanie/build-release.ps1`, kod źródłowy bez zmian).
6. **Raport ładowania do rozliczeń** – transakcja jest liczona w okresie, w którym się zakończyła (w oryginale ładowanie przez północ na przełomie okresu nie trafiało do żadnego raportu, a trwające było liczone z 0 kWh i już nigdy więcej); „Poprzedni tydzień” to poniedziałek–niedziela; nazwy plików eksportu zawierają okres (np. `ChargeReport_2026-11-01_2026-11-30.xlsx`); raport jest w górnym pasku dla każdego zalogowanego użytkownika (w oryginale tylko w menu administratora).
7. **Usługa Windows** – serwer i panel mogą działać jako usługi Windows: startują razem z systemem bez logowania, a Windows uruchamia je ponownie po awarii. Jako usługa program używa własnego katalogu jako katalogu roboczego, więc `appsettings.json` i ścieżki względne działają jak przy ręcznym uruchomieniu. Przy uruchomieniu ręcznym (okno konsoli) nic się nie zmienia. Polecenia rejestracji – jak w części angielskiej.

**Pobieranie:** gotowe paczki dla Windows (z wbudowanym .NET, bez instalacji) są na stronie [Releases](https://github.com/BARTO777/OCPP.Core-offline-pl/releases), z tagami `V<wersja oryginału>-PL.<n>`, np. `V1.9.0-PL.1`. Buduje je workflow GitHub Actions (Actions → „Wydanie offline-pl” → Run workflow); tę samą paczkę można zbudować lokalnie: `.\wydanie\build-release.ps1 -Version V1.9.0-PL.1`.

Wersja bazowa: tag `V1.9.0`. Budowanie: .NET 10 SDK i dwa polecenia `dotnet publish` jak wyżej.
