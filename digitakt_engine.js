// ============================================================================
// DigiM4L — Elektron Digitakt-Inspired Max for Live Instrument Engine
// Compatible with Max 8 & Max 9 (ES5 JavaScript for [js])
// ============================================================================
autowatch = 1;
inlets = 1;
outlets = 4;
// Outlet 0: Voice messages -> [route 1 2 3 4 5 6 7 8]
// Outlet 1: FX / Master / Clock messages -> [route dly rev comp mstr metro_ms run]
// Outlet 2: UI state messages -> [route ui seq pages dials meter]
// Outlet 3: Buffer commands -> [route 1 2 3 4 5 6 7 8]

// Max unique buffer prefix (e.g. "1234dt_b") passed via jsarguments[1]
var BUF_PREFIX = (jsarguments.length > 1 && jsarguments[1]) ? String(jsarguments[1]) : "---dt_b";
var SR = 44100;

var NUM_PATTERNS = 16;
var NUM_TRACKS = 8;
var MAX_STEPS = 64;

var TRACK_NAMES = ["BD", "SD", "CP", "CH", "OH", "RS", "CB", "BS"];
var PAGE_NAMES = ["TRIG", "SRC", "FLTR", "AMP", "LFO", "DEL", "REV", "COMP"];
var PLAY_MODES = ["FWD", "REV", "FWD.L", "REV.L"];
var FLT_TYPES = ["LP", "BP", "HP"];
var LFO_WAVES = ["TRI", "SIN", "SQR", "SAW", "EXP", "RMP", "RND"];
var LFO_MODES = ["FREE", "TRIG", "HOLD", "ONE", "HALF"];
var LFO_DESTS = ["NONE", "TUNE", "STRT", "LEN", "FLTR", "RES", "PAN", "VOL", "OD", "DLY", "REV"];
var SCALE_VALS = [0.25, 0.5, 0.75, 1.0, 1.5, 2.0];
var SCALE_LABELS = ["1/4x", "1/2x", "3/4x", "1x", "3/2x", "2x"];
var DLY_DIVS = [0.25, 0.375, 0.5, 0.6667, 0.75, 1.0, 1.5, 2.0]; // in beats (1/16 .. 1/2)
var DLY_LABELS = ["1/16", "1/16D", "1/8", "1/4T", "1/8D", "1/4", "1/4D", "1/2"];
var RETRIG_RATES = [1.0, 0.75, 0.5, 0.3333, 0.25, 0.1667, 0.125]; // fraction of beat
var RETRIG_LABELS = ["1/4", "1/8D", "1/8", "1/12", "1/16", "1/24", "1/32"];
var NOTE_NAMES = ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"];
var COND_LIST = [
    "100%", "1:2", "2:2", "1:3", "2:3", "3:3",
    "1:4", "2:4", "3:4", "4:4",
    "PRE", "!PRE", "NEI", "!NEI", "1ST", "!1ST"
];

// Parameter definitions per page (8 encoders A..H)
var PAGE_PARAMS = {
    TRIG: [
        { key: "note",  label: "NOTE",  min: 24,  max: 96,   step: 1,   def: 60,  fmt: "note",  lock: true },
        { key: "vel",   label: "VEL",   min: 1,   max: 127,  step: 1,   def: 100, fmt: "int",   lock: true },
        { key: "len",   label: "LEN",   min: 0.25,max: 16,   step: 0.25,def: 1,   fmt: "step",  lock: true },
        { key: "prob",  label: "PROB",  min: 0,   max: 100,  step: 1,   def: 100, fmt: "pct",   lock: true },
        { key: "cond",  label: "COND",  min: 0,   max: 15,   step: 1,   def: 0,   fmt: "cond",  lock: true },
        { key: "micro", label: "MCR",   min: -23, max: 23,   step: 1,   def: 0,   fmt: "sint",  lock: true },
        { key: "rtg_c", label: "RTG",   min: 1,   max: 8,    step: 1,   def: 1,   fmt: "rtg",   lock: true },
        { key: "rtg_r", label: "RATE",  min: 0,   max: 6,    step: 1,   def: 4,   fmt: "rrate", lock: true }
    ],
    SRC: [
        { key: "tune",  label: "TUNE",  min: -24, max: 24,   step: 0.5, def: 0,   fmt: "st",    lock: true },
        { key: "play",  label: "PLAY",  min: 0,   max: 3,    step: 1,   def: 0,   fmt: "pmode", lock: true },
        { key: "start", label: "STRT",  min: 0,   max: 120,  step: 1,   def: 0,   fmt: "int",   lock: true },
        { key: "end",   label: "END",   min: 1,   max: 120,  step: 1,   def: 120, fmt: "int",   lock: true },
        { key: "loop",  label: "LOOP",  min: 0,   max: 120,  step: 1,   def: 0,   fmt: "int",   lock: false },
        { key: "slot",  label: "SLOT",  min: 1,   max: 8,    step: 1,   def: 1,   fmt: "slot",  lock: false },
        { key: "tlen",  label: "TLEN",  min: 1,   max: 64,   step: 1,   def: 16,  fmt: "int",   lock: false },
        { key: "scale", label: "SCL",   min: 0,   max: 5,    step: 1,   def: 3,   fmt: "scale", lock: false }
    ],
    FLTR: [
        { key: "f_atk", label: "ATK",   min: 0,   max: 127,  step: 1,   def: 0,   fmt: "int",   lock: true },
        { key: "f_dec", label: "DEC",   min: 0,   max: 127,  step: 1,   def: 48,  fmt: "int",   lock: true },
        { key: "f_env", label: "ENV",   min: -64, max: 64,   step: 1,   def: 0,   fmt: "sint",  lock: true },
        { key: "f_type",label: "TYPE",  min: 0,   max: 2,    step: 1,   def: 0,   fmt: "ftype", lock: true },
        { key: "f_frq", label: "FREQ",  min: 0,   max: 127,  step: 1,   def: 127, fmt: "freq",  lock: true },
        { key: "f_res", label: "RESO",  min: 0,   max: 127,  step: 1,   def: 16,  fmt: "int",   lock: true },
        { key: "od",    label: "OVER",  min: 0,   max: 127,  step: 1,   def: 0,   fmt: "int",   lock: true },
        { key: "f_trig",label: "FTRG",  min: 0,   max: 1,    step: 1,   def: 1,   fmt: "bool",  lock: true }
    ],
    AMP: [
        { key: "a_atk", label: "ATK",   min: 0,   max: 127,  step: 1,   def: 0,   fmt: "int",   lock: true },
        { key: "a_hld", label: "HOLD",  min: 0,   max: 127,  step: 1,   def: 12,  fmt: "int",   lock: true },
        { key: "a_dec", label: "DEC",   min: 0,   max: 127,  step: 1,   def: 72,  fmt: "int",   lock: true },
        { key: "od",    label: "OVER",  min: 0,   max: 127,  step: 1,   def: 0,   fmt: "int",   lock: true },
        { key: "dly",   label: "DEL",   min: 0,   max: 127,  step: 1,   def: 0,   fmt: "int",   lock: true },
        { key: "rev",   label: "REV",   min: 0,   max: 127,  step: 1,   def: 0,   fmt: "int",   lock: true },
        { key: "pan",   label: "PAN",   min: -64, max: 64,   step: 1,   def: 0,   fmt: "pan",   lock: true },
        { key: "vol",   label: "VOL",   min: 0,   max: 127,  step: 1,   def: 100, fmt: "int",   lock: true }
    ],
    LFO: [
        { key: "l_spd", label: "SPD",   min: -64, max: 63,   step: 1,   def: 16,  fmt: "sint",  lock: true },
        { key: "l_mul", label: "MULT",  min: 0,   max: 6,    step: 1,   def: 2,   fmt: "lmul",  lock: false },
        { key: "l_fad", label: "FADE",  min: -64, max: 63,   step: 1,   def: 0,   fmt: "sint",  lock: false },
        { key: "l_dst", label: "DEST",  min: 0,   max: 10,   step: 1,   def: 0,   fmt: "ldst",  lock: false },
        { key: "l_wav", label: "WAVE",  min: 0,   max: 6,    step: 1,   def: 1,   fmt: "lwav",  lock: false },
        { key: "l_sph", label: "SPH",   min: 0,   max: 127,  step: 1,   def: 0,   fmt: "int",   lock: false },
        { key: "l_mod", label: "MODE",  min: 0,   max: 4,    step: 1,   def: 0,   fmt: "lmod",  lock: false },
        { key: "l_dep", label: "DEP",   min: -64, max: 63,   step: 1,   def: 0,   fmt: "sint",  lock: true }
    ],
    DEL: [
        { key: "d_time",label: "TIME",  min: 0,   max: 7,    step: 1,   def: 3,   fmt: "ddiv",  global: true },
        { key: "d_ping",label: "PING",  min: 0,   max: 1,    step: 1,   def: 1,   fmt: "bool",  global: true },
        { key: "d_wid", label: "WDTH",  min: -64, max: 64,   step: 1,   def: 18,  fmt: "sint",  global: true },
        { key: "d_fb",  label: "FDBK",  min: 0,   max: 127,  step: 1,   def: 52,  fmt: "int",   global: true },
        { key: "d_hpf", label: "HPF",   min: 0,   max: 127,  step: 1,   def: 28,  fmt: "freq",  global: true },
        { key: "d_lpf", label: "LPF",   min: 0,   max: 127,  step: 1,   def: 92,  fmt: "freq",  global: true },
        { key: "d_rev", label: "REV",   min: 0,   max: 127,  step: 1,   def: 24,  fmt: "int",   global: true },
        { key: "d_vol", label: "VOL",   min: 0,   max: 127,  step: 1,   def: 85,  fmt: "int",   global: true }
    ],
    REV: [
        { key: "r_pre", label: "PRED",  min: 0,   max: 127,  step: 1,   def: 16,  fmt: "ms100", global: true },
        { key: "r_dec", label: "DEC",   min: 0,   max: 127,  step: 1,   def: 76,  fmt: "int",   global: true },
        { key: "r_dmp", label: "DAMP",  min: 0,   max: 127,  step: 1,   def: 56,  fmt: "freq",  global: true },
        { key: "r_shf", label: "SHLF",  min: 0,   max: 127,  step: 1,   def: 88,  fmt: "freq",  global: true },
        { key: "r_hpf", label: "HPF",   min: 0,   max: 127,  step: 1,   def: 30,  fmt: "freq",  global: true },
        { key: "r_mod", label: "SIZE",  min: 20,  max: 127,  step: 1,   def: 90,  fmt: "int",   global: true },
        { key: "r_pan", label: "WDTH",  min: 0,   max: 127,  step: 1,   def: 110, fmt: "int",   global: true },
        { key: "r_vol", label: "VOL",   min: 0,   max: 127,  step: 1,   def: 82,  fmt: "int",   global: true }
    ],
    COMP: [
        { key: "c_thr", label: "THR",   min: -48, max: 0,    step: 0.5, def: -14, fmt: "db",    global: true },
        { key: "c_atk", label: "ATK",   min: 0,   max: 127,  step: 1,   def: 28,  fmt: "int",   global: true },
        { key: "c_rel", label: "REL",   min: 0,   max: 127,  step: 1,   def: 48,  fmt: "int",   global: true },
        { key: "c_rat", label: "RAT",   min: 1,   max: 20,   step: 0.5, def: 4,   fmt: "rat",   global: true },
        { key: "c_mup", label: "MUP",   min: 0,   max: 24,   step: 0.5, def: 3,   fmt: "db",    global: true },
        { key: "c_mix", label: "MIX",   min: 0,   max: 127,  step: 1,   def: 88,  fmt: "int",   global: true },
        { key: "m_drv", label: "DRV",   min: 0,   max: 127,  step: 1,   def: 18,  fmt: "int",   global: true },
        { key: "m_vol", label: "MSTR",  min: 0,   max: 127,  step: 1,   def: 102, fmt: "int",   global: true }
    ]
};

