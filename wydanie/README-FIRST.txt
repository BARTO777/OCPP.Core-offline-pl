OCPP.Core offline-pl – ready-to-run package (Windows 64-bit)
============================================================

OCPP.Core prepared for networks WITHOUT internet access (e.g. isolated OT
networks): all web libraries of the management UI are included locally
(no CDN), the overview tiles refresh automatically, and a Polish UI
translation was added. Based on the original OCPP.Core release V1.9.0.

Contents:
  OCPP.Core.Server\       OCPP server (charging stations connect here), port 8081
  OCPP.Core.Management\   web management UI (English / German / Polish), port 8082
  SQLite\                 empty SQLite database (all data is stored here)
  Simulators\             OCPP charge point simulators (HTML files for browser tests)
  README-offline-pl.md    description of the changes compared to the original OCPP.Core
  LICENSE                 GPL-3.0 license
  CZYTAJ-MNIE.txt         this guide in Polish

Both programs contain their own .NET 10 runtime ("self-contained"): you do NOT
need to install .NET or the .NET Hosting Bundle. No internet access is needed.


FIRST START
-----------
1. Before extracting: right-click the ZIP file, choose "Properties",
   tick "Unblock" at the bottom and click OK.
   (Otherwise Windows may ask for confirmation for every program.)

2. Extract the ZIP (right-click → "Extract All...") and enter a target
   folder, e.g. C:\OCPP.Core
   The folders OCPP.Core.Server, OCPP.Core.Management and SQLite must stay
   next to each other.

3. Start the server: double-click
      C:\OCPP.Core\OCPP.Core.Server\OCPP.Core.Server.exe
   A console window opens – do NOT close it, this is the running server.

4. Start the management UI: double-click
      C:\OCPP.Core\OCPP.Core.Management\OCPP.Core.Management.exe
   Keep this console window open as well.

5. Open a browser at:  http://localhost:8082
   With the empty database the UI shows a setup page for the first
   administrator (user name and password – at least 8 characters).

If Windows shows "Windows protected your PC" (SmartScreen): click
"More info" and then "Run anyway". The programs are not digitally signed.

If the Windows Firewall asks for network access: allow it (private/domain
network). Charging stations need access to port 8081 of this computer.
Port 8082 is only needed if the UI should be opened from other computers.


IMPORTANT
---------
* The database path in appsettings.json of both programs is RELATIVE:
      "SQLite": "Filename=.\\..\\SQLite\\OCPP.Core.sqlite;"
  i.e. "the SQLite folder next to the program folder". Therefore start the
  programs by double-click or from their own folder, e.g. in PowerShell:
      cd C:\OCPP.Core\OCPP.Core.Server
      .\OCPP.Core.Server.exe
  Started from another folder they will not find the database.
  You can also use an absolute path, e.g.:
      "SQLite": "Filename=C:\\OCPP.Core\\SQLite\\OCPP.Core.sqlite;"
  (in JSON every \ has to be written twice: \\).

* The account running the programs needs WRITE permission for the SQLite
  folder (the database creates OCPP.Core.sqlite-wal and OCPP.Core.sqlite-shm there).

* OCPP server address to configure in the charging station (OCPP 1.6J):
      ws://<IP address of the server computer>:8081/OCPP/<ChargePointId>
  where <ChargePointId> is the ID of a charge point created in the UI
  before (menu "Charge points" -> button "New").

* The UI language follows the browser settings (English, German or Polish).
  For any other browser language the UI is shown in Polish.

* Backup: stop both programs (close the console windows) and copy the
  whole SQLite folder.

* Update to a newer package: stop both programs, keep your SQLite folder
  (and your changes in the appsettings.json files), extract the new package,
  put your SQLite folder and your settings back.


Source code (GPL-3.0 license):
  https://github.com/BARTO777/OCPP.Core-offline-pl  (branch offline-pl)
Original project: https://github.com/dallmann-consulting/OCPP.Core
