#!/usr/bin/env python3
"""
build_digim4l.py
Generates DigiM4L.maxpat and packages it into DigiM4L.amxd (Max for Live Instrument).
Also validates every box ID and patchline inlet/outlet index.
"""
import json
import os
import struct
import sys

OUT_DIR = os.path.dirname(os.path.abspath(__file__))


class Patcher:
    """Minimal helper to build valid Max 8/9 JSON patchers cleanly."""

    def __init__(self, width=1200, height=800, openinpresentation=0, devicewidth=0.0):
        self.boxes = []
        self.lines = []
        self._id_counter = 0
        self.width = width
        self.height = height
        self.openinpresentation = openinpresentation
        self.devicewidth = devicewidth

    def next_id(self):
        self._id_counter += 1
        return f"obj-{self._id_counter}"

    def add_box(self, spec, x=0, y=0, w=80, h=22, pres_rect=None):
        bid = self.next_id()
        b = dict(spec)
        b["id"] = bid
        b["patching_rect"] = [float(x), float(y), float(w), float(h)]
        if pres_rect is not None:
            b["presentation"] = 1
            b["presentation_rect"] = [float(v) for v in pres_rect]
        self.boxes.append({"box": b})
        return bid

    def obj(self, text, nin, nout, otypes=None, x=0, y=0, w=None, h=22, pres_rect=None, **extra):
        if w is None:
            w = max(44, min(420, len(text) * 6.5 + 18))
        spec = {
            "maxclass": "newobj",
            "text": text,
            "numinlets": nin,
            "numoutlets": nout,
        }
        if otypes is not None:
            assert len(otypes) == nout, f"outlettype mismatch for '{text}': {len(otypes)} != {nout}"
            spec["outlettype"] = otypes
        else:
            spec["outlettype"] = [""] * nout
        spec.update(extra)
        return self.add_box(spec, x, y, w, h, pres_rect)

    def msg(self, text, x=0, y=0, w=None, h=22, pres_rect=None):
        if w is None:
            w = max(36, min(320, len(text) * 6.6 + 16))
        return self.add_box({
            "maxclass": "message",
            "text": text,
            "numinlets": 2,
            "numoutlets": 1,
            "outlettype": [""],
        }, x, y, w, h, pres_rect)

    def comment(self, text, x=0, y=0, w=None, h=18, pres_rect=None, **extra):
        if w is None:
            w = max(40, len(text) * 6.5 + 10)
        spec = {
            "maxclass": "comment",
            "text": text,
            "numinlets": 1,
            "numoutlets": 0,
            "outlettype": [],
        }
        spec.update(extra)
        return self.add_box(spec, x, y, w, h, pres_rect)

    def subpatch(self, name, child_patcher, nin, nout, otypes, x=0, y=0, w=110, h=22):
        return self.add_box({
            "maxclass": "newobj",
            "text": f"p {name}",
            "numinlets": nin,
            "numoutlets": nout,
            "outlettype": otypes,
            "patcher": child_patcher.to_dict(is_root=False),
        }, x, y, w, h)

    def cord(self, src_id, src_out, dst_id, dst_in, order=None):
        pl = {
            "source": [src_id, int(src_out)],
            "destination": [dst_id, int(dst_in)],
        }
        if order is not None:
            pl["order"] = int(order)
        self.lines.append({"patchline": pl})

    def to_dict(self, is_root=True):
        d = {
            "fileversion": 1,
            "appversion": {
                "major": 8,
                "minor": 6,
                "revision": 0,
                "architecture": "x64",
                "modernui": 1,
            },
            "classnamespace": "box",
            "rect": [60.0, 60.0, float(self.width), float(self.height)],
            "bglocked": 0,
            "openinpresentation": int(self.openinpresentation),
            "default_fontsize": 11.0,
            "default_fontface": 0,
            "default_fontname": "Arial",
            "gridonopen": 1,
            "gridsize": [15.0, 15.0],
            "gridsnaponopen": 1,
            "objectsnaponopen": 1,
            "statusbarvisible": 2,
            "toolbarvisible": 1,
            "lefttoolbarpinned": 0,
            "toptoolbarpinned": 0,
            "righttoolbarpinned": 0,
            "bottomtoolbarpinned": 0,
            "toolbars_unpinned_last_save": 0,
            "tallnewobj": 0,
            "boxanimatetime": 200,
            "enablehscroll": 1,
            "enablevscroll": 1,
            "devicewidth": float(self.devicewidth),
            "description": "DigiM4L — Elektron Digitakt-inspired 8-track sampler, step sequencer, P-locks & FX",
            "digest": "8-track Digitakt-style sampler & sequencer",
            "tags": "digitakt sampler sequencer drum machine m4l",
            "style": "",
            "subpatcher_template": "",
            "assistshowspatchername": 0,
            "boxes": self.boxes,
            "lines": self.lines,
        }
        if is_root:
            d["bgcolor"] = [0.12, 0.125, 0.14, 1.0]
            d["locked_bgcolor"] = [0.075, 0.078, 0.09, 1.0]
            d["dependency_cache"] = [
                {"name": "digitakt_engine.js", "bootpath": ".", "type": "TEXT", "implicit": 1},
                {"name": "digitakt_ui.js", "bootpath": ".", "type": "TEXT", "implicit": 1},
                {"name": "digitakt_seq_ui.js", "bootpath": ".", "type": "TEXT", "implicit": 1},
                {"name": "digitakt_pages_ui.js", "bootpath": ".", "type": "TEXT", "implicit": 1},
            ]
        return d

    def validate(self, label="root"):
        box_map = {}
        for entry in self.boxes:
            b = entry["box"]
            bid = b["id"]
            assert bid not in box_map, f"[{label}] Duplicate box id {bid}"
            box_map[bid] = b
            if "patcher" in b:
                # Validate subpatcher recursively using a temp wrapper
                sub_p = Patcher()
                sub_p.boxes = b["patcher"]["boxes"]
                sub_p.lines = b["patcher"]["lines"]
                sub_p.validate(f"{label}/{b['text']}")
        for entry in self.lines:
            pl = entry["patchline"]
            s_id, s_out = pl["source"]
            d_id, d_in = pl["destination"]
            assert s_id in box_map, f"[{label}] Missing source {s_id}"
            assert d_id in box_map, f"[{label}] Missing destination {d_id}"
            sb = box_map[s_id]
            db = box_map[d_id]
            assert 0 <= s_out < sb["numoutlets"], (
                f"[{label}] Outlet {s_out} out of range for {sb.get('text', sb['maxclass'])} (nout={sb['numoutlets']})"
            )
            assert 0 <= d_in < db["numinlets"], (
                f"[{label}] Inlet {d_in} out of range for {db.get('text', db['maxclass'])} (nin={db['numinlets']})"
            )