// Runtime State
var state = {
    bpm: 124,
    syncMode: 0,        // 0 = INT, 1 = SYNC
    running: 0,
    recMode: 0,
    lockMode: 0,
    swing: 54,          // 50..80 %
    patIdx: 0,          // 0..15 (A01..A16)
    trkIdx: 0,          // 0..7 (T1..T8)
    pageIdx: 1,         // 0..7 (default SRC)
    seqPage: 0,         // 0..3 (1:16, 2:32, 3:48, 4:64)
    selStep: 0,         // 0..63 (for P-lock editing)
    globalStep: 0,      // 0..∞
    mutes: [0,0,0,0,0,0,0,0],
    fx: {
        d_time: 3, d_ping: 1, d_wid: 18, d_fb: 52, d_hpf: 28, d_lpf: 92, d_rev: 24, d_vol: 85,
        r_pre: 16, r_dec: 76, r_dmp: 56, r_shf: 88, r_hpf: 30, r_mod: 90, r_pan: 110, r_vol: 82,
        c_thr: -14, c_atk: 28, c_rel: 48, c_rat: 4, c_mup: 3, c_mix: 88, m_drv: 18, m_vol: 102
    },
    patterns: []
};

// Per-track runtime trackers
var bufLengths = [500, 350, 400, 120, 450, 180, 320, 750];
var bufNames = ["BD_KICK", "SD_SNAP", "CP_CLAP", "CH_TICK", "OH_SIZZ", "RS_RIM", "CB_BELL", "BS_SUB"];
var waveformCache = [[],[],[],[],[],[],[],[]]; // 64-point normalized abs peak preview per slot
var trkStep = [0,0,0,0,0,0,0,0];
var trkAccum = [0,0,0,0,0,0,0,0];
var trkCycle = [0,0,0,0,0,0,0,0];
var trkPrevFired = [0,0,0,0,0,0,0,0];
var trkMeters = [0,0,0,0,0,0,0,0];
var trkFlash = [0,0,0,0,0,0,0,0];
var lfoPhase = [0,0,0,0,0,0,0,0];
var lfoHoldVal = [0,0,0,0,0,0,0,0];
var lfoRandVal = [0,0,0,0,0,0,0,0];
var lfoFadeEnv = [1,1,1,1,1,1,1,1];
var lfoActive = [1,1,1,1,1,1,1,1];
var clipboardPattern = null;
var clipboardTrack = null;
var pendingPatIdx = -1;
var lastTrigParams = [null,null,null,null,null,null,null,null];
var schedQueue = {};
var schedNextId = 1;
var uiDirty = true;
var seqDirty = true;
var dialSyncGuard = false;

// Helpers
function clamp(v, lo, hi) { return v < lo ? lo : (v > hi ? hi : v); }
function lerp(a, b, t) { return a + (b - a) * t; }
function deepCopy(o) { return JSON.parse(JSON.stringify(o)); }
function tanh(x) {
    if (x > 10) return 1;
    if (x < -10) return -1;
    var e = Math.exp(2 * x);
    return (e - 1) / (e + 1);
}

function defaultTrackParams(t) {
    var decs = [72, 58, 68, 28, 74, 34, 52, 84];
    var revs = [0, 32, 42, 18, 26, 20, 34, 24];
    var dlys = [0, 12, 24, 16, 22, 28, 36, 30];
    var pans = [0, -6, 8, -22, 24, 18, -16, 0];
    var vols = [110, 96, 86, 78, 74, 84, 72, 92];
    var ods  = [18, 8, 6, 0, 0, 10, 4, 22];
    return {
        note: 60, vel: 100, len: 1, prob: 100, cond: 0, micro: 0, rtg_c: 1, rtg_r: 4,
        tune: 0, play: 0, start: 0, end: 120, loop: 0, slot: t + 1, tlen: 16, scale: 3,
        f_atk: 0, f_dec: 42, f_env: (t === 7 ? 38 : 0), f_type: (t === 3 || t === 4 ? 2 : 0),
        f_frq: (t === 3 || t === 4 ? 46 : (t === 7 ? 56 : 120)), f_res: (t === 7 ? 36 : 16), f_trig: 1,
        a_atk: 0, a_hld: 8, a_dec: decs[t], od: ods[t], dly: dlys[t], rev: revs[t], pan: pans[t], vol: vols[t],
        l_spd: 16, l_mul: 2, l_fad: 0, l_dst: 0, l_wav: 1, l_sph: 0, l_mod: 0, l_dep: 0
    };
}

function makeEmptyStep() {
    return { on: 0, locks: {} };
}

function makeEmptyTrack(t) {
    var steps = [];
    for (var s = 0; s < MAX_STEPS; s++) steps.push(makeEmptyStep());
    return { params: defaultTrackParams(t), steps: steps };
}

function makeEmptyPattern(idx) {
    var tracks = [];
    for (var t = 0; t < NUM_TRACKS; t++) tracks.push(makeEmptyTrack(t));
    return { name: "A" + (idx + 1 < 10 ? "0" : "") + (idx + 1), tracks: tracks };
}

function initAllPatterns() {
    state.patterns = [];
    for (var p = 0; p < NUM_PATTERNS; p++) {
        state.patterns.push(makeEmptyPattern(p));
    }
    loadDemoPatterns();
}

function setTrig(p, t, s, locks) {
    var st = state.patterns[p].tracks[t].steps[s];
    st.on = 1;
    st.locks = locks ? deepCopy(locks) : {};
}

