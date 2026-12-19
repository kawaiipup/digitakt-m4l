// ============================================================================
// DigiM4L — Elektron Digitakt-Style OLED Display (jsui mgraphics)
// Size: ~310 x 154 px
// ============================================================================
autowatch = 1;
inlets = 1;
outlets = 1; // Sends: param_delta idx delta | clear_step_lock idx | toggle_sync | step_pattern d

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var data = null;
var dragIdx = -1;
var lastY = 0;

// Colors (Elektron Digitakt OLED Palette)
var COL_BG       = [0.055, 0.058, 0.068, 1.0];
var COL_FRAME    = [0.16,  0.17,  0.20,  1.0];
var COL_HDR      = [0.095, 0.10,  0.118, 1.0];
var COL_WHITE    = [0.95,  0.96,  0.98,  1.0];
var COL_DIM      = [0.46,  0.49,  0.55,  1.0];
var COL_DARK     = [0.14,  0.15,  0.18,  1.0];
var COL_AMBER    = [1.0,   0.62,  0.16,  1.0];
var COL_AMBER_BG = [0.28,  0.16,  0.04,  1.0];
var COL_RED      = [1.0,   0.26,  0.22,  1.0];
var COL_CYAN     = [0.28,  0.86,  0.96,  1.0];
var COL_GREEN    = [0.28,  0.90,  0.48,  1.0];

function setColor(c) {
    mgraphics.set_source_rgba(c[0], c[1], c[2], c[3]);
}

function roundRect(x, y, w, h, r) {
    mgraphics.rectangle_rounded(x, y, w, h, r, r);
}

function set_state(jsonStr) {
    try {
        data = JSON.parse(String(jsonStr));
        mgraphics.redraw();
    } catch (e) {}
}

function anything() {
    var a = arrayfromargs(arguments);
    if (messagename === "ui" && a.length > 0) {
        set_state(a.join(" "));
    } else if (a.length > 0) {
        set_state(messagename + " " + a.join(" "));
    } else if (messagename && messagename.charAt(0) === "{") {
        set_state(messagename);
    }
}