def build_voice_subpatcher(voice_num):
    """
    One mono Digitakt sampler voice (stereo panned output + FX sends + peak meter).
    Inlet 0: routed messages (trig, p_vol, p_pan, p_frq, p_res, p_dly, p_rev, p_od)
    Outlets: 0=Main L, 1=Main R, 2=Delay Send, 3=Reverb Send, 4=Meter float
    """
    p = Patcher(width=1180, height=760)
    in0 = p.obj("inlet", 0, 1, [""], 40, 20, 44)
    rt = p.obj("route trig p_vol p_pan p_frq p_res p_dly p_rev p_od", 1, 9,
               [""] * 9, 40, 56, 360)
    p.cord(in0, 0, rt, 0)

    # Unpack 21 trig elements:
    # 0=buf_name 1=rate 2=sStart 3=sEnd 4=loopMs 5=isLoop
    # 6=fType 7=fFreq 8=fRes 9=fEnv 10=fAtk 11=fDec 12=fTrig
    # 13=aAtk 14=aHld 15=aDec 16=od 17=dly 18=rev 19=pan 20=vol
    unp = p.obj("unpack s f f f f i i f f f f f i f f f f f f f f", 1, 21,
                [""] * 21, 40, 96, 480)
    p.cord(rt, 0, unp, 0)

    # buf_name fires LAST (right-to-left order of unpack)
    t_trig = p.obj("t b s", 1, 2, ["bang", ""], 40, 136, 60)
    p.cord(unp, 0, t_trig, 0)

    set_msg = p.msg("set $1", 80, 174, 58)
    p.cord(t_trig, 1, set_msg, 0)

    # Pitch/Rate -> sig~
    sig_rate = p.obj("sig~ 1.", 1, 1, ["signal"], 150, 220, 62)
    p.cord(unp, 1, sig_rate, 0)

    # Start / End storage & direction-aware jump position
    f_start = p.obj("f 0.", 2, 1, ["float"], 190, 152, 48)
    f_end = p.obj("f 500.", 2, 1, ["float"], 245, 152, 54)
    p.cord(unp, 2, f_start, 1)
    p.cord(unp, 3, f_end, 1)

    # Determine direction sign (rate < 0 -> reverse -> jump to end)
    is_neg = p.obj("< 0.", 2, 1, ["int"], 150, 152, 42)
    p.cord(unp, 1, is_neg, 0)

    gate_fwd = p.obj("gate 2 1", 2, 2, ["", ""], 150, 184, 62)
    # map is_neg (0 or 1) -> (1 or 2)
    dir_idx = p.obj("+ 1", 2, 1, ["int"], 108, 176, 38)
    p.cord(is_neg, 0, dir_idx, 0)
    p.cord(dir_idx, 0, gate_fwd, 0)
    p.cord(t_trig, 0, gate_fwd, 1)
    p.cord(gate_fwd, 0, f_start, 0)
    p.cord(gate_fwd, 1, f_end, 0)

    # groove~ player
    grv = p.obj(f"groove~ ---dt_b{voice_num} @loopinterp 1", 3, 2,
                ["signal", "signal"], 140, 270, 210)
    p.cord(set_msg, 0, grv, 0)
    p.cord(sig_rate, 0, grv, 0)
    p.cord(f_start, 0, grv, 0)
    p.cord(f_end, 0, grv, 0)
    # Loop start/end (when looping use loopMs..endMs else startMs..endMs)
    p.cord(unp, 2, grv, 1)
    p.cord(unp, 3, grv, 2)

    loop_msg = p.msg("loop $1", 300, 210, 62)
    p.cord(unp, 5, loop_msg, 0)
    p.cord(loop_msg, 0, grv, 0)

    # Stop playback cleanly on init
    lm_stop = p.obj("loadmess 0.", 1, 1, [""], 300, 240, 82)
    p.cord(lm_stop, 0, sig_rate, 0)

    # Overdrive (pre-gain -> tanh~ -> makeup 0.78)
    od_pack = p.obj("pack f 16.", 2, 1, [""], 420, 220, 68)
    od_line = p.obj("line~ 1.", 2, 2, ["signal", "bang"], 420, 250, 64)
    p.cord(unp, 16, od_pack, 0)
    p.cord(rt, 7, od_pack, 0)
    p.cord(od_pack, 0, od_line, 0)

    od_mul = p.obj("*~ 1.", 2, 1, ["signal"], 140, 316, 56)
    p.cord(grv, 0, od_mul, 0)
    p.cord(od_line, 0, od_mul, 1)

    od_tanh = p.obj("tanh~", 1, 1, ["signal"], 140, 346, 54)
    p.cord(od_mul, 0, od_tanh, 0)

    od_trim = p.obj("*~ 0.78", 2, 1, ["signal"], 140, 376, 62)
    p.cord(od_tanh, 0, od_trim, 0)

    # Filter Envelope (fTrig gates fEnv * [0->1 in fAtk -> 0 in fDec])
    # Store fEnv in cold [f 0.] so unpack doesn't double-trigger or bypass fTrig
    fenv_hold = p.obj("f 0.", 2, 1, ["float"], 520, 152, 44)
    p.cord(unp, 9, fenv_hold, 1)    # fEnv (+/- Hz) stored cold
    fenv_gate = p.obj("gate 1 1", 2, 1, [""], 470, 126, 60)
    p.cord(unp, 12, fenv_gate, 0)   # fTrig 0/1
    p.cord(t_trig, 0, fenv_gate, 1) # trigger bang
    p.cord(fenv_gate, 0, fenv_hold, 0)
    fenv_pack = p.obj("pack f f f", 3, 1, [""], 520, 188, 76)
    p.cord(fenv_hold, 0, fenv_pack, 0)
    p.cord(unp, 10, fenv_pack, 1)   # fAtk
    p.cord(unp, 11, fenv_pack, 2)   # fDec
    fenv_msg = p.msg("0., $1 $2 0. $3", 520, 218, 102)
    p.cord(fenv_pack, 0, fenv_msg, 0)
    fenv_line = p.obj("line~ 0.", 2, 2, ["signal", "bang"], 520, 248, 66)
    p.cord(fenv_msg, 0, fenv_line, 0)

    # Base Filter Freq + Res (smoothed 16ms)
    frq_pack = p.obj("pack f 16.", 2, 1, [""], 640, 188, 68)
    frq_line = p.obj("line~ 12000.", 2, 2, ["signal", "bang"], 640, 220, 86)
    p.cord(unp, 7, frq_pack, 0)
    p.cord(rt, 3, frq_pack, 0)
    p.cord(frq_pack, 0, frq_line, 0)

    frq_add = p.obj("+~ 0.", 2, 1, ["signal"], 590, 290, 56)
    p.cord(frq_line, 0, frq_add, 0)
    p.cord(fenv_line, 0, frq_add, 1)

    frq_clip = p.obj("clip~ 25. 18000.", 3, 1, ["signal"], 590, 322, 102)
    p.cord(frq_add, 0, frq_clip, 0)

    res_pack = p.obj("pack f 16.", 2, 1, [""], 735, 188, 68)
    res_line = p.obj("line~ 0.1", 2, 2, ["signal", "bang"], 735, 220, 72)
    p.cord(unp, 8, res_pack, 0)
    p.cord(rt, 4, res_pack, 0)
    p.cord(res_pack, 0, res_line, 0)

    # svf~ outlets: 0=LP, 1=HP, 2=BP, 3=Notch
    svf = p.obj("svf~ 12000. 0.1", 3, 4, ["signal", "signal", "signal", "signal"], 140, 416, 130)
    p.cord(od_trim, 0, svf, 0)
    p.cord(frq_clip, 0, svf, 1)
    p.cord(res_line, 0, svf, 2)

    # selector~ 3 1: 1=LP, 2=BP, 3=HP
    flt_sel = p.obj("selector~ 3 1", 4, 1, ["signal"], 140, 456, 106)
    p.cord(unp, 6, flt_sel, 0)
    p.cord(svf, 0, flt_sel, 1)  # LP
    p.cord(svf, 2, flt_sel, 2)  # BP
    p.cord(svf, 1, flt_sel, 3)  # HP

    # Amp A-H-D Envelope (cold [f 0.] for aAtk so envelope fires exactly once after set $1)
    amp_hold = p.obj("f 1.5", 2, 1, ["float"], 830, 126, 48)
    p.cord(unp, 13, amp_hold, 1)   # aAtk stored cold
    p.cord(t_trig, 0, amp_hold, 0) # fires ONCE when t_trig bangs
    amp_pack = p.obj("pack f f f", 3, 1, [""], 830, 156, 76)
    p.cord(amp_hold, 0, amp_pack, 0)
    p.cord(unp, 14, amp_pack, 1)   # aHld
    p.cord(unp, 15, amp_pack, 2)   # aDec
    amp_msg = p.msg("0., 1. $1 1. $2 0. $3", 830, 190, 134)
    p.cord(amp_pack, 0, amp_msg, 0)
    amp_line = p.obj("line~ 0.", 2, 2, ["signal", "bang"], 830, 224, 66)
    p.cord(amp_msg, 0, amp_line, 0)

    vca_env = p.obj("*~ 0.", 2, 1, ["signal"], 140, 496, 56)
    p.cord(flt_sel, 0, vca_env, 0)
    p.cord(amp_line, 0, vca_env, 1)

    # Track Volume (smoothed)
    vol_pack = p.obj("pack f 16.", 2, 1, [""], 940, 260, 68)
    vol_line = p.obj("line~ 0.8", 2, 2, ["signal", "bang"], 940, 290, 72)
    p.cord(unp, 20, vol_pack, 0)
    p.cord(rt, 1, vol_pack, 0)
    p.cord(vol_pack, 0, vol_line, 0)

    vca_vol = p.obj("*~ 0.8", 2, 1, ["signal"], 140, 530, 60)
    p.cord(vca_env, 0, vca_vol, 0)
    p.cord(vol_line, 0, vca_vol, 1)

    # Equal-power Stereo Pan (pan in -1..1 -> angle in 0..pi/2)
    pan_l_expr = p.obj("expr cos(($f1 + 1.) * 0.785398)", 1, 1, ["float"], 340, 440, 178)
    pan_r_expr = p.obj("expr sin(($f1 + 1.) * 0.785398)", 1, 1, ["float"], 530, 440, 178)
    p.cord(unp, 19, pan_l_expr, 0)
    p.cord(rt, 2, pan_l_expr, 0)
    p.cord(unp, 19, pan_r_expr, 0)
    p.cord(rt, 2, pan_r_expr, 0)

    pl_pack = p.obj("pack f 16.", 2, 1, [""], 340, 470, 68)
    pr_pack = p.obj("pack f 16.", 2, 1, [""], 530, 470, 68)
    pl_line = p.obj("line~ 0.707", 2, 2, ["signal", "bang"], 340, 500, 78)
    pr_line = p.obj("line~ 0.707", 2, 2, ["signal", "bang"], 530, 500, 78)
    p.cord(pan_l_expr, 0, pl_pack, 0)
    p.cord(pan_r_expr, 0, pr_pack, 0)
    p.cord(pl_pack, 0, pl_line, 0)
    p.cord(pr_pack, 0, pr_line, 0)

    mul_l = p.obj("*~ 0.707", 2, 1, ["signal"], 140, 576, 66)
    mul_r = p.obj("*~ 0.707", 2, 1, ["signal"], 220, 576, 66)
    p.cord(vca_vol, 0, mul_l, 0)
    p.cord(pl_line, 0, mul_l, 1)
    p.cord(vca_vol, 0, mul_r, 0)
    p.cord(pr_line, 0, mul_r, 1)

    # Delay & Reverb Send taps (post-fader mono)
    dly_pack = p.obj("pack f 16.", 2, 1, [""], 730, 470, 68)
    rev_pack = p.obj("pack f 16.", 2, 1, [""], 840, 470, 68)
    dly_line = p.obj("line~ 0.", 2, 2, ["signal", "bang"], 730, 500, 64)
    rev_line = p.obj("line~ 0.", 2, 2, ["signal", "bang"], 840, 500, 64)
    p.cord(unp, 17, dly_pack, 0)
    p.cord(rt, 5, dly_pack, 0)
    p.cord(unp, 18, rev_pack, 0)
    p.cord(rt, 6, rev_pack, 0)
    p.cord(dly_pack, 0, dly_line, 0)
    p.cord(rev_pack, 0, rev_line, 0)

    dly_snd = p.obj("*~ 0.", 2, 1, ["signal"], 340, 576, 56)
    rev_snd = p.obj("*~ 0.", 2, 1, ["signal"], 420, 576, 56)
    p.cord(vca_vol, 0, dly_snd, 0)
    p.cord(dly_line, 0, dly_snd, 1)
    p.cord(vca_vol, 0, rev_snd, 0)
    p.cord(rev_line, 0, rev_snd, 1)

    # Peak meter
    mtr = p.obj("peakamp~ 80", 2, 1, ["float"], 520, 576, 86)
    p.cord(vca_vol, 0, mtr, 0)

    # Outlets
    o_l = p.obj("outlet", 1, 0, [], 140, 632, 48)
    o_r = p.obj("outlet", 1, 0, [], 220, 632, 48)
    o_d = p.obj("outlet", 1, 0, [], 340, 632, 48)
    o_v = p.obj("outlet", 1, 0, [], 420, 632, 48)
    o_m = p.obj("outlet", 1, 0, [], 520, 632, 48)
    p.cord(mul_l, 0, o_l, 0)
    p.cord(mul_r, 0, o_r, 0)
    p.cord(dly_snd, 0, o_d, 0)
    p.cord(rev_snd, 0, o_v, 0)
    p.cord(mtr, 0, o_m, 0)

    return p


