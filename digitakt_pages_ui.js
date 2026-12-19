// ============================================================================
// DigiM4L — Parameter Page Selector Bar (jsui)
// Size: ~172 x 34 px (2 rows x 4 crisp hardware page buttons)
// ============================================================================
autowatch = 1;
inlets = 1;
outlets = 1;

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var LABELS = ["TRIG", "SRC", "FLTR", "AMP", "LFO", "DEL", "REV", "COMP"];
var activePage = 1;

function msg_int(v) {
    activePage = v < 0 ? 0 : (v > 7 ? 7 : v);
    mgraphics.redraw();
}

function pages(v) { msg_int(v); }

function paint() {
    var w = box.rect[2] - box.rect[0];
    var h = box.rect[3] - box.rect[1];

    mgraphics.set_source_rgba(0.095, 0.10, 0.115, 1.0);
    mgraphics.rectangle_rounded(0, 0, w, h, 4, 4);
    mgraphics.fill();

    var gap = 2.5;
    var cw = (w - 4 - gap * 3) / 4;
    var ch = (h - 4 - gap) / 2;

    for (var i = 0; i < 8; i++) {
        var col = i % 4;
        var row = Math.floor(i / 4);
        var x = 2 + col * (cw + gap);
        var y = 2 + row * (ch + gap);
        var isAct = (i === activePage);
        var isFx = (i >= 5);

        if (isAct) {
            mgraphics.set_source_rgba(isFx ? 0.10 : 0.34, isFx ? 0.28 : 0.21, isFx ? 0.32 : 0.05, 1.0);
        } else {
            mgraphics.set_source_rgba(0.145, 0.152, 0.172, 1.0);
        }
        mgraphics.rectangle_rounded(x, y, cw, ch, 2.5, 2.5);
        mgraphics.fill();

        if (isAct) {
            mgraphics.set_source_rgba(isFx ? 0.28 : 1.0, isFx ? 0.86 : 0.62, isFx ? 0.96 : 0.16, 1.0);
        } else {
            mgraphics.set_source_rgba(0.24, 0.25, 0.29, 1.0);
        }
        mgraphics.set_line_width(isAct ? 1.1 : 0.7);
        mgraphics.rectangle_rounded(x + 0.5, y + 0.5, cw - 1, ch - 1, 2.5, 2.5);
        mgraphics.stroke();

        mgraphics.select_font_face("Arial", "normal", "bold");
        mgraphics.set_font_size(7.2);
        var lbl = LABELS[i];
        var tm = mgraphics.text_measure(lbl);
        if (isAct) {
            mgraphics.set_source_rgba(isFx ? 0.55 : 1.0, isFx ? 0.95 : 0.78, isFx ? 1.0 : 0.40, 1.0);
        } else {
            mgraphics.set_source_rgba(0.60, 0.63, 0.70, 1.0);
        }
        mgraphics.move_to(x + (cw - tm[0]) * 0.5, y + ch * 0.5 + 2.6);
        mgraphics.show_text(lbl);
    }
}

function onclick(mx, my) {
    var w = box.rect[2] - box.rect[0];
    var h = box.rect[3] - box.rect[1];
    var col = Math.floor((mx / w) * 4);
    var row = Math.floor((my / h) * 2);
    col = col < 0 ? 0 : (col > 3 ? 3 : col);
    row = row < 0 ? 0 : (row > 1 ? 1 : row);
    var idx = row * 4 + col;
    activePage = idx;
    mgraphics.redraw();
    outlet(0, "select_page", idx);
}