function paint() {
    var w = box.rect[2] - box.rect[0];
    var h = box.rect[3] - box.rect[1];

    // Recessed OLED background
    setColor(COL_BG);
    roundRect(0, 0, w, h, 5);
    mgraphics.fill();

    // Subtle bevel border
    setColor(COL_FRAME);
    mgraphics.set_line_width(1.2);
    roundRect(0.6, 0.6, w - 1.2, h - 1.2, 5);
    mgraphics.stroke();

    if (!data) {
        mgraphics.select_font_face("Arial", "normal", "bold");
        mgraphics.set_font_size(12);
        setColor(COL_AMBER);
        mgraphics.move_to(w * 0.5 - 32, h * 0.5 + 4);
        mgraphics.show_text("DIGIM4L");
        return;
    }

    // 1. Header Bar (0..22)
    setColor(COL_HDR);
    roundRect(2, 2, w - 4, 20, 3);
    mgraphics.fill();

    mgraphics.select_font_face("Arial", "normal", "bold");
    mgraphics.set_font_size(9.5);

    // Pattern badge (amber active; cyan dot + text tint when another pattern is queued)
    var pQueued = (data.pendingPatName && data.pendingPatName.length > 0);
    setColor(pQueued ? COL_CYAN : COL_AMBER);
    mgraphics.move_to(8, 15.5);
    mgraphics.show_text(pQueued ? data.pendingPatName : data.patName);
    if (pQueued) {
        mgraphics.rectangle(8, 17.5, 21, 1.5);
        mgraphics.fill();
    }

    // Track + Slot
    setColor(COL_WHITE);
    mgraphics.move_to(36, 15.5);
    mgraphics.show_text("T" + (data.trkIdx + 1) + " " + data.trkName);

    // Page name pill
    setColor(data.pageIdx >= 5 ? COL_CYAN : COL_AMBER_BG);
    roundRect(82, 4.5, 34, 15, 2.5);
    mgraphics.fill();
    setColor(data.pageIdx >= 5 ? [0.05, 0.08, 0.1, 1] : COL_AMBER);
    mgraphics.set_font_size(8.5);
    mgraphics.move_to(86, 15);
    mgraphics.show_text(data.pageName);

    // Step counter
    setColor(COL_DIM);
    var sStr = (data.stepNow < 10 ? "0" : "") + data.stepNow + "/" + data.tLen;
    mgraphics.move_to(122, 15);
    mgraphics.show_text(sStr);

    // BPM + clickable INT/SYNC pill button
    setColor(COL_WHITE);
    mgraphics.move_to(w - 102, 15);
    mgraphics.show_text(data.bpm + " BPM");

    var sx = w - 54, sy = 4.5, sw = 35, sh = 15;
    setColor(data.sync ? [0.08, 0.28, 0.34, 1.0] : [0.145, 0.152, 0.175, 1.0]);
    roundRect(sx, sy, sw, sh, 2.5);
    mgraphics.fill();
    setColor(data.sync ? COL_CYAN : [0.38, 0.41, 0.48, 1.0]);
    mgraphics.set_line_width(data.sync ? 1.1 : 0.8);
    roundRect(sx + 0.5, sy + 0.5, sw - 1, sh - 1, 2.5);
    mgraphics.stroke();
    setColor(data.sync ? COL_CYAN : COL_WHITE);
    mgraphics.set_font_size(7.8);
    var syncLbl = data.sync ? "SYNC" : "INT";
    var syncTm = mgraphics.text_measure(syncLbl);
    mgraphics.move_to(sx + (sw - syncTm[0]) * 0.5, 14.8);
    mgraphics.show_text(syncLbl);

    // Run dot
    setColor(data.run ? COL_GREEN : [0.28, 0.30, 0.34, 1]);
    mgraphics.arc(w - 11, 12, 3.2, 0, 6.2832);
    mgraphics.fill();

    // 2. Center Visualizer Area (y=24..82, height=58)
    var vx = 6, vy = 25, vw = w - 12, vh = 56;
    setColor([0.032, 0.035, 0.042, 1]);
    roundRect(vx, vy, vw, vh, 3);
    mgraphics.fill();

    // Lock / Rec status chip inside visualizer top-right
    if (data.lock) {
        setColor(COL_AMBER);
        roundRect(vx + vw - 76, vy + 3, 72, 12, 2);
        mgraphics.fill();
        setColor([0.05, 0.05, 0.05, 1]);
        mgraphics.set_font_size(7.5);
        mgraphics.move_to(vx + vw - 72, vy + 12);
        mgraphics.show_text("LOCK STP " + (data.selStep < 10 ? "0" : "") + data.selStep);
    } else if (data.rec) {
        setColor(COL_RED);
        roundRect(vx + vw - 34, vy + 3, 30, 12, 2);
        mgraphics.fill();
        setColor(COL_WHITE);
        mgraphics.set_font_size(7.5);
        mgraphics.move_to(vx + vw - 28, vy + 12);
        mgraphics.show_text("REC");
    }

    drawVisualizer(vx, vy, vw, vh);

    // 3. Bottom 2x4 Parameter Cells (y=85..h-4)
    var gx = 6, gy = 85, gw = w - 12, gh = h - gy - 5;
    var cw = (gw - 9) / 4;
    var ch = (gh - 3) / 2;

    for (var i = 0; i < 8; i++) {
        var col = i % 4;
        var row = Math.floor(i / 4);
        var cx = gx + col * (cw + 3);
        var cy = gy + row * (ch + 3);
        var p = data.params[i];

        // Cell background (amber tint if P-Locked!)
        setColor(p.locked ? COL_AMBER_BG : [0.088, 0.092, 0.108, 1]);
        roundRect(cx, cy, cw, ch, 2.5);
        mgraphics.fill();

        if (p.locked) {
            setColor(COL_AMBER);
            mgraphics.set_line_width(1.0);
            roundRect(cx + 0.5, cy + 0.5, cw - 1, ch - 1, 2.5);
            mgraphics.stroke();
        }

        // Label
        mgraphics.select_font_face("Arial", "normal", "bold");
        mgraphics.set_font_size(7.2);
        setColor(p.locked ? COL_AMBER : COL_DIM);
        mgraphics.move_to(cx + 4, cy + 9.5);
        mgraphics.show_text(p.label);

        // Value
        mgraphics.set_font_size(9.5);
        setColor(p.locked ? COL_WHITE : [0.92, 0.94, 0.97, 1]);
        mgraphics.move_to(cx + 4, cy + 20.5);
        mgraphics.show_text(p.text);

        // Mini bar meter along bottom edge of cell
        setColor([0.16, 0.17, 0.21, 1]);
        mgraphics.rectangle(cx + 4, cy + ch - 5, cw - 8, 2.5);
        mgraphics.fill();

        setColor(p.locked ? COL_AMBER : (data.pageIdx >= 5 ? COL_CYAN : COL_WHITE));
        mgraphics.rectangle(cx + 4, cy + ch - 5, (cw - 8) * p.norm, 2.5);
        mgraphics.fill();
    }
}