function loadDemoPatterns() {
    // A01: Punchy 124 BPM Digitakt Techno/House Demo
    var p = 0;
    [0, 4, 8, 12, 16, 20, 24, 28].forEach(function(s) {
        setTrig(p, 0, s, (s === 28 ? { tune: -3, rtg_c: 2, rtg_r: 4 } : null));
    });
    state.patterns[p].tracks[0].params.tlen = 32;
    // Snare on 4, 12, ghost notes
    setTrig(p, 1, 4); setTrig(p, 1, 12, { rev: 76 }); setTrig(p, 1, 15, { vel: 62, micro: 6, prob: 70 });
    // Clap on 4, 12
    setTrig(p, 2, 4, { dly: 36 }); setTrig(p, 2, 12, { dly: 58, rev: 68 });
    // Closed Hat 16ths with velocity/decay p-locks
    for (var s = 0; s < 16; s++) {
        if (s === 2 || s === 6 || s === 10 || s === 14) {
            setTrig(p, 3, s, { vel: 112, a_dec: 36 });
        } else if (s % 2 === 1) {
            setTrig(p, 3, s, { vel: 72, a_dec: 22, prob: 85 });
        } else {
            setTrig(p, 3, s, { vel: 58, a_dec: 18 });
        }
    }
    // Open Hat offbeats
    setTrig(p, 4, 2); setTrig(p, 4, 6); setTrig(p, 4, 10); setTrig(p, 4, 14, { a_dec: 88, cond: 2 });
    // Rimshot polymetric (12 steps!)
    state.patterns[p].tracks[5].params.tlen = 12;
    setTrig(p, 5, 1, { dly: 42 }); setTrig(p, 5, 4, { tune: 3 }); setTrig(p, 5, 7, { tune: -2, pan: -30 }); setTrig(p, 5, 10, { dly: 64, pan: 36 });
    // Cowbell syncopation
    setTrig(p, 6, 3, { vel: 74, cond: 1 }); setTrig(p, 6, 11, { vel: 88, tune: 5, cond: 2 });
    // Bassline with melodic p-locks + filter modulation!
    state.patterns[p].tracks[7].params.tlen = 16;
    state.patterns[p].tracks[7].params.l_dst = 4; // FLTR
    state.patterns[p].tracks[7].params.l_dep = 22;
    state.patterns[p].tracks[7].params.l_spd = 10;
    setTrig(p, 7, 0,  { note: 48, f_frq: 48 });
    setTrig(p, 7, 3,  { note: 51, f_frq: 72, a_dec: 58 });
    setTrig(p, 7, 6,  { note: 55, f_frq: 62 });
    setTrig(p, 7, 8,  { note: 48, f_frq: 44, od: 48 });
    setTrig(p, 7, 10, { note: 53, f_frq: 84, a_dec: 64 });
    setTrig(p, 7, 13, { note: 58, f_frq: 94, dly: 64, prob: 75 });
    setTrig(p, 7, 14, { note: 55, f_frq: 58, micro: -4 });

    // A02: Broken Electro / IDM Groove
    p = 1;
    [0, 6, 10].forEach(function(s) { setTrig(p, 0, s); });
    setTrig(p, 0, 14, { rtg_c: 3, rtg_r: 5, cond: 2 });
    setTrig(p, 1, 4); setTrig(p, 1, 12, { rev: 88 });
    setTrig(p, 2, 12, { dly: 68 });
    [0, 2, 3, 5, 6, 8, 11, 12, 14, 15].forEach(function(s) {
        setTrig(p, 3, s, { vel: (s % 4 === 0 ? 115 : 70), a_dec: (s % 3 === 0 ? 40 : 20) });
    });
    setTrig(p, 4, 7, { a_dec: 82 }); setTrig(p, 4, 15, { a_dec: 66, prob: 65 });
    [1, 3, 8, 9, 13].forEach(function(s, i) { setTrig(p, 5, s, { tune: (i * 3 - 5) }); });
    setTrig(p, 7, 0, { note: 45, f_frq: 66 }); setTrig(p, 7, 5, { note: 48, f_frq: 88 });
    setTrig(p, 7, 10, { note: 52, f_frq: 72 }); setTrig(p, 7, 13, { note: 50, f_frq: 96, dly: 66 });

    // A03: Minimal Dub Techno
    p = 2;
    [0, 4, 8, 12].forEach(function(s) { setTrig(p, 0, s, { f_frq: 78, od: 28 }); });
    setTrig(p, 1, 12, { rev: 96, dly: 62, vel: 88 });
    setTrig(p, 2, 4, { rev: 82, dly: 48, vel: 64 });
    [2, 6, 10, 14].forEach(function(s) { setTrig(p, 4, s, { a_dec: 42, f_frq: 58 }); });
    [1, 5, 9, 13].forEach(function(s) { setTrig(p, 3, s, { vel: 62, prob: 80 }); });
    setTrig(p, 7, 2, { note: 55, f_frq: 52, dly: 94, rev: 78, a_dec: 98, f_res: 56 });
    setTrig(p, 7, 10, { note: 53, f_frq: 64, dly: 88, rev: 72, a_dec: 92, cond: 1 });
}

// ============================================================================
// Built-in Starter Kit Synthesizer (writes crisp sounds into buffer~ ---dt_b1..8)
// ============================================================================
function synthStarterKit() {
    for (var i = 0; i < NUM_TRACKS; i++) {
        synthSlot(i);
    }
    post("DigiM4L: Built-in 8-voice starter kit synthesized.\n");
}

