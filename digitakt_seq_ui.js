// ============================================================================
// DigiM4L — Hardware Track Matrix, Transport & 16-Step Sequencer (jsui)
// Size: ~450 x 154 px
// ============================================================================
autowatch = 1;
inlets = 1;
outlets = 1;

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var data = null;
var dragPaintVal = -1;

var COL_BG       = [0.10,  0.105, 0.12,  1.0];
var COL_KEY      = [0.15,  0.158, 0.178, 1.0];
var COL_KEY_OFF  = [0.115, 0.12,  0.135, 1.0];
var COL_BORDER   = [0.24,  0.25,  0.29,  1.0];
var COL_WHITE    = [0.95,  0.96,  0.98,  1.0];
var COL_DIM      = [0.54,  0.57,  0.64,  1.0];
var COL_AMBER    = [1.0,   0.62,  0.16,  1.0];
var COL_RED      = [1.0,   0.24,  0.20,  1.0];
var COL_GREEN    = [0.22,  0.86,  0.44,  1.0];
var COL_CYAN     = [0.28,  0.86,  0.96,  1.0];

// Hit regions cache
var regions = [];

function setColor(c) {
    mgraphics.set_source_rgba(c[0], c[1], c[2], c[3]);
}
function roundRect(x, y, w, h, r) {
    mgraphics.rectangle_rounded(x, y, w, h, r, r);
}
function addRegion(x, y, w, h, kind, val) {
    regions.push({ x: x, y: y, w: w, h: h, kind: kind, val: val });
}

function set_state(jsonStr) {
    try {
        data = JSON.parse(String(jsonStr));
        mgraphics.redraw();
    } catch (e) {}
}

function anything() {
    var a = arrayfromargs(arguments);
    if (messagename === "seq" && a.length > 0) {
        set_state(a.join(" "));
    } else if (a.length > 0) {
        set_state(messagename + " " + a.join(" "));
    } else if (messagename && messagename.charAt(0) === "{") {
        set_state(messagename);
    }
}

function drawButton(x, y, w, h, label, bg, fg, borderCol, fontSize, activeLed) {
    setColor(bg);
    roundRect(x, y, w, h, 3);
    mgraphics.fill();

    setColor(borderCol || COL_BORDER);
    mgraphics.set_line_width(0.9);
    roundRect(x + 0.5, y + 0.5, w - 1, h - 1, 3);
    mgraphics.stroke();

    if (activeLed) {
        setColor(activeLed);
        mgraphics.rectangle(x + 4, y + 2, w - 8, 2.2);
        mgraphics.fill();
    }

    mgraphics.select_font_face("Arial", "normal", "bold");
    mgraphics.set_font_size(fontSize || 8.0);
    var tm = mgraphics.text_measure(label);
    setColor(fg);
    mgraphics.move_to(x + (w - tm[0]) * 0.5, y + h * 0.5 + (fontSize || 8) * 0.36 + (activeLed ? 1.5 : 0));
    mgraphics.show_text(label);
}