function drawVisualizer(x, y, w, h) {
    var pn = data.pageName;
    var tp = data.tp || {};
    var fx = data.fx || {};
    var midY = y + h * 0.54;

    if (pn === "SRC") {
        // Sample waveform + start/end/loop markers
        var wave = data.wave || [];
        var bins = wave.length;
        // Sample name badge
        mgraphics.select_font_face("Arial", "normal", "bold");
        mgraphics.set_font_size(7.5);
        setColor(COL_DIM);
        mgraphics.move_to(x + 5, y + 10.5);
        mgraphics.show_text("S" + (data.slotIdx + 1) + ": " + data.slotName);

        if (bins > 0) {
            var sx = x + 6;
            var sw = w - 12;
            var bw = sw / bins;
            var stNorm = (tp.start || 0) / 120.0;
            var enNorm = (tp.end || 120) / 120.0;
            for (var i = 0; i < bins; i++) {
                var u = i / bins;
                var active = (u >= stNorm && u <= enNorm);
                var amp = wave[i] * (h * 0.34);
                setColor(active ? COL_WHITE : [0.22, 0.24, 0.28, 1]);
                mgraphics.rectangle(sx + i * bw, midY - amp, Math.max(1.2, bw - 0.8), Math.max(1.5, amp * 2));
                mgraphics.fill();
            }
            // Start / End lines
            setColor(COL_AMBER);
            mgraphics.set_line_width(1.2);
            var xSt = sx + stNorm * sw;
            var xEn = sx + enNorm * sw;
            mgraphics.move_to(xSt, y + 14); mgraphics.line_to(xSt, y + h - 4); mgraphics.stroke();
            mgraphics.move_to(xEn, y + 14); mgraphics.line_to(xEn, y + h - 4); mgraphics.stroke();
        }
    } else if (pn === "FLTR") {
        // Multimode SVF Filter Curve
        var fNorm = (tp.f_frq !== undefined ? tp.f_frq : 120) / 127.0;
        var res = (tp.f_res !== undefined ? tp.f_res : 16) / 127.0;
        var ftype = Math.round(tp.f_type || 0);
        setColor(COL_DIM);
        mgraphics.set_font_size(7.5);
        mgraphics.move_to(x + 5, y + 10.5);
        mgraphics.show_text(["LOWPASS SVF", "BANDPASS SVF", "HIGHPASS SVF"][ftype] || "FILTER");

        // Grid line
        setColor(COL_DARK);
        mgraphics.move_to(x + 6, y + h - 10); mgraphics.line_to(x + w - 6, y + h - 10); mgraphics.stroke();

        // Curve
        setColor(COL_AMBER);
        mgraphics.set_line_width(1.8);
        var pts = 60;
        var cx = x + 6 + fNorm * (w - 12);
        for (var j = 0; j <= pts; j++) {
            var u2 = j / pts;
            var px = x + 6 + u2 * (w - 12);
            var d = u2 - fNorm;
            var mag = 0.0;
            if (ftype === 0) { // LP
                mag = 1.0 / (1.0 + Math.exp(d * 18.0));
                mag += Math.exp(-(d * d) / 0.0022) * res * 0.72;
            } else if (ftype === 1) { // BP
                mag = Math.exp(-(d * d) / (0.008 - res * 0.0055)) * (0.65 + res * 0.55);
            } else { // HP
                mag = 1.0 / (1.0 + Math.exp(-d * 18.0));
                mag += Math.exp(-(d * d) / 0.0022) * res * 0.72;
            }
            var py = (y + h - 10) - Math.min(1.25, mag) * 28;
            if (j === 0) mgraphics.move_to(px, py); else mgraphics.line_to(px, py);
        }
        mgraphics.stroke();

        // Cutoff marker dot
        setColor(COL_WHITE);
        mgraphics.arc(cx, y + 26, 2.5, 0, 6.2832);
        mgraphics.fill();
    } else if (pn === "AMP") {
        // A-H-D Envelope Curve
        setColor(COL_DIM);
        mgraphics.set_font_size(7.5);
        mgraphics.move_to(x + 5, y + 10.5);
        mgraphics.show_text("AMP A-H-D + OVERDRIVE");

        var aN = (tp.a_atk || 0) / 127.0;
        var hN = (tp.a_hld || 8) / 127.0;
        var dN = (tp.a_dec || 70) / 127.0;
        var x0 = x + 12, base = y + h - 8, top = y + 16;
        var tot = Math.max(0.5, aN + hN + dN);
        var xA = x0 + (aN / tot) * (w - 28) * 0.65 + 4;
        var xH = xA + (hN / tot) * (w - 28) * 0.55 + 4;
        var xD = Math.min(x + w - 12, xH + (dN / tot) * (w - 28) * 0.85 + 14);

        setColor([1, 0.62, 0.16, 0.18]);
        mgraphics.move_to(x0, base);
        mgraphics.line_to(xA, top);
        mgraphics.line_to(xH, top);
        mgraphics.line_to(xD, base);
        mgraphics.close_path();
        mgraphics.fill();

        setColor(COL_AMBER);
        mgraphics.set_line_width(1.8);
        mgraphics.move_to(x0, base);
        mgraphics.line_to(xA, top);
        mgraphics.line_to(xH, top);
        mgraphics.line_to(xD, base);
        mgraphics.stroke();
    } else if (pn === "LFO") {
        // LFO Waveform + animated phase dot
        var wv = Math.round(tp.l_wav || 1);
        setColor(COL_DIM);
        mgraphics.set_font_size(7.5);
        mgraphics.move_to(x + 5, y + 10.5);
        mgraphics.show_text("LFO " + ["TRI","SIN","SQR","SAW","EXP","RMP","RND"][wv]);

        setColor(COL_DARK);
        mgraphics.move_to(x + 6, y + 32); mgraphics.line_to(x + w - 6, y + 32); mgraphics.stroke();

        setColor(COL_CYAN);
        mgraphics.set_line_width(1.6);
        var lpts = 64;
        for (var k = 0; k <= lpts; k++) {
            var u3 = k / lpts;
            var ph = (u3 * 2.0) % 1.0;
            var val = 0;
            if (wv === 0) val = ph < 0.25 ? ph * 4 : (ph < 0.75 ? 2 - ph * 4 : ph * 4 - 4);
            else if (wv === 1) val = Math.sin(ph * 6.28318);
            else if (wv === 2) val = ph < 0.5 ? 1 : -1;
            else if (wv === 3) val = 1 - 2 * ph;
            else if (wv === 4) val = Math.pow(1 - ph, 2.5) * 2 - 1;
            else if (wv === 5) val = 2 * ph - 1;
            else val = Math.sin(Math.floor(u3 * 8) * 12.9898) * 0.85;
            var lx = x + 6 + u3 * (w - 12);
            var ly = (y + 32) - val * 16;
            if (k === 0) mgraphics.move_to(lx, ly); else mgraphics.line_to(lx, ly);
        }
        mgraphics.stroke();

        var curPh = (data.lfoPh || 0) % 1;
        setColor(COL_AMBER);
        mgraphics.arc(x + 6 + (curPh * 0.5) * (w - 12), y + 32, 3, 0, 6.2832);
        mgraphics.fill();
    } else if (pn === "DEL") {
        setColor(COL_DIM); mgraphics.set_font_size(7.5);
        mgraphics.move_to(x + 5, y + 10.5); mgraphics.show_text("SATURATOR PING-PONG DELAY");
        var fb = (fx.d_fb || 52) / 127.0;
        var taps = 8;
        for (var d2 = 0; d2 < taps; d2++) {
            var tx = x + 16 + d2 * ((w - 32) / taps);
            var th = Math.pow(Math.max(0.2, fb), d2) * 32;
            var isR = (fx.d_ping && d2 % 2 === 1);
            setColor(isR ? COL_CYAN : COL_AMBER);
            mgraphics.rectangle(tx, (y + h - 8) - th, 10, th);
            mgraphics.fill();
        }
    } else if (pn === "REV") {
        setColor(COL_DIM); mgraphics.set_font_size(7.5);
        mgraphics.move_to(x + 5, y + 10.5); mgraphics.show_text("STEREO ALGORITHMIC REVERB");
        var rdec = 0.2 + ((fx.r_dec || 76) / 127.0) * 0.78;
        setColor([0.28, 0.86, 0.96, 0.22]);
        mgraphics.move_to(x + 10, y + h - 8);
        for (var r2 = 0; r2 <= 40; r2++) {
            var ru = r2 / 40;
            var env = Math.exp(-ru * (5.2 - rdec * 4.0));
            mgraphics.line_to(x + 10 + ru * (w - 20), (y + h - 8) - env * 34);
        }
        mgraphics.line_to(x + w - 10, y + h - 8);
        mgraphics.close_path();
        mgraphics.fill();
    } else if (pn === "COMP") {
        setColor(COL_DIM); mgraphics.set_font_size(7.5);
        mgraphics.move_to(x + 5, y + 10.5); mgraphics.show_text("MASTER BUS COMPRESSOR");
        // Diagonal transfer curve
        var thrN = clamp((fx.c_thr + 48) / 48.0, 0, 1);
        var rat = Math.max(1, fx.c_rat || 4);
        var bx0 = x + 18, by0 = y + h - 6, bw0 = w - 36, bh0 = h - 18;
        setColor(COL_DARK);
        mgraphics.set_line_width(1);
        mgraphics.move_to(bx0, by0); mgraphics.line_to(bx0 + bw0, by0 - bh0); mgraphics.stroke();
        setColor(COL_CYAN);
        mgraphics.set_line_width(1.8);
        var kx = bx0 + thrN * bw0;
        var ky = by0 - thrN * bh0;
        var endY = ky - ((1 - thrN) / rat) * bh0;
        mgraphics.move_to(bx0, by0);
        mgraphics.line_to(kx, ky);
        mgraphics.line_to(bx0 + bw0, endY);
        mgraphics.stroke();
    } else { // TRIG
        setColor(COL_DIM); mgraphics.set_font_size(7.5);
        mgraphics.move_to(x + 5, y + 10.5);
        mgraphics.show_text("TRIG SEQUENCER  |  SWING " + data.swing + "%");
        // Micro-timing gauge
        var mc = (data.params[5] ? data.params[5].val : 0) / 23.0;
        var mx = x + w * 0.5;
        setColor(COL_DARK);
        mgraphics.rectangle(x + 28, y + 26, w - 56, 4);
        mgraphics.fill();
        setColor(COL_WHITE);
        mgraphics.rectangle(mx - 1, y + 21, 2, 14);
        mgraphics.fill();
        setColor(COL_AMBER);
        mgraphics.arc(mx + mc * (w * 0.5 - 32), y + 28, 4.5, 0, 6.2832);
        mgraphics.fill();

        mgraphics.set_font_size(8);
        setColor(COL_DIM);
        mgraphics.move_to(x + 28, y + 48);
        mgraphics.show_text("STEP " + (data.selStep < 10 ? "0" : "") + data.selStep + "  |  LEN " + data.tLen + "  |  " + (data.lock ? "LOCK EDIT" : "BASE TRACK"));
    }
}