function synthSlot(slotIdx) {
    var bname = BUF_PREFIX + (slotIdx + 1);
    var buf = null;
    try { buf = new Buffer(bname); } catch (e) { return; }
    if (!buf) return;

    var frames = buf.framecount();
    if (!frames || frames <= 0) {
        buf.send("sizeinsamps", Math.floor(SR * 1.5));
        frames = Math.floor(SR * 1.5);
    }
    var durMs = 450;
    var samples = [];
    var n, i, t, env, phase = 0, freq, sig, noise, lp = 0, bp = 0, hp = 0;

    if (slotIdx === 0) { // BD: Punchy Analog Kick
        durMs = 520; n = Math.min(frames, Math.floor(SR * durMs / 1000));
        for (i = 0; i < n; i++) {
            t = i / SR;
            freq = 48 + 145 * Math.exp(-t * 36) + 420 * Math.exp(-t * 220);
            phase += freq / SR;
            env = Math.exp(-t * 7.2);
            var click = Math.exp(-t * 340) * (Math.random() * 0.5 + 0.5);
            sig = Math.sin(phase * 6.283185) * env + click * 0.35;
            sig = tanh(sig * 1.45);
            samples.push(sig * 0.92);
        }
    } else if (slotIdx === 1) { // SD: Crisp Snare
        durMs = 340; n = Math.min(frames, Math.floor(SR * durMs / 1000));
        for (i = 0; i < n; i++) {
            t = i / SR;
            freq = 175 + 185 * Math.exp(-t * 48);
            phase += freq / SR;
            var body = Math.sin(phase * 6.283185) * Math.exp(-t * 16.5) * 0.72;
            noise = Math.random() * 2 - 1;
            lp += 0.28 * (noise - lp);
            hp = noise - lp;
            var snap = hp * Math.exp(-t * 11.5) * 0.85;
            samples.push(tanh((body + snap) * 1.25) * 0.9);
        }
    } else if (slotIdx === 2) { // CP: Layered Hand Clap
        durMs = 420; n = Math.min(frames, Math.floor(SR * durMs / 1000));
        for (i = 0; i < n; i++) {
            t = i / SR;
            noise = Math.random() * 2 - 1;
            lp += 0.22 * (noise - lp);
            bp = lp - 0.14 * bp;
            var b1 = (t < 0.011 ? 1 : Math.exp(-(t - 0.011) * 180));
            var b2 = (t >= 0.011 && t < 0.022 ? 1 : (t >= 0.022 ? Math.exp(-(t - 0.022) * 160) : 0));
            var b3 = (t >= 0.022 && t < 0.034 ? 1 : (t >= 0.034 ? Math.exp(-(t - 0.034) * 140) : 0));
            var tail = (t >= 0.032 ? Math.exp(-(t - 0.032) * 9.8) : 0);
            env = Math.min(1.2, b1 * 0.8 + b2 * 0.85 + b3 * 0.9 + tail * 0.95);
            samples.push(tanh(bp * env * 1.9) * 0.88);
        }
    } else if (slotIdx === 3) { // CH: Tight Metallic Closed Hat
        durMs = 110; n = Math.min(frames, Math.floor(SR * durMs / 1000));
        var ratios = [1.0, 1.342, 1.613, 1.936, 2.521, 2.987];
        for (i = 0; i < n; i++) {
            t = i / SR;
            var met = 0;
            for (var r = 0; r < 6; r++) met += (Math.sin(t * 6.283185 * 390 * ratios[r]) > 0 ? 1 : -1);
            met /= 6;
            noise = (Math.random() * 2 - 1) * 0.55 + met * 0.45;
            lp += 0.58 * (noise - lp);
            hp = noise - lp;
            env = Math.exp(-t * 48.0);
            samples.push(tanh(hp * env * 2.2) * 0.82);
        }
    } else if (slotIdx === 4) { // OH: Sizzling Open Hat
        durMs = 520; n = Math.min(frames, Math.floor(SR * durMs / 1000));
        var ratios2 = [1.0, 1.342, 1.613, 1.936, 2.521, 2.987];
        for (i = 0; i < n; i++) {
            t = i / SR;
            var met2 = 0;
            for (var r2 = 0; r2 < 6; r2++) met2 += (Math.sin(t * 6.283185 * 382 * ratios2[r2]) > 0 ? 1 : -1);
            met2 /= 6;
            noise = (Math.random() * 2 - 1) * 0.6 + met2 * 0.4;
            lp += 0.52 * (noise - lp);
            hp = noise - lp;
            env = Math.exp(-t * 6.2);
            samples.push(tanh(hp * env * 1.9) * 0.78);
        }
    } else if (slotIdx === 5) { // RS: Rimshot
        durMs = 160; n = Math.min(frames, Math.floor(SR * durMs / 1000));
        for (i = 0; i < n; i++) {
            t = i / SR;
            var o1 = Math.sin(t * 6.283185 * 490) * Math.exp(-t * 42);
            var o2 = Math.sin(t * 6.283185 * 1680) * Math.exp(-t * 68);
            var c = (Math.random() * 2 - 1) * Math.exp(-t * 160);
            samples.push(tanh((o1 * 0.7 + o2 * 0.55 + c * 0.4) * 1.6) * 0.88);
        }
    } else if (slotIdx === 6) { // CB: Metallic Cowbell
        durMs = 340; n = Math.min(frames, Math.floor(SR * durMs / 1000));
        for (i = 0; i < n; i++) {
            t = i / SR;
            var s1 = Math.sin(t * 6.283185 * 540) > 0 ? 1 : -1;
            var s2 = Math.sin(t * 6.283185 * 800) > 0 ? 1 : -1;
            var raw = (s1 + s2) * 0.5;
            lp += 0.25 * (raw - lp);
            env = Math.exp(-t * 11.5);
            samples.push(tanh(lp * env * 1.5) * 0.78);
        }
    } else { // BS: Punchy FM/Sub Bass Stab (C4 = 261.63Hz so note=48 plays C3, note=60 plays C4)
        durMs = 820; n = Math.min(frames, Math.floor(SR * durMs / 1000));
        for (i = 0; i < n; i++) {
            t = i / SR;
            var f0 = 261.63;
            var fmEnv = Math.exp(-t * 12.0);
            var mod = Math.sin(t * 6.283185 * f0 * 2.0) * fmEnv * 1.8;
            var saw = ((t * f0) % 1.0) * 2 - 1;
            var sub = Math.sin(t * 6.283185 * f0 * 0.5 + mod * 0.4);
            var raw2 = saw * 0.55 + sub * 0.65;
            lp += (0.08 + 0.45 * fmEnv) * (raw2 - lp);
            env = Math.exp(-t * 2.4);
            samples.push(tanh(lp * env * 1.35) * 0.88);
        }
    }

    // Pad remainder with zeros to avoid stale tail
    var clearLen = Math.min(frames, samples.length + 128);
    while (samples.length < clearLen) samples.push(0);

    // Poke in chunks of 4096 (safe for Max JS stack limits)
    var chunk = 4096;
    for (var pos = 0; pos < samples.length; pos += chunk) {
        buf.poke(1, pos, samples.slice(pos, pos + chunk));
    }
    bufLengths[slotIdx] = durMs;
    buildWaveformCache(slotIdx, samples, n);
}

function buildWaveformCache(slotIdx, samples, count) {
    var bins = 64;
    var arr = [];
    var step = Math.max(1, Math.floor(count / bins));
    for (var b = 0; b < bins; b++) {
        var mx = 0;
        var start = b * step;
        var end = Math.min(count, start + step);
        for (var i = start; i < end; i++) {
            var a = Math.abs(samples[i]);
            if (a > mx) mx = a;
        }
        arr.push(mx);
    }
    waveformCache[slotIdx] = arr;
}

function refreshBufferInfo(slotIdx) {
    var bname = BUF_PREFIX + (slotIdx + 1);
    var buf = null;
    try { buf = new Buffer(bname); } catch (e) { return; }
    if (!buf) return;
    var lenMs = buf.length();
    var frames = buf.framecount();
    if (lenMs > 1 && frames > 0) {
        bufLengths[slotIdx] = lenMs;
        var bins = 64;
        var arr = [];
        var step = Math.max(1, Math.floor(frames / bins));
        for (var b = 0; b < bins; b++) {
            var mx = 0;
            var s0 = b * step;
            var stride = Math.max(1, Math.floor(step / 16));
            for (var i = s0; i < Math.min(frames, s0 + step); i += stride) {
                var v = Math.abs(buf.peek(1, i, 1));
                if (v > mx) mx = v;
            }
            arr.push(mx);
        }
        waveformCache[slotIdx] = arr;
        uiDirty = true;
    }
}

// ============================================================================
// Parameter Formatting & Conversion
// ============================================================================
function midiToFreq(val0to127) {
    // 0 -> 20 Hz, 127 -> 18000 Hz (exponential)
    return 20 * Math.pow(900, clamp(val0to127, 0, 127) / 127);
}

function envToMs(val0to127, maxMs) {
    return 1 + Math.pow(clamp(val0to127, 0, 127) / 127, 2.2) * (maxMs || 2500);
}

function noteToStr(n) {
    var idx = Math.round(n);
    var name = NOTE_NAMES[((idx % 12) + 12) % 12];
    var oct = Math.floor(idx / 12) - 2; // Ableton convention: 60 = C3
    return name + oct;
}

function fmtParam(def, v) {
    switch (def.fmt) {
        case "note":  return noteToStr(v);
        case "int":   return String(Math.round(v));
        case "sint":  var r = Math.round(v); return (r > 0 ? "+" : "") + r;
        case "st":    var rs = Math.round(v * 2) / 2; return (rs > 0 ? "+" : "") + rs.toFixed(1) + "st";
        case "pct":   return Math.round(v) + "%";
        case "step":  return (Math.round(v * 4) / 4).toFixed(2).replace(/\.00$/, "");
        case "cond":  return COND_LIST[clamp(Math.round(v), 0, 15)];
        case "rtg":   return Math.round(v) <= 1 ? "OFF" : "x" + Math.round(v);
        case "rrate": return RETRIG_LABELS[clamp(Math.round(v), 0, 6)];
        case "pmode": return PLAY_MODES[clamp(Math.round(v), 0, 3)];
        case "ftype": return FLT_TYPES[clamp(Math.round(v), 0, 2)];
        case "lwav":  return LFO_WAVES[clamp(Math.round(v), 0, 6)];
        case "lmod":  return LFO_MODES[clamp(Math.round(v), 0, 4)];
        case "ldst":  return LFO_DESTS[clamp(Math.round(v), 0, 10)];
        case "lmul":  return Math.pow(2, clamp(Math.round(v), 0, 6)) + "x";
        case "scale": return SCALE_LABELS[clamp(Math.round(v), 0, 5)];
        case "slot":  return "S" + clamp(Math.round(v), 1, 8);
        case "ddiv":  return DLY_LABELS[clamp(Math.round(v), 0, 7)];
        case "bool":  return Math.round(v) ? "ON" : "OFF";
        case "pan":
            var rp = Math.round(v);
            if (rp === 0) return "C";
            return rp < 0 ? "L" + (-rp) : "R" + rp;
        case "freq":
            var hz = midiToFreq(v);
            return hz >= 1000 ? (hz / 1000).toFixed(1) + "k" : Math.round(hz) + "Hz";
        case "ms100": return Math.round(v / 127 * 150) + "ms";
        case "db":    return (v > 0 ? "+" : "") + v.toFixed(1) + "dB";
        case "rat":   return v.toFixed(1) + ":1";
        default:      return String(Math.round(v));
    }
}

function curPattern() { return state.patterns[state.patIdx]; }
function curTrack() { return curPattern().tracks[state.trkIdx]; }
function curStepObj() { return curTrack().steps[state.selStep]; }

function getDisplayValue(def) {
    if (def.global) return state.fx[def.key];
    var trk = curTrack();
    if (state.lockMode && def.lock) {
        var st = curStepObj();
        if (st.locks.hasOwnProperty(def.key)) return st.locks[def.key];
    }
    return trk.params[def.key];
}