def build_delay_subpatcher():
    """
    Digitakt Saturator Stereo Ping-Pong Delay.
    Inlet 0: mono send signal
    Inlet 1: control messages (time_l, time_r, ping, fb, hpf, lpf, rev, vol)
    Outlets: 0=Wet L, 1=Wet R, 2=Delay->Reverb send mono
    """
    p = Patcher(width=960, height=620)
    in_sig = p.obj("inlet", 0, 1, ["signal"], 40, 20, 44)
    in_ctl = p.obj("inlet", 0, 1, [""], 320, 20, 44)
    rt = p.obj("route time_l time_r ping fb hpf lpf rev vol", 1, 9, [""] * 9, 320, 56, 300)
    p.cord(in_ctl, 0, rt, 0)

    def smoothed(outlet_idx, init_val, x, y, ramp=40.):
        pk = p.obj(f"pack f {ramp}", 2, 1, [""], x, y, 72)
        ln = p.obj(f"line~ {init_val}", 2, 2, ["signal", "bang"], x, y + 30, 82)
        p.cord(rt, outlet_idx, pk, 0)
        p.cord(pk, 0, ln, 0)
        return ln

    tl_line = smoothed(0, 360., 280, 110, 60.)
    tr_line = smoothed(1, 180., 370, 110, 60.)
    fb_line = smoothed(3, 0.42, 470, 110, 25.)
    hp_line = smoothed(4, 180., 560, 110, 25.)
    lp_line = smoothed(5, 6500., 650, 110, 25.)
    rv_line = smoothed(6, 0.18, 740, 110, 25.)
    vl_line = smoothed(7, 0.65, 830, 110, 25.)

    # Ping-pong tapin~/tapout~ loop
    tin_l = p.obj("tapin~ 2600", 1, 1, ["tapconnect"], 80, 210, 84)
    tin_r = p.obj("tapin~ 2600", 1, 1, ["tapconnect"], 200, 210, 84)
    tout_l = p.obj("tapout~ 360", 1, 1, ["signal"], 80, 248, 84)
    tout_r = p.obj("tapout~ 180", 1, 1, ["signal"], 200, 248, 84)
    p.cord(in_sig, 0, tin_l, 0)
    p.cord(tin_l, 0, tout_l, 0)
    p.cord(tin_r, 0, tout_r, 0)
    p.cord(tl_line, 0, tout_l, 0)
    p.cord(tr_line, 0, tout_r, 0)

    # Feedback conditioning: soft saturation + HPF + LPF + feedback gain
    sat_l = p.obj("tanh~", 1, 1, ["signal"], 80, 290, 54)
    sat_r = p.obj("tanh~", 1, 1, ["signal"], 200, 290, 54)
    p.cord(tout_l, 0, sat_l, 0)
    p.cord(tout_r, 0, sat_r, 0)

    hpf_l = p.obj("svf~ 180. 0.15", 3, 4, ["signal"] * 4, 80, 326, 98)
    hpf_r = p.obj("svf~ 180. 0.15", 3, 4, ["signal"] * 4, 200, 326, 98)
    p.cord(sat_l, 0, hpf_l, 0)
    p.cord(hp_line, 0, hpf_l, 1)
    p.cord(sat_r, 0, hpf_r, 0)
    p.cord(hp_line, 0, hpf_r, 1)

    lpf_l = p.obj("svf~ 6500. 0.15", 3, 4, ["signal"] * 4, 80, 366, 102)
    lpf_r = p.obj("svf~ 6500. 0.15", 3, 4, ["signal"] * 4, 200, 366, 102)
    p.cord(hpf_l, 1, lpf_l, 0)  # HP outlet
    p.cord(lp_line, 0, lpf_l, 1)
    p.cord(hpf_r, 1, lpf_r, 0)
    p.cord(lp_line, 0, lpf_r, 1)

    fbg_l = p.obj("*~ 0.42", 2, 1, ["signal"], 80, 406, 62)
    fbg_r = p.obj("*~ 0.42", 2, 1, ["signal"], 200, 406, 62)
    p.cord(lpf_l, 0, fbg_l, 0)  # LP outlet
    p.cord(fb_line, 0, fbg_l, 1)
    p.cord(lpf_r, 0, fbg_r, 0)
    p.cord(fb_line, 0, fbg_r, 1)

    # Ping-pong cross-feedback back into tapin~ (L->R, R->L)
    p.cord(fbg_l, 0, tin_r, 0)
    p.cord(fbg_r, 0, tin_l, 0)

    # Output scaling
    out_l_mul = p.obj("*~ 0.65", 2, 1, ["signal"], 340, 460, 62)
    out_r_mul = p.obj("*~ 0.65", 2, 1, ["signal"], 420, 460, 62)
    p.cord(tout_l, 0, out_l_mul, 0)
    p.cord(vl_line, 0, out_l_mul, 1)
    p.cord(tout_r, 0, out_r_mul, 0)
    p.cord(vl_line, 0, out_r_mul, 1)

    # Delay -> Reverb send
    sum_lr = p.obj("+~ 0.", 2, 1, ["signal"], 520, 420, 56)
    p.cord(tout_l, 0, sum_lr, 0)
    p.cord(tout_r, 0, sum_lr, 1)
    half = p.obj("*~ 0.5", 2, 1, ["signal"], 520, 450, 56)
    p.cord(sum_lr, 0, half, 0)
    rev_mul = p.obj("*~ 0.18", 2, 1, ["signal"], 520, 480, 62)
    p.cord(half, 0, rev_mul, 0)
    p.cord(rv_line, 0, rev_mul, 1)

    o_l = p.obj("outlet", 1, 0, [], 340, 530, 48)
    o_r = p.obj("outlet", 1, 0, [], 420, 530, 48)
    o_v = p.obj("outlet", 1, 0, [], 520, 530, 48)
    p.cord(out_l_mul, 0, o_l, 0)
    p.cord(out_r_mul, 0, o_r, 0)
    p.cord(rev_mul, 0, o_v, 0)

    return p