function paint() {
    var w = box.rect[2] - box.rect[0];
    var h = box.rect[3] - box.rect[1];
    regions = [];

    setColor(COL_BG);
    roundRect(0, 0, w, h, 5);
    mgraphics.fill();

    if (!data) return;

    // ------------------------------------------------------------------------
    // ROW 1: Transport + Pattern + Page + Utilities (y = 5..27)
    // ------------------------------------------------------------------------
    var ry = 5, rh = 21, cx = 6;

    // Play/Stop
    drawButton(cx, ry, 40, rh, data.run ? "STOP" : "PLAY",
        data.run ? [0.16, 0.36, 0.22, 1] : COL_KEY,
        data.run ? COL_GREEN : COL_WHITE,
        data.run ? COL_GREEN : COL_BORDER, 8.2,
        data.run ? COL_GREEN : null);
    addRegion(cx, ry, 40, rh, "play", 0); cx += 43;

    // Rec
    drawButton(cx, ry, 30, rh, "REC",
        data.rec ? [0.38, 0.12, 0.12, 1] : COL_KEY,
        data.rec ? COL_RED : COL_DIM,
        data.rec ? COL_RED : COL_BORDER, 8.0,
        data.rec ? COL_RED : null);
    addRegion(cx, ry, 30, rh, "rec", 0); cx += 33;

    // Lock mode
    drawButton(cx, ry, 34, rh, "LOCK",
        data.lock ? [0.34, 0.22, 0.06, 1] : COL_KEY,
        data.lock ? COL_AMBER : COL_DIM,
        data.lock ? COL_AMBER : COL_BORDER, 7.6,
        data.lock ? COL_AMBER : null);
    addRegion(cx, ry, 34, rh, "lock", 0); cx += 38;

    // Pattern < A01 >
    drawButton(cx, ry, 16, rh, "<", COL_KEY, COL_DIM, COL_BORDER, 8.5);
    addRegion(cx, ry, 16, rh, "pat_d", -1); cx += 17;

    var hasQueue = (data.pendingPatName && data.pendingPatName.length > 0);
    drawButton(cx, ry, 30, rh, hasQueue ? data.pendingPatName : data.patName,
        hasQueue ? [0.06, 0.16, 0.20, 1] : [0.06, 0.065, 0.08, 1],
        hasQueue ? COL_CYAN : COL_AMBER,
        hasQueue ? COL_CYAN : COL_BORDER, 8.5,
        hasQueue ? COL_CYAN : null);
    cx += 31;

    drawButton(cx, ry, 16, rh, ">", COL_KEY, COL_DIM, COL_BORDER, 8.5);
    addRegion(cx, ry, 16, rh, "pat_d", 1); cx += 21;

    // Sequencer Page 1..4
    for (var sp = 0; sp < 4; sp++) {
        var spAct = (data.seqPage === sp);
        drawButton(cx, ry, 19, rh, String(sp + 1),
            spAct ? [0.24, 0.26, 0.30, 1] : COL_KEY_OFF,
            spAct ? COL_WHITE : COL_DIM,
            spAct ? COL_WHITE : COL_BORDER, 8.0,
            spAct ? COL_AMBER : null);
        addRegion(cx, ry, 19, rh, "seq_page", sp);
        cx += 21;
    }
    cx += 4;

    // Utility Buttons: CLR, RND, EUC, CPY, PST
    var utils = [
        { lbl: "CLR", cmd: "clr", w: 28 },
        { lbl: "RND", cmd: "rnd", w: 28 },
        { lbl: "EUC", cmd: "euc", w: 28 },
        { lbl: "CPY", cmd: "cpy", w: 28 },
        { lbl: "PST", cmd: "pst", w: 28 }
    ];
    for (var u = 0; u < utils.length; u++) {
        if (cx + utils[u].w > w - 6) break;
        drawButton(cx, ry, utils[u].w, rh, utils[u].lbl, COL_KEY, COL_DIM, COL_BORDER, 7.2);
        addRegion(cx, ry, utils[u].w, rh, utils[u].cmd, 0);
        cx += utils[u].w + 2.5;
    }

    // ------------------------------------------------------------------------
    // ROW 2: Track Select + Mute Matrix (T1..T8, y = 32..68)
    // ------------------------------------------------------------------------
    var ty = 32, th = 36;
    var gap = 4;
    var tw = (w - 12 - gap * 7) / 8;
    for (var t = 0; t < 8; t++) {
        var tx = 6 + t * (tw + gap);
        var isSel = (data.trkIdx === t);
        var isMuted = data.mutes[t];
        var fl = data.flash[t] || 0;

        // Main Track Select cap
        var tBg = isSel ? [0.22, 0.23, 0.27, 1] : COL_KEY;
        if (fl > 0.1) {
            tBg = [tBg[0] + fl * 0.25, tBg[1] + fl * 0.16, tBg[2] + fl * 0.05, 1];
        }
        setColor(tBg);
        roundRect(tx, ty, tw, 24, 3);
        mgraphics.fill();

        setColor(isSel ? COL_AMBER : COL_BORDER);
        mgraphics.set_line_width(isSel ? 1.4 : 0.8);
        roundRect(tx + 0.5, ty + 0.5, tw - 1, 23, 3);
        mgraphics.stroke();

        // Trigger flash dot
        if (fl > 0.12) {
            setColor([1, 0.72, 0.24, Math.min(1, fl)]);
            mgraphics.arc(tx + tw - 6, ty + 6, 2.2, 0, 6.2832);
            mgraphics.fill();
        }

        mgraphics.select_font_face("Arial", "normal", "bold");
        mgraphics.set_font_size(7.2);
        setColor(isSel ? COL_AMBER : COL_DIM);
        mgraphics.move_to(tx + 4, ty + 9.5);
        mgraphics.show_text("T" + (t + 1));

        mgraphics.set_font_size(8.8);
        setColor(isMuted ? COL_DIM : COL_WHITE);
        mgraphics.move_to(tx + 4, ty + 20);
        mgraphics.show_text(data.trkNames[t]);

        addRegion(tx, ty, tw, 24, "sel_trk", t);

        // Mute strip directly beneath
        var my = ty + 25.5;
        setColor(isMuted ? [0.11, 0.115, 0.13, 1] : [0.11, 0.28, 0.16, 1]);
        roundRect(tx, my, tw, 10, 2);
        mgraphics.fill();
        setColor(isMuted ? COL_BORDER : COL_GREEN);
        mgraphics.set_line_width(0.8);
        roundRect(tx + 0.5, my + 0.5, tw - 1, 9, 2);
        mgraphics.stroke();

        mgraphics.set_font_size(6.2);
        setColor(isMuted ? COL_DIM : COL_GREEN);
        var ml = isMuted ? "MUTE" : "ON";
        var mtm = mgraphics.text_measure(ml);
        mgraphics.move_to(tx + (tw - mtm[0]) * 0.5, my + 7.5);
        mgraphics.show_text(ml);

        addRegion(tx, my, tw, 11, "mute_trk", t);
    }

    // ------------------------------------------------------------------------
    // ROW 3 & 4: Iconic 16 Backlit Digitakt Trig Keys (2 x 8, y = 74..148)
    // ------------------------------------------------------------------------
    var sy = 75;
    var kgap = 4;
    var kw = (w - 12 - kgap * 7) / 8;
    var kh = (h - sy - 8 - kgap) / 2;
    var pageOffset = data.seqPage * 16;

    for (var i = 0; i < 16; i++) {
        var col = i % 8;
        var row = Math.floor(i / 8);
        var kx = 6 + col * (kw + kgap);
        var ky = sy + row * (kh + kgap);
        var sIdx = pageOffset + i;
        var st = data.steps[i];
        var isPlay = (data.run && data.playStep === sIdx);
        var isSelStep = (data.lock && data.selStep === sIdx);
        var isBeat = (i % 4 === 0);

        // Key body
        var kBg = st.active ? (isBeat ? [0.175, 0.185, 0.21, 1] : COL_KEY) : COL_KEY_OFF;
        if (st.on && st.locked) kBg = [0.24, 0.175, 0.08, 1];
        else if (st.on) kBg = [0.24, 0.115, 0.115, 1];
        if (isPlay) kBg = [kBg[0] + 0.16, kBg[1] + 0.16, kBg[2] + 0.16, 1];

        setColor(kBg);
        roundRect(kx, ky, kw, kh, 3.5);
        mgraphics.fill();

        // Key border
        var bCol = COL_BORDER;
        var bWid = 0.9;
        if (isPlay) { bCol = COL_WHITE; bWid = 1.6; }
        else if (isSelStep) { bCol = COL_AMBER; bWid = 1.6; }
        else if (st.on && st.locked) { bCol = COL_AMBER; bWid = 1.0; }
        else if (st.on) { bCol = [0.75, 0.22, 0.20, 1]; bWid = 1.0; }

        setColor(bCol);
        mgraphics.set_line_width(bWid);
        roundRect(kx + 0.5, ky + 0.5, kw - 1, kh - 1, 3.5);
        mgraphics.stroke();

        // Top LED Bar (iconic Digitakt backlit slit)
        var ledCol = [0.21, 0.22, 0.25, 1];
        if (st.on && st.locked) ledCol = COL_AMBER;
        else if (st.on) ledCol = COL_RED;
        if (isPlay) ledCol = COL_WHITE;

        setColor(ledCol);
        roundRect(kx + 6, ky + 4.5, kw - 12, 4.2, 1.5);
        mgraphics.fill();

        // Conditional / Prob / Retrig cyan micro-dot
        if (st.cond) {
            setColor(COL_CYAN);
            mgraphics.arc(kx + kw - 7, ky + kh - 7, 2.3, 0, 6.2832);
            mgraphics.fill();
        }

        // Step Number
        mgraphics.select_font_face("Arial", "normal", "bold");
        mgraphics.set_font_size(9.0);
        setColor(st.active ? (st.on ? COL_WHITE : (isBeat ? COL_AMBER : COL_DIM)) : [0.30, 0.32, 0.36, 1]);
        mgraphics.move_to(kx + 6, ky + kh - 6);
        mgraphics.show_text(String(sIdx + 1));

        addRegion(kx, ky, kw, kh, "step", sIdx);
    }
}