function isParamLocked(def) {
    if (def.global || !state.lockMode || !def.lock) return false;
    return curStepObj().locks.hasOwnProperty(def.key);
}

function setParamValue(def, val) {
    val = clamp(val, def.min, def.max);
    if (def.step >= 1) val = Math.round(val);
    else val = Math.round(val / def.step) * def.step;

    if (def.global) {
        state.fx[def.key] = val;
        sendFXState();
    } else if (state.lockMode && def.lock) {
        var st = curStepObj();
        st.on = 1; // auto-enable trig when locking a parameter
        st.locks[def.key] = val;
        seqDirty = true;
    } else {
        curTrack().params[def.key] = val;
        // Also send live modulation/track param updates if continuous
        sendLiveTrackParam(state.trkIdx, def.key, val);
    }
    uiDirty = true;
    pushDialsToMax();
}

// ============================================================================
// Elektron Conditional Trig Evaluator
// ============================================================================
function evalCondition(t, eff) {
    var prob = clamp(eff.prob, 0, 100);
    if (prob < 100 && (Math.random() * 100) >= prob) return false;

    var cond = Math.round(eff.cond || 0);
    var cyc = trkCycle[t];
    var prev = trkPrevFired[t];
    var nei = (t > 0) ? trkPrevFired[t - 1] : 1;

    switch (cond) {
        case 0:  return true;
        case 1:  return (cyc % 2) === 0; // 1:2
        case 2:  return (cyc % 2) === 1; // 2:2
        case 3:  return (cyc % 3) === 0; // 1:3
        case 4:  return (cyc % 3) === 1; // 2:3
        case 5:  return (cyc % 3) === 2; // 3:3
        case 6:  return (cyc % 4) === 0; // 1:4
        case 7:  return (cyc % 4) === 1; // 2:4
        case 8:  return (cyc % 4) === 2; // 3:4
        case 9:  return (cyc % 4) === 3; // 4:4
        case 10: return prev === 1;      // PRE
        case 11: return prev === 0;      // !PRE
        case 12: return nei === 1;       // NEI
        case 13: return nei === 0;       // !NEI
        case 14: return cyc === 0;       // 1ST
        case 15: return cyc > 0;         // !1ST
        default: return true;
    }
}

// ============================================================================
// Voice Trigger & Live LFO Engine
// ============================================================================
function mergeParams(base, locks) {
    var eff = {};
    var k;
    for (k in base) if (base.hasOwnProperty(k)) eff[k] = base[k];
    if (locks) {
        for (k in locks) if (locks.hasOwnProperty(k)) eff[k] = locks[k];
    }
    return eff;
}

function lfoSampleWave(wave, ph) {
    // ph in [0, 1)
    var p = ((ph % 1) + 1) % 1;
    switch (Math.round(wave)) {
        case 0: return p < 0.25 ? p * 4 : (p < 0.75 ? 2 - p * 4 : p * 4 - 4); // TRI
        case 1: return Math.sin(p * 6.2831853);                                // SIN
        case 2: return p < 0.5 ? 1 : -1;                                       // SQR
        case 3: return 1 - 2 * p;                                              // SAW
        case 4: return Math.pow(1 - p, 2.5) * 2 - 1;                           // EXP
        case 5: return 2 * p - 1;                                              // RMP
        case 6: return lfoRandVal[0];                                          // RND
        default: return 0;
    }
}

function getLfoValue(t) {
    var p = curPattern().tracks[t].params;
    if (p.l_dst === 0 || p.l_dep === 0) return 0;
    var w = (p.l_wav === 6) ? lfoRandVal[t] : lfoSampleWave(p.l_wav, lfoPhase[t]);
    if (p.l_mod === 2) w = lfoHoldVal[t]; // HOLD mode
    return w * (p.l_dep / 63.0) * lfoFadeEnv[t];
}

function triggerVoice(t, eff, delayMs, velScale) {
    if (state.mutes[t]) return;

    var slot = clamp(Math.round(eff.slot), 1, 8) - 1;
    var bLenMs = bufLengths[slot] || 500;
    var startMs = (clamp(eff.start, 0, 119) / 120.0) * bLenMs;
    var endMs = Math.max(startMs + 8, (clamp(eff.end, 1, 120) / 120.0) * bLenMs);
    var loopMs = clamp(startMs + (clamp(eff.loop, 0, 120) / 120.0) * (endMs - startMs), startMs, endMs - 4);
    var playMode = clamp(Math.round(eff.play), 0, 3);
    var isLoop = (playMode === 2 || playMode === 3) ? 1 : 0;
    var dir = (playMode === 1 || playMode === 3) ? -1 : 1;

    // LFO retrigger / HOLD / ONE / HALF handling
    var lMode = Math.round(eff.l_mod);
    if (lMode === 1 || lMode === 3 || lMode === 4) {
        lfoPhase[t] = (eff.l_sph || 0) / 127.0;
        lfoActive[t] = 1;
        lfoFadeEnv[t] = (eff.l_fad > 0) ? 0.0 : 1.0;
        lfoRandVal[t] = Math.random() * 2 - 1;
    } else if (lMode === 2) {
        lfoHoldVal[t] = (eff.l_wav === 6) ? (Math.random() * 2 - 1) : lfoSampleWave(eff.l_wav, lfoPhase[t]);
    }

    var lfoVal = getLfoValue(t);
    var dst = Math.round(eff.l_dst);

    var tune = eff.tune + (eff.note - 60) + (dst === 1 ? lfoVal * 12 : 0);
    var rate = Math.pow(2, tune / 12.0) * dir;
    var sStart = startMs + (dst === 2 ? lfoVal * bLenMs * 0.25 : 0);
    sStart = clamp(sStart, 0, Math.max(0, bLenMs - 10));
    var sEnd = endMs + (dst === 3 ? lfoVal * bLenMs * 0.25 : 0);
    sEnd = clamp(sEnd, sStart + 8, bLenMs);

    var fFreq = midiToFreq(clamp(eff.f_frq + (dst === 4 ? lfoVal * 48 : 0), 0, 127));
    var fRes = clamp((eff.f_res + (dst === 5 ? lfoVal * 48 : 0)) / 127.0, 0, 0.96);
    var fEnv = (eff.f_env / 64.0) * 6500.0; // +/- Hz modulation
    var fAtk = envToMs(eff.f_atk, 1200);
    var fDec = envToMs(eff.f_dec, 2400);
    var fType = clamp(Math.round(eff.f_type), 0, 2) + 1; // selector~ 1..3
    var fTrig = eff.f_trig ? 1 : 0;

    var aAtk = Math.max(1.5, envToMs(eff.a_atk, 1200));
    var aHld = Math.max(2.0, envToMs(eff.a_hld, 1500));
    var aDec = Math.max(8.0, envToMs(eff.a_dec, 3200));

    var od = 1.0 + Math.pow(clamp(eff.od + (dst === 8 ? lfoVal * 50 : 0), 0, 127) / 127.0, 1.8) * 11.0;
    var dly = clamp((eff.dly + (dst === 9 ? lfoVal * 60 : 0)) / 127.0, 0, 1);
    var rev = clamp((eff.rev + (dst === 10 ? lfoVal * 60 : 0)) / 127.0, 0, 1);
    var pan = clamp((eff.pan + (dst === 6 ? lfoVal * 64 : 0)) / 64.0, -1, 1);
    var vel = clamp(eff.vel * (velScale || 1), 1, 127) / 127.0;
    var vol = clamp((eff.vol + (dst === 7 ? lfoVal * 50 : 0)) / 127.0, 0, 1) * vel;

    lastTrigParams[t] = {
        tune: eff.tune, note: eff.note, start: sStart, end: sEnd,
        f_frq: eff.f_frq, f_res: eff.f_res, od: eff.od,
        dly: eff.dly, rev: eff.rev, pan: eff.pan, vol: eff.vol * vel,
        l_dst: dst, dir: dir, isLoop: isLoop, loopMs: loopMs, slot: slot
    };
    trkFlash[t] = 1.0;

    var msg = [
        t + 1, "trig",
        BUF_PREFIX + (slot + 1),
        rate,
        sStart, sEnd, loopMs, isLoop,
        fType, fFreq, fRes, fEnv, fAtk, fDec, fTrig,
        aAtk, aHld, aDec,
        od, dly, rev, pan, vol
    ];
    if (delayMs && delayMs > 0.5) {
        var sid = schedNextId++;
        if (schedNextId > 100000) schedNextId = 1;
        schedQueue[sid] = msg;
        outlet(1, "sched", sid, Math.round(delayMs * 100) / 100);
    } else {
        emitTrigMsg(msg);
    }
}

function emitTrigMsg(msg) {
    outlet.apply(this, [0].concat(msg));
}

