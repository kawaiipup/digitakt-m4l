# DigiM4L — Elektron Digitakt-Inspired Max for Live Instrument

A self-contained **8-track sampler, 64-step Elektron-style sequencer, P-lock engine, LFO modulator, and send/master FX suite** packaged as a Max for Live Instrument (`.amxd`) sized to fit Ableton Live's **960 × 168 px** device strip.

## Files

- `DigiM4L.amxd` — Ready-to-load Max for Live Instrument (`ampf`/`iiii` binary wrapper)
- `DigiM4L.maxpat` — Plain JSON Max patcher source (identical patcher graph)
- `digitakt_engine.js` — Sequencer, P-locks, trig conditions, retrigs, LFOs, starter kit synth, state save/restore
- `digitakt_ui.js` — OLED display (`jsui` / `mgraphics`) with waveform, SVF filter, AMP A-H-D, LFO, delay, reverb & compressor visualizers
- `digitakt_seq_ui.js` — Hardware transport, pattern selector, track/mute matrix & 16 backlit step sequencer keys
- `digitakt_pages_ui.js` — 8-page hardware selector (`TRIG`, `SRC`, `FLTR`, `AMP`, `LFO`, `DEL`, `REV`, `COMP`)
- `build_digim4l.py` — Reproducible generator script that builds & validates both `.maxpat` and `.amxd`

## Quick Start

1. Keep `DigiM4L.amxd` and all four `.js` files together in the same folder.
2. Drag **`DigiM4L.amxd`** onto a MIDI track in Ableton Live (Live 10 / 11 / 12, Max 8 / 9).
3. On load, DigiM4L synthesizes a punchy **8-sound starter kit** (`BD`, `SD`, `CP`, `CH`, `OH`, `RS`, `CB`, `BS`) and loads **3 demo patterns (`A01`–`A03`)**.
4. Click **PLAY** in the device toolbar (or click the **INT** button in the top-right corner of the OLED header to toggle **SYNC** and follow Ableton Live's transport & BPM).
5. *(Optional)* To turn DigiM4L into a single standalone `.amxd` you can move anywhere, click the **Edit in Max** button and click the **Freeze** snowflake icon in the Max toolbar, then save.

## Key Features

### 8 Sample Tracks (`T1`–`T8`)
- Independent **per-track playback length** (`1`–`64` steps) and **clock scale** (`1/4x`, `1/2x`, `3/4x`, `1x`, `3/2x`, `2x`) for polymetric & polyrhythmic grooves.
- **Drag & drop** `.wav` / `.aiff` / `.mp3` / `.flac` onto the **DROP SMP** zone (or click **LOAD**) to replace the active track's sample slot (`S1`–`S8`).
- Any track can select any of the 8 loaded sample slots (`SRC -> SLOT`).
- **Play modes**: `FWD`, `REV`, `FWD.L`, `REV.L` with start/end/loop points and ±24 semitone tuning.
- **Per-track DSP**: Overdrive (`tanh~`), multimode `svf~` filter (`LP`, `BP`, `HP`) with AD envelope, A-H-D amp envelope, equal-power stereo pan, Delay & Reverb sends, and per-track peak meter.

### Elektron-Style Sequencer
- **16 pattern slots (`A01`–`A16`)** with **Copy / Paste / Clear Track** (`Shift+CLR` clears full pattern), **Randomize (`RND`)**, and **Euclidean Generator (`EUC`)**.
- **Parameter Locks (P-Locks)**:
  - Toggle **LOCK** (or **Shift+Click** any step key) to select a step.
  - Turn any of the **8 encoders (`E1`–`E8`)** or drag any OLED parameter cell directly. Locked parameters glow **amber** and the step LED turns amber.
  - **Double-click** (or Alt/Cmd-click) an OLED parameter cell to clear that lock.
- **Conditional Trigs & Probability**: `1–100%` probability plus `1:2`, `2:2`, `1:3`, `2:3`, `3:3`, `1:4`, `2:4`, `3:4`, `4:4`, `PRE`, `!PRE`, `NEI`, `!NEI`, `1ST`, `!1ST`.
- **Micro-timing** (`-23` to `+23` ticks) and **Retrig / Ratchet** (`1–8` hits at `1/4`–`1/32` rates with velocity decay).
- **LFO per track**: `TRI`, `SIN`, `SQR`, `SAW`, `EXP`, `RMP`, `RND` waveforms; `FREE`, `TRIG`, `HOLD`, `ONE`, `HALF` modes; tempo multiplier, fade in/out, and 10 destinations (`TUNE`, `STRT`, `LEN`, `FLTR`, `RES`, `PAN`, `VOL`, `OD`, `DLY`, `REV`).

### MIDI Input
- **`C1`–`G1` (MIDI notes 36–43)**: Trigger tracks `T1`–`T8` directly (Ableton Drum Rack layout).
- **`C2`–`C6` (MIDI notes 48–96)**: Play the currently selected track **chromatically** (Digitakt Chromatic Mode).
- Enable **REC** while playing to live-record incoming MIDI hits into the active pattern.

### Send FX & Master Bus
- **`DEL` — Saturator Ping-Pong Delay**: Tempo-synced stereo ping-pong `tapin~`/`tapout~` delay with feedback `tanh~` saturation, feedback `HPF`/`LPF`, width offset, and Delay→Reverb send.
- **`REV` — Stereo Algorithmic Reverb**: Pre-delay + 4 parallel damped comb loops per side + 2 series `allpass~` diffusers.
- **`COMP` — Master Bus Compressor & Overdrive**: Stereo-linked feed-forward compressor with parallel Dry/Wet mix, makeup gain, soft `tanh~` master drive, and `±0.98` hard safety limiter.

## Rebuilding

```powershell
py build_digim4l.py
```

The builder validates every box ID, subpatcher graph, inlet/outlet index, and `.amxd` chunk header automatically.
