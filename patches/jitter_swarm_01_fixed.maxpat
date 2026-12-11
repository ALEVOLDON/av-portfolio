{
  "patcher": {
    "fileversion": 1,
    "appversion": {
      "major": 9,
      "minor": 2,
      "revision": 2,
      "architecture": "x64",
      "modernui": 1
    },
    "classnamespace": "box",
    "rect": [
      40.0,
      60.0,
      1380.0,
      880.0
    ],
    "bgcolor": [
      0.1,
      0.11,
      0.14,
      1.0
    ],
    "editing_bgcolor": [
      0.1,
      0.11,
      0.14,
      1.0
    ],
    "bglocked": 0,
    "openinpresentation": 0,
    "default_fontsize": 12.0,
    "default_fontname": "Arial",
    "gridonopen": 1,
    "gridsize": [
      15.0,
      15.0
    ],
    "boxes": [
      {
        "box": {
          "id": "cmt-1",
          "maxclass": "comment",
          "text": "JITTER SHOWCASE #1  \u2014  400-INSTANCE 3D METALLIC SWARM + DoF + BLOOM + BEAT SEQUENCER",
          "patching_rect": [
            24,
            14,
            980,
            28
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 17.5,
          "fontface": 1,
          "textcolor": [
            0.95,
            0.97,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "cmt-2",
          "maxclass": "comment",
          "text": "Click [START SWARM + BEAT] below! Drag in the 3D window to orbit. Switch visual modes on the right.",
          "patching_rect": [
            24,
            44,
            860,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 0,
          "textcolor": [
            0.66,
            0.84,
            0.98,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "pnl-3",
          "maxclass": "panel",
          "mode": 0,
          "patching_rect": [
            20,
            72,
            460,
            780
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "bgcolor": [
            0.11,
            0.13,
            0.18,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.22,
            0.65,
            0.9,
            1.0
          ],
          "rounded": 10,
          "background": 1
        }
      },
      {
        "box": {
          "id": "pnl-4",
          "maxclass": "panel",
          "mode": 0,
          "patching_rect": [
            500,
            72,
            430,
            780
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "bgcolor": [
            0.14,
            0.12,
            0.17,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.85,
            0.45,
            0.22,
            1.0
          ],
          "rounded": 10,
          "background": 1
        }
      },
      {
        "box": {
          "id": "pnl-5",
          "maxclass": "panel",
          "mode": 0,
          "patching_rect": [
            950,
            72,
            405,
            780
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "bgcolor": [
            0.12,
            0.16,
            0.17,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.25,
            0.7,
            0.55,
            1.0
          ],
          "rounded": 10,
          "background": 1
        }
      },
      {
        "box": {
          "id": "cmt-6",
          "maxclass": "comment",
          "text": "1. WORLD, HDRI STUDIO & CINEMA POST-FX",
          "patching_rect": [
            36,
            82,
            380,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.5,
          "fontface": 1,
          "textcolor": [
            0.35,
            0.88,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "tgl-7",
          "maxclass": "toggle",
          "patching_rect": [
            36,
            110,
            34,
            34
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "cmt-8",
          "maxclass": "comment",
          "text": "START SWARM + BEAT",
          "patching_rect": [
            80,
            118,
            200,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 13.5,
          "fontface": 1,
          "textcolor": [
            0.35,
            1.0,
            0.72,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-9",
          "maxclass": "newobj",
          "text": "jit.world swarm_world @floating 1 @fsaa 1 @erase_color 0.015 0.018 0.025 1. @size 1120 630",
          "patching_rect": [
            36,
            156,
            426,
            22
          ],
          "numinlets": 1,
          "numoutlets": 3,
          "outlettype": [
            "",
            "bang",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-10",
          "maxclass": "newobj",
          "text": "jit.gl.camera swarm_world @position 0. 0. 5.6 @lookat 0. 0. 0. @lens_angle 40",
          "patching_rect": [
            36,
            188,
            426,
            22
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "jit_gl_texture",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-11",
          "maxclass": "newobj",
          "text": "jit.gl.environment swarm_world @file photo_studio_loft_hall_2k.exr",
          "patching_rect": [
            36,
            220,
            426,
            22
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "cmt-12",
          "maxclass": "comment",
          "text": "Post-Processing (HDR Bloom):",
          "patching_rect": [
            36,
            256,
            340,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 1,
          "textcolor": [
            1.0,
            0.82,
            0.45,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-13",
          "maxclass": "newobj",
          "text": "jit.gl.pass swarm_world @fxname bloom @bloom_amt 0.55 @threshold 0.45",
          "patching_rect": [
            36,
            286,
            426,
            22
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "cmt-14",
          "maxclass": "comment",
          "text": "Dramatic Spot & Rim Lights:",
          "patching_rect": [
            36,
            384,
            260,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 1,
          "textcolor": [
            0.75,
            0.85,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-15",
          "maxclass": "newobj",
          "text": "jit.gl.light swarm_world @type directional @direction -0.35 -0.8 -0.6 @diffuse 1.0 0.62 0.25 1. @specular 1.0 0.78 0.42 1.",
          "patching_rect": [
            36,
            410,
            426,
            22
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-16",
          "maxclass": "newobj",
          "text": "jit.gl.light swarm_world @type point @position 4.0 1.5 2.0 @diffuse 0.08 0.85 1.0 1. @specular 0.2 0.95 1.0 1.",
          "patching_rect": [
            36,
            442,
            426,
            22
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-17",
          "maxclass": "newobj",
          "text": "jit.gl.light swarm_world @type point @position -3.8 -1.8 1.5 @diffuse 0.85 0.15 0.95 1. @specular 0.95 0.3 1.0 1.",
          "patching_rect": [
            36,
            474,
            426,
            22
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-18",
          "maxclass": "newobj",
          "text": "jit.gl.handle swarm_world @auto_rotate 1 @radius 2.2",
          "patching_rect": [
            36,
            514,
            320,
            22
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "msg-19",
          "maxclass": "message",
          "text": "reset",
          "patching_rect": [
            364,
            514,
            52,
            22
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-20",
          "maxclass": "newobj",
          "text": "jit.gl.pbr swarm_world @roughness 0.14 @metalness 0.90 @mat_diffuse 0.85 0.88 0.95 1. @mat_emission 0.03 0.05 0.08 1.",
          "patching_rect": [
            36,
            552,
            426,
            22
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-21",
          "maxclass": "newobj",
          "text": "jit.gl.multiple swarm_world 4 @glparams position rotatexyz scale color",
          "patching_rect": [
            36,
            610,
            426,
            22
          ],
          "numinlets": 4,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-22",
          "maxclass": "newobj",
          "text": "jit.gl.gridshape swarm_world @shape cube @cull_face 1 @lighting_enable 1",
          "patching_rect": [
            36,
            656,
            426,
            22
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "cmt-23",
          "maxclass": "comment",
          "text": "Visual Swarm Modes (1-Click):",
          "patching_rect": [
            36,
            708,
            260,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 1,
          "textcolor": [
            0.95,
            0.85,
            0.45,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "msg-24",
          "maxclass": "message",
          "text": "scale 1.2 1.2",
          "patching_rect": [
            36,
            738,
            96,
            22
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "msg-25",
          "maxclass": "message",
          "text": "scale 0.45 0.45",
          "patching_rect": [
            142,
            738,
            108,
            22
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "msg-26",
          "maxclass": "message",
          "text": "scale 3.2 3.2",
          "patching_rect": [
            260,
            738,
            96,
            22
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "cmt-27",
          "maxclass": "comment",
          "text": "Cloud / Ribbon / Storm",
          "patching_rect": [
            36,
            768,
            180,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 0,
          "textcolor": [
            0.7,
            0.78,
            0.88,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "cmt-28",
          "maxclass": "comment",
          "text": "2. 400-INSTANCE 3D NOISE SWARM (20x20)",
          "patching_rect": [
            516,
            82,
            380,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.5,
          "fontface": 1,
          "textcolor": [
            1.0,
            0.65,
            0.35,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-29",
          "maxclass": "newobj",
          "text": "jit.time @speed 0.28",
          "patching_rect": [
            516,
            118,
            130,
            22
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-30",
          "maxclass": "newobj",
          "text": "pak offset 0. 0.",
          "patching_rect": [
            516,
            152,
            116,
            22
          ],
          "numinlets": 3,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-31",
          "maxclass": "newobj",
          "text": "jit.bfg 1 float32 20 20 @basis noise.simplex @scale 1.2 1.2 @seed 11",
          "patching_rect": [
            516,
            196,
            396,
            22
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-32",
          "maxclass": "newobj",
          "text": "jit.bfg 1 float32 20 20 @basis noise.simplex @scale 1.2 1.2 @seed 37",
          "patching_rect": [
            516,
            232,
            396,
            22
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-33",
          "maxclass": "newobj",
          "text": "jit.bfg 1 float32 20 20 @basis noise.simplex @scale 1.2 1.2 @seed 83",
          "patching_rect": [
            516,
            268,
            396,
            22
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-34",
          "maxclass": "newobj",
          "text": "jit.pack 3",
          "patching_rect": [
            516,
            314,
            76,
            22
          ],
          "numinlets": 3,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-35",
          "maxclass": "newobj",
          "text": "jit.op @op * @val 2.6",
          "patching_rect": [
            516,
            362,
            146,
            22
          ],
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-36",
          "maxclass": "newobj",
          "text": "jit.op @op * @val 180.",
          "patching_rect": [
            682,
            362,
            150,
            22
          ],
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-37",
          "maxclass": "newobj",
          "text": "jit.expr @expr 0.06 \"abs(in[0].p[1])*0.65+0.18\" 0.06",
          "patching_rect": [
            516,
            412,
            360,
            22
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-38",
          "maxclass": "newobj",
          "text": "jit.op @op * @val 1.0",
          "patching_rect": [
            516,
            452,
            146,
            22
          ],
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-39",
          "maxclass": "newobj",
          "text": "loadbang",
          "patching_rect": [
            516,
            512,
            68,
            22
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-40",
          "maxclass": "newobj",
          "text": "jit.gradient 3 float32 20 20 @start 1.0 0.32 0.08 @end 0.05 0.78 1.0",
          "patching_rect": [
            516,
            548,
            396,
            22
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "cmt-41",
          "maxclass": "comment",
          "text": "Color Palettes:",
          "patching_rect": [
            516,
            594,
            140,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 1,
          "textcolor": [
            0.85,
            0.9,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "msg-42",
          "maxclass": "message",
          "text": "start 1.0 0.32 0.08, end 0.05 0.78 1.0, bang",
          "patching_rect": [
            516,
            622,
            340,
            22
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "msg-43",
          "maxclass": "message",
          "text": "start 1.0 0.08 0.85, end 0.1 1.0 0.65, bang",
          "patching_rect": [
            516,
            654,
            340,
            22
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "msg-44",
          "maxclass": "message",
          "text": "start 1.0 0.78 0.25, end 0.15 0.22 0.45, bang",
          "patching_rect": [
            516,
            686,
            340,
            22
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "msg-45",
          "maxclass": "message",
          "text": "start 0.95 0.98 1.0, end 0.15 0.18 0.28, bang",
          "patching_rect": [
            516,
            718,
            340,
            22
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "cmt-46",
          "maxclass": "comment",
          "text": "3. AUDIO-SYNCED BEAT SEQUENCER (125 BPM)",
          "patching_rect": [
            966,
            82,
            360,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.5,
          "fontface": 1,
          "textcolor": [
            0.42,
            0.96,
            0.74,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-47",
          "maxclass": "newobj",
          "text": "metro 120",
          "patching_rect": [
            966,
            118,
            76,
            22
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-48",
          "maxclass": "newobj",
          "text": "counter 0 15",
          "patching_rect": [
            966,
            150,
            88,
            22
          ],
          "numinlets": 5,
          "numoutlets": 4,
          "outlettype": [
            "int",
            "",
            "",
            "int"
          ]
        }
      },
      {
        "box": {
          "id": "obj-49",
          "maxclass": "newobj",
          "text": "sel 0 4 8 12",
          "patching_rect": [
            966,
            184,
            92,
            22
          ],
          "numinlets": 1,
          "numoutlets": 5,
          "outlettype": [
            "bang",
            "bang",
            "bang",
            "bang",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-50",
          "maxclass": "newobj",
          "text": "sel 2 6 10 14 15",
          "patching_rect": [
            1084,
            184,
            116,
            22
          ],
          "numinlets": 1,
          "numoutlets": 6,
          "outlettype": [
            "bang",
            "bang",
            "bang",
            "bang",
            "bang",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "cmt-51",
          "maxclass": "comment",
          "text": "Kick Drum",
          "patching_rect": [
            966,
            224,
            90,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 1,
          "textcolor": [
            1.0,
            0.75,
            0.45,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "msg-52",
          "maxclass": "message",
          "text": "165 4 46 65 36 120",
          "patching_rect": [
            966,
            248,
            126,
            22
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-53",
          "maxclass": "newobj",
          "text": "line~",
          "patching_rect": [
            966,
            278,
            48,
            22
          ],
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-54",
          "maxclass": "newobj",
          "text": "cycle~",
          "patching_rect": [
            966,
            308,
            56,
            22
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "msg-55",
          "maxclass": "message",
          "text": "0.85 3 0. 180",
          "patching_rect": [
            1044,
            278,
            92,
            22
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-56",
          "maxclass": "newobj",
          "text": "line~",
          "patching_rect": [
            1044,
            308,
            48,
            22
          ],
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-57",
          "maxclass": "newobj",
          "text": "*~",
          "patching_rect": [
            966,
            342,
            44,
            22
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "cmt-58",
          "maxclass": "comment",
          "text": "Crispy Hi-Hat",
          "patching_rect": [
            1164,
            224,
            100,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 1,
          "textcolor": [
            0.65,
            0.92,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-59",
          "maxclass": "newobj",
          "text": "noise~",
          "patching_rect": [
            1164,
            248,
            56,
            22
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-60",
          "maxclass": "newobj",
          "text": "svf~ 7800. 0.45",
          "patching_rect": [
            1164,
            278,
            106,
            22
          ],
          "numinlets": 3,
          "numoutlets": 4,
          "outlettype": [
            "signal",
            "signal",
            "signal",
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "msg-61",
          "maxclass": "message",
          "text": "0.32 2 0. 48",
          "patching_rect": [
            1220,
            308,
            88,
            22
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-62",
          "maxclass": "newobj",
          "text": "line~",
          "patching_rect": [
            1220,
            340,
            48,
            22
          ],
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-63",
          "maxclass": "newobj",
          "text": "*~",
          "patching_rect": [
            1164,
            372,
            44,
            22
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "cmt-64",
          "maxclass": "comment",
          "text": "Rolling FM Bassline",
          "patching_rect": [
            966,
            382,
            150,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 1,
          "textcolor": [
            0.78,
            0.72,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "msg-65",
          "maxclass": "message",
          "text": "36 36 43 36 39 36 46 43 36 36 41 36 43 39 34 36",
          "patching_rect": [
            966,
            408,
            340,
            22
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-66",
          "maxclass": "newobj",
          "text": "loadbang",
          "patching_rect": [
            1272,
            378,
            64,
            22
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-67",
          "maxclass": "newobj",
          "text": "zl.lookup",
          "patching_rect": [
            966,
            440,
            72,
            22
          ],
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-68",
          "maxclass": "newobj",
          "text": "mtof",
          "patching_rect": [
            966,
            470,
            48,
            22
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-69",
          "maxclass": "newobj",
          "text": "saw~ 55.",
          "patching_rect": [
            966,
            502,
            66,
            22
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "msg-70",
          "maxclass": "message",
          "text": "1800 5 180 110",
          "patching_rect": [
            1044,
            470,
            104,
            22
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-71",
          "maxclass": "newobj",
          "text": "line~",
          "patching_rect": [
            1044,
            502,
            48,
            22
          ],
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-72",
          "maxclass": "newobj",
          "text": "lores~ 400. 0.62",
          "patching_rect": [
            966,
            536,
            110,
            22
          ],
          "numinlets": 3,
          "numoutlets": 1,
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-73",
          "maxclass": "newobj",
          "text": "*~ 0.34",
          "patching_rect": [
            966,
            568,
            62,
            22
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-74",
          "maxclass": "newobj",
          "text": "tapin~ 800",
          "patching_rect": [
            1126,
            502,
            80,
            22
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "tapconnect"
          ]
        }
      },
      {
        "box": {
          "id": "obj-75",
          "maxclass": "newobj",
          "text": "tapout~ 240 360",
          "patching_rect": [
            1126,
            536,
            108,
            22
          ],
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "signal",
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-76",
          "maxclass": "newobj",
          "text": "*~ 0.34",
          "patching_rect": [
            1244,
            536,
            58,
            22
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-77",
          "maxclass": "newobj",
          "text": "*~ 0.52",
          "patching_rect": [
            966,
            610,
            64,
            22
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-78",
          "maxclass": "newobj",
          "text": "*~ 0.52",
          "patching_rect": [
            1044,
            610,
            64,
            22
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-79",
          "maxclass": "newobj",
          "text": "clip~ -0.92 0.92",
          "patching_rect": [
            966,
            642,
            96,
            22
          ],
          "numinlets": 3,
          "numoutlets": 1,
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-80",
          "maxclass": "newobj",
          "text": "clip~ -0.92 0.92",
          "patching_rect": [
            1070,
            642,
            96,
            22
          ],
          "numinlets": 3,
          "numoutlets": 1,
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "dac-81",
          "maxclass": "ezdac~",
          "patching_rect": [
            966,
            680,
            52,
            52
          ],
          "numinlets": 2,
          "numoutlets": 0
        }
      },
      {
        "box": {
          "id": "cmt-82",
          "maxclass": "comment",
          "text": "Audio Output",
          "patching_rect": [
            1028,
            698,
            96,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 0,
          "textcolor": [
            0.8,
            0.85,
            0.9,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "cmt-83",
          "maxclass": "comment",
          "text": "Kick -> Swarm Scale, Spread & Bloom",
          "patching_rect": [
            966,
            742,
            280,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 1,
          "textcolor": [
            1.0,
            0.85,
            0.45,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-84",
          "maxclass": "newobj",
          "text": "peakamp~",
          "patching_rect": [
            966,
            770,
            72,
            22
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ]
        }
      },
      {
        "box": {
          "id": "obj-85",
          "maxclass": "newobj",
          "text": "scale 0. 0.75 0.85 1.85",
          "patching_rect": [
            966,
            800,
            142,
            22
          ],
          "numinlets": 6,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-86",
          "maxclass": "newobj",
          "text": "slide 1. 4.",
          "patching_rect": [
            966,
            828,
            72,
            22
          ],
          "numinlets": 3,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ]
        }
      },
      {
        "box": {
          "id": "obj-87",
          "maxclass": "newobj",
          "text": "scale 0. 0.75 0.38 1.15",
          "patching_rect": [
            1136,
            770,
            142,
            22
          ],
          "numinlets": 6,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-88",
          "maxclass": "newobj",
          "text": "slide 1. 5.",
          "patching_rect": [
            1136,
            800,
            72,
            22
          ],
          "numinlets": 3,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ]
        }
      },
      {
        "box": {
          "id": "obj-89",
          "maxclass": "newobj",
          "text": "prepend bloom_amt",
          "patching_rect": [
            1136,
            828,
            120,
            22
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      }
    ],
    "lines": [
      {
        "patchline": {
          "source": [
            "tgl-7",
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
            "obj-18",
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
            "msg-19",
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
            "obj-22",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "tgl-7",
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
            "obj-29",
            0
          ],
          "destination": [
            "obj-30",
            2
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-9",
            1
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
            "msg-24",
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
            "msg-25",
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
            "msg-26",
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
            "obj-9",
            1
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
            "msg-24",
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
            "msg-25",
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
            "msg-26",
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
            "obj-9",
            1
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
            "obj-30",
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
            "msg-24",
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
            "msg-25",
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
            "msg-26",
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
            "obj-34",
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
            "obj-34",
            1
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
            "obj-34",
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
            "obj-35",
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
            "obj-36",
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
            "obj-38",
            0
          ],
          "destination": [
            "obj-21",
            2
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
            "obj-40",
            0
          ],
          "destination": [
            "obj-21",
            3
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "msg-42",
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
            "msg-43",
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
            "msg-44",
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
            "msg-45",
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
            "tgl-7",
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
            "tgl-7",
            0
          ],
          "destination": [
            "dac-81",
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
            "obj-48",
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
            "obj-48",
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
            "obj-49",
            0
          ],
          "destination": [
            "msg-52",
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
            "msg-55",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-49",
            1
          ],
          "destination": [
            "msg-52",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-49",
            1
          ],
          "destination": [
            "msg-55",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-49",
            2
          ],
          "destination": [
            "msg-52",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-49",
            2
          ],
          "destination": [
            "msg-55",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-49",
            3
          ],
          "destination": [
            "msg-52",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-49",
            3
          ],
          "destination": [
            "msg-55",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "msg-52",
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
            "msg-55",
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
            "obj-54",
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
            "obj-56",
            0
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
            "obj-50",
            0
          ],
          "destination": [
            "msg-61",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-50",
            1
          ],
          "destination": [
            "msg-61",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-50",
            2
          ],
          "destination": [
            "msg-61",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-50",
            3
          ],
          "destination": [
            "msg-61",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-50",
            4
          ],
          "destination": [
            "msg-61",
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
            "obj-60",
            1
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
            "msg-61",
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
            "obj-62",
            0
          ],
          "destination": [
            "obj-63",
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
            "msg-65",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "msg-65",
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
            "obj-67",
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
            "obj-69",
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
            "msg-70",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "msg-70",
            0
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
            "obj-69",
            0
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
            "obj-71",
            0
          ],
          "destination": [
            "obj-72",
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
            "obj-74",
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
            "obj-74",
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
            "obj-77",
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
            "obj-78",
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
            "obj-77",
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
            "obj-78",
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
            "obj-77",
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
            "obj-78",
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
            "obj-77",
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
            "obj-78",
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
            "obj-79",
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
            "obj-80",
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
            "dac-81",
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
            "dac-81",
            1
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
            "obj-84",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-9",
            1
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
            "obj-38",
            1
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
            "obj-89",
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
            "obj-13",
            0
          ]
        }
      }
    ],
    "dependency_cache": [],
    "autosave": 0
  }
}