function fire_event(sid) {
    var msg = schedQueue[sid];
    if (msg) {
        delete schedQueue[sid];
        emitTrigMsg(msg);
    }
}

function sendLiveTrackParam(t, key, val) {
    if (key === "vol") outlet(0, t + 1, "p_vol", clamp(val / 127.0, 0, 1));
    else if (key === "pan") outlet(0, t + 1, "p_pan", clamp(val / 64.0, -1, 1));
    else if (key === "f_frq") outlet(0, t + 1, "p_frq", midiToFreq(val));
    else if (key === "f_res") outlet(0, t + 1, "p_res", clamp(val / 127.0, 0, 0.96));
    else if (key === "dly") outlet(0, t + 1, "p_dly", clamp(val / 127.0, 0, 1));
    else if (key === "rev") outlet(0, t + 1, "p_rev", clamp(val / 127.0, 0, 1));
    else if (key === "od")  outlet(0, t + 1, "p_od", 1.0 + Math.pow(clamp(val / 127.0, 0, 1), 1.8) * 11.0);
}

function lfo_tick() {
    var dt = 0.02; // 20 ms tick
    var bps = state.bpm / 60.0;
    for (var t = 0; t < NUM_TRACKS; t++) {
        var p = curPattern().tracks[t].params;
        if (p.l_dst === 0 || p.l_dep === 0 || !lfoActive[t]) continue;

        var mult = Math.pow(2, clamp(Math.round(p.l_mul), 0, 6));
        var hz = (Math.abs(p.l_spd) / 32.0) * mult * bps * 0.25;
        var dir = p.l_spd < 0 ? -1 : 1;
        var prevPh = lfoPhase[t];
        lfoPhase[t] += hz * dt * dir;

        if (lfoPhase[t] >= 1.0 || lfoPhase[t] < 0.0) {
            if (p.l_wav === 6) lfoRandVal[t] = Math.random() * 2 - 1;
            if (p.l_mod === 3) { lfoActive[t] = 0; lfoPhase[t] = 1.0; } // ONE
            else lfoPhase[t] = ((lfoPhase[t] % 1) + 1) % 1;
        }
        if (p.l_mod === 4 && Math.floor(prevPh * 2) !== Math.floor(lfoPhase[t] * 2)) {
            lfoActive[t] = 0; // HALF
        }
        if (p.l_fad > 0) {
            lfoFadeEnv[t] = Math.min(1.0, lfoFadeEnv[t] + dt * (1.5 / (1 + (63 - p.l_fad) * 0.08)));
        } else if (p.l_fad < 0) {
            lfoFadeEnv[t] = Math.max(0.0, lfoFadeEnv[t] - dt * (1.5 / (1 + (63 + p.l_fad) * 0.08)));
        }

        // Push continuous modulation cleanly
        var lv = getLfoValue(t);
        var base = lastTrigParams[t] || p;
        switch (Math.round(p.l_dst)) {
            case 4: outlet(0, t + 1, "p_frq", midiToFreq(clamp((base.f_frq !== undefined ? base.f_frq : p.f_frq) + lv * 48, 0, 127))); break;
            case 5: outlet(0, t + 1, "p_res", clamp(((base.f_res !== undefined ? base.f_res : p.f_res) + lv * 48) / 127.0, 0, 0.96)); break;
            case 6: outlet(0, t + 1, "p_pan", clamp(((base.pan !== undefined ? base.pan : p.pan) + lv * 64) / 64.0, -1, 1)); break;
            case 7: outlet(0, t + 1, "p_vol", clamp(((base.vol !== undefined ? base.vol : p.vol) + lv * 50) / 127.0, 0, 1)); break;
            case 8: outlet(0, t + 1, "p_od",  1.0 + Math.pow(clamp(((base.od !== undefined ? base.od : p.od) + lv * 50) / 127.0, 0, 1), 1.8) * 11.0); break;
            case 9: outlet(0, t + 1, "p_dly", clamp(((base.dly !== undefined ? base.dly : p.dly) + lv * 60) / 127.0, 0, 1)); break;
            case 10:outlet(0, t + 1, "p_rev", clamp(((base.rev !== undefined ? base.rev : p.rev) + lv * 60) / 127.0, 0, 1)); break;
        }
    }
    // Decay visual flash
    for (var f = 0; f < NUM_TRACKS; f++) {
        if (trkFlash[f] > 0) {
            trkFlash[f] = Math.max(0, trkFlash[f] - 0.14);
            seqDirty = true;
        }
    }
    if (uiDirty) pushOLEDState();
    if (seqDirty) pushSeqState();
}

// ============================================================================
// Clock / Sequencer Step Advancement
// ============================================================================
function step() {
    if (!state.running) return;
    // Commit queued pattern change on the next 1-bar (16-step) boundary
    if (pendingPatIdx >= 0 && state.globalStep > 0 && (state.globalStep % 16 === 0)) {
        state.patIdx = pendingPatIdx;
        pendingPatIdx = -1;
        for (var rt = 0; rt < NUM_TRACKS; rt++) {
            trkStep[rt] = 0;
            trkAccum[rt] = 0;
            trkCycle[rt] = 0;
            trkPrevFired[rt] = 0;
        }
        sendFXState();
        pushDialsToMax();
    }
    var beatMs = 60000.0 / Math.max(30, state.bpm);
    var stepMs = beatMs / 4.0;
    var pat = curPattern();

    for (var t = 0; t < NUM_TRACKS; t++) {
        var trk = pat.tracks[t];
        var scl = SCALE_VALS[clamp(Math.round(trk.params.scale), 0, 5)];
        trkAccum[t] += scl;

        while (trkAccum[t] >= 1.0 - 1e-6) {
            trkAccum[t] -= 1.0;
            var sIdx = trkStep[t];
            var st = trk.steps[sIdx];
            if (st && st.on) {
                var eff = mergeParams(trk.params, st.locks);
                if (evalCondition(t, eff)) {
                    // Swing on odd 16th steps
                    var swingMs = (sIdx % 2 === 1) ? ((state.swing - 50.0) / 50.0) * stepMs : 0;
                    var microMs = (eff.micro / 24.0) * stepMs * 0.5;
                    var baseDelay = Math.max(0, swingMs + microMs);

                    var rCount = clamp(Math.round(eff.rtg_c || 1), 1, 8);
                    var rRateMs = beatMs * RETRIG_RATES[clamp(Math.round(eff.rtg_r || 4), 0, 6)] * 0.5;
                    for (var r = 0; r < rCount; r++) {
                        var velScale = (rCount > 1) ? lerp(1.0, 0.55, r / (rCount - 1)) : 1.0;
                        triggerVoice(t, eff, baseDelay + r * rRateMs, velScale);
                    }
                    trkPrevFired[t] = 1;
                } else {
                    trkPrevFired[t] = 0;
                }
            }
            // Advance track step with independent polymetric length
            var tLen = clamp(Math.round(trk.params.tlen), 1, MAX_STEPS);
            trkStep[t] = (sIdx + 1) % tLen;
            if (trkStep[t] === 0) trkCycle[t]++;
        }
    }

    state.globalStep++;
    seqDirty = true;
    uiDirty = true;
}

function reset() {
    state.globalStep = 0;
    for (var t = 0; t < NUM_TRACKS; t++) {
        trkStep[t] = 0;
        trkAccum[t] = 0;
        trkCycle[t] = 0;
        trkPrevFired[t] = 0;
    }
    seqDirty = true;
    uiDirty = true;
}