def build_reverb_subpatcher():
    """
    Lush Stereo Algorithmic Reverb (Pre-delay + 4 damped comb loops per side + 2 series allpass diffusers).
    100% native Max MSP objects, zero externals.
    Inlet 0: mono send signal
    Inlet 1: control messages (pre, dec, dmp, shf, hpf, size, wid, vol)
    Outlets: 0=Wet L, 1=Wet R
    """
    p = Patcher(width=1020, height=700)
    in_sig = p.obj("inlet", 0, 1, ["signal"], 40, 20, 44)
    in_ctl = p.obj("inlet", 0, 1, [""], 320, 20, 44)
    rt = p.obj("route pre dec dmp shf hpf size wid vol", 1, 9, [""] * 9, 320, 56, 300)
    p.cord(in_ctl, 0, rt, 0)

    def sm(idx, init_val, x, y, ramp=35.):
        pk = p.obj(f"pack f {ramp}", 2, 1, [""], x, y, 72)
        ln = p.obj(f"line~ {init_val}", 2, 2, ["signal", "bang"], x, y + 28, 82)
        p.cord(rt, idx, pk, 0)
        p.cord(pk, 0, ln, 0)
        return ln

    pre_ln = sm(0, 20., 300, 108, 40.)
    dec_ln = sm(1, 0.72, 390, 108, 30.)
    shf_ln = sm(3, 5200., 480, 108, 30.)
    hpf_ln = sm(4, 180., 570, 108, 30.)
    siz_ln = sm(5, 0.78, 660, 108, 50.)
    vol_ln = sm(7, 0.62, 750, 108, 25.)

    # Input HPF -> Pre-delay
    in_hpf = p.obj("svf~ 180. 0.1", 3, 4, ["signal"] * 4, 40, 120, 92)
    p.cord(in_sig, 0, in_hpf, 0)
    p.cord(hpf_ln, 0, in_hpf, 1)

    pre_in = p.obj("tapin~ 220", 1, 1, ["tapconnect"], 40, 170, 78)
    pre_out = p.obj("tapout~ 20", 1, 1, ["signal"], 40, 204, 78)
    p.cord(in_hpf, 1, pre_in, 0)
    p.cord(pre_in, 0, pre_out, 0)
    p.cord(pre_ln, 0, pre_out, 0)

    # Helper: damped comb filter using tapin~/tapout~/onepole~/*~
    def add_comb(src_id, base_ms, x, y):
        d_mul = p.obj(f"*~ {base_ms}", 2, 1, ["signal"], x, y, 72)
        p.cord(siz_ln, 0, d_mul, 0)
        ti = p.obj("tapin~ 120", 1, 1, ["tapconnect"], x, y + 32, 76)
        to = p.obj("tapout~ " + str(base_ms), 1, 1, ["signal"], x, y + 64, 78)
        lp = p.obj("onepole~ 4200.", 2, 1, ["signal"], x, y + 96, 86)
        fb = p.obj("*~ 0.72", 2, 1, ["signal"], x, y + 128, 66)
        p.cord(src_id, 0, ti, 0)
        p.cord(ti, 0, to, 0)
        p.cord(d_mul, 0, to, 0)
        p.cord(to, 0, lp, 0)
        p.cord(shf_ln, 0, lp, 1)
        p.cord(lp, 0, fb, 0)
        p.cord(dec_ln, 0, fb, 1)
        p.cord(fb, 0, ti, 0)
        return to

    combs_l = [29.7, 37.1, 41.1, 43.7]
    combs_r = [32.0, 39.4, 43.5, 46.1]

    sum_l = p.obj("+~ 0.", 2, 1, ["signal"], 140, 446, 56)
    sum_r = p.obj("+~ 0.", 2, 1, ["signal"], 560, 446, 56)

    for i, ms in enumerate(combs_l):
        c = add_comb(pre_out, ms, 40 + i * 100, 268)
        p.cord(c, 0, sum_l, 0)
    for i, ms in enumerate(combs_r):
        c = add_comb(pre_out, ms, 460 + i * 100, 268)
        p.cord(c, 0, sum_r, 0)

    scl_l = p.obj("*~ 0.25", 2, 1, ["signal"], 140, 478, 62)
    scl_r = p.obj("*~ 0.25", 2, 1, ["signal"], 560, 478, 62)
    p.cord(sum_l, 0, scl_l, 0)
    p.cord(sum_r, 0, scl_r, 0)

    # 2 series allpass diffusers per channel
    ap_l1 = p.obj("allpass~ 50 5.0 0.65", 3, 1, ["signal"], 140, 512, 132)
    ap_l2 = p.obj("allpass~ 50 1.7 0.65", 3, 1, ["signal"], 140, 544, 132)
    ap_r1 = p.obj("allpass~ 50 6.1 0.65", 3, 1, ["signal"], 560, 512, 132)
    ap_r2 = p.obj("allpass~ 50 2.3 0.65", 3, 1, ["signal"], 560, 544, 132)
    p.cord(scl_l, 0, ap_l1, 0)
    p.cord(ap_l1, 0, ap_l2, 0)
    p.cord(scl_r, 0, ap_r1, 0)
    p.cord(ap_r1, 0, ap_r2, 0)

    out_l = p.obj("*~ 0.62", 2, 1, ["signal"], 140, 582, 62)
    out_r = p.obj("*~ 0.62", 2, 1, ["signal"], 560, 582, 62)
    p.cord(ap_l2, 0, out_l, 0)
    p.cord(vol_ln, 0, out_l, 1)
    p.cord(ap_r2, 0, out_r, 0)
    p.cord(vol_ln, 0, out_r, 1)

    ol = p.obj("outlet", 1, 0, [], 140, 624, 48)
    or_ = p.obj("outlet", 1, 0, [], 560, 624, 48)
    p.cord(out_l, 0, ol, 0)
    p.cord(out_r, 0, or_, 0)

    return p