function clamp(v, lo, hi) { return v < lo ? lo : (v > hi ? hi : v); }

function hitParamCell(mx, my) {
    var w = box.rect[2] - box.rect[0];
    var h = box.rect[3] - box.rect[1];
    var gx = 6, gy = 85, gw = w - 12, gh = h - gy - 5;
    if (mx < gx || mx > gx + gw || my < gy || my > gy + gh) return -1;
    var col = Math.floor(((mx - gx) / gw) * 4);
    var row = Math.floor(((my - gy) / gh) * 2);
    return clamp(row * 4 + col, 0, 7);
}

function onclick(mx, my, but, cmd, shift, caps, opt, ctrl) {
    // Header INT/SYNC button click
    var w = box.rect[2] - box.rect[0];
    if (my < 23 && mx >= w - 56 && mx <= w - 16) {
        outlet(0, "toggle_sync");
        return;
    }
    var idx = hitParamCell(mx, my);
    if (idx >= 0) {
        if (opt || cmd) {
            outlet(0, "clear_step_lock", idx);
            return;
        }
        dragIdx = idx;
        lastY = my;
    }
}

function ondrag(mx, my, but, cmd, shift, caps, opt, ctrl) {
    if (dragIdx < 0) return;
    var dy = lastY - my;
    lastY = my;
    if (Math.abs(dy) > 0) {
        var sens = shift ? 0.0018 : 0.007;
        outlet(0, "param_delta", dragIdx, dy * sens);
    }
}

function ondblclick(mx, my) {
    var idx = hitParamCell(mx, my);
    if (idx >= 0) {
        outlet(0, "clear_step_lock", idx);
    }
}