// ============================================================================
// FX & Master Bus State Push
// ============================================================================
function sendFXState() {
    var fx = state.fx;
    var beatMs = 60000.0 / Math.max(30, state.bpm);
    var dlyMs = clamp(beatMs * DLY_DIVS[clamp(Math.round(fx.d_time), 0, 7)], 12, 2200);
    var widRatio = 1.0 + (fx.d_wid / 64.0) * 0.25;
    outlet(1, "dly", "time_l", dlyMs);
    outlet(1, "dly", "time_r", clamp(dlyMs * (fx.d_ping ? 0.5 * widRatio : widRatio), 12, 2400));
    outlet(1, "dly", "ping", fx.d_ping ? 1 : 0);
    outlet(1, "dly", "fb", clamp(fx.d_fb / 127.0, 0, 0.94));
    outlet(1, "dly", "hpf", midiToFreq(fx.d_hpf));
    outlet(1, "dly", "lpf", midiToFreq(fx.d_lpf));
    outlet(1, "dly", "rev", clamp(fx.d_rev / 127.0, 0, 1));
    outlet(1, "dly", "vol", clamp(fx.d_vol / 127.0, 0, 1));

    outlet(1, "rev", "pre", Math.max(1, (fx.r_pre / 127.0) * 150));
    outlet(1, "rev", "dec", clamp(0.15 + (fx.r_dec / 127.0) * 0.80, 0.1, 0.95));
    outlet(1, "rev", "dmp", clamp(0.08 + (1.0 - fx.r_dmp / 127.0) * 0.78, 0.05, 0.92));
    outlet(1, "rev", "shf", midiToFreq(fx.r_shf));
    outlet(1, "rev", "hpf", midiToFreq(fx.r_hpf));
    outlet(1, "rev", "size", clamp(fx.r_mod / 127.0, 0.25, 1.0));
    outlet(1, "rev", "wid", clamp(fx.r_pan / 127.0, 0, 1));
    outlet(1, "rev", "vol", clamp(fx.r_vol / 127.0, 0, 1));

    outlet(1, "comp", "thr", fx.c_thr);
    outlet(1, "comp", "atk", 1 + (fx.c_atk / 127.0) * 120);
    outlet(1, "comp", "rel", 15 + (fx.c_rel / 127.0) * 600);
    outlet(1, "comp", "rat", Math.max(1, fx.c_rat));
    outlet(1, "comp", "mup", Math.pow(10, fx.c_mup / 20.0));
    outlet(1, "comp", "mix", clamp(fx.c_mix / 127.0, 0, 1));

    outlet(1, "mstr", "drv", 1.0 + Math.pow(fx.m_drv / 127.0, 1.8) * 3.5);
    outlet(1, "mstr", "vol", clamp(fx.m_vol / 127.0, 0, 1.1));
}

function sendMetroMs() {
    var ms = 60000.0 / Math.max(30, state.bpm) / 4.0;
    outlet(1, "metro_ms", ms);
}

// ============================================================================
// UI State Broadcasts (OLED + Seq + Live Dials)
// ============================================================================
function pushOLEDState() {
    uiDirty = false;
    var pName = PAGE_NAMES[state.pageIdx];
    var defs = PAGE_PARAMS[pName];
    var trk = curTrack();
    var pVals = [];
    for (var i = 0; i < 8; i++) {
        var d = defs[i];
        var v = getDisplayValue(d);
        var norm = (v - d.min) / (d.max - d.min);
        pVals.push({
            label: d.label,
            text: fmtParam(d, v),
            norm: clamp(norm, 0, 1),
            locked: isParamLocked(d) ? 1 : 0,
            val: v
        });
    }
    var payload = {
        patName: curPattern().name,
        pendingPatName: pendingPatIdx >= 0 ? state.patterns[pendingPatIdx].name : "",
        trkIdx: state.trkIdx,
        trkName: TRACK_NAMES[state.trkIdx],
        slotIdx: clamp(Math.round(trk.params.slot) - 1, 0, 7),
        slotName: bufNames[clamp(Math.round(trk.params.slot) - 1, 0, 7)],
        pageIdx: state.pageIdx,
        pageName: pName,
        seqPage: state.seqPage,
        stepNow: trkStep[state.trkIdx] + 1,
        tLen: Math.round(trk.params.tlen),
        selStep: state.selStep + 1,
        bpm: Math.round(state.bpm),
        sync: state.syncMode,
        run: state.running,
        rec: state.recMode,
        lock: state.lockMode,
        swing: Math.round(state.swing),
        params: pVals,
        wave: waveformCache[clamp(Math.round(trk.params.slot) - 1, 0, 7)],
        tp: trk.params,
        fx: state.fx,
        lfoPh: lfoPhase[state.trkIdx],
        meter: trkMeters[state.trkIdx]
    };
    outlet(2, "ui", JSON.stringify(payload));
}

function pushSeqState() {
    seqDirty = false;
    var trk = curTrack();
    var offset = state.seqPage * 16;
    var steps = [];
    for (var i = 0; i < 16; i++) {
        var sIdx = offset + i;
        var s = trk.steps[sIdx];
        var lockKeys = 0;
        for (var k in s.locks) if (s.locks.hasOwnProperty(k)) lockKeys++;
        steps.push({
            on: s.on,
            locked: lockKeys > 0 ? 1 : 0,
            cond: (s.locks.hasOwnProperty("cond") && s.locks.cond > 0) ||
                  (s.locks.hasOwnProperty("prob") && s.locks.prob < 100) ||
                  (s.locks.hasOwnProperty("rtg_c") && s.locks.rtg_c > 1) ? 1 : 0,
            active: (sIdx < Math.round(trk.params.tlen)) ? 1 : 0
        });
    }
    var payload = {
        patIdx: state.patIdx,
        patName: curPattern().name,
        pendingPatIdx: pendingPatIdx,
        pendingPatName: pendingPatIdx >= 0 ? state.patterns[pendingPatIdx].name : "",
        trkIdx: state.trkIdx,
        trkNames: TRACK_NAMES,
        mutes: state.mutes,
        flash: trkFlash,
        meters: trkMeters,
        seqPage: state.seqPage,
        playStep: trkStep[state.trkIdx],
        tLen: Math.round(trk.params.tlen),
        selStep: state.selStep,
        run: state.running,
        sync: state.syncMode,
        rec: state.recMode,
        lock: state.lockMode,
        swing: Math.round(state.swing),
        steps: steps
    };
    outlet(2, "seq", JSON.stringify(payload));
    outlet(2, "pages", state.pageIdx);
}

function pushDialsToMax() {
    dialSyncGuard = true;
    var pName = PAGE_NAMES[state.pageIdx];
    var defs = PAGE_PARAMS[pName];
    for (var i = 0; i < 8; i++) {
        var d = defs[i];
        var v = getDisplayValue(d);
        var norm = clamp((v - d.min) / (d.max - d.min), 0, 1);
        outlet(2, "dials", i + 1, norm);
    }
    dialSyncGuard = false;
}

// ============================================================================
// Public Message Handlers (called from Max patch)
// ============================================================================
function init() {
    initAllPatterns();
    synthStarterKit();
    sendMetroMs();
    sendFXState();
    pushOLEDState();
    pushSeqState();
    pushDialsToMax();
    post("DigiM4L Engine ready.\n");
}

function loadbang() {
    // Wait for live.thisdevice to fire init so buffers exist
}

function play() {
    reset();
    state.running = 1;
    sendMetroMs();
    outlet(1, "run", 1);
    pushOLEDState();
    pushSeqState();
}

function stop() {
    state.running = 0;
    pendingPatIdx = -1;
    schedQueue = {};
    outlet(1, "run", 0);
    reset();
    pushOLEDState();
    pushSeqState();
}

function toggle_play() {
    if (state.running) stop(); else play();
}

function bpm(v) {
    v = clamp(Number(v) || 120, 30, 300);
    if (Math.abs(v - state.bpm) > 0.05) {
        state.bpm = v;
        sendMetroMs();
        sendFXState();
        uiDirty = true;
    }
}

function sync_mode(v) {
    state.syncMode = v ? 1 : 0;
    uiDirty = true; seqDirty = true;
}

function toggle_sync() {
    sync_mode(state.syncMode ? 0 : 1);
}

function live_transport(isPlaying, hostBpm) {
    if (!state.syncMode) return;
    if (hostBpm && hostBpm >= 30 && hostBpm <= 300) bpm(hostBpm);
    if (isPlaying && !state.running) {
        reset();
        play();
    } else if (!isPlaying && state.running) {
        stop();
    }
}

function live_playing(isPlaying) {
    if (!state.syncMode) return;
    if (isPlaying && !state.running) {
        reset();
        play();
    } else if (!isPlaying && state.running) {
        stop();
    }
}

function live_tempo(hostBpm) {
    if (!state.syncMode) return;
    if (hostBpm && hostBpm >= 30 && hostBpm <= 300) bpm(hostBpm);
}

function select_track(t) {
    t = clamp(Math.round(t), 0, NUM_TRACKS - 1);
    state.trkIdx = t;
    uiDirty = true; seqDirty = true;
    pushDialsToMax();
    pushOLEDState();
    pushSeqState();
}

function trig_now(t) {
    t = clamp(Math.round(t), 0, NUM_TRACKS - 1);
    var eff = mergeParams(curPattern().tracks[t].params, null);
    triggerVoice(t, eff, 0, 1.0);
}

function mute_track(t) {
    t = clamp(Math.round(t), 0, NUM_TRACKS - 1);
    state.mutes[t] = state.mutes[t] ? 0 : 1;
    seqDirty = true;
    pushSeqState();
}

function select_page(p) {
    state.pageIdx = clamp(Math.round(p), 0, PAGE_NAMES.length - 1);
    uiDirty = true; seqDirty = true;
    pushDialsToMax();
    pushOLEDState();
    pushSeqState();
}

function set_seq_page(sp) {
    state.seqPage = clamp(Math.round(sp), 0, 3);
    seqDirty = true; uiDirty = true;
    pushSeqState();
    pushOLEDState();
}

