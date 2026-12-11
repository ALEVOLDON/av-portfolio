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
      1420.0,
      900.0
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
          "text": "JITTER SWARM PRO  \u2014  220 3D Bars + Spline Ribbon + bloom-hq + 5-Voice Melodic Techno",
          "patching_rect": [
            24,
            14,
            1040,
            28
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 17.5,
          "fontface": 1,
          "textcolor": [
            0.95,
            0.98,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "cmt-2",
          "maxclass": "comment",
          "text": "Click [START PRO SCENE + AUDIO]! Drag inside the 3D window to orbit. Switch Formations & Palettes live.",
          "patching_rect": [
            24,
            44,
            900,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 0,
          "textcolor": [
            0.66,
            0.86,
            1.0,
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
            804
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "bgcolor": [
            0.1,
            0.12,
            0.17,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.2,
            0.68,
            0.95,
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
            804
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "bgcolor": [
            0.14,
            0.11,
            0.18,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.88,
            0.35,
            0.72,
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
            445,
            804
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "bgcolor": [
            0.11,
            0.16,
            0.16,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.24,
            0.75,
            0.58,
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
          "text": "1. WORLD, 2K HDRI, BLOOM-HQ & 3-LAYER 3D",
          "patching_rect": [
            36,
            82,
            400,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.5,
          "fontface": 1,
          "textcolor": [
            0.35,
            0.9,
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
          "text": "START PRO SCENE + AUDIO",
          "patching_rect": [
            80,
            118,
            240,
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
          "text": "jit.world swarm_pro @floating 1 @fsaa 1 @erase_color 0.012 0.014 0.024 1. @size 1180 664",
          "patching_rect": [
            36,
            154,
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
          "text": "jit.gl.camera swarm_pro @position 0. 0. 5.4 @lookat 0. 0. 0. @lens_angle 40",
          "patching_rect": [
            36,
            184,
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
          "text": "jit.gl.environment swarm_pro @file photo_studio_loft_hall_2k.exr",
          "patching_rect": [
            36,
            214,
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
          "id": "obj-12",
          "maxclass": "newobj",
          "text": "jit.gl.pass swarm_pro @fxname bloom-hq @threshold 0.42 @bloom_amt 0.85",
          "patching_rect": [
            36,
            244,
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
          "id": "obj-13",
          "maxclass": "newobj",
          "text": "jit.gl.light swarm_pro @type directional @direction -0.35 -0.8 -0.6 @diffuse 1.0 0.68 0.30 1. @specular 1.0 0.85 0.50 1.",
          "patching_rect": [
            36,
            278,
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
          "id": "obj-14",
          "maxclass": "newobj",
          "text": "jit.gl.light swarm_pro @type point @position 4.2 1.6 2.2 @diffuse 0.06 0.88 1.0 1. @specular 0.25 0.96 1.0 1.",
          "patching_rect": [
            36,
            308,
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
          "id": "obj-15",
          "maxclass": "newobj",
          "text": "jit.gl.light swarm_pro @type point @position -4.0 -1.8 1.8 @diffuse 0.96 0.14 1.0 1. @specular 1.0 0.32 1.0 1.",
          "patching_rect": [
            36,
            338,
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
          "text": "jit.gl.handle swarm_pro @auto_rotate 1 @radius 2.2",
          "patching_rect": [
            36,
            374,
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
          "id": "msg-17",
          "maxclass": "message",
          "text": "reset",
          "patching_rect": [
            364,
            374,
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
          "id": "cmt-18",
          "maxclass": "comment",
          "text": "LAYER A: 220 Metallic Gradient Bars (jit.gl.multiple)",
          "patching_rect": [
            36,
            412,
            380,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 1,
          "textcolor": [
            1.0,
            0.78,
            0.42,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-19",
          "maxclass": "newobj",
          "text": "jit.gl.material swarm_pro @mat_specular 1. 1. 1. 1. @shininess 96. @mat_emission 0.06 0.06 0.10 1.",
          "patching_rect": [
            36,
            438,
            426,
            22
          ],
          "numinlets": 8,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-20",
          "maxclass": "newobj",
          "text": "jit.gl.multiple swarm_pro 4 @glparams position rotatexyz scale color",
          "patching_rect": [
            36,
            474,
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
          "id": "obj-21",
          "maxclass": "newobj",
          "text": "jit.gl.gridshape swarm_pro @shape cube @color 1. 1. 1. 1. @cull_face 1 @lighting_enable 1",
          "patching_rect": [
            36,
            512,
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
          "id": "cmt-22",
          "maxclass": "comment",
          "text": "LAYER B: Liquid-Chrome Spline Ribbon (jit.gl.path)",
          "patching_rect": [
            36,
            558,
            380,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 1,
          "textcolor": [
            0.45,
            0.92,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-23",
          "maxclass": "newobj",
          "text": "jit.gl.pbr swarm_pro @roughness 0.08 @metalness 0.94 @mat_diffuse 0.25 0.78 1.0 1. @mat_emission 0.08 0.22 0.35 1.",
          "patching_rect": [
            36,
            586,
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
          "id": "obj-24",
          "maxclass": "newobj",
          "text": "jit.gl.path swarm_pro @pathstyle tube @extrudescale 0.032 @segments 10 @interpmode spline @joinstyle round @lighting_enable 1",
          "patching_rect": [
            36,
            624,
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
          "id": "cmt-25",
          "maxclass": "comment",
          "text": "LAYER C: Glowing Orbital Star Cloud",
          "patching_rect": [
            36,
            670,
            300,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 1,
          "textcolor": [
            0.9,
            0.6,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-26",
          "maxclass": "newobj",
          "text": "jit.op @op * @val 1.28",
          "patching_rect": [
            36,
            698,
            156,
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
          "id": "obj-27",
          "maxclass": "newobj",
          "text": "jit.gl.mesh swarm_pro @draw_mode points @point_size 6. @color 0.55 0.95 1. 0.9 @blend_enable 1 @depth_enable 0 @lighting_enable 0",
          "patching_rect": [
            36,
            736,
            426,
            22
          ],
          "numinlets": 9,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "cmt-28",
          "maxclass": "comment",
          "text": "Quick Toggle:",
          "patching_rect": [
            36,
            790,
            110,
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
          "id": "msg-29",
          "maxclass": "message",
          "text": "enable 1",
          "patching_rect": [
            142,
            788,
            68,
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
          "id": "msg-30",
          "maxclass": "message",
          "text": "enable 0",
          "patching_rect": [
            218,
            788,
            68,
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
          "id": "cmt-31",
          "maxclass": "comment",
          "text": "(Spline Ribbon On/Off)",
          "patching_rect": [
            294,
            790,
            160,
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
          "id": "cmt-32",
          "maxclass": "comment",
          "text": "2. JIT.MO 3D CHOREOGRAPHY & PALETTES",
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
            0.55,
            0.82,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-33",
          "maxclass": "newobj",
          "text": "jit.mo.sin @freq 3. @speed 0.6 @scale 1.75",
          "patching_rect": [
            516,
            118,
            260,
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
          "text": "jit.mo.sin @freq 2. @speed 0.5 @phase 0.25 @scale 1.45",
          "patching_rect": [
            516,
            150,
            320,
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
          "id": "obj-35",
          "maxclass": "newobj",
          "text": "jit.mo.sin @freq 5. @speed 0.45 @scale 1.55",
          "patching_rect": [
            516,
            182,
            265,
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
          "id": "obj-36",
          "maxclass": "newobj",
          "text": "jit.mo.perlin @freq 1.4 @speed 0.35 @scale 0.45",
          "patching_rect": [
            516,
            218,
            290,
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
          "id": "obj-37",
          "maxclass": "newobj",
          "text": "jit.mo.perlin @freq 1.7 @speed 0.3 @scale 0.45",
          "patching_rect": [
            516,
            250,
            290,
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
          "text": "jit.mo.perlin @freq 1.5 @speed 0.38 @scale 0.45",
          "patching_rect": [
            516,
            282,
            290,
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
          "id": "obj-39",
          "maxclass": "newobj",
          "text": "jit.mo.join 3 220 @speed 0.14 @drawto swarm_pro",
          "patching_rect": [
            516,
            326,
            320,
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
          "id": "obj-40",
          "maxclass": "newobj",
          "text": "jit.op @op * @val 95.",
          "patching_rect": [
            516,
            372,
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
          "id": "obj-41",
          "maxclass": "newobj",
          "text": "jit.expr @expr 0.042 \"abs(in[0].p[1])*0.28+0.14\" 0.042",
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
          "id": "obj-42",
          "maxclass": "newobj",
          "text": "jit.op @op * @val 1.0",
          "patching_rect": [
            516,
            450,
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
          "id": "obj-43",
          "maxclass": "newobj",
          "text": "loadbang",
          "patching_rect": [
            516,
            496,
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
          "id": "obj-44",
          "maxclass": "newobj",
          "text": "jit.gradient 3 float32 220 @start 1.0 0.32 0.06 @end 0.04 0.82 1.0",
          "patching_rect": [
            516,
            530,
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
          "id": "cmt-45",
          "maxclass": "comment",
          "text": "3D Choreographies (1-Click):",
          "patching_rect": [
            516,
            578,
            240,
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
          "id": "msg-46",
          "maxclass": "message",
          "text": "freq 3.",
          "patching_rect": [
            516,
            606,
            64,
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
          "id": "msg-47",
          "maxclass": "message",
          "text": "freq 7.",
          "patching_rect": [
            588,
            606,
            64,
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
          "id": "msg-48",
          "maxclass": "message",
          "text": "freq 13.",
          "patching_rect": [
            660,
            606,
            70,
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
          "id": "msg-49",
          "maxclass": "message",
          "text": "freq 1.5",
          "patching_rect": [
            738,
            606,
            70,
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
          "id": "cmt-50",
          "maxclass": "comment",
          "text": "Helix / Knot / Vortex / Ribbon",
          "patching_rect": [
            516,
            634,
            220,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 0,
          "textcolor": [
            0.74,
            0.8,
            0.9,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "cmt-51",
          "maxclass": "comment",
          "text": "Color Palettes (1-Click):",
          "patching_rect": [
            516,
            672,
            200,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 1,
          "textcolor": [
            0.55,
            0.92,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "msg-52",
          "maxclass": "message",
          "text": "start 1.0 0.32 0.06, end 0.04 0.82 1.0, bang",
          "patching_rect": [
            516,
            700,
            330,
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
          "id": "msg-53",
          "maxclass": "message",
          "text": "start 1.0 0.08 0.88, end 0.06 0.98 0.72, bang",
          "patching_rect": [
            516,
            732,
            330,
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
          "id": "msg-54",
          "maxclass": "message",
          "text": "start 1.0 0.78 0.22, end 0.14 0.25 0.65, bang",
          "patching_rect": [
            516,
            764,
            330,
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
          "id": "msg-55",
          "maxclass": "message",
          "text": "start 0.95 0.98 1.0, end 0.08 0.42 1.0, bang",
          "patching_rect": [
            516,
            796,
            330,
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
          "id": "cmt-56",
          "maxclass": "comment",
          "text": "3. 5-VOICE MELODIC TECHNO ENGINE (126 BPM)",
          "patching_rect": [
            966,
            82,
            410,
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
          "id": "obj-57",
          "maxclass": "newobj",
          "text": "metro 119",
          "patching_rect": [
            966,
            114,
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
          "id": "obj-58",
          "maxclass": "newobj",
          "text": "counter 0 15",
          "patching_rect": [
            1054,
            114,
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
          "id": "obj-59",
          "maxclass": "newobj",
          "text": "sel 0 4 8 12",
          "patching_rect": [
            966,
            148,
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
          "id": "obj-60",
          "maxclass": "newobj",
          "text": "sel 4 12",
          "patching_rect": [
            1072,
            148,
            68,
            22
          ],
          "numinlets": 1,
          "numoutlets": 3,
          "outlettype": [
            "bang",
            "bang",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-61",
          "maxclass": "newobj",
          "text": "sel 2 6 10 14 15",
          "patching_rect": [
            1152,
            148,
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
          "id": "obj-62",
          "maxclass": "newobj",
          "text": "sel 0 3 6 8 11 14",
          "patching_rect": [
            1276,
            148,
            110,
            22
          ],
          "numinlets": 1,
          "numoutlets": 7,
          "outlettype": [
            "bang",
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
          "id": "cmt-63",
          "maxclass": "comment",
          "text": "1. Club Kick",
          "patching_rect": [
            966,
            184,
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
          "id": "msg-64",
          "maxclass": "message",
          "text": "180 3 48 52 38 130",
          "patching_rect": [
            966,
            208,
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
          "id": "obj-65",
          "maxclass": "newobj",
          "text": "line~",
          "patching_rect": [
            966,
            236,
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
          "id": "obj-66",
          "maxclass": "newobj",
          "text": "cycle~",
          "patching_rect": [
            966,
            266,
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
          "id": "msg-67",
          "maxclass": "message",
          "text": "0.9 2 0. 185",
          "patching_rect": [
            1030,
            236,
            90,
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
          "id": "obj-68",
          "maxclass": "newobj",
          "text": "line~",
          "patching_rect": [
            1030,
            266,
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
          "id": "obj-69",
          "maxclass": "newobj",
          "text": "*~",
          "patching_rect": [
            966,
            298,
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
          "id": "cmt-70",
          "maxclass": "comment",
          "text": "2. Clap / Snare",
          "patching_rect": [
            1126,
            184,
            110,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 1,
          "textcolor": [
            1.0,
            0.58,
            0.85,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-71",
          "maxclass": "newobj",
          "text": "noise~",
          "patching_rect": [
            1126,
            208,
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
          "id": "obj-72",
          "maxclass": "newobj",
          "text": "svf~ 1650. 0.55",
          "patching_rect": [
            1126,
            236,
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
          "id": "msg-73",
          "maxclass": "message",
          "text": "0.48 3 0. 115",
          "patching_rect": [
            1188,
            266,
            94,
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
          "id": "obj-74",
          "maxclass": "newobj",
          "text": "line~",
          "patching_rect": [
            1188,
            296,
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
          "id": "obj-75",
          "maxclass": "newobj",
          "text": "*~",
          "patching_rect": [
            1126,
            328,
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
          "id": "cmt-76",
          "maxclass": "comment",
          "text": "3. Hi-Hat",
          "patching_rect": [
            1292,
            184,
            76,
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
          "id": "obj-77",
          "maxclass": "newobj",
          "text": "svf~ 8500. 0.4",
          "patching_rect": [
            1288,
            236,
            98,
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
          "id": "msg-78",
          "maxclass": "message",
          "text": "0.28 2 0. 42",
          "patching_rect": [
            1296,
            266,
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
          "id": "obj-79",
          "maxclass": "newobj",
          "text": "line~",
          "patching_rect": [
            1296,
            296,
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
          "id": "obj-80",
          "maxclass": "newobj",
          "text": "*~",
          "patching_rect": [
            1288,
            328,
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
          "id": "cmt-81",
          "maxclass": "comment",
          "text": "4. Detuned Dual-Saw Bassline",
          "patching_rect": [
            966,
            366,
            220,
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
          "id": "msg-82",
          "maxclass": "message",
          "text": "36 36 43 36 39 36 46 43 36 36 41 36 43 39 34 36",
          "patching_rect": [
            966,
            390,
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
          "id": "obj-83",
          "maxclass": "newobj",
          "text": "loadbang",
          "patching_rect": [
            1314,
            390,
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
          "id": "obj-84",
          "maxclass": "newobj",
          "text": "zl.lookup",
          "patching_rect": [
            966,
            420,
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
          "id": "obj-85",
          "maxclass": "newobj",
          "text": "mtof",
          "patching_rect": [
            966,
            448,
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
          "id": "obj-86",
          "maxclass": "newobj",
          "text": "* 1.006",
          "patching_rect": [
            1024,
            448,
            58,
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
          "id": "obj-87",
          "maxclass": "newobj",
          "text": "saw~ 55.",
          "patching_rect": [
            966,
            478,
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
          "id": "obj-88",
          "maxclass": "newobj",
          "text": "saw~ 55.3",
          "patching_rect": [
            1040,
            478,
            72,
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
          "id": "msg-89",
          "maxclass": "message",
          "text": "2100 4 190 105",
          "patching_rect": [
            1122,
            448,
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
          "id": "obj-90",
          "maxclass": "newobj",
          "text": "line~",
          "patching_rect": [
            1122,
            478,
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
          "id": "obj-91",
          "maxclass": "newobj",
          "text": "lores~ 420. 0.65",
          "patching_rect": [
            966,
            512,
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
          "id": "obj-92",
          "maxclass": "newobj",
          "text": "*~ 0.28",
          "patching_rect": [
            966,
            542,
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
          "id": "cmt-93",
          "maxclass": "comment",
          "text": "5. Shimmer FM Arp Lead",
          "patching_rect": [
            1196,
            420,
            180,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 1,
          "textcolor": [
            0.55,
            0.95,
            0.98,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-94",
          "maxclass": "newobj",
          "text": "random 6",
          "patching_rect": [
            1200,
            448,
            72,
            22
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ]
        }
      },
      {
        "box": {
          "id": "msg-95",
          "maxclass": "message",
          "text": "60 63 67 70 72 75",
          "patching_rect": [
            1280,
            448,
            112,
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
          "id": "obj-96",
          "maxclass": "newobj",
          "text": "zl.lookup",
          "patching_rect": [
            1200,
            478,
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
          "id": "obj-97",
          "maxclass": "newobj",
          "text": "mtof",
          "patching_rect": [
            1200,
            506,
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
          "id": "obj-98",
          "maxclass": "newobj",
          "text": "* 2.0",
          "patching_rect": [
            1256,
            506,
            46,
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
          "id": "obj-99",
          "maxclass": "newobj",
          "text": "cycle~",
          "patching_rect": [
            1256,
            534,
            52,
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
          "id": "obj-100",
          "maxclass": "newobj",
          "text": "*~ 110.",
          "patching_rect": [
            1256,
            562,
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
          "id": "obj-101",
          "maxclass": "newobj",
          "text": "sig~",
          "patching_rect": [
            1200,
            534,
            46,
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
          "id": "obj-102",
          "maxclass": "newobj",
          "text": "+~",
          "patching_rect": [
            1200,
            562,
            42,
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
          "id": "obj-103",
          "maxclass": "newobj",
          "text": "cycle~",
          "patching_rect": [
            1200,
            592,
            52,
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
          "id": "msg-104",
          "maxclass": "message",
          "text": "0.32 4 0. 260",
          "patching_rect": [
            1266,
            592,
            94,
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
          "id": "obj-105",
          "maxclass": "newobj",
          "text": "line~",
          "patching_rect": [
            1266,
            622,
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
          "id": "obj-106",
          "maxclass": "newobj",
          "text": "*~",
          "patching_rect": [
            1200,
            626,
            42,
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
          "id": "obj-107",
          "maxclass": "newobj",
          "text": "tapin~ 1200",
          "patching_rect": [
            1044,
            542,
            84,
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
          "id": "obj-108",
          "maxclass": "newobj",
          "text": "tapout~ 357 535",
          "patching_rect": [
            1044,
            574,
            110,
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
          "id": "obj-109",
          "maxclass": "newobj",
          "text": "*~ 0.42",
          "patching_rect": [
            1044,
            606,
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
          "id": "obj-110",
          "maxclass": "newobj",
          "text": "*~ 0.48",
          "patching_rect": [
            966,
            646,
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
          "id": "obj-111",
          "maxclass": "newobj",
          "text": "*~ 0.48",
          "patching_rect": [
            1044,
            646,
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
          "id": "obj-112",
          "maxclass": "newobj",
          "text": "clip~ -0.92 0.92",
          "patching_rect": [
            966,
            678,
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
          "id": "obj-113",
          "maxclass": "newobj",
          "text": "clip~ -0.92 0.92",
          "patching_rect": [
            1070,
            678,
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
          "id": "dac-114",
          "maxclass": "ezdac~",
          "patching_rect": [
            966,
            714,
            50,
            50
          ],
          "numinlets": 2,
          "numoutlets": 0
        }
      },
      {
        "box": {
          "id": "cmt-115",
          "maxclass": "comment",
          "text": "Master Out",
          "patching_rect": [
            1024,
            730,
            82,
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
          "id": "cmt-116",
          "maxclass": "comment",
          "text": "Audio -> Bars, Bloom & Motion Surge",
          "patching_rect": [
            966,
            774,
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
          "id": "obj-117",
          "maxclass": "newobj",
          "text": "peakamp~",
          "patching_rect": [
            966,
            800,
            70,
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
          "id": "obj-118",
          "maxclass": "newobj",
          "text": "peakamp~",
          "patching_rect": [
            1180,
            800,
            70,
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
          "id": "obj-119",
          "maxclass": "newobj",
          "text": "scale 0. 0.8 0.85 1.95",
          "patching_rect": [
            966,
            828,
            136,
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
          "id": "obj-120",
          "maxclass": "newobj",
          "text": "slide 1. 4.",
          "patching_rect": [
            1108,
            828,
            64,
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
          "id": "obj-121",
          "maxclass": "newobj",
          "text": "scale 0. 0.8 0.55 1.35",
          "patching_rect": [
            966,
            854,
            136,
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
          "id": "obj-122",
          "maxclass": "newobj",
          "text": "prepend bloom_amt",
          "patching_rect": [
            1108,
            854,
            116,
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
          "id": "obj-123",
          "maxclass": "newobj",
          "text": "scale 0. 0.4 0.12 0.42",
          "patching_rect": [
            1256,
            800,
            132,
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
          "id": "obj-124",
          "maxclass": "newobj",
          "text": "slide 1. 6.",
          "patching_rect": [
            1256,
            828,
            64,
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
          "id": "obj-125",
          "maxclass": "newobj",
          "text": "prepend speed",
          "patching_rect": [
            1256,
            854,
            94,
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
            "obj-16",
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
            "obj-16",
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
            "msg-17",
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
            "msg-29",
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
            "msg-30",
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
            "obj-33",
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
            "obj-36",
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
            "obj-34",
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
            "obj-37",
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
            "obj-35",
            0
          ],
          "destination": [
            "obj-39",
            2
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
            "obj-20",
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
            "obj-24",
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
            "obj-26",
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
            "obj-41",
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
            "obj-20",
            1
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
            "obj-20",
            2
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
            "obj-44",
            0
          ],
          "destination": [
            "obj-20",
            3
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "msg-46",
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
            "msg-46",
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
            "msg-47",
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
            "msg-47",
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
            "msg-48",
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
            "msg-48",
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
            "msg-49",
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
            "msg-49",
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
            "msg-52",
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
            "msg-53",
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
            "msg-54",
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
            "msg-55",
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
            "tgl-7",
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
            "tgl-7",
            0
          ],
          "destination": [
            "dac-114",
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
            "obj-59",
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
            "obj-60",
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
            "obj-61",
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
            "obj-62",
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
            "obj-84",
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
            "msg-64",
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
            "msg-67",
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
            "msg-64",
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
            "msg-67",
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
            "msg-64",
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
            "msg-67",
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
            "msg-64",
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
            "msg-67",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "msg-64",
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
            "msg-67",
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
            "obj-66",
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
            "obj-69",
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
            "msg-73",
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
            "msg-73",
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
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-72",
            2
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
            "msg-73",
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
            1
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
            "msg-78",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-61",
            1
          ],
          "destination": [
            "msg-78",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-61",
            2
          ],
          "destination": [
            "msg-78",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-61",
            3
          ],
          "destination": [
            "msg-78",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-61",
            4
          ],
          "destination": [
            "msg-78",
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
            "obj-77",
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
            "obj-80",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "msg-78",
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
            "obj-79",
            0
          ],
          "destination": [
            "obj-80",
            1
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
            "msg-82",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "msg-82",
            0
          ],
          "destination": [
            "obj-84",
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
            "obj-87",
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
            "obj-88",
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
            "msg-89",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "msg-89",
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
            "obj-87",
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
            "obj-88",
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
            "obj-90",
            0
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
            "obj-83",
            0
          ],
          "destination": [
            "msg-95",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "msg-95",
            0
          ],
          "destination": [
            "obj-96",
            1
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
            "obj-94",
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
            "msg-104",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-62",
            1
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
            "obj-62",
            1
          ],
          "destination": [
            "msg-104",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-62",
            2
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
            "obj-62",
            2
          ],
          "destination": [
            "msg-104",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-62",
            3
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
            "obj-62",
            3
          ],
          "destination": [
            "msg-104",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-62",
            4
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
            "obj-62",
            4
          ],
          "destination": [
            "msg-104",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-62",
            5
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
            "obj-62",
            5
          ],
          "destination": [
            "msg-104",
            0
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
            "obj-96",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-96",
            0
          ],
          "destination": [
            "obj-97",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-97",
            0
          ],
          "destination": [
            "obj-101",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-97",
            0
          ],
          "destination": [
            "obj-98",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-98",
            0
          ],
          "destination": [
            "obj-99",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-99",
            0
          ],
          "destination": [
            "obj-100",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-101",
            0
          ],
          "destination": [
            "obj-102",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-100",
            0
          ],
          "destination": [
            "obj-102",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-102",
            0
          ],
          "destination": [
            "obj-103",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "msg-104",
            0
          ],
          "destination": [
            "obj-105",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-103",
            0
          ],
          "destination": [
            "obj-106",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-105",
            0
          ],
          "destination": [
            "obj-106",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-106",
            0
          ],
          "destination": [
            "obj-107",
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
            "obj-107",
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
            "obj-107",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-107",
            0
          ],
          "destination": [
            "obj-108",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-108",
            0
          ],
          "destination": [
            "obj-109",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-109",
            0
          ],
          "destination": [
            "obj-107",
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
            "obj-110",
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
            "obj-111",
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
            "obj-110",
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
            "obj-111",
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
            "obj-110",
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
            "obj-111",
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
            "obj-110",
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
            "obj-111",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-106",
            0
          ],
          "destination": [
            "obj-110",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-106",
            0
          ],
          "destination": [
            "obj-111",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-108",
            0
          ],
          "destination": [
            "obj-110",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-108",
            1
          ],
          "destination": [
            "obj-111",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-110",
            0
          ],
          "destination": [
            "obj-112",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-111",
            0
          ],
          "destination": [
            "obj-113",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-112",
            0
          ],
          "destination": [
            "dac-114",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-113",
            0
          ],
          "destination": [
            "dac-114",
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
            "obj-117",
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
            "obj-118",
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
            "obj-117",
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
            "obj-118",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-117",
            0
          ],
          "destination": [
            "obj-119",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-119",
            0
          ],
          "destination": [
            "obj-120",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-120",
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
            "obj-117",
            0
          ],
          "destination": [
            "obj-121",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-121",
            0
          ],
          "destination": [
            "obj-122",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-122",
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
            "obj-118",
            0
          ],
          "destination": [
            "obj-123",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-123",
            0
          ],
          "destination": [
            "obj-124",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-124",
            0
          ],
          "destination": [
            "obj-125",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-125",
            0
          ],
          "destination": [
            "obj-39",
            0
          ]
        }
      }
    ],
    "dependency_cache": [],
    "autosave": 0
  }
}