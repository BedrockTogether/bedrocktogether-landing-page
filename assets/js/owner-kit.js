/* Owner kit (/for-server-owners/): search, live button preview, reset.
 * The owner's label is the only free text. It is escaped before it goes into the HTML
 * snippet, and the preview uses textContent, so no input becomes markup on this page or
 * on the owner's. The link itself always comes from the reviewed record (data-url). */
(function () {
    "use strict";

    var DEFAULT_LABEL = "Join on PlayStation, Xbox & Switch";

    function escapeHtml(s) {
        return String(s).replace(/[&<>"']/g, function (c) {
            return { "&": "&amp;", "<": "&lt;", ">": "&gt;", "\"": "&quot;", "'": "&#39;" }[c];
        });
    }

    function cleanLabel(s) {
        // One line, no control characters, at most 60 characters, never empty.
        var t = String(s).replace(/[\u0000-\u001f\u007f]/g, " ").replace(/\s+/g, " ").trim().slice(0, 60);
        return t || DEFAULT_LABEL;
    }

    var kits = document.querySelectorAll("[data-kit]");
    for (var i = 0; i < kits.length; i++) {
        (function (kit) {
            var url = kit.getAttribute("data-url");
            var input = kit.querySelector("[data-label-input]");
            var preview = kit.querySelector("[data-preview]");
            var html = kit.querySelector("[data-snippet=html]");
            var controls = kit.querySelector("[data-controls]");
            var reset = kit.querySelector("[data-reset]");
            controls.hidden = false;

            function render() {
                var label = cleanLabel(input.value);
                preview.textContent = label;
                html.value = "<a href=\"" + escapeHtml(url) + "\">" + escapeHtml(label) + "</a>";
            }
            input.addEventListener("input", render);
            reset.addEventListener("click", function () {
                input.value = DEFAULT_LABEL;
                render();
                input.focus();
            });
            render();
        })(kits[i]);
    }

    var search = document.getElementById("owner-search");
    if (!search) return;
    search.parentNode.hidden = false;
    var status = document.getElementById("owner-search-status");
    var none = document.getElementById("owner-no-match");
    search.addEventListener("input", function () {
        var q = search.value.toLowerCase().trim();
        var shown = 0;
        for (var j = 0; j < kits.length; j++) {
            var hit = !q || kits[j].getAttribute("data-search").indexOf(q) !== -1;
            kits[j].hidden = !hit;
            if (hit) shown++;
        }
        none.hidden = shown !== 0;
        status.textContent = q ? shown + (shown === 1 ? " server matches" : " servers match") : "";
    });
})();