def build_comp_master_subpatcher():
    """
    Digitakt Master Bus Parallel Compressor + Soft Drive + Safety Limiter.
    Inlet 0: Bus L, Inlet 1: Bus R, Inlet 2: comp msgs, Inlet 3: mstr msgs
    Outlets: 0=Master L, 1=Master R
    """
    p = Patcher(width=980, height=620)
    in_l = p.obj("inlet", 0, 1, ["signal"], 60, 20, 44)
    in_r = p.obj("inlet", 0, 1, ["signal"], 180, 20, 44)
    in_c = p.obj("inlet", 0, 1, [""], 360, 20, 44)
    in_m = p.obj("inlet", 0, 1, [""], 700, 20, 44)

    rtc = p.obj("route thr atk rel rat mup mix", 1, 7, [""] * 7, 360, 56, 220)
    rtm = p.obj("route drv vol", 1, 3, [""] * 3, 700, 56, 120)
    p.cord(in_c, 0, rtc, 0)
    p.cord(in_m, 0, rtm, 0)

    # Envelope detector (linked stereo peak -> smoothed -> dB)
    sum_lr = p.obj("+~ 0.", 2, 1, ["signal"], 60, 100, 56)
    p.cord(in_l, 0, sum_lr, 0)
    p.cord(in_r, 0, sum_lr, 1)
    avg = p.obj("*~ 0.5", 2, 1, ["signal"], 60, 132, 56)
    p.cord(sum_lr, 0, avg, 0)
    ab = p.obj("abs~", 1, 1, ["signal"], 60, 162, 46)
    p.cord(avg, 0, ab, 0)
    sld = p.obj("slide~ 600. 6000.", 3, 1, ["signal"], 60, 194, 114)
    p.cord(ab, 0, sld, 0)

    # Convert atk/rel ms -> samples (approx 44.1 * ms)
    atk_s = p.obj("* 44.1", 2, 1, ["float"], 380, 112, 56)
    rel_s = p.obj("* 44.1", 2, 1, ["float"], 450, 112, 56)
    p.cord(rtc, 1, atk_s, 0)
    p.cord(rtc, 2, rel_s, 0)
    p.cord(atk_s, 0, sld, 1)
    p.cord(rel_s, 0, sld, 2)

    flr = p.obj("max~ 0.0001", 2, 1, ["signal"], 60, 226, 80)
    p.cord(sld, 0, flr, 0)
    todb = p.obj("atodb~", 1, 1, ["signal"], 60, 256, 56)
    p.cord(flr, 0, todb, 0)

    # Gain reduction in dB (negative)
    gr_expr = p.obj("expr~ -1. * max(0.\\, ($v1 - $f2) * (1. - 1. / max(1.\\, $f3)))",
                    3, 1, ["signal"], 60, 290, 320)
    p.cord(todb, 0, gr_expr, 0)
    p.cord(rtc, 0, gr_expr, 1)  # thr
    p.cord(rtc, 3, gr_expr, 2)  # rat

    lm_thr = p.obj("loadmess -14.", 1, 1, [""], 260, 256, 88)
    lm_rat = p.obj("loadmess 4.", 1, 1, [""], 360, 256, 76)
    p.cord(lm_thr, 0, gr_expr, 1)
    p.cord(lm_rat, 0, gr_expr, 2)

    gr_lin = p.obj("dbtoa~", 1, 1, ["signal"], 60, 324, 56)
    p.cord(gr_expr, 0, gr_lin, 0)

    # Wet compressed signals
    wet_l = p.obj("*~ 1.", 2, 1, ["signal"], 60, 366, 56)
    wet_r = p.obj("*~ 1.", 2, 1, ["signal"], 160, 366, 56)
    p.cord(in_l, 0, wet_l, 0)
    p.cord(gr_lin, 0, wet_l, 1)
    p.cord(in_r, 0, wet_r, 0)
    p.cord(gr_lin, 0, wet_r, 1)

    # Parallel Dry/Wet Mix
    mix_pk = p.obj("pack f 20.", 2, 1, [""], 540, 140, 72)
    mix_ln = p.obj("line~ 0.7", 2, 2, ["signal", "bang"], 540, 170, 72)
    p.cord(rtc, 5, mix_pk, 0)
    p.cord(mix_pk, 0, mix_ln, 0)

    dry_amt = p.obj("!-~ 1.", 2, 1, ["signal"], 540, 210, 58)
    p.cord(mix_ln, 0, dry_amt, 0)

    w_sc_l = p.obj("*~ 0.7", 2, 1, ["signal"], 60, 404, 56)
    w_sc_r = p.obj("*~ 0.7", 2, 1, ["signal"], 160, 404, 56)
    d_sc_l = p.obj("*~ 0.3", 2, 1, ["signal"], 250, 404, 56)
    d_sc_r = p.obj("*~ 0.3", 2, 1, ["signal"], 320, 404, 56)
    p.cord(wet_l, 0, w_sc_l, 0); p.cord(mix_ln, 0, w_sc_l, 1)
    p.cord(wet_r, 0, w_sc_r, 0); p.cord(mix_ln, 0, w_sc_r, 1)
    p.cord(in_l, 0, d_sc_l, 0);  p.cord(dry_amt, 0, d_sc_l, 1)
    p.cord(in_r, 0, d_sc_r, 0);  p.cord(dry_amt, 0, d_sc_r, 1)

    m_l = p.obj("+~ 0.", 2, 1, ["signal"], 60, 438, 56)
    m_r = p.obj("+~ 0.", 2, 1, ["signal"], 160, 438, 56)
    p.cord(w_sc_l, 0, m_l, 0); p.cord(d_sc_l, 0, m_l, 1)
    p.cord(w_sc_r, 0, m_r, 0); p.cord(d_sc_r, 0, m_r, 1)

    # Makeup Gain
    mup_pk = p.obj("pack f 20.", 2, 1, [""], 450, 290, 72)
    mup_ln = p.obj("line~ 1.4", 2, 2, ["signal", "bang"], 450, 320, 72)
    p.cord(rtc, 4, mup_pk, 0)
    p.cord(mup_pk, 0, mup_ln, 0)

    mu_l = p.obj("*~ 1.4", 2, 1, ["signal"], 60, 470, 60)
    mu_r = p.obj("*~ 1.4", 2, 1, ["signal"], 160, 470, 60)
    p.cord(m_l, 0, mu_l, 0); p.cord(mup_ln, 0, mu_l, 1)
    p.cord(m_r, 0, mu_r, 0); p.cord(mup_ln, 0, mu_r, 1)

    # Master Drive (soft clip tanh~)
    drv_pk = p.obj("pack f 20.", 2, 1, [""], 700, 140, 72)
    drv_ln = p.obj("line~ 1.1", 2, 2, ["signal", "bang"], 700, 170, 72)
    p.cord(rtm, 0, drv_pk, 0)
    p.cord(drv_pk, 0, drv_ln, 0)

    dr_l = p.obj("*~ 1.1", 2, 1, ["signal"], 60, 502, 60)
    dr_r = p.obj("*~ 1.1", 2, 1, ["signal"], 160, 502, 60)
    th_l = p.obj("tanh~", 1, 1, ["signal"], 60, 530, 54)
    th_r = p.obj("tanh~", 1, 1, ["signal"], 160, 530, 54)
    p.cord(mu_l, 0, dr_l, 0); p.cord(drv_ln, 0, dr_l, 1); p.cord(dr_l, 0, th_l, 0)
    p.cord(mu_r, 0, dr_r, 0); p.cord(drv_ln, 0, dr_r, 1); p.cord(dr_r, 0, th_r, 0)

    # Master Volume + Hard Safety Clipper
    vol_pk = p.obj("pack f 20.", 2, 1, [""], 800, 140, 72)
    vol_ln = p.obj("line~ 0.8", 2, 2, ["signal", "bang"], 800, 170, 72)
    p.cord(rtm, 1, vol_pk, 0)
    p.cord(vol_pk, 0, vol_ln, 0)

    vl_l = p.obj("*~ 0.8", 2, 1, ["signal"], 60, 558, 60)
    vl_r = p.obj("*~ 0.8", 2, 1, ["signal"], 160, 558, 60)
    cp_l = p.obj("clip~ -0.98 0.98", 3, 1, ["signal"], 60, 586, 102)
    cp_r = p.obj("clip~ -0.98 0.98", 3, 1, ["signal"], 160, 586, 102)
    p.cord(th_l, 0, vl_l, 0); p.cord(vol_ln, 0, vl_l, 1); p.cord(vl_l, 0, cp_l, 0)
    p.cord(th_r, 0, vl_r, 0); p.cord(vol_ln, 0, vl_r, 1); p.cord(vl_r, 0, cp_r, 0)

    ol = p.obj("outlet", 1, 0, [], 60, 616, 48)
    or_ = p.obj("outlet", 1, 0, [], 160, 616, 48)
    p.cord(cp_l, 0, ol, 0)
    p.cord(cp_r, 0, or_, 0)

    return p


