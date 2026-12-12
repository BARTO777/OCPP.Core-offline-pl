// offline-pl: automatyczne odswiezanie fragmentu strony (bez przeladowania calej strony).
// Pobiera te sama strone i podmienia zawartosc elementu "selector" na nowa.
// Wstrzymane, gdy karta jest w tle, gdy poprzednie zapytanie jeszcze trwa
// albo gdy otwarte jest okno dialogowe (np. potwierdzenie akcji).
function autoRefresh(selector, intervalMs) {
    var busy = false;
    function refresh() {
        if (document.hidden || busy) return;
        if (document.querySelector('.modal.show')) return;
        busy = true;
        fetch(window.location.href, { credentials: 'same-origin', cache: 'no-store' })
            .then(function (r) {
                if (!r.ok || r.redirected) throw new Error('skip'); // np. wygasla sesja -> strona logowania
                return r.text();
            })
            .then(function (html) {
                var doc = new DOMParser().parseFromString(html, 'text/html');
                var fresh = doc.querySelector(selector);
                var current = document.querySelector(selector);
                if (fresh && current && !document.querySelector('.modal.show')) current.innerHTML = fresh.innerHTML;
            })
            .catch(function () { /* blad sieci - sprobuj przy nastepnym cyklu */ })
            .then(function () { busy = false; });
    }
    setInterval(refresh, intervalMs);
    document.addEventListener('visibilitychange', function () { if (!document.hidden) refresh(); });
}