function hitRegion(mx, my) {
    for (var i = regions.length - 1; i >= 0; i--) {
        var r = regions[i];
        if (mx >= r.x && mx <= r.x + r.w && my >= r.y && my <= r.y + r.h) return r;
    }
    return null;
}

function onclick(mx, my, but, cmd, shift, caps, opt, ctrl) {
    dragPaintVal = -1;
    var r = hitRegion(mx, my);
    if (!r) return;

    switch (r.kind) {
        case "play":     outlet(0, "toggle_play"); break;
        case "rec":      outlet(0, "toggle_rec"); break;
        case "lock":     outlet(0, "toggle_lock"); break;
        case "pat_d":    outlet(0, "step_pattern", r.val); break;
        case "seq_page": outlet(0, "set_seq_page", r.val); break;
        case "clr":      outlet(0, shift ? "clear_pattern" : "clear_track"); break;
        case "rnd":      outlet(0, "random_track"); break;
        case "euc":      outlet(0, "euclidean_track"); break;
        case "cpy":      outlet(0, "copy_pattern"); break;
        case "pst":      outlet(0, "paste_pattern"); break;
        case "sel_trk":
            outlet(0, "select_track", r.val);
            outlet(0, "trig_now", r.val);
            break;
        case "mute_trk": outlet(0, "mute_track", r.val); break;
        case "step":
            if (shift || (data && data.lock)) {
                outlet(0, "select_step", r.val);
            } else {
                var localIdx = r.val - (data.seqPage * 16);
                var curOn = (data.steps[localIdx] && data.steps[localIdx].on) ? 1 : 0;
                dragPaintVal = curOn ? 0 : 1;
                outlet(0, "toggle_step", r.val, dragPaintVal);
            }
            break;
    }
}

function ondrag(mx, my, but, cmd, shift) {
    if (dragPaintVal < 0 || shift || (data && data.lock)) return;
    var r = hitRegion(mx, my);
    if (r && r.kind === "step") {
        var localIdx = r.val - (data.seqPage * 16);
        var curOn = (data.steps[localIdx] && data.steps[localIdx].on) ? 1 : 0;
        if (curOn !== dragPaintVal) {
            outlet(0, "toggle_step", r.val, dragPaintVal);
        }
    }
}
