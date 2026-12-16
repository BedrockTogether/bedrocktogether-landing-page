/* /connect/#<host>:<port>. Runs before join.js (which wires the copy buttons).
 * The same rules as the apps' JoinLink: a bare hostname or IPv4 address, 1-253 characters of
 * [A-Za-z0-9.-], no leading dot or dash, no "..", port 1-65535 (19132 if left out). Anything
 * else is "not a valid link". Only textContent and attribute values are set from the address,
 * never markup. */
(function () {
    "use strict";
    var SITE = "https://bedrocktogether.net";

    function parse(raw) {
        var s = String(raw || "").trim();
        try { s = decodeURIComponent(s); } catch (e) { return null; }
        if (!s) return null;
        var host = s, port = "19132";
        var i = s.lastIndexOf(":");
        if (i !== -1) { host = s.slice(0, i); port = s.slice(i + 1); }
        if (!/^[A-Za-z0-9.-]{1,253}$/.test(host) || /^[.-]/.test(host) || host.indexOf("..") !== -1) return null;
        if (!/^[0-9]{1,5}$/.test(port)) return null;
        var n = parseInt(port, 10);
        if (n < 1 || n > 65535) return null;
        return { host: host.toLowerCase(), port: String(n) };
    }

    function linkFor(t) { return SITE + "/connect/#" + t.host + ":" + t.port; }

    function setAll(selector, text) {
        var els = document.querySelectorAll(selector);
        for (var i = 0; i < els.length; i++) els[i].textContent = text;
    }

    var card = document.getElementById("connect-server");
    var steps = document.getElementById("connect-steps");
    var maker = document.getElementById("connect-maker");
    var invalid = document.getElementById("connect-invalid");

    function render() {
        var hash = location.hash.replace(/^#/, "");
        if (hash === "steps") return; // the in-page "Follow the steps" anchor, not an address
        var t = parse(hash);
        card.hidden = steps.hidden = !t;
        maker.hidden = !!t;
        invalid.hidden = !hash || !!t;
        if (!t) { document.title = "Make a server link | BedrockTogether"; return; }
        document.getElementById("server-address").textContent = t.host;
        document.getElementById("server-port").textContent = t.port;
        setAll(".connectHostText", t.host);
        setAll(".connectPortText", t.port);
        var url = linkFor(t);
        var a = document.getElementById("connect-link");
        a.textContent = url.replace(/^https:\/\//, "");
        a.href = url;
        document.getElementById("connect-copy-link").setAttribute("data-copy-text", url);
        var open = document.getElementById("connect-open");
        if (open) {
            open.href = "bedrocktogether://connect/" + t.host + ":" + t.port;
            var ua = navigator.userAgent || "";
            var mobile = /android|iphone|ipad|ipod/i.test(ua) || (/macintosh/i.test(ua) && navigator.maxTouchPoints > 1);
            open.hidden = !mobile;
        }
        document.title = "Join " + t.host + " from your console | BedrockTogether";
    }

    // "Follow the steps" must not replace the address in the fragment.
    var stepsLink = document.querySelector("[data-steps-link]");
    if (stepsLink) stepsLink.addEventListener("click", function (e) {
        e.preventDefault();
        steps.scrollIntoView();
        var h = document.getElementById("steps");
        h.setAttribute("tabindex", "-1");
        h.focus({ preventScroll: true });
    });

    var form = document.getElementById("maker-form");
    form.addEventListener("submit", function (e) {
        e.preventDefault();
        var host = document.getElementById("maker-host").value.trim().replace(/^[a-z]+:\/\//i, "").replace(/\/.*$/, "");
        var port = document.getElementById("maker-port").value.trim() || "19132";
        if (host.indexOf(":") !== -1 && host.lastIndexOf(":") === host.indexOf(":")) {
            port = host.slice(host.indexOf(":") + 1); host = host.slice(0, host.indexOf(":"));
        }
        var t = parse(host + ":" + port);
        var err = document.getElementById("maker-error");
        var result = document.getElementById("maker-result");
        if (!t) {
            err.textContent = "Enter a server address like play.example.com or 203.0.113.7, and a port from 1 to 65535.";
            result.hidden = true;
            return;
        }
        err.textContent = "";
        var url = linkFor(t);
        document.getElementById("maker-url").value = url;
        document.getElementById("maker-open").href = url;
        result.hidden = false;
    });

    window.addEventListener("hashchange", render);
    render();
    window.btConnectParse = parse; // for tests
})();