function toggle_lock() {
    state.lockMode = state.lockMode ? 0 : 1;
    uiDirty = true; seqDirty = true;
    pushDialsToMax();
    pushOLEDState();
    pushSeqState();
}

function toggle_rec() {
    state.recMode = state.recMode ? 0 : 1;
    uiDirty = true; seqDirty = true;
    pushOLEDState();
    pushSeqState();
}

function select_step(sIdx) {
    state.selStep = clamp(Math.round(sIdx), 0, MAX_STEPS - 1);
    state.lockMode = 1;
    uiDirty = true; seqDirty = true;
    pushDialsToMax();
    pushOLEDState();
    pushSeqState();
}

function toggle_step(sIdx, forceVal) {
    sIdx = clamp(Math.round(sIdx), 0, MAX_STEPS - 1);
    var st = curTrack().steps[sIdx];
    if (forceVal !== undefined) st.on = forceVal ? 1 : 0;
    else st.on = st.on ? 0 : 1;
    if (!st.on) st.locks = {};
    state.selStep = sIdx;
    seqDirty = true; uiDirty = true;
    pushSeqState();
    pushOLEDState();
}

function dial_norm(idx1to8, normVal) {
    if (dialSyncGuard) return;
    var i = clamp(Math.round(idx1to8) - 1, 0, 7);
    var defs = PAGE_PARAMS[PAGE_NAMES[state.pageIdx]];
    var d = defs[i];
    var v = lerp(d.min, d.max, clamp(normVal, 0, 1));
    setParamValue(d, v);
    pushOLEDState();
}

function param_delta(idx0to7, deltaNorm) {
    var i = clamp(Math.round(idx0to7), 0, 7);
    var defs = PAGE_PARAMS[PAGE_NAMES[state.pageIdx]];
    var d = defs[i];
    var cur = getDisplayValue(d);
    var v = cur + deltaNorm * (d.max - d.min);
    setParamValue(d, v);
    pushOLEDState();
}

function clear_step_lock(idx0to7) {
    var defs = PAGE_PARAMS[PAGE_NAMES[state.pageIdx]];
    var d = defs[clamp(Math.round(idx0to7), 0, 7)];
    delete curStepObj().locks[d.key];
    seqDirty = true; uiDirty = true;
    pushDialsToMax(); pushOLEDState(); pushSeqState();
}

function select_pattern(pIdx) {
    var target = clamp(Math.round(pIdx), 0, NUM_PATTERNS - 1);
    if (state.running) {
        if (target === state.patIdx) {
            pendingPatIdx = -1;
        } else {
            pendingPatIdx = target;
        }
        uiDirty = true; seqDirty = true;
        pushOLEDState(); pushSeqState();
        return;
    }
    pendingPatIdx = -1;
    state.patIdx = target;
    sendFXState();
    uiDirty = true; seqDirty = true;
    pushDialsToMax(); pushOLEDState(); pushSeqState();
}

function step_pattern(delta) {
    var base = (pendingPatIdx >= 0) ? pendingPatIdx : state.patIdx;
    select_pattern((base + delta + NUM_PATTERNS) % NUM_PATTERNS);
}

function adjust_swing(delta) {
    state.swing = clamp(state.swing + delta, 50, 80);
    uiDirty = true; seqDirty = true;
    pushOLEDState(); pushSeqState();
}

function copy_pattern() { clipboardPattern = deepCopy(curPattern()); post("DigiM4L: Pattern copied.\n"); }
function paste_pattern() {
    if (!clipboardPattern) return;
    var name = curPattern().name;
    state.patterns[state.patIdx] = deepCopy(clipboardPattern);
    state.patterns[state.patIdx].name = name;
    uiDirty = true; seqDirty = true;
    pushDialsToMax(); pushOLEDState(); pushSeqState();
}

function clear_pattern() {
    state.patterns[state.patIdx] = makeEmptyPattern(state.patIdx);
    uiDirty = true; seqDirty = true;
    pushDialsToMax(); pushOLEDState(); pushSeqState();
}

function clear_track() {
    var trk = curTrack();
    for (var s = 0; s < MAX_STEPS; s++) trk.steps[s] = makeEmptyStep();
    seqDirty = true; uiDirty = true;
    pushSeqState(); pushOLEDState();
}

function random_track() {
    var trk = curTrack();
    var len = Math.round(trk.params.tlen);
    var density = (state.trkIdx === 3) ? 0.55 : (state.trkIdx === 0 ? 0.3 : 0.25);
    for (var s = 0; s < len; s++) {
        if (Math.random() < density) {
            trk.steps[s].on = 1;
            var lk = { vel: Math.round(55 + Math.random() * 70) };
            if (state.trkIdx === 7) lk.note = 48 + [0, 3, 5, 7, 10, 12][Math.floor(Math.random() * 6)];
            if (Math.random() < 0.35) lk.prob = Math.round(45 + Math.random() * 50);
            if (Math.random() < 0.25) lk.dly = Math.round(25 + Math.random() * 70);
            if (Math.random() < 0.22) lk.f_frq = Math.round(32 + Math.random() * 88);
            trk.steps[s].locks = lk;
        } else {
            trk.steps[s] = makeEmptyStep();
        }
    }
    seqDirty = true; uiDirty = true;
    pushSeqState(); pushOLEDState();
}

function euclidean_track() {
    var trk = curTrack();
    var len = clamp(Math.round(trk.params.tlen), 1, MAX_STEPS);
    var hits = clamp(Math.round(len * (0.25 + Math.random() * 0.35)), 1, len);
    for (var s = 0; s < len; s++) trk.steps[s] = makeEmptyStep();
    for (var i = 0; i < len; i++) {
        if (Math.floor((i * hits) / len) !== Math.floor(((i - 1) * hits) / len)) {
            trk.steps[i].on = 1;
        }
    }
    seqDirty = true; uiDirty = true;
    pushSeqState(); pushOLEDState();
}

function midi_note(pitch, vel) {
    if (vel <= 0) return;
    // C1..G1 (36..43) triggers tracks 1..8 directly (Drum Rack layout)
    if (pitch >= 36 && pitch <= 43) {
        var t = pitch - 36;
        var eff = mergeParams(curPattern().tracks[t].params, { vel: vel });
        triggerVoice(t, eff, 0, 1.0);
        if (state.recMode && state.running) {
            var sIdx = trkStep[t];
            curPattern().tracks[t].steps[sIdx].on = 1;
            curPattern().tracks[t].steps[sIdx].locks.vel = vel;
            seqDirty = true;
        }
        return;
    }
    // C2+ (48..96) plays the active track chromatically (Digitakt Chromatic Mode!)
    if (pitch >= 48 && pitch <= 96) {
        var ct = state.trkIdx;
        var eff2 = mergeParams(curTrack().params, { note: pitch, vel: vel });
        triggerVoice(ct, eff2, 0, 1.0);
        if (state.recMode && state.running) {
            var sIdx2 = trkStep[ct];
            curTrack().steps[sIdx2].on = 1;
            curTrack().steps[sIdx2].locks.note = pitch;
            curTrack().steps[sIdx2].locks.vel = vel;
            seqDirty = true;
        }
    }
}

function drop_sample(path) {
    if (!path) return;
    var slot = clamp(Math.round(curTrack().params.slot) - 1, 0, 7);
    outlet(3, slot + 1, "replace", String(path));
    // Extract short filename
    var parts = String(path).split(/[\\/]/);
    var fname = parts[parts.length - 1].replace(/\.[^.]+$/, "").toUpperCase();
    bufNames[slot] = fname.substring(0, 10);
    // Refresh length/waveform shortly after Max finishes decoding
    var tsk = new Task(function() { refreshBufferInfo(slot); pushOLEDState(); });
    tsk.schedule(250);
    post("DigiM4L: Loading sample into S" + (slot + 1) + ": " + fname + "\n");
}

function meter_in(trk1to8, amp) {
    var t = clamp(Math.round(trk1to8) - 1, 0, NUM_TRACKS - 1);
    trkMeters[t] = clamp(amp, 0, 1);
}

// ============================================================================
// Live Set Save / Restore (pattr compatibility)
// ============================================================================
function getvalueof() {
    return JSON.stringify(state);
}

function setvalueof(str) {
    try {
        var parsed = JSON.parse(String(str));
        if (parsed && parsed.patterns && parsed.patterns.length === NUM_PATTERNS) {
            state = parsed;
            state.running = 0; // don't auto-run unexpectedly
            sendMetroMs();
            sendFXState();
            pushDialsToMax();
            pushOLEDState();
            pushSeqState();
        }
    } catch (e) {
        post("DigiM4L: State restore error: " + e + "\n");
    }
}

function anything() {
    // Gracefully ignore unknown messages
}
