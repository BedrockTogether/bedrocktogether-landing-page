/* Join card and owner kit behaviour. No dependencies, no network calls.
 *
 * - Copy buttons: [data-copy-target] copies an element's text, [data-copy-text] a fixed
 *   string. On failure the text is selected and the status says how to copy it by hand.
 * - Open in app: [data-open-platform] buttons (ios, android or mobile) stay hidden unless the
 *   visitor is on that platform. They are only rendered when _config.yml app_scheme or
 *   app_links enables them.
 * - Measurement: every [data-bt-event] click dispatches a "bt-track" CustomEvent on window
 *   with { event, server, placement, store }. Nothing listens yet: no analytics provider is
 *   loaded on the site, and adding one is a separate decision. Only public slugs travel.
 */
(function () {
    "use strict";

    function track(el) {
        var name = el.getAttribute("data-bt-event");
        if (!name) return;
        var scope = el.closest("[data-server]");
        var detail = {
            event: name,
            server: scope ? scope.getAttribute("data-server") : null,
            placement: scope ? scope.getAttribute("data-placement") : null,
            store: el.getAttribute("data-store")
        };
        try { window.dispatchEvent(new CustomEvent("bt-track", { detail: detail })); } catch (e) { /* old browser */ }
    }

    function selectNode(el) {
        if (el.select) { el.focus(); el.select(); return; }
        var range = document.createRange();
        range.selectNodeContents(el);
        var sel = window.getSelection();
        sel.removeAllRanges();
        sel.addRange(range);
    }

    function statusFor(button) {
        var scope = button.closest("[data-copy-scope]") || button.closest(".joinCard") || document;
        return scope.querySelector("[role=status]");
    }

    function say(status, text) {
        if (!status) return;
        // Clear first so the same message is announced again on a second press.
        status.textContent = "";
        window.setTimeout(function () { status.textContent = text; }, 30);
    }

    function copy(button) {
        var label = button.getAttribute("data-copy-label") || "Text";
        var targetId = button.getAttribute("data-copy-target");
        var target = targetId ? document.getElementById(targetId) : null;
        var text = button.hasAttribute("data-copy-text")
            ? button.getAttribute("data-copy-text")
            : (target ? (target.value !== undefined && target.tagName !== "CODE" ? target.value : target.textContent) : "");
        var status = statusFor(button);
        var manual = label + " not copied. " + (target ? "It is selected: " : "") +
            "press and hold it, or use Ctrl+C (Cmd+C on a Mac), to copy it.";
        function fail() {
            if (target) selectNode(target);
            say(status, manual);
        }
        if (navigator.clipboard && navigator.clipboard.writeText && window.isSecureContext) {
            navigator.clipboard.writeText(text).then(function () {
                say(status, label + " copied: " + text);
            }, fail);
        } else {
            fail();
        }
    }

    function platform() {
        var ua = navigator.userAgent || "";
        if (/android/i.test(ua)) return "android";
        // iPadOS reports a Mac user agent; touch points tell them apart.
        if (/iphone|ipad|ipod/i.test(ua) || (/macintosh/i.test(ua) && navigator.maxTouchPoints > 1)) return "ios";
        return "other";
    }

    var p = platform();
    var openButtons = document.querySelectorAll("[data-open-platform]");
    for (var i = 0; i < openButtons.length; i++) {
        var want = openButtons[i].getAttribute("data-open-platform");
        if (want === p || (want === "mobile" && p !== "other")) openButtons[i].hidden = false;
    }

    var buttons = document.querySelectorAll("button[data-copy-target], button[data-copy-text]");
    for (var j = 0; j < buttons.length; j++) {
        buttons[j].hidden = false;
        buttons[j].addEventListener("click", function (e) { copy(e.currentTarget); });
    }

    document.addEventListener("click", function (e) {
        var el = e.target.closest && e.target.closest("[data-bt-event]");
        if (el) track(el);
    });
})();
