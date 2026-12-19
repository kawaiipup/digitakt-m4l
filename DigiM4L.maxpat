{
	"patcher": {
		"fileversion": 1,
		"appversion": {
			"major": 8,
			"minor": 6,
			"revision": 0,
			"architecture": "x64",
			"modernui": 1
		},
		"classnamespace": "box",
		"rect": [
			60.0,
			60.0,
			1420.0,
			960.0
		],
		"bglocked": 0,
		"openinpresentation": 1,
		"default_fontsize": 11.0,
		"default_fontface": 0,
		"default_fontname": "Arial",
		"gridonopen": 1,
		"gridsize": [
			15.0,
			15.0
		],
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
		"devicewidth": 960.0,
		"description": "DigiM4L \u2014 Elektron Digitakt-inspired 8-track sampler, step sequencer, P-locks & FX",
		"digest": "8-track Digitakt-style sampler & sequencer",
		"tags": "digitakt sampler sequencer drum machine m4l",
		"style": "",
		"subpatcher_template": "",
		"assistshowspatchername": 0,
		"boxes": [
			{
				"box": {
					"maxclass": "jsui",
					"filename": "digitakt_ui.js",
					"jsarguments": [],
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"nofsaa": 0,
					"border": 0,
					"id": "obj-1",
					"patching_rect": [
						40.0,
						520.0,
						200.0,
						80.0
					],
					"presentation": 1,
					"presentation_rect": [
						6.0,
						7.0,
						310.0,
						154.0
					]
				}
			},
			{
				"box": {
					"maxclass": "jsui",
					"filename": "digitakt_pages_ui.js",
					"jsarguments": [],
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"nofsaa": 0,
					"border": 0,
					"id": "obj-2",
					"patching_rect": [
						260.0,
						520.0,
						160.0,
						34.0
					],
					"presentation": 1,
					"presentation_rect": [
						324.0,
						7.0,
						172.0,
						34.0
					]
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"varname": "enc_1",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"appearance": 0,
					"fontsize": 8.5,
					"textcolor": [
						0.85,
						0.87,
						0.92,
						1.0
					],
					"activedialcolor": [
						1.0,
						0.62,
						0.16,
						1.0
					],
					"activefgdialcolor": [
						1.0,
						0.62,
						0.16,
						1.0
					],
					"needlecolor": [
						0.95,
						0.96,
						0.98,
						1.0
					],
					"shownumber": 0,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "DigiM4L Encoder 1",
							"parameter_shortname": "E1",
							"parameter_type": 0,
							"parameter_mmin": 0.0,
							"parameter_mmax": 1.0,
							"parameter_unitstyle": 1,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.5
							]
						}
					},
					"id": "obj-3",
					"patching_rect": [
						320.0,
						630.0,
						44.0,
						46.0
					],
					"presentation": 1,
					"presentation_rect": [
						324.0,
						44.0,
						42.0,
						46.0
					]
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"varname": "enc_2",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"appearance": 0,
					"fontsize": 8.5,
					"textcolor": [
						0.85,
						0.87,
						0.92,
						1.0
					],
					"activedialcolor": [
						1.0,
						0.62,
						0.16,
						1.0
					],
					"activefgdialcolor": [
						1.0,
						0.62,
						0.16,
						1.0
					],
					"needlecolor": [
						0.95,
						0.96,
						0.98,
						1.0
					],
					"shownumber": 0,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "DigiM4L Encoder 2",
							"parameter_shortname": "E2",
							"parameter_type": 0,
							"parameter_mmin": 0.0,
							"parameter_mmax": 1.0,
							"parameter_unitstyle": 1,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.5
							]
						}
					},
					"id": "obj-4",
					"patching_rect": [
						372.0,
						630.0,
						44.0,
						46.0
					],
					"presentation": 1,
					"presentation_rect": [
						367.0,
						44.0,
						42.0,
						46.0
					]
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"varname": "enc_3",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"appearance": 0,
					"fontsize": 8.5,
					"textcolor": [
						0.85,
						0.87,
						0.92,
						1.0
					],
					"activedialcolor": [
						1.0,
						0.62,
						0.16,
						1.0
					],
					"activefgdialcolor": [
						1.0,
						0.62,
						0.16,
						1.0
					],
					"needlecolor": [
						0.95,
						0.96,
						0.98,
						1.0
					],
					"shownumber": 0,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "DigiM4L Encoder 3",
							"parameter_shortname": "E3",
							"parameter_type": 0,
							"parameter_mmin": 0.0,
							"parameter_mmax": 1.0,
							"parameter_unitstyle": 1,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.5
							]
						}
					},
					"id": "obj-5",
					"patching_rect": [
						424.0,
						630.0,
						44.0,
						46.0
					],
					"presentation": 1,
					"presentation_rect": [
						410.0,
						44.0,
						42.0,
						46.0
					]
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"varname": "enc_4",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"appearance": 0,
					"fontsize": 8.5,
					"textcolor": [
						0.85,
						0.87,
						0.92,
						1.0
					],
					"activedialcolor": [
						1.0,
						0.62,
						0.16,
						1.0
					],
					"activefgdialcolor": [
						1.0,
						0.62,
						0.16,
						1.0
					],
					"needlecolor": [
						0.95,
						0.96,
						0.98,
						1.0
					],
					"shownumber": 0,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "DigiM4L Encoder 4",
							"parameter_shortname": "E4",
							"parameter_type": 0,
							"parameter_mmin": 0.0,
							"parameter_mmax": 1.0,
							"parameter_unitstyle": 1,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.5
							]
						}
					},
					"id": "obj-6",
					"patching_rect": [
						476.0,
						630.0,
						44.0,
						46.0
					],
					"presentation": 1,
					"presentation_rect": [
						453.0,
						44.0,
						42.0,
						46.0
					]
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"varname": "enc_5",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"appearance": 0,
					"fontsize": 8.5,
					"textcolor": [
						0.85,
						0.87,
						0.92,
						1.0
					],
					"activedialcolor": [
						1.0,
						0.62,
						0.16,
						1.0
					],
					"activefgdialcolor": [
						1.0,
						0.62,
						0.16,
						1.0
					],
					"needlecolor": [
						0.95,
						0.96,
						0.98,
						1.0
					],
					"shownumber": 0,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "DigiM4L Encoder 5",
							"parameter_shortname": "E5",
							"parameter_type": 0,
							"parameter_mmin": 0.0,
							"parameter_mmax": 1.0,
							"parameter_unitstyle": 1,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.5
							]
						}
					},
					"id": "obj-7",
					"patching_rect": [
						320.0,
						686.0,
						44.0,
						46.0
					],
					"presentation": 1,
					"presentation_rect": [
						324.0,
						91.0,
						42.0,
						46.0
					]
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"varname": "enc_6",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"appearance": 0,
					"fontsize": 8.5,
					"textcolor": [
						0.85,
						0.87,
						0.92,
						1.0
					],
					"activedialcolor": [
						1.0,
						0.62,
						0.16,
						1.0
					],
					"activefgdialcolor": [
						1.0,
						0.62,
						0.16,
						1.0
					],
					"needlecolor": [
						0.95,
						0.96,
						0.98,
						1.0
					],
					"shownumber": 0,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "DigiM4L Encoder 6",
							"parameter_shortname": "E6",
							"parameter_type": 0,
							"parameter_mmin": 0.0,
							"parameter_mmax": 1.0,
							"parameter_unitstyle": 1,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.5
							]
						}
					},
					"id": "obj-8",
					"patching_rect": [
						372.0,
						686.0,
						44.0,
						46.0
					],
					"presentation": 1,
					"presentation_rect": [
						367.0,
						91.0,
						42.0,
						46.0
					]
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"varname": "enc_7",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"appearance": 0,
					"fontsize": 8.5,
					"textcolor": [
						0.85,
						0.87,
						0.92,
						1.0
					],
					"activedialcolor": [
						1.0,
						0.62,
						0.16,
						1.0
					],
					"activefgdialcolor": [
						1.0,
						0.62,
						0.16,
						1.0
					],
					"needlecolor": [
						0.95,
						0.96,
						0.98,
						1.0
					],
					"shownumber": 0,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "DigiM4L Encoder 7",
							"parameter_shortname": "E7",
							"parameter_type": 0,
							"parameter_mmin": 0.0,
							"parameter_mmax": 1.0,
							"parameter_unitstyle": 1,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.5
							]
						}
					},
					"id": "obj-9",
					"patching_rect": [
						424.0,
						686.0,
						44.0,
						46.0
					],
					"presentation": 1,
					"presentation_rect": [
						410.0,
						91.0,
						42.0,
						46.0
					]
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"varname": "enc_8",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"appearance": 0,
					"fontsize": 8.5,
					"textcolor": [
						0.85,
						0.87,
						0.92,
						1.0
					],
					"activedialcolor": [
						1.0,
						0.62,
						0.16,
						1.0
					],
					"activefgdialcolor": [
						1.0,
						0.62,
						0.16,
						1.0
					],
					"needlecolor": [
						0.95,
						0.96,
						0.98,
						1.0
					],
					"shownumber": 0,
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "DigiM4L Encoder 8",
							"parameter_shortname": "E8",
							"parameter_type": 0,
							"parameter_mmin": 0.0,
							"parameter_mmax": 1.0,
							"parameter_unitstyle": 1,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.5
							]
						}
					},
					"id": "obj-10",
					"patching_rect": [
						476.0,
						686.0,
						44.0,
						46.0
					],
					"presentation": 1,
					"presentation_rect": [
						453.0,
						91.0,
						42.0,
						46.0
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "DROP SMP",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"fontsize": 8.0,
					"fontface": 1,
					"textcolor": [
						0.68,
						0.72,
						0.78,
						1.0
					],
					"ignoreclick": 1,
					"id": "obj-11",
					"patching_rect": [
						40.0,
						684.0,
						70.0,
						14.0
					],
					"presentation": 1,
					"presentation_rect": [
						333.0,
						143.0,
						68.0,
						15.0
					]
				}
			},
			{
				"box": {
					"maxclass": "dropfile",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"types": [
						"WAVE",
						"AIFF",
						"MP3 ",
						"FLAC"
					],
					"bordercolor": [
						0.35,
						0.37,
						0.42,
						1.0
					],
					"rounded": 3.0,
					"id": "obj-12",
					"patching_rect": [
						40.0,
						660.0,
						110.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						324.0,
						140.0,
						82.0,
						21.0
					]
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"mode": 0,
					"text": "LOAD",
					"texton": "LOAD",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 0,
					"bgcolor": [
						0.16,
						0.17,
						0.2,
						1.0
					],
					"activebgcolor": [
						0.32,
						0.2,
						0.05,
						1.0
					],
					"textcolor": [
						0.9,
						0.92,
						0.96,
						1.0
					],
					"bordercolor": [
						0.32,
						0.34,
						0.39,
						1.0
					],
					"fontsize": 8.0,
					"id": "obj-13",
					"patching_rect": [
						160.0,
						660.0,
						48.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						409.0,
						140.0,
						42.0,
						21.0
					]
				}
			},
			{
				"box": {
					"maxclass": "live.numbox",
					"varname": "bpm_dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"bgcolor": [
						0.06,
						0.065,
						0.08,
						1.0
					],
					"textcolor": [
						1.0,
						0.62,
						0.16,
						1.0
					],
					"bordercolor": [
						0.28,
						0.3,
						0.35,
						1.0
					],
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
							"parameter_initial": [
								124.0
							]
						}
					},
					"id": "obj-14",
					"patching_rect": [
						220.0,
						660.0,
						44.0,
						21.0
					],
					"presentation": 1,
					"presentation_rect": [
						454.0,
						140.0,
						42.0,
						21.0
					]
				}
			},
			{
				"box": {
					"maxclass": "jsui",
					"filename": "digitakt_seq_ui.js",
					"jsarguments": [],
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"nofsaa": 0,
					"border": 0,
					"id": "obj-15",
					"patching_rect": [
						550.0,
						520.0,
						280.0,
						100.0
					],
					"presentation": 1,
					"presentation_rect": [
						504.0,
						7.0,
						450.0,
						154.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "live.thisdevice",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"bang",
						"int",
						"int"
					],
					"id": "obj-16",
					"patching_rect": [
						40.0,
						60.0,
						96.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "init",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-17",
					"patching_rect": [
						40.0,
						96.0,
						42.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "js digitakt_engine.js ---dt_b",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"",
						"",
						"",
						""
					],
					"id": "obj-18",
					"patching_rect": [
						40.0,
						200.0,
						190.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "pattr dt_state @autorestore 1",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"id": "obj-19",
					"patching_rect": [
						280.0,
						160.0,
						195.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "metro 121.",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"id": "obj-20",
					"patching_rect": [
						40.0,
						130.0,
						82.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "step",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-21",
					"patching_rect": [
						40.0,
						160.0,
						42.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "metro 20 @active 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"id": "obj-22",
					"patching_rect": [
						150.0,
						130.0,
						114.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "lfo_tick",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-23",
					"patching_rect": [
						150.0,
						160.0,
						56.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-24",
					"patching_rect": [
						150.0,
						96.0,
						24.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "midiin",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"id": "obj-25",
					"patching_rect": [
						320.0,
						60.0,
						52.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "midiparse",
					"numinlets": 1,
					"numoutlets": 7,
					"outlettype": [
						"",
						"",
						"",
						"",
						"",
						"",
						""
					],
					"id": "obj-26",
					"patching_rect": [
						320.0,
						92.0,
						68.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend midi_note",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-27",
					"patching_rect": [
						320.0,
						124.0,
						110.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "path live_set",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-28",
					"patching_rect": [
						480.0,
						60.0,
						88.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "live.path",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"id": "obj-29",
					"patching_rect": [
						480.0,
						92.0,
						64.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "live.observer is_playing",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"id": "obj-30",
					"patching_rect": [
						480.0,
						126.0,
						152.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "live.observer tempo",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"id": "obj-31",
					"patching_rect": [
						640.0,
						126.0,
						130.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend live_playing",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-32",
					"patching_rect": [
						480.0,
						158.0,
						120.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend live_tempo",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-33",
					"patching_rect": [
						640.0,
						158.0,
						112.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend drop_sample",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-34",
					"patching_rect": [
						40.0,
						710.0,
						126.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "opendialog sound",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"id": "obj-35",
					"patching_rect": [
						160.0,
						688.0,
						108.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend bpm",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-36",
					"patching_rect": [
						220.0,
						710.0,
						82.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend dial_norm 1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-37",
					"patching_rect": [
						320.0,
						740.0,
						112.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend dial_norm 2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-38",
					"patching_rect": [
						436.0,
						740.0,
						112.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend dial_norm 3",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-39",
					"patching_rect": [
						552.0,
						740.0,
						112.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend dial_norm 4",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-40",
					"patching_rect": [
						668.0,
						740.0,
						112.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend dial_norm 5",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-41",
					"patching_rect": [
						320.0,
						768.0,
						112.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend dial_norm 6",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-42",
					"patching_rect": [
						436.0,
						768.0,
						112.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend dial_norm 7",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-43",
					"patching_rect": [
						552.0,
						768.0,
						112.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend dial_norm 8",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-44",
					"patching_rect": [
						668.0,
						768.0,
						112.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route ui seq pages dials",
					"numinlets": 1,
					"numoutlets": 5,
					"outlettype": [
						"",
						"",
						"",
						"",
						""
					],
					"id": "obj-45",
					"patching_rect": [
						550.0,
						260.0,
						175.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route 1 2 3 4 5 6 7 8",
					"numinlets": 1,
					"numoutlets": 9,
					"outlettype": [
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						""
					],
					"id": "obj-46",
					"patching_rect": [
						640.0,
						296.0,
						160.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-47",
					"patching_rect": [
						640.0,
						332.0,
						72.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-48",
					"patching_rect": [
						716.0,
						332.0,
						72.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-49",
					"patching_rect": [
						792.0,
						332.0,
						72.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-50",
					"patching_rect": [
						868.0,
						332.0,
						72.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-51",
					"patching_rect": [
						640.0,
						360.0,
						72.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-52",
					"patching_rect": [
						716.0,
						360.0,
						72.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-53",
					"patching_rect": [
						792.0,
						360.0,
						72.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-54",
					"patching_rect": [
						868.0,
						360.0,
						72.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route dly rev comp mstr metro_ms run sched",
					"numinlets": 1,
					"numoutlets": 8,
					"outlettype": [
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						""
					],
					"id": "obj-55",
					"patching_rect": [
						250.0,
						260.0,
						270.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "unpack i f",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"float"
					],
					"id": "obj-56",
					"patching_rect": [
						440.0,
						300.0,
						72.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "pipe 0",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"id": "obj-57",
					"patching_rect": [
						440.0,
						332.0,
						54.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend fire_event",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-58",
					"patching_rect": [
						440.0,
						362.0,
						118.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route 1 2 3 4 5 6 7 8",
					"numinlets": 1,
					"numoutlets": 9,
					"outlettype": [
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						""
					],
					"id": "obj-59",
					"patching_rect": [
						980.0,
						260.0,
						160.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "buffer~ ---dt_b1 2000 1",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"float",
						"bang"
					],
					"id": "obj-60",
					"patching_rect": [
						980.0,
						300.0,
						160.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "buffer~ ---dt_b2 2000 1",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"float",
						"bang"
					],
					"id": "obj-61",
					"patching_rect": [
						980.0,
						328.0,
						160.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "buffer~ ---dt_b3 2000 1",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"float",
						"bang"
					],
					"id": "obj-62",
					"patching_rect": [
						980.0,
						356.0,
						160.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "buffer~ ---dt_b4 2000 1",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"float",
						"bang"
					],
					"id": "obj-63",
					"patching_rect": [
						980.0,
						384.0,
						160.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "buffer~ ---dt_b5 2000 1",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"float",
						"bang"
					],
					"id": "obj-64",
					"patching_rect": [
						980.0,
						412.0,
						160.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "buffer~ ---dt_b6 2000 1",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"float",
						"bang"
					],
					"id": "obj-65",
					"patching_rect": [
						980.0,
						440.0,
						160.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "buffer~ ---dt_b7 2000 1",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"float",
						"bang"
					],
					"id": "obj-66",
					"patching_rect": [
						980.0,
						468.0,
						160.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "buffer~ ---dt_b8 2000 1",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"float",
						"bang"
					],
					"id": "obj-67",
					"patching_rect": [
						980.0,
						496.0,
						160.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route 1 2 3 4 5 6 7 8",
					"numinlets": 1,
					"numoutlets": 9,
					"outlettype": [
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						""
					],
					"id": "obj-68",
					"patching_rect": [
						40.0,
						300.0,
						180.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "+~ 0.",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"id": "obj-69",
					"patching_rect": [
						40.0,
						440.0,
						56.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "+~ 0.",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"id": "obj-70",
					"patching_rect": [
						110.0,
						440.0,
						56.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "+~ 0.",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"id": "obj-71",
					"patching_rect": [
						190.0,
						440.0,
						56.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "+~ 0.",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"id": "obj-72",
					"patching_rect": [
						270.0,
						440.0,
						56.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "p voice_1",
					"numinlets": 1,
					"numoutlets": 5,
					"outlettype": [
						"signal",
						"signal",
						"signal",
						"signal",
						"float"
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 8,
							"minor": 6,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "box",
						"rect": [
							60.0,
							60.0,
							1180.0,
							760.0
						],
						"bglocked": 0,
						"openinpresentation": 0,
						"default_fontsize": 11.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridonopen": 1,
						"gridsize": [
							15.0,
							15.0
						],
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
						"devicewidth": 0.0,
						"description": "DigiM4L \u2014 Elektron Digitakt-inspired 8-track sampler, step sequencer, P-locks & FX",
						"digest": "8-track Digitakt-style sampler & sequencer",
						"tags": "digitakt sampler sequencer drum machine m4l",
						"style": "",
						"subpatcher_template": "",
						"assistshowspatchername": 0,
						"boxes": [
							{
								"box": {
									"maxclass": "newobj",
									"text": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-1",
									"patching_rect": [
										40.0,
										20.0,
										44.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "route trig p_vol p_pan p_frq p_res p_dly p_rev p_od",
									"numinlets": 1,
									"numoutlets": 9,
									"outlettype": [
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										""
									],
									"id": "obj-2",
									"patching_rect": [
										40.0,
										56.0,
										360.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "unpack s f f f f i i f f f f f i f f f f f f f f",
									"numinlets": 1,
									"numoutlets": 21,
									"outlettype": [
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										""
									],
									"id": "obj-3",
									"patching_rect": [
										40.0,
										96.0,
										480.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "t b s",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"bang",
										""
									],
									"id": "obj-4",
									"patching_rect": [
										40.0,
										136.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "set $1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-5",
									"patching_rect": [
										80.0,
										174.0,
										58.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "sig~ 1.",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-6",
									"patching_rect": [
										150.0,
										220.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-7",
									"patching_rect": [
										190.0,
										152.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 500.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-8",
									"patching_rect": [
										245.0,
										152.0,
										54.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "< 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"int"
									],
									"id": "obj-9",
									"patching_rect": [
										150.0,
										152.0,
										42.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "gate 2 1",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"id": "obj-10",
									"patching_rect": [
										150.0,
										184.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+ 1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"int"
									],
									"id": "obj-11",
									"patching_rect": [
										108.0,
										176.0,
										38.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "groove~ ---dt_b1 @loopinterp 1",
									"numinlets": 3,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"signal"
									],
									"id": "obj-12",
									"patching_rect": [
										140.0,
										270.0,
										210.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "loop $1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-13",
									"patching_rect": [
										300.0,
										210.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "loadmess 0.",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-14",
									"patching_rect": [
										300.0,
										240.0,
										82.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-15",
									"patching_rect": [
										420.0,
										220.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 1.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-16",
									"patching_rect": [
										420.0,
										250.0,
										64.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 1.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-17",
									"patching_rect": [
										140.0,
										316.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tanh~",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-18",
									"patching_rect": [
										140.0,
										346.0,
										54.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.78",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-19",
									"patching_rect": [
										140.0,
										376.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-20",
									"patching_rect": [
										520.0,
										152.0,
										44.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "gate 1 1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-21",
									"patching_rect": [
										470.0,
										126.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f f f",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-22",
									"patching_rect": [
										520.0,
										188.0,
										76.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "0., $1 $2 0. $3",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-23",
									"patching_rect": [
										520.0,
										218.0,
										102.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-24",
									"patching_rect": [
										520.0,
										248.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-25",
									"patching_rect": [
										640.0,
										188.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 12000.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-26",
									"patching_rect": [
										640.0,
										220.0,
										86.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-27",
									"patching_rect": [
										590.0,
										290.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "clip~ 25. 18000.",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-28",
									"patching_rect": [
										590.0,
										322.0,
										102.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-29",
									"patching_rect": [
										735.0,
										188.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.1",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-30",
									"patching_rect": [
										735.0,
										220.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "svf~ 12000. 0.1",
									"numinlets": 3,
									"numoutlets": 4,
									"outlettype": [
										"signal",
										"signal",
										"signal",
										"signal"
									],
									"id": "obj-31",
									"patching_rect": [
										140.0,
										416.0,
										130.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "selector~ 3 1",
									"numinlets": 4,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-32",
									"patching_rect": [
										140.0,
										456.0,
										106.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 1.5",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-33",
									"patching_rect": [
										830.0,
										126.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f f f",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-34",
									"patching_rect": [
										830.0,
										156.0,
										76.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "0., 1. $1 1. $2 0. $3",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-35",
									"patching_rect": [
										830.0,
										190.0,
										134.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-36",
									"patching_rect": [
										830.0,
										224.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-37",
									"patching_rect": [
										140.0,
										496.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-38",
									"patching_rect": [
										940.0,
										260.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.8",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-39",
									"patching_rect": [
										940.0,
										290.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.8",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-40",
									"patching_rect": [
										140.0,
										530.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "expr cos(($f1 + 1.) * 0.785398)",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-41",
									"patching_rect": [
										340.0,
										440.0,
										178.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "expr sin(($f1 + 1.) * 0.785398)",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-42",
									"patching_rect": [
										530.0,
										440.0,
										178.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-43",
									"patching_rect": [
										340.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-44",
									"patching_rect": [
										530.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.707",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-45",
									"patching_rect": [
										340.0,
										500.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.707",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-46",
									"patching_rect": [
										530.0,
										500.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.707",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-47",
									"patching_rect": [
										140.0,
										576.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.707",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-48",
									"patching_rect": [
										220.0,
										576.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-49",
									"patching_rect": [
										730.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-50",
									"patching_rect": [
										840.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-51",
									"patching_rect": [
										730.0,
										500.0,
										64.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-52",
									"patching_rect": [
										840.0,
										500.0,
										64.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-53",
									"patching_rect": [
										340.0,
										576.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-54",
									"patching_rect": [
										420.0,
										576.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "peakamp~ 80",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-55",
									"patching_rect": [
										520.0,
										576.0,
										86.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-56",
									"patching_rect": [
										140.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-57",
									"patching_rect": [
										220.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-58",
									"patching_rect": [
										340.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-59",
									"patching_rect": [
										420.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-60",
									"patching_rect": [
										520.0,
										632.0,
										48.0,
										22.0
									]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-1",
										0
									],
									"destination": [
										"obj-2",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										0
									],
									"destination": [
										"obj-4",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										1
									],
									"destination": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										2
									],
									"destination": [
										"obj-7",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										3
									],
									"destination": [
										"obj-8",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										1
									],
									"destination": [
										"obj-9",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-9",
										0
									],
									"destination": [
										"obj-11",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-11",
										0
									],
									"destination": [
										"obj-10",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-10",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										0
									],
									"destination": [
										"obj-7",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										1
									],
									"destination": [
										"obj-8",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-5",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-6",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-7",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-8",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										2
									],
									"destination": [
										"obj-12",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										3
									],
									"destination": [
										"obj-12",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										5
									],
									"destination": [
										"obj-13",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-13",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-14",
										0
									],
									"destination": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										16
									],
									"destination": [
										"obj-15",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										7
									],
									"destination": [
										"obj-15",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-15",
										0
									],
									"destination": [
										"obj-16",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-12",
										0
									],
									"destination": [
										"obj-17",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-16",
										0
									],
									"destination": [
										"obj-17",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-17",
										0
									],
									"destination": [
										"obj-18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-18",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										9
									],
									"destination": [
										"obj-20",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										12
									],
									"destination": [
										"obj-21",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-21",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-21",
										0
									],
									"destination": [
										"obj-20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-20",
										0
									],
									"destination": [
										"obj-22",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										10
									],
									"destination": [
										"obj-22",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										11
									],
									"destination": [
										"obj-22",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-22",
										0
									],
									"destination": [
										"obj-23",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-23",
										0
									],
									"destination": [
										"obj-24",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										7
									],
									"destination": [
										"obj-25",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										3
									],
									"destination": [
										"obj-25",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-25",
										0
									],
									"destination": [
										"obj-26",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-26",
										0
									],
									"destination": [
										"obj-27",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-24",
										0
									],
									"destination": [
										"obj-27",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-27",
										0
									],
									"destination": [
										"obj-28",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										8
									],
									"destination": [
										"obj-29",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										4
									],
									"destination": [
										"obj-29",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-29",
										0
									],
									"destination": [
										"obj-30",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-19",
										0
									],
									"destination": [
										"obj-31",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-28",
										0
									],
									"destination": [
										"obj-31",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-30",
										0
									],
									"destination": [
										"obj-31",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										6
									],
									"destination": [
										"obj-32",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										0
									],
									"destination": [
										"obj-32",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										2
									],
									"destination": [
										"obj-32",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										1
									],
									"destination": [
										"obj-32",
										3
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										13
									],
									"destination": [
										"obj-33",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-33",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-33",
										0
									],
									"destination": [
										"obj-34",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										14
									],
									"destination": [
										"obj-34",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										15
									],
									"destination": [
										"obj-34",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-34",
										0
									],
									"destination": [
										"obj-35",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-35",
										0
									],
									"destination": [
										"obj-36",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-32",
										0
									],
									"destination": [
										"obj-37",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-36",
										0
									],
									"destination": [
										"obj-37",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										20
									],
									"destination": [
										"obj-38",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										1
									],
									"destination": [
										"obj-38",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-38",
										0
									],
									"destination": [
										"obj-39",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-37",
										0
									],
									"destination": [
										"obj-40",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-39",
										0
									],
									"destination": [
										"obj-40",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										19
									],
									"destination": [
										"obj-41",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										2
									],
									"destination": [
										"obj-41",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										19
									],
									"destination": [
										"obj-42",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										2
									],
									"destination": [
										"obj-42",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-41",
										0
									],
									"destination": [
										"obj-43",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-42",
										0
									],
									"destination": [
										"obj-44",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-43",
										0
									],
									"destination": [
										"obj-45",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-44",
										0
									],
									"destination": [
										"obj-46",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-47",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-45",
										0
									],
									"destination": [
										"obj-47",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-48",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-46",
										0
									],
									"destination": [
										"obj-48",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										17
									],
									"destination": [
										"obj-49",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										5
									],
									"destination": [
										"obj-49",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										18
									],
									"destination": [
										"obj-50",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										6
									],
									"destination": [
										"obj-50",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-49",
										0
									],
									"destination": [
										"obj-51",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-50",
										0
									],
									"destination": [
										"obj-52",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-53",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-51",
										0
									],
									"destination": [
										"obj-53",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-54",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-52",
										0
									],
									"destination": [
										"obj-54",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-55",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-47",
										0
									],
									"destination": [
										"obj-56",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-48",
										0
									],
									"destination": [
										"obj-57",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-53",
										0
									],
									"destination": [
										"obj-58",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-54",
										0
									],
									"destination": [
										"obj-59",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-55",
										0
									],
									"destination": [
										"obj-60",
										0
									]
								}
							}
						]
					},
					"id": "obj-73",
					"patching_rect": [
						40.0,
						344.0,
						86.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend meter_in 1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-74",
					"patching_rect": [
						1160.0,
						300.0,
						120.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "p voice_2",
					"numinlets": 1,
					"numoutlets": 5,
					"outlettype": [
						"signal",
						"signal",
						"signal",
						"signal",
						"float"
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 8,
							"minor": 6,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "box",
						"rect": [
							60.0,
							60.0,
							1180.0,
							760.0
						],
						"bglocked": 0,
						"openinpresentation": 0,
						"default_fontsize": 11.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridonopen": 1,
						"gridsize": [
							15.0,
							15.0
						],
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
						"devicewidth": 0.0,
						"description": "DigiM4L \u2014 Elektron Digitakt-inspired 8-track sampler, step sequencer, P-locks & FX",
						"digest": "8-track Digitakt-style sampler & sequencer",
						"tags": "digitakt sampler sequencer drum machine m4l",
						"style": "",
						"subpatcher_template": "",
						"assistshowspatchername": 0,
						"boxes": [
							{
								"box": {
									"maxclass": "newobj",
									"text": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-1",
									"patching_rect": [
										40.0,
										20.0,
										44.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "route trig p_vol p_pan p_frq p_res p_dly p_rev p_od",
									"numinlets": 1,
									"numoutlets": 9,
									"outlettype": [
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										""
									],
									"id": "obj-2",
									"patching_rect": [
										40.0,
										56.0,
										360.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "unpack s f f f f i i f f f f f i f f f f f f f f",
									"numinlets": 1,
									"numoutlets": 21,
									"outlettype": [
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										""
									],
									"id": "obj-3",
									"patching_rect": [
										40.0,
										96.0,
										480.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "t b s",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"bang",
										""
									],
									"id": "obj-4",
									"patching_rect": [
										40.0,
										136.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "set $1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-5",
									"patching_rect": [
										80.0,
										174.0,
										58.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "sig~ 1.",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-6",
									"patching_rect": [
										150.0,
										220.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-7",
									"patching_rect": [
										190.0,
										152.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 500.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-8",
									"patching_rect": [
										245.0,
										152.0,
										54.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "< 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"int"
									],
									"id": "obj-9",
									"patching_rect": [
										150.0,
										152.0,
										42.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "gate 2 1",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"id": "obj-10",
									"patching_rect": [
										150.0,
										184.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+ 1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"int"
									],
									"id": "obj-11",
									"patching_rect": [
										108.0,
										176.0,
										38.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "groove~ ---dt_b2 @loopinterp 1",
									"numinlets": 3,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"signal"
									],
									"id": "obj-12",
									"patching_rect": [
										140.0,
										270.0,
										210.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "loop $1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-13",
									"patching_rect": [
										300.0,
										210.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "loadmess 0.",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-14",
									"patching_rect": [
										300.0,
										240.0,
										82.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-15",
									"patching_rect": [
										420.0,
										220.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 1.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-16",
									"patching_rect": [
										420.0,
										250.0,
										64.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 1.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-17",
									"patching_rect": [
										140.0,
										316.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tanh~",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-18",
									"patching_rect": [
										140.0,
										346.0,
										54.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.78",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-19",
									"patching_rect": [
										140.0,
										376.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-20",
									"patching_rect": [
										520.0,
										152.0,
										44.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "gate 1 1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-21",
									"patching_rect": [
										470.0,
										126.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f f f",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-22",
									"patching_rect": [
										520.0,
										188.0,
										76.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "0., $1 $2 0. $3",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-23",
									"patching_rect": [
										520.0,
										218.0,
										102.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-24",
									"patching_rect": [
										520.0,
										248.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-25",
									"patching_rect": [
										640.0,
										188.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 12000.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-26",
									"patching_rect": [
										640.0,
										220.0,
										86.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-27",
									"patching_rect": [
										590.0,
										290.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "clip~ 25. 18000.",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-28",
									"patching_rect": [
										590.0,
										322.0,
										102.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-29",
									"patching_rect": [
										735.0,
										188.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.1",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-30",
									"patching_rect": [
										735.0,
										220.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "svf~ 12000. 0.1",
									"numinlets": 3,
									"numoutlets": 4,
									"outlettype": [
										"signal",
										"signal",
										"signal",
										"signal"
									],
									"id": "obj-31",
									"patching_rect": [
										140.0,
										416.0,
										130.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "selector~ 3 1",
									"numinlets": 4,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-32",
									"patching_rect": [
										140.0,
										456.0,
										106.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 1.5",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-33",
									"patching_rect": [
										830.0,
										126.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f f f",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-34",
									"patching_rect": [
										830.0,
										156.0,
										76.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "0., 1. $1 1. $2 0. $3",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-35",
									"patching_rect": [
										830.0,
										190.0,
										134.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-36",
									"patching_rect": [
										830.0,
										224.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-37",
									"patching_rect": [
										140.0,
										496.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-38",
									"patching_rect": [
										940.0,
										260.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.8",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-39",
									"patching_rect": [
										940.0,
										290.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.8",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-40",
									"patching_rect": [
										140.0,
										530.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "expr cos(($f1 + 1.) * 0.785398)",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-41",
									"patching_rect": [
										340.0,
										440.0,
										178.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "expr sin(($f1 + 1.) * 0.785398)",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-42",
									"patching_rect": [
										530.0,
										440.0,
										178.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-43",
									"patching_rect": [
										340.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-44",
									"patching_rect": [
										530.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.707",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-45",
									"patching_rect": [
										340.0,
										500.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.707",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-46",
									"patching_rect": [
										530.0,
										500.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.707",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-47",
									"patching_rect": [
										140.0,
										576.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.707",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-48",
									"patching_rect": [
										220.0,
										576.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-49",
									"patching_rect": [
										730.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-50",
									"patching_rect": [
										840.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-51",
									"patching_rect": [
										730.0,
										500.0,
										64.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-52",
									"patching_rect": [
										840.0,
										500.0,
										64.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-53",
									"patching_rect": [
										340.0,
										576.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-54",
									"patching_rect": [
										420.0,
										576.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "peakamp~ 80",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-55",
									"patching_rect": [
										520.0,
										576.0,
										86.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-56",
									"patching_rect": [
										140.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-57",
									"patching_rect": [
										220.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-58",
									"patching_rect": [
										340.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-59",
									"patching_rect": [
										420.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-60",
									"patching_rect": [
										520.0,
										632.0,
										48.0,
										22.0
									]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-1",
										0
									],
									"destination": [
										"obj-2",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										0
									],
									"destination": [
										"obj-4",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										1
									],
									"destination": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										2
									],
									"destination": [
										"obj-7",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										3
									],
									"destination": [
										"obj-8",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										1
									],
									"destination": [
										"obj-9",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-9",
										0
									],
									"destination": [
										"obj-11",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-11",
										0
									],
									"destination": [
										"obj-10",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-10",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										0
									],
									"destination": [
										"obj-7",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										1
									],
									"destination": [
										"obj-8",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-5",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-6",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-7",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-8",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										2
									],
									"destination": [
										"obj-12",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										3
									],
									"destination": [
										"obj-12",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										5
									],
									"destination": [
										"obj-13",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-13",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-14",
										0
									],
									"destination": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										16
									],
									"destination": [
										"obj-15",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										7
									],
									"destination": [
										"obj-15",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-15",
										0
									],
									"destination": [
										"obj-16",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-12",
										0
									],
									"destination": [
										"obj-17",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-16",
										0
									],
									"destination": [
										"obj-17",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-17",
										0
									],
									"destination": [
										"obj-18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-18",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										9
									],
									"destination": [
										"obj-20",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										12
									],
									"destination": [
										"obj-21",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-21",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-21",
										0
									],
									"destination": [
										"obj-20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-20",
										0
									],
									"destination": [
										"obj-22",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										10
									],
									"destination": [
										"obj-22",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										11
									],
									"destination": [
										"obj-22",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-22",
										0
									],
									"destination": [
										"obj-23",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-23",
										0
									],
									"destination": [
										"obj-24",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										7
									],
									"destination": [
										"obj-25",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										3
									],
									"destination": [
										"obj-25",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-25",
										0
									],
									"destination": [
										"obj-26",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-26",
										0
									],
									"destination": [
										"obj-27",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-24",
										0
									],
									"destination": [
										"obj-27",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-27",
										0
									],
									"destination": [
										"obj-28",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										8
									],
									"destination": [
										"obj-29",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										4
									],
									"destination": [
										"obj-29",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-29",
										0
									],
									"destination": [
										"obj-30",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-19",
										0
									],
									"destination": [
										"obj-31",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-28",
										0
									],
									"destination": [
										"obj-31",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-30",
										0
									],
									"destination": [
										"obj-31",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										6
									],
									"destination": [
										"obj-32",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										0
									],
									"destination": [
										"obj-32",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										2
									],
									"destination": [
										"obj-32",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										1
									],
									"destination": [
										"obj-32",
										3
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										13
									],
									"destination": [
										"obj-33",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-33",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-33",
										0
									],
									"destination": [
										"obj-34",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										14
									],
									"destination": [
										"obj-34",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										15
									],
									"destination": [
										"obj-34",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-34",
										0
									],
									"destination": [
										"obj-35",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-35",
										0
									],
									"destination": [
										"obj-36",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-32",
										0
									],
									"destination": [
										"obj-37",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-36",
										0
									],
									"destination": [
										"obj-37",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										20
									],
									"destination": [
										"obj-38",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										1
									],
									"destination": [
										"obj-38",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-38",
										0
									],
									"destination": [
										"obj-39",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-37",
										0
									],
									"destination": [
										"obj-40",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-39",
										0
									],
									"destination": [
										"obj-40",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										19
									],
									"destination": [
										"obj-41",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										2
									],
									"destination": [
										"obj-41",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										19
									],
									"destination": [
										"obj-42",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										2
									],
									"destination": [
										"obj-42",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-41",
										0
									],
									"destination": [
										"obj-43",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-42",
										0
									],
									"destination": [
										"obj-44",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-43",
										0
									],
									"destination": [
										"obj-45",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-44",
										0
									],
									"destination": [
										"obj-46",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-47",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-45",
										0
									],
									"destination": [
										"obj-47",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-48",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-46",
										0
									],
									"destination": [
										"obj-48",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										17
									],
									"destination": [
										"obj-49",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										5
									],
									"destination": [
										"obj-49",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										18
									],
									"destination": [
										"obj-50",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										6
									],
									"destination": [
										"obj-50",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-49",
										0
									],
									"destination": [
										"obj-51",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-50",
										0
									],
									"destination": [
										"obj-52",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-53",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-51",
										0
									],
									"destination": [
										"obj-53",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-54",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-52",
										0
									],
									"destination": [
										"obj-54",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-55",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-47",
										0
									],
									"destination": [
										"obj-56",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-48",
										0
									],
									"destination": [
										"obj-57",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-53",
										0
									],
									"destination": [
										"obj-58",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-54",
										0
									],
									"destination": [
										"obj-59",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-55",
										0
									],
									"destination": [
										"obj-60",
										0
									]
								}
							}
						]
					},
					"id": "obj-75",
					"patching_rect": [
						136.0,
						344.0,
						86.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend meter_in 2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-76",
					"patching_rect": [
						1160.0,
						328.0,
						120.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "p voice_3",
					"numinlets": 1,
					"numoutlets": 5,
					"outlettype": [
						"signal",
						"signal",
						"signal",
						"signal",
						"float"
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 8,
							"minor": 6,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "box",
						"rect": [
							60.0,
							60.0,
							1180.0,
							760.0
						],
						"bglocked": 0,
						"openinpresentation": 0,
						"default_fontsize": 11.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridonopen": 1,
						"gridsize": [
							15.0,
							15.0
						],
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
						"devicewidth": 0.0,
						"description": "DigiM4L \u2014 Elektron Digitakt-inspired 8-track sampler, step sequencer, P-locks & FX",
						"digest": "8-track Digitakt-style sampler & sequencer",
						"tags": "digitakt sampler sequencer drum machine m4l",
						"style": "",
						"subpatcher_template": "",
						"assistshowspatchername": 0,
						"boxes": [
							{
								"box": {
									"maxclass": "newobj",
									"text": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-1",
									"patching_rect": [
										40.0,
										20.0,
										44.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "route trig p_vol p_pan p_frq p_res p_dly p_rev p_od",
									"numinlets": 1,
									"numoutlets": 9,
									"outlettype": [
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										""
									],
									"id": "obj-2",
									"patching_rect": [
										40.0,
										56.0,
										360.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "unpack s f f f f i i f f f f f i f f f f f f f f",
									"numinlets": 1,
									"numoutlets": 21,
									"outlettype": [
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										""
									],
									"id": "obj-3",
									"patching_rect": [
										40.0,
										96.0,
										480.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "t b s",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"bang",
										""
									],
									"id": "obj-4",
									"patching_rect": [
										40.0,
										136.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "set $1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-5",
									"patching_rect": [
										80.0,
										174.0,
										58.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "sig~ 1.",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-6",
									"patching_rect": [
										150.0,
										220.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-7",
									"patching_rect": [
										190.0,
										152.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 500.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-8",
									"patching_rect": [
										245.0,
										152.0,
										54.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "< 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"int"
									],
									"id": "obj-9",
									"patching_rect": [
										150.0,
										152.0,
										42.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "gate 2 1",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"id": "obj-10",
									"patching_rect": [
										150.0,
										184.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+ 1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"int"
									],
									"id": "obj-11",
									"patching_rect": [
										108.0,
										176.0,
										38.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "groove~ ---dt_b3 @loopinterp 1",
									"numinlets": 3,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"signal"
									],
									"id": "obj-12",
									"patching_rect": [
										140.0,
										270.0,
										210.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "loop $1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-13",
									"patching_rect": [
										300.0,
										210.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "loadmess 0.",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-14",
									"patching_rect": [
										300.0,
										240.0,
										82.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-15",
									"patching_rect": [
										420.0,
										220.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 1.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-16",
									"patching_rect": [
										420.0,
										250.0,
										64.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 1.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-17",
									"patching_rect": [
										140.0,
										316.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tanh~",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-18",
									"patching_rect": [
										140.0,
										346.0,
										54.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.78",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-19",
									"patching_rect": [
										140.0,
										376.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-20",
									"patching_rect": [
										520.0,
										152.0,
										44.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "gate 1 1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-21",
									"patching_rect": [
										470.0,
										126.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f f f",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-22",
									"patching_rect": [
										520.0,
										188.0,
										76.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "0., $1 $2 0. $3",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-23",
									"patching_rect": [
										520.0,
										218.0,
										102.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-24",
									"patching_rect": [
										520.0,
										248.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-25",
									"patching_rect": [
										640.0,
										188.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 12000.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-26",
									"patching_rect": [
										640.0,
										220.0,
										86.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-27",
									"patching_rect": [
										590.0,
										290.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "clip~ 25. 18000.",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-28",
									"patching_rect": [
										590.0,
										322.0,
										102.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-29",
									"patching_rect": [
										735.0,
										188.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.1",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-30",
									"patching_rect": [
										735.0,
										220.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "svf~ 12000. 0.1",
									"numinlets": 3,
									"numoutlets": 4,
									"outlettype": [
										"signal",
										"signal",
										"signal",
										"signal"
									],
									"id": "obj-31",
									"patching_rect": [
										140.0,
										416.0,
										130.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "selector~ 3 1",
									"numinlets": 4,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-32",
									"patching_rect": [
										140.0,
										456.0,
										106.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 1.5",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-33",
									"patching_rect": [
										830.0,
										126.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f f f",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-34",
									"patching_rect": [
										830.0,
										156.0,
										76.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "0., 1. $1 1. $2 0. $3",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-35",
									"patching_rect": [
										830.0,
										190.0,
										134.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-36",
									"patching_rect": [
										830.0,
										224.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-37",
									"patching_rect": [
										140.0,
										496.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-38",
									"patching_rect": [
										940.0,
										260.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.8",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-39",
									"patching_rect": [
										940.0,
										290.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.8",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-40",
									"patching_rect": [
										140.0,
										530.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "expr cos(($f1 + 1.) * 0.785398)",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-41",
									"patching_rect": [
										340.0,
										440.0,
										178.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "expr sin(($f1 + 1.) * 0.785398)",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-42",
									"patching_rect": [
										530.0,
										440.0,
										178.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-43",
									"patching_rect": [
										340.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-44",
									"patching_rect": [
										530.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.707",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-45",
									"patching_rect": [
										340.0,
										500.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.707",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-46",
									"patching_rect": [
										530.0,
										500.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.707",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-47",
									"patching_rect": [
										140.0,
										576.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.707",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-48",
									"patching_rect": [
										220.0,
										576.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-49",
									"patching_rect": [
										730.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-50",
									"patching_rect": [
										840.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-51",
									"patching_rect": [
										730.0,
										500.0,
										64.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-52",
									"patching_rect": [
										840.0,
										500.0,
										64.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-53",
									"patching_rect": [
										340.0,
										576.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-54",
									"patching_rect": [
										420.0,
										576.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "peakamp~ 80",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-55",
									"patching_rect": [
										520.0,
										576.0,
										86.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-56",
									"patching_rect": [
										140.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-57",
									"patching_rect": [
										220.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-58",
									"patching_rect": [
										340.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-59",
									"patching_rect": [
										420.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-60",
									"patching_rect": [
										520.0,
										632.0,
										48.0,
										22.0
									]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-1",
										0
									],
									"destination": [
										"obj-2",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										0
									],
									"destination": [
										"obj-4",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										1
									],
									"destination": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										2
									],
									"destination": [
										"obj-7",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										3
									],
									"destination": [
										"obj-8",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										1
									],
									"destination": [
										"obj-9",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-9",
										0
									],
									"destination": [
										"obj-11",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-11",
										0
									],
									"destination": [
										"obj-10",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-10",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										0
									],
									"destination": [
										"obj-7",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										1
									],
									"destination": [
										"obj-8",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-5",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-6",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-7",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-8",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										2
									],
									"destination": [
										"obj-12",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										3
									],
									"destination": [
										"obj-12",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										5
									],
									"destination": [
										"obj-13",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-13",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-14",
										0
									],
									"destination": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										16
									],
									"destination": [
										"obj-15",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										7
									],
									"destination": [
										"obj-15",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-15",
										0
									],
									"destination": [
										"obj-16",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-12",
										0
									],
									"destination": [
										"obj-17",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-16",
										0
									],
									"destination": [
										"obj-17",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-17",
										0
									],
									"destination": [
										"obj-18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-18",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										9
									],
									"destination": [
										"obj-20",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										12
									],
									"destination": [
										"obj-21",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-21",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-21",
										0
									],
									"destination": [
										"obj-20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-20",
										0
									],
									"destination": [
										"obj-22",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										10
									],
									"destination": [
										"obj-22",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										11
									],
									"destination": [
										"obj-22",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-22",
										0
									],
									"destination": [
										"obj-23",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-23",
										0
									],
									"destination": [
										"obj-24",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										7
									],
									"destination": [
										"obj-25",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										3
									],
									"destination": [
										"obj-25",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-25",
										0
									],
									"destination": [
										"obj-26",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-26",
										0
									],
									"destination": [
										"obj-27",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-24",
										0
									],
									"destination": [
										"obj-27",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-27",
										0
									],
									"destination": [
										"obj-28",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										8
									],
									"destination": [
										"obj-29",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										4
									],
									"destination": [
										"obj-29",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-29",
										0
									],
									"destination": [
										"obj-30",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-19",
										0
									],
									"destination": [
										"obj-31",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-28",
										0
									],
									"destination": [
										"obj-31",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-30",
										0
									],
									"destination": [
										"obj-31",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										6
									],
									"destination": [
										"obj-32",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										0
									],
									"destination": [
										"obj-32",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										2
									],
									"destination": [
										"obj-32",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										1
									],
									"destination": [
										"obj-32",
										3
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										13
									],
									"destination": [
										"obj-33",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-33",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-33",
										0
									],
									"destination": [
										"obj-34",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										14
									],
									"destination": [
										"obj-34",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										15
									],
									"destination": [
										"obj-34",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-34",
										0
									],
									"destination": [
										"obj-35",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-35",
										0
									],
									"destination": [
										"obj-36",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-32",
										0
									],
									"destination": [
										"obj-37",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-36",
										0
									],
									"destination": [
										"obj-37",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										20
									],
									"destination": [
										"obj-38",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										1
									],
									"destination": [
										"obj-38",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-38",
										0
									],
									"destination": [
										"obj-39",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-37",
										0
									],
									"destination": [
										"obj-40",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-39",
										0
									],
									"destination": [
										"obj-40",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										19
									],
									"destination": [
										"obj-41",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										2
									],
									"destination": [
										"obj-41",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										19
									],
									"destination": [
										"obj-42",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										2
									],
									"destination": [
										"obj-42",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-41",
										0
									],
									"destination": [
										"obj-43",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-42",
										0
									],
									"destination": [
										"obj-44",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-43",
										0
									],
									"destination": [
										"obj-45",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-44",
										0
									],
									"destination": [
										"obj-46",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-47",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-45",
										0
									],
									"destination": [
										"obj-47",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-48",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-46",
										0
									],
									"destination": [
										"obj-48",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										17
									],
									"destination": [
										"obj-49",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										5
									],
									"destination": [
										"obj-49",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										18
									],
									"destination": [
										"obj-50",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										6
									],
									"destination": [
										"obj-50",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-49",
										0
									],
									"destination": [
										"obj-51",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-50",
										0
									],
									"destination": [
										"obj-52",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-53",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-51",
										0
									],
									"destination": [
										"obj-53",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-54",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-52",
										0
									],
									"destination": [
										"obj-54",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-55",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-47",
										0
									],
									"destination": [
										"obj-56",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-48",
										0
									],
									"destination": [
										"obj-57",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-53",
										0
									],
									"destination": [
										"obj-58",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-54",
										0
									],
									"destination": [
										"obj-59",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-55",
										0
									],
									"destination": [
										"obj-60",
										0
									]
								}
							}
						]
					},
					"id": "obj-77",
					"patching_rect": [
						232.0,
						344.0,
						86.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend meter_in 3",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-78",
					"patching_rect": [
						1160.0,
						356.0,
						120.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "p voice_4",
					"numinlets": 1,
					"numoutlets": 5,
					"outlettype": [
						"signal",
						"signal",
						"signal",
						"signal",
						"float"
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 8,
							"minor": 6,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "box",
						"rect": [
							60.0,
							60.0,
							1180.0,
							760.0
						],
						"bglocked": 0,
						"openinpresentation": 0,
						"default_fontsize": 11.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridonopen": 1,
						"gridsize": [
							15.0,
							15.0
						],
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
						"devicewidth": 0.0,
						"description": "DigiM4L \u2014 Elektron Digitakt-inspired 8-track sampler, step sequencer, P-locks & FX",
						"digest": "8-track Digitakt-style sampler & sequencer",
						"tags": "digitakt sampler sequencer drum machine m4l",
						"style": "",
						"subpatcher_template": "",
						"assistshowspatchername": 0,
						"boxes": [
							{
								"box": {
									"maxclass": "newobj",
									"text": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-1",
									"patching_rect": [
										40.0,
										20.0,
										44.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "route trig p_vol p_pan p_frq p_res p_dly p_rev p_od",
									"numinlets": 1,
									"numoutlets": 9,
									"outlettype": [
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										""
									],
									"id": "obj-2",
									"patching_rect": [
										40.0,
										56.0,
										360.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "unpack s f f f f i i f f f f f i f f f f f f f f",
									"numinlets": 1,
									"numoutlets": 21,
									"outlettype": [
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										""
									],
									"id": "obj-3",
									"patching_rect": [
										40.0,
										96.0,
										480.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "t b s",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"bang",
										""
									],
									"id": "obj-4",
									"patching_rect": [
										40.0,
										136.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "set $1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-5",
									"patching_rect": [
										80.0,
										174.0,
										58.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "sig~ 1.",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-6",
									"patching_rect": [
										150.0,
										220.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-7",
									"patching_rect": [
										190.0,
										152.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 500.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-8",
									"patching_rect": [
										245.0,
										152.0,
										54.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "< 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"int"
									],
									"id": "obj-9",
									"patching_rect": [
										150.0,
										152.0,
										42.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "gate 2 1",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"id": "obj-10",
									"patching_rect": [
										150.0,
										184.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+ 1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"int"
									],
									"id": "obj-11",
									"patching_rect": [
										108.0,
										176.0,
										38.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "groove~ ---dt_b4 @loopinterp 1",
									"numinlets": 3,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"signal"
									],
									"id": "obj-12",
									"patching_rect": [
										140.0,
										270.0,
										210.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "loop $1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-13",
									"patching_rect": [
										300.0,
										210.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "loadmess 0.",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-14",
									"patching_rect": [
										300.0,
										240.0,
										82.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-15",
									"patching_rect": [
										420.0,
										220.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 1.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-16",
									"patching_rect": [
										420.0,
										250.0,
										64.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 1.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-17",
									"patching_rect": [
										140.0,
										316.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tanh~",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-18",
									"patching_rect": [
										140.0,
										346.0,
										54.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.78",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-19",
									"patching_rect": [
										140.0,
										376.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-20",
									"patching_rect": [
										520.0,
										152.0,
										44.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "gate 1 1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-21",
									"patching_rect": [
										470.0,
										126.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f f f",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-22",
									"patching_rect": [
										520.0,
										188.0,
										76.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "0., $1 $2 0. $3",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-23",
									"patching_rect": [
										520.0,
										218.0,
										102.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-24",
									"patching_rect": [
										520.0,
										248.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-25",
									"patching_rect": [
										640.0,
										188.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 12000.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-26",
									"patching_rect": [
										640.0,
										220.0,
										86.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-27",
									"patching_rect": [
										590.0,
										290.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "clip~ 25. 18000.",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-28",
									"patching_rect": [
										590.0,
										322.0,
										102.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-29",
									"patching_rect": [
										735.0,
										188.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.1",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-30",
									"patching_rect": [
										735.0,
										220.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "svf~ 12000. 0.1",
									"numinlets": 3,
									"numoutlets": 4,
									"outlettype": [
										"signal",
										"signal",
										"signal",
										"signal"
									],
									"id": "obj-31",
									"patching_rect": [
										140.0,
										416.0,
										130.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "selector~ 3 1",
									"numinlets": 4,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-32",
									"patching_rect": [
										140.0,
										456.0,
										106.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 1.5",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-33",
									"patching_rect": [
										830.0,
										126.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f f f",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-34",
									"patching_rect": [
										830.0,
										156.0,
										76.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "0., 1. $1 1. $2 0. $3",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-35",
									"patching_rect": [
										830.0,
										190.0,
										134.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-36",
									"patching_rect": [
										830.0,
										224.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-37",
									"patching_rect": [
										140.0,
										496.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-38",
									"patching_rect": [
										940.0,
										260.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.8",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-39",
									"patching_rect": [
										940.0,
										290.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.8",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-40",
									"patching_rect": [
										140.0,
										530.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "expr cos(($f1 + 1.) * 0.785398)",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-41",
									"patching_rect": [
										340.0,
										440.0,
										178.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "expr sin(($f1 + 1.) * 0.785398)",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-42",
									"patching_rect": [
										530.0,
										440.0,
										178.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-43",
									"patching_rect": [
										340.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-44",
									"patching_rect": [
										530.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.707",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-45",
									"patching_rect": [
										340.0,
										500.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.707",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-46",
									"patching_rect": [
										530.0,
										500.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.707",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-47",
									"patching_rect": [
										140.0,
										576.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.707",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-48",
									"patching_rect": [
										220.0,
										576.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-49",
									"patching_rect": [
										730.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-50",
									"patching_rect": [
										840.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-51",
									"patching_rect": [
										730.0,
										500.0,
										64.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-52",
									"patching_rect": [
										840.0,
										500.0,
										64.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-53",
									"patching_rect": [
										340.0,
										576.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-54",
									"patching_rect": [
										420.0,
										576.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "peakamp~ 80",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-55",
									"patching_rect": [
										520.0,
										576.0,
										86.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-56",
									"patching_rect": [
										140.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-57",
									"patching_rect": [
										220.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-58",
									"patching_rect": [
										340.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-59",
									"patching_rect": [
										420.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-60",
									"patching_rect": [
										520.0,
										632.0,
										48.0,
										22.0
									]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-1",
										0
									],
									"destination": [
										"obj-2",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										0
									],
									"destination": [
										"obj-4",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										1
									],
									"destination": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										2
									],
									"destination": [
										"obj-7",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										3
									],
									"destination": [
										"obj-8",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										1
									],
									"destination": [
										"obj-9",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-9",
										0
									],
									"destination": [
										"obj-11",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-11",
										0
									],
									"destination": [
										"obj-10",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-10",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										0
									],
									"destination": [
										"obj-7",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										1
									],
									"destination": [
										"obj-8",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-5",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-6",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-7",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-8",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										2
									],
									"destination": [
										"obj-12",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										3
									],
									"destination": [
										"obj-12",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										5
									],
									"destination": [
										"obj-13",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-13",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-14",
										0
									],
									"destination": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										16
									],
									"destination": [
										"obj-15",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										7
									],
									"destination": [
										"obj-15",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-15",
										0
									],
									"destination": [
										"obj-16",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-12",
										0
									],
									"destination": [
										"obj-17",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-16",
										0
									],
									"destination": [
										"obj-17",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-17",
										0
									],
									"destination": [
										"obj-18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-18",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										9
									],
									"destination": [
										"obj-20",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										12
									],
									"destination": [
										"obj-21",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-21",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-21",
										0
									],
									"destination": [
										"obj-20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-20",
										0
									],
									"destination": [
										"obj-22",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										10
									],
									"destination": [
										"obj-22",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										11
									],
									"destination": [
										"obj-22",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-22",
										0
									],
									"destination": [
										"obj-23",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-23",
										0
									],
									"destination": [
										"obj-24",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										7
									],
									"destination": [
										"obj-25",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										3
									],
									"destination": [
										"obj-25",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-25",
										0
									],
									"destination": [
										"obj-26",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-26",
										0
									],
									"destination": [
										"obj-27",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-24",
										0
									],
									"destination": [
										"obj-27",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-27",
										0
									],
									"destination": [
										"obj-28",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										8
									],
									"destination": [
										"obj-29",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										4
									],
									"destination": [
										"obj-29",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-29",
										0
									],
									"destination": [
										"obj-30",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-19",
										0
									],
									"destination": [
										"obj-31",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-28",
										0
									],
									"destination": [
										"obj-31",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-30",
										0
									],
									"destination": [
										"obj-31",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										6
									],
									"destination": [
										"obj-32",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										0
									],
									"destination": [
										"obj-32",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										2
									],
									"destination": [
										"obj-32",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										1
									],
									"destination": [
										"obj-32",
										3
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										13
									],
									"destination": [
										"obj-33",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-33",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-33",
										0
									],
									"destination": [
										"obj-34",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										14
									],
									"destination": [
										"obj-34",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										15
									],
									"destination": [
										"obj-34",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-34",
										0
									],
									"destination": [
										"obj-35",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-35",
										0
									],
									"destination": [
										"obj-36",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-32",
										0
									],
									"destination": [
										"obj-37",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-36",
										0
									],
									"destination": [
										"obj-37",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										20
									],
									"destination": [
										"obj-38",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										1
									],
									"destination": [
										"obj-38",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-38",
										0
									],
									"destination": [
										"obj-39",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-37",
										0
									],
									"destination": [
										"obj-40",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-39",
										0
									],
									"destination": [
										"obj-40",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										19
									],
									"destination": [
										"obj-41",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										2
									],
									"destination": [
										"obj-41",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										19
									],
									"destination": [
										"obj-42",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										2
									],
									"destination": [
										"obj-42",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-41",
										0
									],
									"destination": [
										"obj-43",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-42",
										0
									],
									"destination": [
										"obj-44",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-43",
										0
									],
									"destination": [
										"obj-45",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-44",
										0
									],
									"destination": [
										"obj-46",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-47",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-45",
										0
									],
									"destination": [
										"obj-47",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-48",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-46",
										0
									],
									"destination": [
										"obj-48",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										17
									],
									"destination": [
										"obj-49",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										5
									],
									"destination": [
										"obj-49",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										18
									],
									"destination": [
										"obj-50",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										6
									],
									"destination": [
										"obj-50",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-49",
										0
									],
									"destination": [
										"obj-51",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-50",
										0
									],
									"destination": [
										"obj-52",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-53",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-51",
										0
									],
									"destination": [
										"obj-53",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-54",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-52",
										0
									],
									"destination": [
										"obj-54",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-55",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-47",
										0
									],
									"destination": [
										"obj-56",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-48",
										0
									],
									"destination": [
										"obj-57",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-53",
										0
									],
									"destination": [
										"obj-58",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-54",
										0
									],
									"destination": [
										"obj-59",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-55",
										0
									],
									"destination": [
										"obj-60",
										0
									]
								}
							}
						]
					},
					"id": "obj-79",
					"patching_rect": [
						328.0,
						344.0,
						86.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend meter_in 4",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-80",
					"patching_rect": [
						1160.0,
						384.0,
						120.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "p voice_5",
					"numinlets": 1,
					"numoutlets": 5,
					"outlettype": [
						"signal",
						"signal",
						"signal",
						"signal",
						"float"
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 8,
							"minor": 6,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "box",
						"rect": [
							60.0,
							60.0,
							1180.0,
							760.0
						],
						"bglocked": 0,
						"openinpresentation": 0,
						"default_fontsize": 11.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridonopen": 1,
						"gridsize": [
							15.0,
							15.0
						],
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
						"devicewidth": 0.0,
						"description": "DigiM4L \u2014 Elektron Digitakt-inspired 8-track sampler, step sequencer, P-locks & FX",
						"digest": "8-track Digitakt-style sampler & sequencer",
						"tags": "digitakt sampler sequencer drum machine m4l",
						"style": "",
						"subpatcher_template": "",
						"assistshowspatchername": 0,
						"boxes": [
							{
								"box": {
									"maxclass": "newobj",
									"text": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-1",
									"patching_rect": [
										40.0,
										20.0,
										44.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "route trig p_vol p_pan p_frq p_res p_dly p_rev p_od",
									"numinlets": 1,
									"numoutlets": 9,
									"outlettype": [
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										""
									],
									"id": "obj-2",
									"patching_rect": [
										40.0,
										56.0,
										360.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "unpack s f f f f i i f f f f f i f f f f f f f f",
									"numinlets": 1,
									"numoutlets": 21,
									"outlettype": [
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										""
									],
									"id": "obj-3",
									"patching_rect": [
										40.0,
										96.0,
										480.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "t b s",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"bang",
										""
									],
									"id": "obj-4",
									"patching_rect": [
										40.0,
										136.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "set $1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-5",
									"patching_rect": [
										80.0,
										174.0,
										58.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "sig~ 1.",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-6",
									"patching_rect": [
										150.0,
										220.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-7",
									"patching_rect": [
										190.0,
										152.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 500.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-8",
									"patching_rect": [
										245.0,
										152.0,
										54.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "< 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"int"
									],
									"id": "obj-9",
									"patching_rect": [
										150.0,
										152.0,
										42.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "gate 2 1",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"id": "obj-10",
									"patching_rect": [
										150.0,
										184.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+ 1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"int"
									],
									"id": "obj-11",
									"patching_rect": [
										108.0,
										176.0,
										38.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "groove~ ---dt_b5 @loopinterp 1",
									"numinlets": 3,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"signal"
									],
									"id": "obj-12",
									"patching_rect": [
										140.0,
										270.0,
										210.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "loop $1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-13",
									"patching_rect": [
										300.0,
										210.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "loadmess 0.",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-14",
									"patching_rect": [
										300.0,
										240.0,
										82.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-15",
									"patching_rect": [
										420.0,
										220.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 1.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-16",
									"patching_rect": [
										420.0,
										250.0,
										64.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 1.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-17",
									"patching_rect": [
										140.0,
										316.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tanh~",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-18",
									"patching_rect": [
										140.0,
										346.0,
										54.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.78",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-19",
									"patching_rect": [
										140.0,
										376.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-20",
									"patching_rect": [
										520.0,
										152.0,
										44.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "gate 1 1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-21",
									"patching_rect": [
										470.0,
										126.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f f f",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-22",
									"patching_rect": [
										520.0,
										188.0,
										76.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "0., $1 $2 0. $3",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-23",
									"patching_rect": [
										520.0,
										218.0,
										102.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-24",
									"patching_rect": [
										520.0,
										248.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-25",
									"patching_rect": [
										640.0,
										188.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 12000.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-26",
									"patching_rect": [
										640.0,
										220.0,
										86.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-27",
									"patching_rect": [
										590.0,
										290.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "clip~ 25. 18000.",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-28",
									"patching_rect": [
										590.0,
										322.0,
										102.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-29",
									"patching_rect": [
										735.0,
										188.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.1",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-30",
									"patching_rect": [
										735.0,
										220.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "svf~ 12000. 0.1",
									"numinlets": 3,
									"numoutlets": 4,
									"outlettype": [
										"signal",
										"signal",
										"signal",
										"signal"
									],
									"id": "obj-31",
									"patching_rect": [
										140.0,
										416.0,
										130.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "selector~ 3 1",
									"numinlets": 4,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-32",
									"patching_rect": [
										140.0,
										456.0,
										106.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 1.5",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-33",
									"patching_rect": [
										830.0,
										126.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f f f",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-34",
									"patching_rect": [
										830.0,
										156.0,
										76.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "0., 1. $1 1. $2 0. $3",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-35",
									"patching_rect": [
										830.0,
										190.0,
										134.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-36",
									"patching_rect": [
										830.0,
										224.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-37",
									"patching_rect": [
										140.0,
										496.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-38",
									"patching_rect": [
										940.0,
										260.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.8",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-39",
									"patching_rect": [
										940.0,
										290.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.8",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-40",
									"patching_rect": [
										140.0,
										530.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "expr cos(($f1 + 1.) * 0.785398)",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-41",
									"patching_rect": [
										340.0,
										440.0,
										178.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "expr sin(($f1 + 1.) * 0.785398)",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-42",
									"patching_rect": [
										530.0,
										440.0,
										178.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-43",
									"patching_rect": [
										340.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-44",
									"patching_rect": [
										530.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.707",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-45",
									"patching_rect": [
										340.0,
										500.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.707",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-46",
									"patching_rect": [
										530.0,
										500.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.707",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-47",
									"patching_rect": [
										140.0,
										576.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.707",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-48",
									"patching_rect": [
										220.0,
										576.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-49",
									"patching_rect": [
										730.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-50",
									"patching_rect": [
										840.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-51",
									"patching_rect": [
										730.0,
										500.0,
										64.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-52",
									"patching_rect": [
										840.0,
										500.0,
										64.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-53",
									"patching_rect": [
										340.0,
										576.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-54",
									"patching_rect": [
										420.0,
										576.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "peakamp~ 80",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-55",
									"patching_rect": [
										520.0,
										576.0,
										86.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-56",
									"patching_rect": [
										140.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-57",
									"patching_rect": [
										220.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-58",
									"patching_rect": [
										340.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-59",
									"patching_rect": [
										420.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-60",
									"patching_rect": [
										520.0,
										632.0,
										48.0,
										22.0
									]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-1",
										0
									],
									"destination": [
										"obj-2",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										0
									],
									"destination": [
										"obj-4",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										1
									],
									"destination": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										2
									],
									"destination": [
										"obj-7",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										3
									],
									"destination": [
										"obj-8",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										1
									],
									"destination": [
										"obj-9",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-9",
										0
									],
									"destination": [
										"obj-11",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-11",
										0
									],
									"destination": [
										"obj-10",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-10",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										0
									],
									"destination": [
										"obj-7",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										1
									],
									"destination": [
										"obj-8",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-5",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-6",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-7",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-8",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										2
									],
									"destination": [
										"obj-12",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										3
									],
									"destination": [
										"obj-12",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										5
									],
									"destination": [
										"obj-13",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-13",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-14",
										0
									],
									"destination": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										16
									],
									"destination": [
										"obj-15",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										7
									],
									"destination": [
										"obj-15",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-15",
										0
									],
									"destination": [
										"obj-16",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-12",
										0
									],
									"destination": [
										"obj-17",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-16",
										0
									],
									"destination": [
										"obj-17",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-17",
										0
									],
									"destination": [
										"obj-18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-18",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										9
									],
									"destination": [
										"obj-20",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										12
									],
									"destination": [
										"obj-21",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-21",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-21",
										0
									],
									"destination": [
										"obj-20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-20",
										0
									],
									"destination": [
										"obj-22",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										10
									],
									"destination": [
										"obj-22",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										11
									],
									"destination": [
										"obj-22",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-22",
										0
									],
									"destination": [
										"obj-23",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-23",
										0
									],
									"destination": [
										"obj-24",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										7
									],
									"destination": [
										"obj-25",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										3
									],
									"destination": [
										"obj-25",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-25",
										0
									],
									"destination": [
										"obj-26",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-26",
										0
									],
									"destination": [
										"obj-27",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-24",
										0
									],
									"destination": [
										"obj-27",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-27",
										0
									],
									"destination": [
										"obj-28",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										8
									],
									"destination": [
										"obj-29",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										4
									],
									"destination": [
										"obj-29",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-29",
										0
									],
									"destination": [
										"obj-30",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-19",
										0
									],
									"destination": [
										"obj-31",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-28",
										0
									],
									"destination": [
										"obj-31",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-30",
										0
									],
									"destination": [
										"obj-31",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										6
									],
									"destination": [
										"obj-32",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										0
									],
									"destination": [
										"obj-32",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										2
									],
									"destination": [
										"obj-32",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										1
									],
									"destination": [
										"obj-32",
										3
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										13
									],
									"destination": [
										"obj-33",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-33",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-33",
										0
									],
									"destination": [
										"obj-34",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										14
									],
									"destination": [
										"obj-34",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										15
									],
									"destination": [
										"obj-34",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-34",
										0
									],
									"destination": [
										"obj-35",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-35",
										0
									],
									"destination": [
										"obj-36",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-32",
										0
									],
									"destination": [
										"obj-37",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-36",
										0
									],
									"destination": [
										"obj-37",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										20
									],
									"destination": [
										"obj-38",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										1
									],
									"destination": [
										"obj-38",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-38",
										0
									],
									"destination": [
										"obj-39",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-37",
										0
									],
									"destination": [
										"obj-40",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-39",
										0
									],
									"destination": [
										"obj-40",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										19
									],
									"destination": [
										"obj-41",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										2
									],
									"destination": [
										"obj-41",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										19
									],
									"destination": [
										"obj-42",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										2
									],
									"destination": [
										"obj-42",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-41",
										0
									],
									"destination": [
										"obj-43",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-42",
										0
									],
									"destination": [
										"obj-44",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-43",
										0
									],
									"destination": [
										"obj-45",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-44",
										0
									],
									"destination": [
										"obj-46",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-47",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-45",
										0
									],
									"destination": [
										"obj-47",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-48",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-46",
										0
									],
									"destination": [
										"obj-48",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										17
									],
									"destination": [
										"obj-49",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										5
									],
									"destination": [
										"obj-49",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										18
									],
									"destination": [
										"obj-50",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										6
									],
									"destination": [
										"obj-50",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-49",
										0
									],
									"destination": [
										"obj-51",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-50",
										0
									],
									"destination": [
										"obj-52",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-53",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-51",
										0
									],
									"destination": [
										"obj-53",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-54",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-52",
										0
									],
									"destination": [
										"obj-54",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-55",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-47",
										0
									],
									"destination": [
										"obj-56",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-48",
										0
									],
									"destination": [
										"obj-57",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-53",
										0
									],
									"destination": [
										"obj-58",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-54",
										0
									],
									"destination": [
										"obj-59",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-55",
										0
									],
									"destination": [
										"obj-60",
										0
									]
								}
							}
						]
					},
					"id": "obj-81",
					"patching_rect": [
						40.0,
						376.0,
						86.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend meter_in 5",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-82",
					"patching_rect": [
						1160.0,
						412.0,
						120.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "p voice_6",
					"numinlets": 1,
					"numoutlets": 5,
					"outlettype": [
						"signal",
						"signal",
						"signal",
						"signal",
						"float"
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 8,
							"minor": 6,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "box",
						"rect": [
							60.0,
							60.0,
							1180.0,
							760.0
						],
						"bglocked": 0,
						"openinpresentation": 0,
						"default_fontsize": 11.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridonopen": 1,
						"gridsize": [
							15.0,
							15.0
						],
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
						"devicewidth": 0.0,
						"description": "DigiM4L \u2014 Elektron Digitakt-inspired 8-track sampler, step sequencer, P-locks & FX",
						"digest": "8-track Digitakt-style sampler & sequencer",
						"tags": "digitakt sampler sequencer drum machine m4l",
						"style": "",
						"subpatcher_template": "",
						"assistshowspatchername": 0,
						"boxes": [
							{
								"box": {
									"maxclass": "newobj",
									"text": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-1",
									"patching_rect": [
										40.0,
										20.0,
										44.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "route trig p_vol p_pan p_frq p_res p_dly p_rev p_od",
									"numinlets": 1,
									"numoutlets": 9,
									"outlettype": [
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										""
									],
									"id": "obj-2",
									"patching_rect": [
										40.0,
										56.0,
										360.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "unpack s f f f f i i f f f f f i f f f f f f f f",
									"numinlets": 1,
									"numoutlets": 21,
									"outlettype": [
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										""
									],
									"id": "obj-3",
									"patching_rect": [
										40.0,
										96.0,
										480.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "t b s",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"bang",
										""
									],
									"id": "obj-4",
									"patching_rect": [
										40.0,
										136.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "set $1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-5",
									"patching_rect": [
										80.0,
										174.0,
										58.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "sig~ 1.",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-6",
									"patching_rect": [
										150.0,
										220.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-7",
									"patching_rect": [
										190.0,
										152.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 500.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-8",
									"patching_rect": [
										245.0,
										152.0,
										54.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "< 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"int"
									],
									"id": "obj-9",
									"patching_rect": [
										150.0,
										152.0,
										42.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "gate 2 1",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"id": "obj-10",
									"patching_rect": [
										150.0,
										184.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+ 1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"int"
									],
									"id": "obj-11",
									"patching_rect": [
										108.0,
										176.0,
										38.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "groove~ ---dt_b6 @loopinterp 1",
									"numinlets": 3,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"signal"
									],
									"id": "obj-12",
									"patching_rect": [
										140.0,
										270.0,
										210.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "loop $1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-13",
									"patching_rect": [
										300.0,
										210.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "loadmess 0.",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-14",
									"patching_rect": [
										300.0,
										240.0,
										82.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-15",
									"patching_rect": [
										420.0,
										220.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 1.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-16",
									"patching_rect": [
										420.0,
										250.0,
										64.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 1.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-17",
									"patching_rect": [
										140.0,
										316.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tanh~",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-18",
									"patching_rect": [
										140.0,
										346.0,
										54.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.78",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-19",
									"patching_rect": [
										140.0,
										376.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-20",
									"patching_rect": [
										520.0,
										152.0,
										44.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "gate 1 1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-21",
									"patching_rect": [
										470.0,
										126.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f f f",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-22",
									"patching_rect": [
										520.0,
										188.0,
										76.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "0., $1 $2 0. $3",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-23",
									"patching_rect": [
										520.0,
										218.0,
										102.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-24",
									"patching_rect": [
										520.0,
										248.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-25",
									"patching_rect": [
										640.0,
										188.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 12000.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-26",
									"patching_rect": [
										640.0,
										220.0,
										86.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-27",
									"patching_rect": [
										590.0,
										290.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "clip~ 25. 18000.",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-28",
									"patching_rect": [
										590.0,
										322.0,
										102.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-29",
									"patching_rect": [
										735.0,
										188.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.1",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-30",
									"patching_rect": [
										735.0,
										220.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "svf~ 12000. 0.1",
									"numinlets": 3,
									"numoutlets": 4,
									"outlettype": [
										"signal",
										"signal",
										"signal",
										"signal"
									],
									"id": "obj-31",
									"patching_rect": [
										140.0,
										416.0,
										130.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "selector~ 3 1",
									"numinlets": 4,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-32",
									"patching_rect": [
										140.0,
										456.0,
										106.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 1.5",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-33",
									"patching_rect": [
										830.0,
										126.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f f f",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-34",
									"patching_rect": [
										830.0,
										156.0,
										76.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "0., 1. $1 1. $2 0. $3",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-35",
									"patching_rect": [
										830.0,
										190.0,
										134.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-36",
									"patching_rect": [
										830.0,
										224.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-37",
									"patching_rect": [
										140.0,
										496.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-38",
									"patching_rect": [
										940.0,
										260.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.8",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-39",
									"patching_rect": [
										940.0,
										290.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.8",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-40",
									"patching_rect": [
										140.0,
										530.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "expr cos(($f1 + 1.) * 0.785398)",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-41",
									"patching_rect": [
										340.0,
										440.0,
										178.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "expr sin(($f1 + 1.) * 0.785398)",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-42",
									"patching_rect": [
										530.0,
										440.0,
										178.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-43",
									"patching_rect": [
										340.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-44",
									"patching_rect": [
										530.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.707",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-45",
									"patching_rect": [
										340.0,
										500.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.707",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-46",
									"patching_rect": [
										530.0,
										500.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.707",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-47",
									"patching_rect": [
										140.0,
										576.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.707",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-48",
									"patching_rect": [
										220.0,
										576.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-49",
									"patching_rect": [
										730.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-50",
									"patching_rect": [
										840.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-51",
									"patching_rect": [
										730.0,
										500.0,
										64.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-52",
									"patching_rect": [
										840.0,
										500.0,
										64.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-53",
									"patching_rect": [
										340.0,
										576.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-54",
									"patching_rect": [
										420.0,
										576.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "peakamp~ 80",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-55",
									"patching_rect": [
										520.0,
										576.0,
										86.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-56",
									"patching_rect": [
										140.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-57",
									"patching_rect": [
										220.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-58",
									"patching_rect": [
										340.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-59",
									"patching_rect": [
										420.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-60",
									"patching_rect": [
										520.0,
										632.0,
										48.0,
										22.0
									]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-1",
										0
									],
									"destination": [
										"obj-2",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										0
									],
									"destination": [
										"obj-4",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										1
									],
									"destination": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										2
									],
									"destination": [
										"obj-7",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										3
									],
									"destination": [
										"obj-8",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										1
									],
									"destination": [
										"obj-9",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-9",
										0
									],
									"destination": [
										"obj-11",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-11",
										0
									],
									"destination": [
										"obj-10",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-10",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										0
									],
									"destination": [
										"obj-7",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										1
									],
									"destination": [
										"obj-8",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-5",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-6",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-7",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-8",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										2
									],
									"destination": [
										"obj-12",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										3
									],
									"destination": [
										"obj-12",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										5
									],
									"destination": [
										"obj-13",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-13",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-14",
										0
									],
									"destination": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										16
									],
									"destination": [
										"obj-15",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										7
									],
									"destination": [
										"obj-15",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-15",
										0
									],
									"destination": [
										"obj-16",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-12",
										0
									],
									"destination": [
										"obj-17",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-16",
										0
									],
									"destination": [
										"obj-17",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-17",
										0
									],
									"destination": [
										"obj-18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-18",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										9
									],
									"destination": [
										"obj-20",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										12
									],
									"destination": [
										"obj-21",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-21",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-21",
										0
									],
									"destination": [
										"obj-20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-20",
										0
									],
									"destination": [
										"obj-22",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										10
									],
									"destination": [
										"obj-22",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										11
									],
									"destination": [
										"obj-22",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-22",
										0
									],
									"destination": [
										"obj-23",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-23",
										0
									],
									"destination": [
										"obj-24",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										7
									],
									"destination": [
										"obj-25",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										3
									],
									"destination": [
										"obj-25",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-25",
										0
									],
									"destination": [
										"obj-26",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-26",
										0
									],
									"destination": [
										"obj-27",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-24",
										0
									],
									"destination": [
										"obj-27",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-27",
										0
									],
									"destination": [
										"obj-28",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										8
									],
									"destination": [
										"obj-29",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										4
									],
									"destination": [
										"obj-29",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-29",
										0
									],
									"destination": [
										"obj-30",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-19",
										0
									],
									"destination": [
										"obj-31",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-28",
										0
									],
									"destination": [
										"obj-31",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-30",
										0
									],
									"destination": [
										"obj-31",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										6
									],
									"destination": [
										"obj-32",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										0
									],
									"destination": [
										"obj-32",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										2
									],
									"destination": [
										"obj-32",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										1
									],
									"destination": [
										"obj-32",
										3
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										13
									],
									"destination": [
										"obj-33",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-33",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-33",
										0
									],
									"destination": [
										"obj-34",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										14
									],
									"destination": [
										"obj-34",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										15
									],
									"destination": [
										"obj-34",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-34",
										0
									],
									"destination": [
										"obj-35",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-35",
										0
									],
									"destination": [
										"obj-36",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-32",
										0
									],
									"destination": [
										"obj-37",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-36",
										0
									],
									"destination": [
										"obj-37",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										20
									],
									"destination": [
										"obj-38",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										1
									],
									"destination": [
										"obj-38",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-38",
										0
									],
									"destination": [
										"obj-39",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-37",
										0
									],
									"destination": [
										"obj-40",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-39",
										0
									],
									"destination": [
										"obj-40",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										19
									],
									"destination": [
										"obj-41",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										2
									],
									"destination": [
										"obj-41",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										19
									],
									"destination": [
										"obj-42",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										2
									],
									"destination": [
										"obj-42",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-41",
										0
									],
									"destination": [
										"obj-43",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-42",
										0
									],
									"destination": [
										"obj-44",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-43",
										0
									],
									"destination": [
										"obj-45",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-44",
										0
									],
									"destination": [
										"obj-46",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-47",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-45",
										0
									],
									"destination": [
										"obj-47",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-48",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-46",
										0
									],
									"destination": [
										"obj-48",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										17
									],
									"destination": [
										"obj-49",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										5
									],
									"destination": [
										"obj-49",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										18
									],
									"destination": [
										"obj-50",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										6
									],
									"destination": [
										"obj-50",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-49",
										0
									],
									"destination": [
										"obj-51",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-50",
										0
									],
									"destination": [
										"obj-52",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-53",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-51",
										0
									],
									"destination": [
										"obj-53",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-54",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-52",
										0
									],
									"destination": [
										"obj-54",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-55",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-47",
										0
									],
									"destination": [
										"obj-56",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-48",
										0
									],
									"destination": [
										"obj-57",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-53",
										0
									],
									"destination": [
										"obj-58",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-54",
										0
									],
									"destination": [
										"obj-59",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-55",
										0
									],
									"destination": [
										"obj-60",
										0
									]
								}
							}
						]
					},
					"id": "obj-83",
					"patching_rect": [
						136.0,
						376.0,
						86.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend meter_in 6",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-84",
					"patching_rect": [
						1160.0,
						440.0,
						120.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "p voice_7",
					"numinlets": 1,
					"numoutlets": 5,
					"outlettype": [
						"signal",
						"signal",
						"signal",
						"signal",
						"float"
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 8,
							"minor": 6,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "box",
						"rect": [
							60.0,
							60.0,
							1180.0,
							760.0
						],
						"bglocked": 0,
						"openinpresentation": 0,
						"default_fontsize": 11.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridonopen": 1,
						"gridsize": [
							15.0,
							15.0
						],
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
						"devicewidth": 0.0,
						"description": "DigiM4L \u2014 Elektron Digitakt-inspired 8-track sampler, step sequencer, P-locks & FX",
						"digest": "8-track Digitakt-style sampler & sequencer",
						"tags": "digitakt sampler sequencer drum machine m4l",
						"style": "",
						"subpatcher_template": "",
						"assistshowspatchername": 0,
						"boxes": [
							{
								"box": {
									"maxclass": "newobj",
									"text": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-1",
									"patching_rect": [
										40.0,
										20.0,
										44.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "route trig p_vol p_pan p_frq p_res p_dly p_rev p_od",
									"numinlets": 1,
									"numoutlets": 9,
									"outlettype": [
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										""
									],
									"id": "obj-2",
									"patching_rect": [
										40.0,
										56.0,
										360.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "unpack s f f f f i i f f f f f i f f f f f f f f",
									"numinlets": 1,
									"numoutlets": 21,
									"outlettype": [
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										""
									],
									"id": "obj-3",
									"patching_rect": [
										40.0,
										96.0,
										480.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "t b s",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"bang",
										""
									],
									"id": "obj-4",
									"patching_rect": [
										40.0,
										136.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "set $1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-5",
									"patching_rect": [
										80.0,
										174.0,
										58.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "sig~ 1.",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-6",
									"patching_rect": [
										150.0,
										220.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-7",
									"patching_rect": [
										190.0,
										152.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 500.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-8",
									"patching_rect": [
										245.0,
										152.0,
										54.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "< 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"int"
									],
									"id": "obj-9",
									"patching_rect": [
										150.0,
										152.0,
										42.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "gate 2 1",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"id": "obj-10",
									"patching_rect": [
										150.0,
										184.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+ 1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"int"
									],
									"id": "obj-11",
									"patching_rect": [
										108.0,
										176.0,
										38.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "groove~ ---dt_b7 @loopinterp 1",
									"numinlets": 3,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"signal"
									],
									"id": "obj-12",
									"patching_rect": [
										140.0,
										270.0,
										210.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "loop $1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-13",
									"patching_rect": [
										300.0,
										210.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "loadmess 0.",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-14",
									"patching_rect": [
										300.0,
										240.0,
										82.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-15",
									"patching_rect": [
										420.0,
										220.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 1.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-16",
									"patching_rect": [
										420.0,
										250.0,
										64.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 1.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-17",
									"patching_rect": [
										140.0,
										316.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tanh~",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-18",
									"patching_rect": [
										140.0,
										346.0,
										54.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.78",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-19",
									"patching_rect": [
										140.0,
										376.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-20",
									"patching_rect": [
										520.0,
										152.0,
										44.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "gate 1 1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-21",
									"patching_rect": [
										470.0,
										126.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f f f",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-22",
									"patching_rect": [
										520.0,
										188.0,
										76.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "0., $1 $2 0. $3",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-23",
									"patching_rect": [
										520.0,
										218.0,
										102.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-24",
									"patching_rect": [
										520.0,
										248.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-25",
									"patching_rect": [
										640.0,
										188.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 12000.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-26",
									"patching_rect": [
										640.0,
										220.0,
										86.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-27",
									"patching_rect": [
										590.0,
										290.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "clip~ 25. 18000.",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-28",
									"patching_rect": [
										590.0,
										322.0,
										102.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-29",
									"patching_rect": [
										735.0,
										188.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.1",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-30",
									"patching_rect": [
										735.0,
										220.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "svf~ 12000. 0.1",
									"numinlets": 3,
									"numoutlets": 4,
									"outlettype": [
										"signal",
										"signal",
										"signal",
										"signal"
									],
									"id": "obj-31",
									"patching_rect": [
										140.0,
										416.0,
										130.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "selector~ 3 1",
									"numinlets": 4,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-32",
									"patching_rect": [
										140.0,
										456.0,
										106.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 1.5",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-33",
									"patching_rect": [
										830.0,
										126.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f f f",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-34",
									"patching_rect": [
										830.0,
										156.0,
										76.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "0., 1. $1 1. $2 0. $3",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-35",
									"patching_rect": [
										830.0,
										190.0,
										134.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-36",
									"patching_rect": [
										830.0,
										224.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-37",
									"patching_rect": [
										140.0,
										496.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-38",
									"patching_rect": [
										940.0,
										260.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.8",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-39",
									"patching_rect": [
										940.0,
										290.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.8",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-40",
									"patching_rect": [
										140.0,
										530.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "expr cos(($f1 + 1.) * 0.785398)",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-41",
									"patching_rect": [
										340.0,
										440.0,
										178.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "expr sin(($f1 + 1.) * 0.785398)",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-42",
									"patching_rect": [
										530.0,
										440.0,
										178.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-43",
									"patching_rect": [
										340.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-44",
									"patching_rect": [
										530.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.707",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-45",
									"patching_rect": [
										340.0,
										500.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.707",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-46",
									"patching_rect": [
										530.0,
										500.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.707",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-47",
									"patching_rect": [
										140.0,
										576.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.707",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-48",
									"patching_rect": [
										220.0,
										576.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-49",
									"patching_rect": [
										730.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-50",
									"patching_rect": [
										840.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-51",
									"patching_rect": [
										730.0,
										500.0,
										64.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-52",
									"patching_rect": [
										840.0,
										500.0,
										64.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-53",
									"patching_rect": [
										340.0,
										576.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-54",
									"patching_rect": [
										420.0,
										576.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "peakamp~ 80",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-55",
									"patching_rect": [
										520.0,
										576.0,
										86.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-56",
									"patching_rect": [
										140.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-57",
									"patching_rect": [
										220.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-58",
									"patching_rect": [
										340.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-59",
									"patching_rect": [
										420.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-60",
									"patching_rect": [
										520.0,
										632.0,
										48.0,
										22.0
									]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-1",
										0
									],
									"destination": [
										"obj-2",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										0
									],
									"destination": [
										"obj-4",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										1
									],
									"destination": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										2
									],
									"destination": [
										"obj-7",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										3
									],
									"destination": [
										"obj-8",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										1
									],
									"destination": [
										"obj-9",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-9",
										0
									],
									"destination": [
										"obj-11",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-11",
										0
									],
									"destination": [
										"obj-10",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-10",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										0
									],
									"destination": [
										"obj-7",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										1
									],
									"destination": [
										"obj-8",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-5",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-6",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-7",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-8",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										2
									],
									"destination": [
										"obj-12",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										3
									],
									"destination": [
										"obj-12",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										5
									],
									"destination": [
										"obj-13",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-13",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-14",
										0
									],
									"destination": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										16
									],
									"destination": [
										"obj-15",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										7
									],
									"destination": [
										"obj-15",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-15",
										0
									],
									"destination": [
										"obj-16",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-12",
										0
									],
									"destination": [
										"obj-17",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-16",
										0
									],
									"destination": [
										"obj-17",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-17",
										0
									],
									"destination": [
										"obj-18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-18",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										9
									],
									"destination": [
										"obj-20",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										12
									],
									"destination": [
										"obj-21",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-21",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-21",
										0
									],
									"destination": [
										"obj-20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-20",
										0
									],
									"destination": [
										"obj-22",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										10
									],
									"destination": [
										"obj-22",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										11
									],
									"destination": [
										"obj-22",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-22",
										0
									],
									"destination": [
										"obj-23",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-23",
										0
									],
									"destination": [
										"obj-24",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										7
									],
									"destination": [
										"obj-25",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										3
									],
									"destination": [
										"obj-25",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-25",
										0
									],
									"destination": [
										"obj-26",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-26",
										0
									],
									"destination": [
										"obj-27",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-24",
										0
									],
									"destination": [
										"obj-27",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-27",
										0
									],
									"destination": [
										"obj-28",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										8
									],
									"destination": [
										"obj-29",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										4
									],
									"destination": [
										"obj-29",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-29",
										0
									],
									"destination": [
										"obj-30",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-19",
										0
									],
									"destination": [
										"obj-31",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-28",
										0
									],
									"destination": [
										"obj-31",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-30",
										0
									],
									"destination": [
										"obj-31",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										6
									],
									"destination": [
										"obj-32",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										0
									],
									"destination": [
										"obj-32",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										2
									],
									"destination": [
										"obj-32",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										1
									],
									"destination": [
										"obj-32",
										3
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										13
									],
									"destination": [
										"obj-33",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-33",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-33",
										0
									],
									"destination": [
										"obj-34",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										14
									],
									"destination": [
										"obj-34",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										15
									],
									"destination": [
										"obj-34",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-34",
										0
									],
									"destination": [
										"obj-35",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-35",
										0
									],
									"destination": [
										"obj-36",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-32",
										0
									],
									"destination": [
										"obj-37",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-36",
										0
									],
									"destination": [
										"obj-37",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										20
									],
									"destination": [
										"obj-38",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										1
									],
									"destination": [
										"obj-38",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-38",
										0
									],
									"destination": [
										"obj-39",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-37",
										0
									],
									"destination": [
										"obj-40",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-39",
										0
									],
									"destination": [
										"obj-40",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										19
									],
									"destination": [
										"obj-41",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										2
									],
									"destination": [
										"obj-41",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										19
									],
									"destination": [
										"obj-42",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										2
									],
									"destination": [
										"obj-42",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-41",
										0
									],
									"destination": [
										"obj-43",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-42",
										0
									],
									"destination": [
										"obj-44",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-43",
										0
									],
									"destination": [
										"obj-45",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-44",
										0
									],
									"destination": [
										"obj-46",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-47",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-45",
										0
									],
									"destination": [
										"obj-47",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-48",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-46",
										0
									],
									"destination": [
										"obj-48",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										17
									],
									"destination": [
										"obj-49",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										5
									],
									"destination": [
										"obj-49",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										18
									],
									"destination": [
										"obj-50",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										6
									],
									"destination": [
										"obj-50",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-49",
										0
									],
									"destination": [
										"obj-51",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-50",
										0
									],
									"destination": [
										"obj-52",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-53",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-51",
										0
									],
									"destination": [
										"obj-53",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-54",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-52",
										0
									],
									"destination": [
										"obj-54",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-55",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-47",
										0
									],
									"destination": [
										"obj-56",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-48",
										0
									],
									"destination": [
										"obj-57",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-53",
										0
									],
									"destination": [
										"obj-58",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-54",
										0
									],
									"destination": [
										"obj-59",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-55",
										0
									],
									"destination": [
										"obj-60",
										0
									]
								}
							}
						]
					},
					"id": "obj-85",
					"patching_rect": [
						232.0,
						376.0,
						86.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend meter_in 7",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-86",
					"patching_rect": [
						1160.0,
						468.0,
						120.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "p voice_8",
					"numinlets": 1,
					"numoutlets": 5,
					"outlettype": [
						"signal",
						"signal",
						"signal",
						"signal",
						"float"
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 8,
							"minor": 6,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "box",
						"rect": [
							60.0,
							60.0,
							1180.0,
							760.0
						],
						"bglocked": 0,
						"openinpresentation": 0,
						"default_fontsize": 11.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridonopen": 1,
						"gridsize": [
							15.0,
							15.0
						],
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
						"devicewidth": 0.0,
						"description": "DigiM4L \u2014 Elektron Digitakt-inspired 8-track sampler, step sequencer, P-locks & FX",
						"digest": "8-track Digitakt-style sampler & sequencer",
						"tags": "digitakt sampler sequencer drum machine m4l",
						"style": "",
						"subpatcher_template": "",
						"assistshowspatchername": 0,
						"boxes": [
							{
								"box": {
									"maxclass": "newobj",
									"text": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-1",
									"patching_rect": [
										40.0,
										20.0,
										44.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "route trig p_vol p_pan p_frq p_res p_dly p_rev p_od",
									"numinlets": 1,
									"numoutlets": 9,
									"outlettype": [
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										""
									],
									"id": "obj-2",
									"patching_rect": [
										40.0,
										56.0,
										360.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "unpack s f f f f i i f f f f f i f f f f f f f f",
									"numinlets": 1,
									"numoutlets": 21,
									"outlettype": [
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										""
									],
									"id": "obj-3",
									"patching_rect": [
										40.0,
										96.0,
										480.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "t b s",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"bang",
										""
									],
									"id": "obj-4",
									"patching_rect": [
										40.0,
										136.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "set $1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-5",
									"patching_rect": [
										80.0,
										174.0,
										58.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "sig~ 1.",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-6",
									"patching_rect": [
										150.0,
										220.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-7",
									"patching_rect": [
										190.0,
										152.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 500.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-8",
									"patching_rect": [
										245.0,
										152.0,
										54.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "< 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"int"
									],
									"id": "obj-9",
									"patching_rect": [
										150.0,
										152.0,
										42.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "gate 2 1",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"id": "obj-10",
									"patching_rect": [
										150.0,
										184.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+ 1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"int"
									],
									"id": "obj-11",
									"patching_rect": [
										108.0,
										176.0,
										38.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "groove~ ---dt_b8 @loopinterp 1",
									"numinlets": 3,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"signal"
									],
									"id": "obj-12",
									"patching_rect": [
										140.0,
										270.0,
										210.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "loop $1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-13",
									"patching_rect": [
										300.0,
										210.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "loadmess 0.",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-14",
									"patching_rect": [
										300.0,
										240.0,
										82.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-15",
									"patching_rect": [
										420.0,
										220.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 1.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-16",
									"patching_rect": [
										420.0,
										250.0,
										64.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 1.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-17",
									"patching_rect": [
										140.0,
										316.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tanh~",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-18",
									"patching_rect": [
										140.0,
										346.0,
										54.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.78",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-19",
									"patching_rect": [
										140.0,
										376.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-20",
									"patching_rect": [
										520.0,
										152.0,
										44.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "gate 1 1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-21",
									"patching_rect": [
										470.0,
										126.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f f f",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-22",
									"patching_rect": [
										520.0,
										188.0,
										76.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "0., $1 $2 0. $3",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-23",
									"patching_rect": [
										520.0,
										218.0,
										102.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-24",
									"patching_rect": [
										520.0,
										248.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-25",
									"patching_rect": [
										640.0,
										188.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 12000.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-26",
									"patching_rect": [
										640.0,
										220.0,
										86.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-27",
									"patching_rect": [
										590.0,
										290.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "clip~ 25. 18000.",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-28",
									"patching_rect": [
										590.0,
										322.0,
										102.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-29",
									"patching_rect": [
										735.0,
										188.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.1",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-30",
									"patching_rect": [
										735.0,
										220.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "svf~ 12000. 0.1",
									"numinlets": 3,
									"numoutlets": 4,
									"outlettype": [
										"signal",
										"signal",
										"signal",
										"signal"
									],
									"id": "obj-31",
									"patching_rect": [
										140.0,
										416.0,
										130.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "selector~ 3 1",
									"numinlets": 4,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-32",
									"patching_rect": [
										140.0,
										456.0,
										106.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "f 1.5",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-33",
									"patching_rect": [
										830.0,
										126.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f f f",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-34",
									"patching_rect": [
										830.0,
										156.0,
										76.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "0., 1. $1 1. $2 0. $3",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-35",
									"patching_rect": [
										830.0,
										190.0,
										134.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-36",
									"patching_rect": [
										830.0,
										224.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-37",
									"patching_rect": [
										140.0,
										496.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-38",
									"patching_rect": [
										940.0,
										260.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.8",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-39",
									"patching_rect": [
										940.0,
										290.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.8",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-40",
									"patching_rect": [
										140.0,
										530.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "expr cos(($f1 + 1.) * 0.785398)",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-41",
									"patching_rect": [
										340.0,
										440.0,
										178.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "expr sin(($f1 + 1.) * 0.785398)",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-42",
									"patching_rect": [
										530.0,
										440.0,
										178.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-43",
									"patching_rect": [
										340.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-44",
									"patching_rect": [
										530.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.707",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-45",
									"patching_rect": [
										340.0,
										500.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.707",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-46",
									"patching_rect": [
										530.0,
										500.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.707",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-47",
									"patching_rect": [
										140.0,
										576.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.707",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-48",
									"patching_rect": [
										220.0,
										576.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-49",
									"patching_rect": [
										730.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 16.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-50",
									"patching_rect": [
										840.0,
										470.0,
										68.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-51",
									"patching_rect": [
										730.0,
										500.0,
										64.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-52",
									"patching_rect": [
										840.0,
										500.0,
										64.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-53",
									"patching_rect": [
										340.0,
										576.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-54",
									"patching_rect": [
										420.0,
										576.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "peakamp~ 80",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-55",
									"patching_rect": [
										520.0,
										576.0,
										86.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-56",
									"patching_rect": [
										140.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-57",
									"patching_rect": [
										220.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-58",
									"patching_rect": [
										340.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-59",
									"patching_rect": [
										420.0,
										632.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-60",
									"patching_rect": [
										520.0,
										632.0,
										48.0,
										22.0
									]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-1",
										0
									],
									"destination": [
										"obj-2",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										0
									],
									"destination": [
										"obj-4",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										1
									],
									"destination": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										2
									],
									"destination": [
										"obj-7",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										3
									],
									"destination": [
										"obj-8",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										1
									],
									"destination": [
										"obj-9",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-9",
										0
									],
									"destination": [
										"obj-11",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-11",
										0
									],
									"destination": [
										"obj-10",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-10",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										0
									],
									"destination": [
										"obj-7",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										1
									],
									"destination": [
										"obj-8",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-5",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-6",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-7",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-8",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										2
									],
									"destination": [
										"obj-12",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										3
									],
									"destination": [
										"obj-12",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										5
									],
									"destination": [
										"obj-13",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-13",
										0
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-14",
										0
									],
									"destination": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										16
									],
									"destination": [
										"obj-15",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										7
									],
									"destination": [
										"obj-15",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-15",
										0
									],
									"destination": [
										"obj-16",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-12",
										0
									],
									"destination": [
										"obj-17",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-16",
										0
									],
									"destination": [
										"obj-17",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-17",
										0
									],
									"destination": [
										"obj-18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-18",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										9
									],
									"destination": [
										"obj-20",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										12
									],
									"destination": [
										"obj-21",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-21",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-21",
										0
									],
									"destination": [
										"obj-20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-20",
										0
									],
									"destination": [
										"obj-22",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										10
									],
									"destination": [
										"obj-22",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										11
									],
									"destination": [
										"obj-22",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-22",
										0
									],
									"destination": [
										"obj-23",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-23",
										0
									],
									"destination": [
										"obj-24",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										7
									],
									"destination": [
										"obj-25",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										3
									],
									"destination": [
										"obj-25",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-25",
										0
									],
									"destination": [
										"obj-26",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-26",
										0
									],
									"destination": [
										"obj-27",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-24",
										0
									],
									"destination": [
										"obj-27",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-27",
										0
									],
									"destination": [
										"obj-28",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										8
									],
									"destination": [
										"obj-29",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										4
									],
									"destination": [
										"obj-29",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-29",
										0
									],
									"destination": [
										"obj-30",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-19",
										0
									],
									"destination": [
										"obj-31",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-28",
										0
									],
									"destination": [
										"obj-31",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-30",
										0
									],
									"destination": [
										"obj-31",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										6
									],
									"destination": [
										"obj-32",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										0
									],
									"destination": [
										"obj-32",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										2
									],
									"destination": [
										"obj-32",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										1
									],
									"destination": [
										"obj-32",
										3
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										13
									],
									"destination": [
										"obj-33",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-33",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-33",
										0
									],
									"destination": [
										"obj-34",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										14
									],
									"destination": [
										"obj-34",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										15
									],
									"destination": [
										"obj-34",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-34",
										0
									],
									"destination": [
										"obj-35",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-35",
										0
									],
									"destination": [
										"obj-36",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-32",
										0
									],
									"destination": [
										"obj-37",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-36",
										0
									],
									"destination": [
										"obj-37",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										20
									],
									"destination": [
										"obj-38",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										1
									],
									"destination": [
										"obj-38",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-38",
										0
									],
									"destination": [
										"obj-39",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-37",
										0
									],
									"destination": [
										"obj-40",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-39",
										0
									],
									"destination": [
										"obj-40",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										19
									],
									"destination": [
										"obj-41",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										2
									],
									"destination": [
										"obj-41",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										19
									],
									"destination": [
										"obj-42",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										2
									],
									"destination": [
										"obj-42",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-41",
										0
									],
									"destination": [
										"obj-43",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-42",
										0
									],
									"destination": [
										"obj-44",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-43",
										0
									],
									"destination": [
										"obj-45",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-44",
										0
									],
									"destination": [
										"obj-46",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-47",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-45",
										0
									],
									"destination": [
										"obj-47",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-48",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-46",
										0
									],
									"destination": [
										"obj-48",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										17
									],
									"destination": [
										"obj-49",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										5
									],
									"destination": [
										"obj-49",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										18
									],
									"destination": [
										"obj-50",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										6
									],
									"destination": [
										"obj-50",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-49",
										0
									],
									"destination": [
										"obj-51",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-50",
										0
									],
									"destination": [
										"obj-52",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-53",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-51",
										0
									],
									"destination": [
										"obj-53",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-54",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-52",
										0
									],
									"destination": [
										"obj-54",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-55",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-47",
										0
									],
									"destination": [
										"obj-56",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-48",
										0
									],
									"destination": [
										"obj-57",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-53",
										0
									],
									"destination": [
										"obj-58",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-54",
										0
									],
									"destination": [
										"obj-59",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-55",
										0
									],
									"destination": [
										"obj-60",
										0
									]
								}
							}
						]
					},
					"id": "obj-87",
					"patching_rect": [
						328.0,
						376.0,
						86.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend meter_in 8",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"id": "obj-88",
					"patching_rect": [
						1160.0,
						496.0,
						120.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "p fx_delay",
					"numinlets": 2,
					"numoutlets": 3,
					"outlettype": [
						"signal",
						"signal",
						"signal"
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 8,
							"minor": 6,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "box",
						"rect": [
							60.0,
							60.0,
							960.0,
							620.0
						],
						"bglocked": 0,
						"openinpresentation": 0,
						"default_fontsize": 11.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridonopen": 1,
						"gridsize": [
							15.0,
							15.0
						],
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
						"devicewidth": 0.0,
						"description": "DigiM4L \u2014 Elektron Digitakt-inspired 8-track sampler, step sequencer, P-locks & FX",
						"digest": "8-track Digitakt-style sampler & sequencer",
						"tags": "digitakt sampler sequencer drum machine m4l",
						"style": "",
						"subpatcher_template": "",
						"assistshowspatchername": 0,
						"boxes": [
							{
								"box": {
									"maxclass": "newobj",
									"text": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-1",
									"patching_rect": [
										40.0,
										20.0,
										44.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-2",
									"patching_rect": [
										320.0,
										20.0,
										44.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "route time_l time_r ping fb hpf lpf rev vol",
									"numinlets": 1,
									"numoutlets": 9,
									"outlettype": [
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										""
									],
									"id": "obj-3",
									"patching_rect": [
										320.0,
										56.0,
										300.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 60.0",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-4",
									"patching_rect": [
										280.0,
										110.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 360.0",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-5",
									"patching_rect": [
										280.0,
										140.0,
										82.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 60.0",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-6",
									"patching_rect": [
										370.0,
										110.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 180.0",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-7",
									"patching_rect": [
										370.0,
										140.0,
										82.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 25.0",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-8",
									"patching_rect": [
										470.0,
										110.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.42",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-9",
									"patching_rect": [
										470.0,
										140.0,
										82.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 25.0",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-10",
									"patching_rect": [
										560.0,
										110.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 180.0",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-11",
									"patching_rect": [
										560.0,
										140.0,
										82.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 25.0",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-12",
									"patching_rect": [
										650.0,
										110.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 6500.0",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-13",
									"patching_rect": [
										650.0,
										140.0,
										82.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 25.0",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-14",
									"patching_rect": [
										740.0,
										110.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.18",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-15",
									"patching_rect": [
										740.0,
										140.0,
										82.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 25.0",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-16",
									"patching_rect": [
										830.0,
										110.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.65",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-17",
									"patching_rect": [
										830.0,
										140.0,
										82.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tapin~ 2600",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"tapconnect"
									],
									"id": "obj-18",
									"patching_rect": [
										80.0,
										210.0,
										84.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tapin~ 2600",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"tapconnect"
									],
									"id": "obj-19",
									"patching_rect": [
										200.0,
										210.0,
										84.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tapout~ 360",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-20",
									"patching_rect": [
										80.0,
										248.0,
										84.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tapout~ 180",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-21",
									"patching_rect": [
										200.0,
										248.0,
										84.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tanh~",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-22",
									"patching_rect": [
										80.0,
										290.0,
										54.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tanh~",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-23",
									"patching_rect": [
										200.0,
										290.0,
										54.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "svf~ 180. 0.15",
									"numinlets": 3,
									"numoutlets": 4,
									"outlettype": [
										"signal",
										"signal",
										"signal",
										"signal"
									],
									"id": "obj-24",
									"patching_rect": [
										80.0,
										326.0,
										98.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "svf~ 180. 0.15",
									"numinlets": 3,
									"numoutlets": 4,
									"outlettype": [
										"signal",
										"signal",
										"signal",
										"signal"
									],
									"id": "obj-25",
									"patching_rect": [
										200.0,
										326.0,
										98.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "svf~ 6500. 0.15",
									"numinlets": 3,
									"numoutlets": 4,
									"outlettype": [
										"signal",
										"signal",
										"signal",
										"signal"
									],
									"id": "obj-26",
									"patching_rect": [
										80.0,
										366.0,
										102.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "svf~ 6500. 0.15",
									"numinlets": 3,
									"numoutlets": 4,
									"outlettype": [
										"signal",
										"signal",
										"signal",
										"signal"
									],
									"id": "obj-27",
									"patching_rect": [
										200.0,
										366.0,
										102.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.42",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-28",
									"patching_rect": [
										80.0,
										406.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.42",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-29",
									"patching_rect": [
										200.0,
										406.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.65",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-30",
									"patching_rect": [
										340.0,
										460.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.65",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-31",
									"patching_rect": [
										420.0,
										460.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-32",
									"patching_rect": [
										520.0,
										420.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.5",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-33",
									"patching_rect": [
										520.0,
										450.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.18",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-34",
									"patching_rect": [
										520.0,
										480.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-35",
									"patching_rect": [
										340.0,
										530.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-36",
									"patching_rect": [
										420.0,
										530.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-37",
									"patching_rect": [
										520.0,
										530.0,
										48.0,
										22.0
									]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										0
									],
									"destination": [
										"obj-4",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										1
									],
									"destination": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-6",
										0
									],
									"destination": [
										"obj-7",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										3
									],
									"destination": [
										"obj-8",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-8",
										0
									],
									"destination": [
										"obj-9",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										4
									],
									"destination": [
										"obj-10",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										0
									],
									"destination": [
										"obj-11",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										5
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-12",
										0
									],
									"destination": [
										"obj-13",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										6
									],
									"destination": [
										"obj-14",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-14",
										0
									],
									"destination": [
										"obj-15",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										7
									],
									"destination": [
										"obj-16",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-16",
										0
									],
									"destination": [
										"obj-17",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										0
									],
									"destination": [
										"obj-18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-18",
										0
									],
									"destination": [
										"obj-20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-19",
										0
									],
									"destination": [
										"obj-21",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-5",
										0
									],
									"destination": [
										"obj-20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-7",
										0
									],
									"destination": [
										"obj-21",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-20",
										0
									],
									"destination": [
										"obj-22",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-21",
										0
									],
									"destination": [
										"obj-23",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-22",
										0
									],
									"destination": [
										"obj-24",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-11",
										0
									],
									"destination": [
										"obj-24",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-23",
										0
									],
									"destination": [
										"obj-25",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-11",
										0
									],
									"destination": [
										"obj-25",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-24",
										1
									],
									"destination": [
										"obj-26",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-13",
										0
									],
									"destination": [
										"obj-26",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-25",
										1
									],
									"destination": [
										"obj-27",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-13",
										0
									],
									"destination": [
										"obj-27",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-26",
										0
									],
									"destination": [
										"obj-28",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-9",
										0
									],
									"destination": [
										"obj-28",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-27",
										0
									],
									"destination": [
										"obj-29",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-9",
										0
									],
									"destination": [
										"obj-29",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-28",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-29",
										0
									],
									"destination": [
										"obj-18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-20",
										0
									],
									"destination": [
										"obj-30",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-17",
										0
									],
									"destination": [
										"obj-30",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-21",
										0
									],
									"destination": [
										"obj-31",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-17",
										0
									],
									"destination": [
										"obj-31",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-20",
										0
									],
									"destination": [
										"obj-32",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-21",
										0
									],
									"destination": [
										"obj-32",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-32",
										0
									],
									"destination": [
										"obj-33",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-33",
										0
									],
									"destination": [
										"obj-34",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-15",
										0
									],
									"destination": [
										"obj-34",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-30",
										0
									],
									"destination": [
										"obj-35",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										0
									],
									"destination": [
										"obj-36",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-34",
										0
									],
									"destination": [
										"obj-37",
										0
									]
								}
							}
						]
					},
					"id": "obj-89",
					"patching_rect": [
						190.0,
						480.0,
						90.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "+~ 0.",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"id": "obj-90",
					"patching_rect": [
						300.0,
						480.0,
						56.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "p fx_reverb",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 8,
							"minor": 6,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "box",
						"rect": [
							60.0,
							60.0,
							1020.0,
							700.0
						],
						"bglocked": 0,
						"openinpresentation": 0,
						"default_fontsize": 11.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridonopen": 1,
						"gridsize": [
							15.0,
							15.0
						],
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
						"devicewidth": 0.0,
						"description": "DigiM4L \u2014 Elektron Digitakt-inspired 8-track sampler, step sequencer, P-locks & FX",
						"digest": "8-track Digitakt-style sampler & sequencer",
						"tags": "digitakt sampler sequencer drum machine m4l",
						"style": "",
						"subpatcher_template": "",
						"assistshowspatchername": 0,
						"boxes": [
							{
								"box": {
									"maxclass": "newobj",
									"text": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-1",
									"patching_rect": [
										40.0,
										20.0,
										44.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-2",
									"patching_rect": [
										320.0,
										20.0,
										44.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "route pre dec dmp shf hpf size wid vol",
									"numinlets": 1,
									"numoutlets": 9,
									"outlettype": [
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										""
									],
									"id": "obj-3",
									"patching_rect": [
										320.0,
										56.0,
										300.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 40.0",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-4",
									"patching_rect": [
										300.0,
										108.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 20.0",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-5",
									"patching_rect": [
										300.0,
										136.0,
										82.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 30.0",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-6",
									"patching_rect": [
										390.0,
										108.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.72",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-7",
									"patching_rect": [
										390.0,
										136.0,
										82.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 30.0",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-8",
									"patching_rect": [
										480.0,
										108.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 5200.0",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-9",
									"patching_rect": [
										480.0,
										136.0,
										82.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 30.0",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-10",
									"patching_rect": [
										570.0,
										108.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 180.0",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-11",
									"patching_rect": [
										570.0,
										136.0,
										82.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 50.0",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-12",
									"patching_rect": [
										660.0,
										108.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.78",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-13",
									"patching_rect": [
										660.0,
										136.0,
										82.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 25.0",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-14",
									"patching_rect": [
										750.0,
										108.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.62",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-15",
									"patching_rect": [
										750.0,
										136.0,
										82.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "svf~ 180. 0.1",
									"numinlets": 3,
									"numoutlets": 4,
									"outlettype": [
										"signal",
										"signal",
										"signal",
										"signal"
									],
									"id": "obj-16",
									"patching_rect": [
										40.0,
										120.0,
										92.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tapin~ 220",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"tapconnect"
									],
									"id": "obj-17",
									"patching_rect": [
										40.0,
										170.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tapout~ 20",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-18",
									"patching_rect": [
										40.0,
										204.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-19",
									"patching_rect": [
										140.0,
										446.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-20",
									"patching_rect": [
										560.0,
										446.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 29.7",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-21",
									"patching_rect": [
										40.0,
										268.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tapin~ 120",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"tapconnect"
									],
									"id": "obj-22",
									"patching_rect": [
										40.0,
										300.0,
										76.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tapout~ 29.7",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-23",
									"patching_rect": [
										40.0,
										332.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "onepole~ 4200.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-24",
									"patching_rect": [
										40.0,
										364.0,
										86.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.72",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-25",
									"patching_rect": [
										40.0,
										396.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 37.1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-26",
									"patching_rect": [
										140.0,
										268.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tapin~ 120",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"tapconnect"
									],
									"id": "obj-27",
									"patching_rect": [
										140.0,
										300.0,
										76.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tapout~ 37.1",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-28",
									"patching_rect": [
										140.0,
										332.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "onepole~ 4200.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-29",
									"patching_rect": [
										140.0,
										364.0,
										86.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.72",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-30",
									"patching_rect": [
										140.0,
										396.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 41.1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-31",
									"patching_rect": [
										240.0,
										268.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tapin~ 120",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"tapconnect"
									],
									"id": "obj-32",
									"patching_rect": [
										240.0,
										300.0,
										76.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tapout~ 41.1",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-33",
									"patching_rect": [
										240.0,
										332.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "onepole~ 4200.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-34",
									"patching_rect": [
										240.0,
										364.0,
										86.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.72",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-35",
									"patching_rect": [
										240.0,
										396.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 43.7",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-36",
									"patching_rect": [
										340.0,
										268.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tapin~ 120",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"tapconnect"
									],
									"id": "obj-37",
									"patching_rect": [
										340.0,
										300.0,
										76.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tapout~ 43.7",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-38",
									"patching_rect": [
										340.0,
										332.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "onepole~ 4200.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-39",
									"patching_rect": [
										340.0,
										364.0,
										86.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.72",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-40",
									"patching_rect": [
										340.0,
										396.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 32.0",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-41",
									"patching_rect": [
										460.0,
										268.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tapin~ 120",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"tapconnect"
									],
									"id": "obj-42",
									"patching_rect": [
										460.0,
										300.0,
										76.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tapout~ 32.0",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-43",
									"patching_rect": [
										460.0,
										332.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "onepole~ 4200.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-44",
									"patching_rect": [
										460.0,
										364.0,
										86.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.72",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-45",
									"patching_rect": [
										460.0,
										396.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 39.4",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-46",
									"patching_rect": [
										560.0,
										268.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tapin~ 120",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"tapconnect"
									],
									"id": "obj-47",
									"patching_rect": [
										560.0,
										300.0,
										76.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tapout~ 39.4",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-48",
									"patching_rect": [
										560.0,
										332.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "onepole~ 4200.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-49",
									"patching_rect": [
										560.0,
										364.0,
										86.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.72",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-50",
									"patching_rect": [
										560.0,
										396.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 43.5",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-51",
									"patching_rect": [
										660.0,
										268.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tapin~ 120",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"tapconnect"
									],
									"id": "obj-52",
									"patching_rect": [
										660.0,
										300.0,
										76.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tapout~ 43.5",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-53",
									"patching_rect": [
										660.0,
										332.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "onepole~ 4200.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-54",
									"patching_rect": [
										660.0,
										364.0,
										86.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.72",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-55",
									"patching_rect": [
										660.0,
										396.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 46.1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-56",
									"patching_rect": [
										760.0,
										268.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tapin~ 120",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"tapconnect"
									],
									"id": "obj-57",
									"patching_rect": [
										760.0,
										300.0,
										76.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tapout~ 46.1",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-58",
									"patching_rect": [
										760.0,
										332.0,
										78.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "onepole~ 4200.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-59",
									"patching_rect": [
										760.0,
										364.0,
										86.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.72",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-60",
									"patching_rect": [
										760.0,
										396.0,
										66.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.25",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-61",
									"patching_rect": [
										140.0,
										478.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.25",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-62",
									"patching_rect": [
										560.0,
										478.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "allpass~ 50 5.0 0.65",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-63",
									"patching_rect": [
										140.0,
										512.0,
										132.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "allpass~ 50 1.7 0.65",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-64",
									"patching_rect": [
										140.0,
										544.0,
										132.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "allpass~ 50 6.1 0.65",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-65",
									"patching_rect": [
										560.0,
										512.0,
										132.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "allpass~ 50 2.3 0.65",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-66",
									"patching_rect": [
										560.0,
										544.0,
										132.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.62",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-67",
									"patching_rect": [
										140.0,
										582.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.62",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-68",
									"patching_rect": [
										560.0,
										582.0,
										62.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-69",
									"patching_rect": [
										140.0,
										624.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-70",
									"patching_rect": [
										560.0,
										624.0,
										48.0,
										22.0
									]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										0
									],
									"destination": [
										"obj-4",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										1
									],
									"destination": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-6",
										0
									],
									"destination": [
										"obj-7",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										3
									],
									"destination": [
										"obj-8",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-8",
										0
									],
									"destination": [
										"obj-9",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										4
									],
									"destination": [
										"obj-10",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										0
									],
									"destination": [
										"obj-11",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										5
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-12",
										0
									],
									"destination": [
										"obj-13",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-3",
										7
									],
									"destination": [
										"obj-14",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-14",
										0
									],
									"destination": [
										"obj-15",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										0
									],
									"destination": [
										"obj-16",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-11",
										0
									],
									"destination": [
										"obj-16",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-16",
										1
									],
									"destination": [
										"obj-17",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-17",
										0
									],
									"destination": [
										"obj-18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-5",
										0
									],
									"destination": [
										"obj-18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-13",
										0
									],
									"destination": [
										"obj-21",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-18",
										0
									],
									"destination": [
										"obj-22",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-22",
										0
									],
									"destination": [
										"obj-23",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-21",
										0
									],
									"destination": [
										"obj-23",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-23",
										0
									],
									"destination": [
										"obj-24",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-9",
										0
									],
									"destination": [
										"obj-24",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-24",
										0
									],
									"destination": [
										"obj-25",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-7",
										0
									],
									"destination": [
										"obj-25",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-25",
										0
									],
									"destination": [
										"obj-22",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-23",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-13",
										0
									],
									"destination": [
										"obj-26",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-18",
										0
									],
									"destination": [
										"obj-27",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-27",
										0
									],
									"destination": [
										"obj-28",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-26",
										0
									],
									"destination": [
										"obj-28",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-28",
										0
									],
									"destination": [
										"obj-29",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-9",
										0
									],
									"destination": [
										"obj-29",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-29",
										0
									],
									"destination": [
										"obj-30",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-7",
										0
									],
									"destination": [
										"obj-30",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-30",
										0
									],
									"destination": [
										"obj-27",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-28",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-13",
										0
									],
									"destination": [
										"obj-31",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-18",
										0
									],
									"destination": [
										"obj-32",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-32",
										0
									],
									"destination": [
										"obj-33",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										0
									],
									"destination": [
										"obj-33",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-33",
										0
									],
									"destination": [
										"obj-34",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-9",
										0
									],
									"destination": [
										"obj-34",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-34",
										0
									],
									"destination": [
										"obj-35",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-7",
										0
									],
									"destination": [
										"obj-35",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-35",
										0
									],
									"destination": [
										"obj-32",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-33",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-13",
										0
									],
									"destination": [
										"obj-36",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-18",
										0
									],
									"destination": [
										"obj-37",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-37",
										0
									],
									"destination": [
										"obj-38",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-36",
										0
									],
									"destination": [
										"obj-38",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-38",
										0
									],
									"destination": [
										"obj-39",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-9",
										0
									],
									"destination": [
										"obj-39",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-39",
										0
									],
									"destination": [
										"obj-40",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-7",
										0
									],
									"destination": [
										"obj-40",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-37",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-38",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-13",
										0
									],
									"destination": [
										"obj-41",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-18",
										0
									],
									"destination": [
										"obj-42",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-42",
										0
									],
									"destination": [
										"obj-43",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-41",
										0
									],
									"destination": [
										"obj-43",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-43",
										0
									],
									"destination": [
										"obj-44",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-9",
										0
									],
									"destination": [
										"obj-44",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-44",
										0
									],
									"destination": [
										"obj-45",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-7",
										0
									],
									"destination": [
										"obj-45",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-45",
										0
									],
									"destination": [
										"obj-42",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-43",
										0
									],
									"destination": [
										"obj-20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-13",
										0
									],
									"destination": [
										"obj-46",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-18",
										0
									],
									"destination": [
										"obj-47",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-47",
										0
									],
									"destination": [
										"obj-48",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-46",
										0
									],
									"destination": [
										"obj-48",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-48",
										0
									],
									"destination": [
										"obj-49",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-9",
										0
									],
									"destination": [
										"obj-49",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-49",
										0
									],
									"destination": [
										"obj-50",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-7",
										0
									],
									"destination": [
										"obj-50",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-50",
										0
									],
									"destination": [
										"obj-47",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-48",
										0
									],
									"destination": [
										"obj-20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-13",
										0
									],
									"destination": [
										"obj-51",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-18",
										0
									],
									"destination": [
										"obj-52",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-52",
										0
									],
									"destination": [
										"obj-53",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-51",
										0
									],
									"destination": [
										"obj-53",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-53",
										0
									],
									"destination": [
										"obj-54",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-9",
										0
									],
									"destination": [
										"obj-54",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-54",
										0
									],
									"destination": [
										"obj-55",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-7",
										0
									],
									"destination": [
										"obj-55",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-55",
										0
									],
									"destination": [
										"obj-52",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-53",
										0
									],
									"destination": [
										"obj-20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-13",
										0
									],
									"destination": [
										"obj-56",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-18",
										0
									],
									"destination": [
										"obj-57",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-57",
										0
									],
									"destination": [
										"obj-58",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-56",
										0
									],
									"destination": [
										"obj-58",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-58",
										0
									],
									"destination": [
										"obj-59",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-9",
										0
									],
									"destination": [
										"obj-59",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-59",
										0
									],
									"destination": [
										"obj-60",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-7",
										0
									],
									"destination": [
										"obj-60",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-60",
										0
									],
									"destination": [
										"obj-57",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-58",
										0
									],
									"destination": [
										"obj-20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-19",
										0
									],
									"destination": [
										"obj-61",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-20",
										0
									],
									"destination": [
										"obj-62",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-61",
										0
									],
									"destination": [
										"obj-63",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-63",
										0
									],
									"destination": [
										"obj-64",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-62",
										0
									],
									"destination": [
										"obj-65",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-65",
										0
									],
									"destination": [
										"obj-66",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-64",
										0
									],
									"destination": [
										"obj-67",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-15",
										0
									],
									"destination": [
										"obj-67",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-66",
										0
									],
									"destination": [
										"obj-68",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-15",
										0
									],
									"destination": [
										"obj-68",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-67",
										0
									],
									"destination": [
										"obj-69",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-68",
										0
									],
									"destination": [
										"obj-70",
										0
									]
								}
							}
						]
					},
					"id": "obj-91",
					"patching_rect": [
						370.0,
						480.0,
						90.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "+~ 0.",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"id": "obj-92",
					"patching_rect": [
						40.0,
						560.0,
						56.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "+~ 0.",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"id": "obj-93",
					"patching_rect": [
						110.0,
						560.0,
						56.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "p fx_comp_master",
					"numinlets": 4,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 8,
							"minor": 6,
							"revision": 0,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "box",
						"rect": [
							60.0,
							60.0,
							980.0,
							620.0
						],
						"bglocked": 0,
						"openinpresentation": 0,
						"default_fontsize": 11.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridonopen": 1,
						"gridsize": [
							15.0,
							15.0
						],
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
						"devicewidth": 0.0,
						"description": "DigiM4L \u2014 Elektron Digitakt-inspired 8-track sampler, step sequencer, P-locks & FX",
						"digest": "8-track Digitakt-style sampler & sequencer",
						"tags": "digitakt sampler sequencer drum machine m4l",
						"style": "",
						"subpatcher_template": "",
						"assistshowspatchername": 0,
						"boxes": [
							{
								"box": {
									"maxclass": "newobj",
									"text": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-1",
									"patching_rect": [
										60.0,
										20.0,
										44.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-2",
									"patching_rect": [
										180.0,
										20.0,
										44.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-3",
									"patching_rect": [
										360.0,
										20.0,
										44.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-4",
									"patching_rect": [
										700.0,
										20.0,
										44.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "route thr atk rel rat mup mix",
									"numinlets": 1,
									"numoutlets": 7,
									"outlettype": [
										"",
										"",
										"",
										"",
										"",
										"",
										""
									],
									"id": "obj-5",
									"patching_rect": [
										360.0,
										56.0,
										220.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "route drv vol",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										""
									],
									"id": "obj-6",
									"patching_rect": [
										700.0,
										56.0,
										120.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-7",
									"patching_rect": [
										60.0,
										100.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.5",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-8",
									"patching_rect": [
										60.0,
										132.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "abs~",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-9",
									"patching_rect": [
										60.0,
										162.0,
										46.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "slide~ 600. 6000.",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-10",
									"patching_rect": [
										60.0,
										194.0,
										114.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "* 44.1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-11",
									"patching_rect": [
										380.0,
										112.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "* 44.1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"id": "obj-12",
									"patching_rect": [
										450.0,
										112.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "max~ 0.0001",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-13",
									"patching_rect": [
										60.0,
										226.0,
										80.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "atodb~",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-14",
									"patching_rect": [
										60.0,
										256.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "expr~ -1. * max(0.\\, ($v1 - $f2) * (1. - 1. / max(1.\\, $f3)))",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-15",
									"patching_rect": [
										60.0,
										290.0,
										320.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "loadmess -14.",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-16",
									"patching_rect": [
										260.0,
										256.0,
										88.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "loadmess 4.",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-17",
									"patching_rect": [
										360.0,
										256.0,
										76.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "dbtoa~",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-18",
									"patching_rect": [
										60.0,
										324.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 1.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-19",
									"patching_rect": [
										60.0,
										366.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 1.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-20",
									"patching_rect": [
										160.0,
										366.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 20.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-21",
									"patching_rect": [
										540.0,
										140.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.7",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-22",
									"patching_rect": [
										540.0,
										170.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "!-~ 1.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-23",
									"patching_rect": [
										540.0,
										210.0,
										58.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.7",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-24",
									"patching_rect": [
										60.0,
										404.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.7",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-25",
									"patching_rect": [
										160.0,
										404.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.3",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-26",
									"patching_rect": [
										250.0,
										404.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.3",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-27",
									"patching_rect": [
										320.0,
										404.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-28",
									"patching_rect": [
										60.0,
										438.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+~ 0.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-29",
									"patching_rect": [
										160.0,
										438.0,
										56.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 20.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-30",
									"patching_rect": [
										450.0,
										290.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 1.4",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-31",
									"patching_rect": [
										450.0,
										320.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 1.4",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-32",
									"patching_rect": [
										60.0,
										470.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 1.4",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-33",
									"patching_rect": [
										160.0,
										470.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 20.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-34",
									"patching_rect": [
										700.0,
										140.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 1.1",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-35",
									"patching_rect": [
										700.0,
										170.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 1.1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-36",
									"patching_rect": [
										60.0,
										502.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 1.1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-37",
									"patching_rect": [
										160.0,
										502.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tanh~",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-38",
									"patching_rect": [
										60.0,
										530.0,
										54.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "tanh~",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-39",
									"patching_rect": [
										160.0,
										530.0,
										54.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "pack f 20.",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"id": "obj-40",
									"patching_rect": [
										800.0,
										140.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "line~ 0.8",
									"numinlets": 2,
									"numoutlets": 2,
									"outlettype": [
										"signal",
										"bang"
									],
									"id": "obj-41",
									"patching_rect": [
										800.0,
										170.0,
										72.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.8",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-42",
									"patching_rect": [
										60.0,
										558.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "*~ 0.8",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-43",
									"patching_rect": [
										160.0,
										558.0,
										60.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "clip~ -0.98 0.98",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-44",
									"patching_rect": [
										60.0,
										586.0,
										102.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "clip~ -0.98 0.98",
									"numinlets": 3,
									"numoutlets": 1,
									"outlettype": [
										"signal"
									],
									"id": "obj-45",
									"patching_rect": [
										160.0,
										586.0,
										102.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-46",
									"patching_rect": [
										60.0,
										616.0,
										48.0,
										22.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"id": "obj-47",
									"patching_rect": [
										160.0,
										616.0,
										48.0,
										22.0
									]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-3",
										0
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-4",
										0
									],
									"destination": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										0
									],
									"destination": [
										"obj-7",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-7",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-7",
										0
									],
									"destination": [
										"obj-8",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-8",
										0
									],
									"destination": [
										"obj-9",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-9",
										0
									],
									"destination": [
										"obj-10",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-5",
										1
									],
									"destination": [
										"obj-11",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-5",
										2
									],
									"destination": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-11",
										0
									],
									"destination": [
										"obj-10",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-12",
										0
									],
									"destination": [
										"obj-10",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										0
									],
									"destination": [
										"obj-13",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-13",
										0
									],
									"destination": [
										"obj-14",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-14",
										0
									],
									"destination": [
										"obj-15",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-5",
										0
									],
									"destination": [
										"obj-15",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-5",
										3
									],
									"destination": [
										"obj-15",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-16",
										0
									],
									"destination": [
										"obj-15",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-17",
										0
									],
									"destination": [
										"obj-15",
										2
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-15",
										0
									],
									"destination": [
										"obj-18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-18",
										0
									],
									"destination": [
										"obj-19",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-18",
										0
									],
									"destination": [
										"obj-20",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-5",
										5
									],
									"destination": [
										"obj-21",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-21",
										0
									],
									"destination": [
										"obj-22",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-22",
										0
									],
									"destination": [
										"obj-23",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-19",
										0
									],
									"destination": [
										"obj-24",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-22",
										0
									],
									"destination": [
										"obj-24",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-20",
										0
									],
									"destination": [
										"obj-25",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-22",
										0
									],
									"destination": [
										"obj-25",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-1",
										0
									],
									"destination": [
										"obj-26",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-23",
										0
									],
									"destination": [
										"obj-26",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-2",
										0
									],
									"destination": [
										"obj-27",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-23",
										0
									],
									"destination": [
										"obj-27",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-24",
										0
									],
									"destination": [
										"obj-28",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-26",
										0
									],
									"destination": [
										"obj-28",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-25",
										0
									],
									"destination": [
										"obj-29",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-27",
										0
									],
									"destination": [
										"obj-29",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-5",
										4
									],
									"destination": [
										"obj-30",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-30",
										0
									],
									"destination": [
										"obj-31",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-28",
										0
									],
									"destination": [
										"obj-32",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										0
									],
									"destination": [
										"obj-32",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-29",
										0
									],
									"destination": [
										"obj-33",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-31",
										0
									],
									"destination": [
										"obj-33",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-6",
										0
									],
									"destination": [
										"obj-34",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-34",
										0
									],
									"destination": [
										"obj-35",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-32",
										0
									],
									"destination": [
										"obj-36",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-35",
										0
									],
									"destination": [
										"obj-36",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-36",
										0
									],
									"destination": [
										"obj-38",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-33",
										0
									],
									"destination": [
										"obj-37",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-35",
										0
									],
									"destination": [
										"obj-37",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-37",
										0
									],
									"destination": [
										"obj-39",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-6",
										1
									],
									"destination": [
										"obj-40",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										0
									],
									"destination": [
										"obj-41",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-38",
										0
									],
									"destination": [
										"obj-42",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-41",
										0
									],
									"destination": [
										"obj-42",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-42",
										0
									],
									"destination": [
										"obj-44",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-39",
										0
									],
									"destination": [
										"obj-43",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-41",
										0
									],
									"destination": [
										"obj-43",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-43",
										0
									],
									"destination": [
										"obj-45",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-44",
										0
									],
									"destination": [
										"obj-46",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-45",
										0
									],
									"destination": [
										"obj-47",
										0
									]
								}
							}
						]
					},
					"id": "obj-94",
					"patching_rect": [
						40.0,
						600.0,
						128.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "plugout~",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"id": "obj-95",
					"patching_rect": [
						40.0,
						636.0,
						70.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "plugin~",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"id": "obj-96",
					"patching_rect": [
						130.0,
						636.0,
						62.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"background": 1,
					"ignoreclick": 1,
					"bgfillcolor": {
						"type": "color",
						"color": [
							0.075,
							0.078,
							0.09,
							1.0
						],
						"color1": [
							0.075,
							0.078,
							0.09,
							1.0
						],
						"color2": [
							0.075,
							0.078,
							0.09,
							1.0
						],
						"angle": 270.0,
						"proportion": 0.5,
						"autogradient": 0.0
					},
					"border": 1,
					"bordercolor": [
						0.22,
						0.23,
						0.27,
						1.0
					],
					"rounded": 6,
					"id": "obj-97",
					"patching_rect": [
						15.0,
						15.0,
						120.0,
						30.0
					],
					"presentation": 1,
					"presentation_rect": [
						0.0,
						0.0,
						960.0,
						168.0
					]
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"source": [
						"obj-16",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-17",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-20",
						0
					],
					"destination": [
						"obj-21",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-21",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-22",
						0
					],
					"destination": [
						"obj-23",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-23",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-16",
						0
					],
					"destination": [
						"obj-24",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-24",
						0
					],
					"destination": [
						"obj-22",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-25",
						0
					],
					"destination": [
						"obj-26",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-26",
						0
					],
					"destination": [
						"obj-27",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-27",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-16",
						0
					],
					"destination": [
						"obj-28",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-28",
						0
					],
					"destination": [
						"obj-29",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-29",
						1
					],
					"destination": [
						"obj-30",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-29",
						1
					],
					"destination": [
						"obj-31",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-30",
						0
					],
					"destination": [
						"obj-32",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-31",
						0
					],
					"destination": [
						"obj-33",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-32",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-33",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-12",
						0
					],
					"destination": [
						"obj-34",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-34",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-13",
						0
					],
					"destination": [
						"obj-35",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-35",
						0
					],
					"destination": [
						"obj-34",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-14",
						0
					],
					"destination": [
						"obj-36",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-36",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-1",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-2",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-15",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-3",
						0
					],
					"destination": [
						"obj-37",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-37",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-4",
						0
					],
					"destination": [
						"obj-38",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-38",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-5",
						0
					],
					"destination": [
						"obj-39",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-39",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-6",
						0
					],
					"destination": [
						"obj-40",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-40",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-7",
						0
					],
					"destination": [
						"obj-41",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-41",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-8",
						0
					],
					"destination": [
						"obj-42",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-42",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-9",
						0
					],
					"destination": [
						"obj-43",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-43",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-10",
						0
					],
					"destination": [
						"obj-44",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-44",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-18",
						2
					],
					"destination": [
						"obj-45",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-45",
						0
					],
					"destination": [
						"obj-1",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-45",
						1
					],
					"destination": [
						"obj-15",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-45",
						2
					],
					"destination": [
						"obj-2",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-45",
						3
					],
					"destination": [
						"obj-46",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-46",
						0
					],
					"destination": [
						"obj-47",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-47",
						0
					],
					"destination": [
						"obj-3",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-46",
						1
					],
					"destination": [
						"obj-48",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-48",
						0
					],
					"destination": [
						"obj-4",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-46",
						2
					],
					"destination": [
						"obj-49",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-49",
						0
					],
					"destination": [
						"obj-5",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-46",
						3
					],
					"destination": [
						"obj-50",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-50",
						0
					],
					"destination": [
						"obj-6",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-46",
						4
					],
					"destination": [
						"obj-51",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-51",
						0
					],
					"destination": [
						"obj-7",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-46",
						5
					],
					"destination": [
						"obj-52",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-52",
						0
					],
					"destination": [
						"obj-8",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-46",
						6
					],
					"destination": [
						"obj-53",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-53",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-46",
						7
					],
					"destination": [
						"obj-54",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-54",
						0
					],
					"destination": [
						"obj-10",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-18",
						1
					],
					"destination": [
						"obj-55",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-55",
						4
					],
					"destination": [
						"obj-20",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-55",
						5
					],
					"destination": [
						"obj-20",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-55",
						6
					],
					"destination": [
						"obj-56",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-56",
						1
					],
					"destination": [
						"obj-57",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-56",
						0
					],
					"destination": [
						"obj-57",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-57",
						0
					],
					"destination": [
						"obj-58",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-58",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-18",
						3
					],
					"destination": [
						"obj-59",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-60",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						1
					],
					"destination": [
						"obj-61",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						2
					],
					"destination": [
						"obj-62",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						3
					],
					"destination": [
						"obj-63",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						4
					],
					"destination": [
						"obj-64",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						5
					],
					"destination": [
						"obj-65",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						6
					],
					"destination": [
						"obj-66",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						7
					],
					"destination": [
						"obj-67",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-18",
						0
					],
					"destination": [
						"obj-68",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-68",
						0
					],
					"destination": [
						"obj-73",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-73",
						0
					],
					"destination": [
						"obj-69",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-73",
						1
					],
					"destination": [
						"obj-70",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-73",
						2
					],
					"destination": [
						"obj-71",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-73",
						3
					],
					"destination": [
						"obj-72",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-73",
						4
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-74",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-68",
						1
					],
					"destination": [
						"obj-75",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-75",
						0
					],
					"destination": [
						"obj-69",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-75",
						1
					],
					"destination": [
						"obj-70",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-75",
						2
					],
					"destination": [
						"obj-71",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-75",
						3
					],
					"destination": [
						"obj-72",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-75",
						4
					],
					"destination": [
						"obj-76",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-76",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-68",
						2
					],
					"destination": [
						"obj-77",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-77",
						0
					],
					"destination": [
						"obj-69",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-77",
						1
					],
					"destination": [
						"obj-70",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-77",
						2
					],
					"destination": [
						"obj-71",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-77",
						3
					],
					"destination": [
						"obj-72",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-77",
						4
					],
					"destination": [
						"obj-78",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-78",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-68",
						3
					],
					"destination": [
						"obj-79",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-79",
						0
					],
					"destination": [
						"obj-69",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-79",
						1
					],
					"destination": [
						"obj-70",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-79",
						2
					],
					"destination": [
						"obj-71",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-79",
						3
					],
					"destination": [
						"obj-72",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-79",
						4
					],
					"destination": [
						"obj-80",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-80",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-68",
						4
					],
					"destination": [
						"obj-81",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-81",
						0
					],
					"destination": [
						"obj-69",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-81",
						1
					],
					"destination": [
						"obj-70",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-81",
						2
					],
					"destination": [
						"obj-71",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-81",
						3
					],
					"destination": [
						"obj-72",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-81",
						4
					],
					"destination": [
						"obj-82",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-82",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-68",
						5
					],
					"destination": [
						"obj-83",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-83",
						0
					],
					"destination": [
						"obj-69",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-83",
						1
					],
					"destination": [
						"obj-70",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-83",
						2
					],
					"destination": [
						"obj-71",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-83",
						3
					],
					"destination": [
						"obj-72",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-83",
						4
					],
					"destination": [
						"obj-84",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-84",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-68",
						6
					],
					"destination": [
						"obj-85",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-85",
						0
					],
					"destination": [
						"obj-69",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-85",
						1
					],
					"destination": [
						"obj-70",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-85",
						2
					],
					"destination": [
						"obj-71",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-85",
						3
					],
					"destination": [
						"obj-72",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-85",
						4
					],
					"destination": [
						"obj-86",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-86",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-68",
						7
					],
					"destination": [
						"obj-87",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-87",
						0
					],
					"destination": [
						"obj-69",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-87",
						1
					],
					"destination": [
						"obj-70",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-87",
						2
					],
					"destination": [
						"obj-71",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-87",
						3
					],
					"destination": [
						"obj-72",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-87",
						4
					],
					"destination": [
						"obj-88",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-88",
						0
					],
					"destination": [
						"obj-18",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-71",
						0
					],
					"destination": [
						"obj-89",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-55",
						0
					],
					"destination": [
						"obj-89",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-72",
						0
					],
					"destination": [
						"obj-90",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-89",
						2
					],
					"destination": [
						"obj-90",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						0
					],
					"destination": [
						"obj-91",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-55",
						1
					],
					"destination": [
						"obj-91",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-69",
						0
					],
					"destination": [
						"obj-92",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-89",
						0
					],
					"destination": [
						"obj-92",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-91",
						0
					],
					"destination": [
						"obj-92",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-70",
						0
					],
					"destination": [
						"obj-93",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-89",
						1
					],
					"destination": [
						"obj-93",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-91",
						1
					],
					"destination": [
						"obj-93",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-92",
						0
					],
					"destination": [
						"obj-94",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-93",
						0
					],
					"destination": [
						"obj-94",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-55",
						2
					],
					"destination": [
						"obj-94",
						2
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-55",
						3
					],
					"destination": [
						"obj-94",
						3
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-94",
						0
					],
					"destination": [
						"obj-95",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-94",
						1
					],
					"destination": [
						"obj-95",
						1
					]
				}
			}
		],
		"bgcolor": [
			0.12,
			0.125,
			0.14,
			1.0
		],
		"locked_bgcolor": [
			0.075,
			0.078,
			0.09,
			1.0
		],
		"dependency_cache": [
			{
				"name": "digitakt_engine.js",
				"bootpath": ".",
				"type": "TEXT",
				"implicit": 1
			},
			{
				"name": "digitakt_ui.js",
				"bootpath": ".",
				"type": "TEXT",
				"implicit": 1
			},
			{
				"name": "digitakt_seq_ui.js",
				"bootpath": ".",
				"type": "TEXT",
				"implicit": 1
			},
			{
				"name": "digitakt_pages_ui.js",
				"bootpath": ".",
				"type": "TEXT",
				"implicit": 1
			}
		]
	}
}