def build_root_patcher():
    """
    Top-level Max for Live Instrument (Presentation: 960 x 168 px — exact Ableton Live device strip!).
    """
    p = Patcher(width=1420, height=960, openinpresentation=1, devicewidth=960.0)

    # ------------------------------------------------------------------------
    # PRESENTATION UI (960 x 168 px)
    # Note: In Max .maxpat JSON, boxes[0] is frontmost; background panels MUST
    # have background=1 and sit at the end of boxes so they never cover controls.
    # ------------------------------------------------------------------------
    # 1. Left: OLED Display (jsui) [6, 7, 310, 154]
    oled = p.add_box({
        "maxclass": "jsui",
        "filename": "digitakt_ui.js",
        "jsarguments": [],
        "numinlets": 1,
        "numoutlets": 1,
        "outlettype": [""],
        "nofsaa": 0,
        "border": 0,
    }, x=40, y=520, w=200, h=80, pres_rect=[6, 7, 310, 154])

    # 2. Center: Page Selector (jsui) [324, 7, 172, 34]
    pages_ui = p.add_box({
        "maxclass": "jsui",
        "filename": "digitakt_pages_ui.js",
        "jsarguments": [],
        "numinlets": 1,
        "numoutlets": 1,
        "outlettype": [""],
        "nofsaa": 0,
        "border": 0,
    }, x=260, y=520, w=160, h=34, pres_rect=[324, 7, 172, 34])

    # 2b. Center: 8 Real Automatable live.dial Encoders (A..H) in 2 rows x 4
    dial_ids = []
    dial_labels = ["E1", "E2", "E3", "E4", "E5", "E6", "E7", "E8"]
    for i in range(8):
        col = i % 4
        row = i // 4
        px = 324 + col * 43
        py = 44 + row * 47
        d_id = p.add_box({
            "maxclass": "live.dial",
            "varname": f"enc_{i+1}",
            "numinlets": 1,
            "numoutlets": 2,
            "outlettype": ["", "float"],
            "parameter_enable": 1,
            "appearance": 0,
            "fontsize": 8.5,
            "textcolor": [0.85, 0.87, 0.92, 1.0],
            "activedialcolor": [1.0, 0.62, 0.16, 1.0],
            "activefgdialcolor": [1.0, 0.62, 0.16, 1.0],
            "needlecolor": [0.95, 0.96, 0.98, 1.0],
            "shownumber": 0,
            "saved_attribute_attributes": {
                "valueof": {
                    "parameter_longname": f"DigiM4L Encoder {i+1}",
                    "parameter_shortname": dial_labels[i],
                    "parameter_type": 0,
                    "parameter_mmin": 0.0,
                    "parameter_mmax": 1.0,
                    "parameter_unitstyle": 1,
                    "parameter_initial_enable": 1,
                    "parameter_initial": [0.5],
                }
            },
        }, x=320 + col * 52, y=630 + row * 56, w=44, h=46, pres_rect=[px, py, 42, 46])
        dial_ids.append(d_id)

    # 2c. Sample Drop Zone + LOAD button + BPM numbox [324, 140, 172, 21]
    p.comment("DROP SMP", x=40, y=684, w=70, h=14, pres_rect=[333, 143, 68, 15],
              fontsize=8.0, fontface=1, textcolor=[0.68, 0.72, 0.78, 1.0], ignoreclick=1)
    drop = p.add_box({
        "maxclass": "dropfile",
        "numinlets": 1,
        "numoutlets": 2,
        "outlettype": ["", ""],
        "types": ["WAVE", "AIFF", "MP3 ", "FLAC"],
        "bordercolor": [0.35, 0.37, 0.42, 1.0],
        "rounded": 3.0,
    }, x=40, y=660, w=110, h=22, pres_rect=[324, 140, 82, 21])

    load_btn = p.add_box({
        "maxclass": "live.text",
        "mode": 0,
        "text": "LOAD",
        "texton": "LOAD",
        "numinlets": 1,
        "numoutlets": 2,
        "outlettype": ["", ""],
        "parameter_enable": 0,
        "bgcolor": [0.16, 0.17, 0.20, 1.0],
        "activebgcolor": [0.32, 0.20, 0.05, 1.0],
        "textcolor": [0.90, 0.92, 0.96, 1.0],
        "bordercolor": [0.32, 0.34, 0.39, 1.0],
        "fontsize": 8.0,
    }, x=160, y=660, w=48, h=22, pres_rect=[409, 140, 42, 21])

    bpm_box = p.add_box({
        "maxclass": "live.numbox",
        "varname": "bpm_dial",
        "numinlets": 1,
        "numoutlets": 2,
        "outlettype": ["", "float"],
        "parameter_enable": 1,
        "bgcolor": [0.06, 0.065, 0.08, 1.0],
        "textcolor": [1.0, 0.62, 0.16, 1.0],
        "bordercolor": [0.28, 0.30, 0.35, 1.0],
        "fontsize": 9.0,
        "saved_attribute_attributes": {
            "valueof": {
                "parameter_longname": "DigiM4L BPM",
                "parameter_shortname": "BPM",
                "parameter_type": 0,
                "parameter_mmin": 30.0,
                "parameter_mmax": 300.0,
                "parameter_unitstyle": 0,
                "parameter_initial_enable": 1,
                "parameter_initial": [124.0],
            }
        },
    }, x=220, y=660, w=44, h=21, pres_rect=[454, 140, 42, 21])

    # 3. Right: Hardware Track/Mute + Transport + 16-Step Sequencer [504, 7, 450, 154]
    seq_ui = p.add_box({
        "maxclass": "jsui",
        "filename": "digitakt_seq_ui.js",
        "jsarguments": [],
        "numinlets": 1,
        "numoutlets": 1,
        "outlettype": [""],
        "nofsaa": 0,
        "border": 0,
    }, x=550, y=520, w=280, h=100, pres_rect=[504, 7, 450, 154])

    # ------------------------------------------------------------------------
    # ENGINE & INITIALIZATION
    # ------------------------------------------------------------------------
    thisdev = p.obj("live.thisdevice", 1, 3, ["bang", "int", "int"], 40, 60, 96)
    init_msg = p.msg("init", 40, 96, 42)
    p.cord(thisdev, 0, init_msg, 0)

    # Core JS engine (4 outlets: 0=voices, 1=fx/clock, 2=ui, 3=buffers)
    engine = p.obj("js digitakt_engine.js ---dt_b", 1, 4, ["", "", "", ""], 40, 200, 190)
    p.cord(init_msg, 0, engine, 0)

    # Persist entire Digitakt state in Ableton Live sets via pattr
    p.obj("pattr dt_state @autorestore 1", 1, 3, ["", "", ""], 280, 160, 195)

    # High-priority step clock metro
    m_run = p.obj("metro 121.", 2, 1, ["bang"], 40, 130, 82)
    step_msg = p.msg("step", 40, 160, 42)
    p.cord(m_run, 0, step_msg, 0)
    p.cord(step_msg, 0, engine, 0)

    # Smooth LFO + UI refresh metro (20 ms = 50 Hz)
    m_lfo = p.obj("metro 20 @active 1", 2, 1, ["bang"], 150, 130, 114)
    lfo_msg = p.msg("lfo_tick", 150, 160, 56)
    p.cord(m_lfo, 0, lfo_msg, 0)
    p.cord(lfo_msg, 0, engine, 0)
    # Also activate LFO metro on live.thisdevice
    lm_1 = p.msg("1", 150, 96, 24)
    p.cord(thisdev, 0, lm_1, 0)
    p.cord(lm_1, 0, m_lfo, 0)

    # MIDI Input (Drum Rack C1..G1 triggers T1..T8, C2+ plays active track chromatically!)
    min_ = p.obj("midiin", 1, 1, ["int"], 320, 60, 52)
    mp = p.obj("midiparse", 1, 7, ["", "", "", "", "", "", ""], 320, 92, 68)
    mp_note = p.obj("prepend midi_note", 1, 1, [""], 320, 124, 110)
    p.cord(min_, 0, mp, 0)
    p.cord(mp, 0, mp_note, 0)
    p.cord(mp_note, 0, engine, 0)

    # Ableton Live Transport Sync (live.path + live.observer)
    lp_msg = p.msg("path live_set", 480, 60, 88)
    lpath = p.obj("live.path", 1, 3, ["", "", ""], 480, 92, 64)
    lobs_play = p.obj("live.observer is_playing", 2, 2, ["", ""], 480, 126, 152)
    lobs_bpm = p.obj("live.observer tempo", 2, 2, ["", ""], 640, 126, 130)
    p_play = p.obj("prepend live_playing", 1, 1, [""], 480, 158, 120)
    p_bpm = p.obj("prepend live_tempo", 1, 1, [""], 640, 158, 112)
    p.cord(thisdev, 0, lp_msg, 0)
    p.cord(lp_msg, 0, lpath, 0)
    p.cord(lpath, 1, lobs_play, 1)
    p.cord(lpath, 1, lobs_bpm, 1)
    p.cord(lobs_play, 0, p_play, 0)
    p.cord(lobs_bpm, 0, p_bpm, 0)
    p.cord(p_play, 0, engine, 0)
    p.cord(p_bpm, 0, engine, 0)

    # Sample loading & BPM UI wiring
    prep_drop = p.obj("prepend drop_sample", 1, 1, [""], 40, 710, 126)
    p.cord(drop, 0, prep_drop, 0)
    p.cord(prep_drop, 0, engine, 0)

    odlg = p.obj("opendialog sound", 1, 2, ["", "bang"], 160, 688, 108)
    p.cord(load_btn, 0, odlg, 0)
    p.cord(odlg, 0, prep_drop, 0)

    bpm_prep = p.obj("prepend bpm", 1, 1, [""], 220, 710, 82)
    p.cord(bpm_box, 0, bpm_prep, 0)
    p.cord(bpm_prep, 0, engine, 0)

    # Connect UI widgets -> Engine
    p.cord(oled, 0, engine, 0)
    p.cord(pages_ui, 0, engine, 0)
    p.cord(seq_ui, 0, engine, 0)

    # Connect 8 live.dial encoders -> engine (dial_norm idx val)
    for i, d_id in enumerate(dial_ids):
        pr = p.obj(f"prepend dial_norm {i+1}", 1, 1, [""], 320 + (i % 4) * 116, 740 + (i // 4) * 28, 112)
        p.cord(d_id, 0, pr, 0)
        p.cord(pr, 0, engine, 0)

    # ------------------------------------------------------------------------
    # ENGINE OUTLET 2: UI STATE ROUTING
    # ------------------------------------------------------------------------
    rt_ui = p.obj("route ui seq pages dials", 1, 5, [""] * 5, 550, 260, 175)
    p.cord(engine, 2, rt_ui, 0)

    p.cord(rt_ui, 0, oled, 0)
    p.cord(rt_ui, 1, seq_ui, 0)
    p.cord(rt_ui, 2, pages_ui, 0)

    rt_dials = p.obj("route 1 2 3 4 5 6 7 8", 1, 9, [""] * 9, 640, 296, 160)
    p.cord(rt_ui, 3, rt_dials, 0)
    for i, d_id in enumerate(dial_ids):
        ps = p.obj("prepend set", 1, 1, [""], 640 + (i % 4) * 76, 332 + (i // 4) * 28, 72)
        p.cord(rt_dials, i, ps, 0)
        p.cord(ps, 0, d_id, 0)

    # ------------------------------------------------------------------------
    # ENGINE OUTLET 1: FX / CLOCK / SCHEDULER ROUTING
    # ------------------------------------------------------------------------
    rt_sys = p.obj("route dly rev comp mstr metro_ms run sched", 1, 8, [""] * 8, 250, 260, 270)
    p.cord(engine, 1, rt_sys, 0)

    p.cord(rt_sys, 4, m_run, 1)  # metro_ms
    p.cord(rt_sys, 5, m_run, 0)  # run (1/0)

    # High-priority micro-timing / retrig / swing scheduler via pipe 0
    sch_unp = p.obj("unpack i f", 1, 2, ["int", "float"], 440, 300, 72)
    sch_pipe = p.obj("pipe 0", 2, 1, ["int"], 440, 332, 54)
    sch_fire = p.obj("prepend fire_event", 1, 1, [""], 440, 362, 118)
    p.cord(rt_sys, 6, sch_unp, 0)
    p.cord(sch_unp, 1, sch_pipe, 1)  # delay_ms first (right-to-left)
    p.cord(sch_unp, 0, sch_pipe, 0)  # token id second
    p.cord(sch_pipe, 0, sch_fire, 0)
    p.cord(sch_fire, 0, engine, 0)

    # ------------------------------------------------------------------------
    # ENGINE OUTLET 3: SAMPLE BUFFERS (8 x buffer~ ---dt_b1..8, 2000ms mono)
    # ------------------------------------------------------------------------
    rt_buf = p.obj("route 1 2 3 4 5 6 7 8", 1, 9, [""] * 9, 980, 260, 160)
    p.cord(engine, 3, rt_buf, 0)
    for i in range(8):
        bf = p.obj(f"buffer~ ---dt_b{i+1} 2000 1", 1, 2, ["float", "bang"], 980, 300 + i * 28, 160)
        p.cord(rt_buf, i, bf, 0)

    # ------------------------------------------------------------------------
    # 8 EMBEDDED VOICE SUBPATCHERS + SUMMING BUSSES
    # ------------------------------------------------------------------------
    rt_v = p.obj("route 1 2 3 4 5 6 7 8", 1, 9, [""] * 9, 40, 300, 180)
    p.cord(engine, 0, rt_v, 0)

    bus_l = p.obj("+~ 0.", 2, 1, ["signal"], 40, 440, 56)
    bus_r = p.obj("+~ 0.", 2, 1, ["signal"], 110, 440, 56)
    bus_d = p.obj("+~ 0.", 2, 1, ["signal"], 190, 440, 56)
    bus_v = p.obj("+~ 0.", 2, 1, ["signal"], 270, 440, 56)

    for i in range(8):
        vp = build_voice_subpatcher(i + 1)
        vbox = p.subpatch(f"voice_{i+1}", vp, 1, 5,
                          ["signal", "signal", "signal", "signal", "float"],
                          40 + (i % 4) * 96, 344 + (i // 4) * 32, 86)
        p.cord(rt_v, i, vbox, 0)
        p.cord(vbox, 0, bus_l, 0)
        p.cord(vbox, 1, bus_r, 0)
        p.cord(vbox, 2, bus_d, 0)
        p.cord(vbox, 3, bus_v, 0)
        # Optional meter feedback
        mpk = p.obj(f"prepend meter_in {i+1}", 1, 1, [""], 1160, 300 + i * 28, 120)
        p.cord(vbox, 4, mpk, 0)
        p.cord(mpk, 0, engine, 0)

    # ------------------------------------------------------------------------
    # FX SEND BUSSES (DELAY -> REVERB -> MASTER COMP/LIMITER -> plugout~)
    # ------------------------------------------------------------------------
    dly_box = p.subpatch("fx_delay", build_delay_subpatcher(), 2, 3,
                         ["signal", "signal", "signal"], 190, 480, 90)
    p.cord(bus_d, 0, dly_box, 0)
    p.cord(rt_sys, 0, dly_box, 1)

    rev_in = p.obj("+~ 0.", 2, 1, ["signal"], 300, 480, 56)
    p.cord(bus_v, 0, rev_in, 0)
    p.cord(dly_box, 2, rev_in, 1)  # Delay -> Reverb send!

    rev_box = p.subpatch("fx_reverb", build_reverb_subpatcher(), 2, 2,
                         ["signal", "signal"], 370, 480, 90)
    p.cord(rev_in, 0, rev_box, 0)
    p.cord(rt_sys, 1, rev_box, 1)

    # Sum dry tracks + delay + reverb
    mix_l = p.obj("+~ 0.", 2, 1, ["signal"], 40, 560, 56)
    mix_r = p.obj("+~ 0.", 2, 1, ["signal"], 110, 560, 56)
    p.cord(bus_l, 0, mix_l, 0)
    p.cord(dly_box, 0, mix_l, 0)
    p.cord(rev_box, 0, mix_l, 0)
    p.cord(bus_r, 0, mix_r, 0)
    p.cord(dly_box, 1, mix_r, 0)
    p.cord(rev_box, 1, mix_r, 0)

    # Master Bus Compressor + Drive + Safety Clipper
    comp_box = p.subpatch("fx_comp_master", build_comp_master_subpatcher(), 4, 2,
                          ["signal", "signal"], 40, 600, 128)
    p.cord(mix_l, 0, comp_box, 0)
    p.cord(mix_r, 0, comp_box, 1)
    p.cord(rt_sys, 2, comp_box, 2)
    p.cord(rt_sys, 3, comp_box, 3)

    # M4L Stereo Output
    pout = p.obj("plugout~", 2, 2, ["signal", "signal"], 40, 636, 70)
    p.cord(comp_box, 0, pout, 0)
    p.cord(comp_box, 1, pout, 1)

    # Reference plugin~ (required/good convention in Live instruments)
    p.obj("plugin~", 2, 2, ["signal", "signal"], 130, 636, 62)

    # Background chassis panel — placed LAST with background=1 and ignoreclick=1
    # so it always stays strictly behind every foreground control.
    p.add_box({
        "maxclass": "panel",
        "numinlets": 1,
        "numoutlets": 0,
        "outlettype": [],
        "background": 1,
        "ignoreclick": 1,
        "bgfillcolor": {
            "type": "color",
            "color": [0.075, 0.078, 0.09, 1.0],
            "color1": [0.075, 0.078, 0.09, 1.0],
            "color2": [0.075, 0.078, 0.09, 1.0],
            "angle": 270.0,
            "proportion": 0.5,
            "autogradient": 0.0,
        },
        "border": 1,
        "bordercolor": [0.22, 0.23, 0.27, 1.0],
        "rounded": 6,
    }, x=15, y=15, w=120, h=30, pres_rect=[0, 0, 960, 168])

    return p


def write_amxd(json_bytes, out_path, dev_type=b"iiii"):
    """
    Package a Max patcher JSON payload into an unfrozen Ableton Max for Live (.amxd) binary.
    Device types: b"iiii" (Instrument), b"aaaa" (Audio Effect), b"mmmm" (MIDI Effect).
    """
    header = (
        b"ampf" + struct.pack("<I", 4) + dev_type +
        b"meta" + struct.pack("<I", 4) + struct.pack("<I", 0) +
        b"ptch" + struct.pack("<I", len(json_bytes))
    )
    with open(out_path, "wb") as f:
        f.write(header + json_bytes)


def main():
    root = build_root_patcher()
    root.validate("root")
    patch_dict = {"patcher": root.to_dict(is_root=True)}
    json_str = json.dumps(patch_dict, indent="\t") + "\n"
    json_bytes = json_str.encode("utf-8")

    maxpat_path = os.path.join(OUT_DIR, "DigiM4L.maxpat")
    amxd_path = os.path.join(OUT_DIR, "DigiM4L.amxd")

    with open(maxpat_path, "wb") as f:
        f.write(json_bytes)
    write_amxd(json_bytes, amxd_path, b"iiii")

    print(f"OK: Validated patcher graph recursively.")
    print(f"Wrote {maxpat_path} ({len(json_bytes):,} bytes)")
    print(f"Wrote {amxd_path} ({os.path.getsize(amxd_path):,} bytes)")


if __name__ == "__main__":
    main()
