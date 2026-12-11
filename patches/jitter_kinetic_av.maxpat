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
      890.0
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
          "text": "KINETIC AV SCULPTURE  \u2014  120-Blade Kinetic Ring + Jitter Geometry Core + Melodic Electronica",
          "patching_rect": [
            24,
            14,
            1100,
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
          "text": "Click [START SCENE + AUDIO]! Close older Max windows first. Drag inside 3D window to orbit.",
          "patching_rect": [
            24,
            44,
            880,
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
            795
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
            420,
            795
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
            0.86,
            0.36,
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
            940,
            72,
            455,
            795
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
            0.76,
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
          "text": "1. WORLD, 2K HDRI, BLOOM-HQ & 3D LAYERS",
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
          "text": "START SCENE + AUDIO",
          "patching_rect": [
            80,
            118,
            230,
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
          "text": "jit.world kin_world @floating 1 @fsaa 1 @erase_color 0.01 0.012 0.022 1. @size 1200 675",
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
          "text": "jit.gl.camera kin_world @position 0. 0.15 5.4 @lookat 0. 0. 0. @lens_angle 40",
          "patching_rect": [
            36,
            186,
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
          "text": "jit.gl.environment kin_world @file photo_studio_loft_hall_2k.exr",
          "patching_rect": [
            36,
            218,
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
          "text": "jit.gl.pass kin_world @fxname bloom-hq @upsample_scale 1.15",
          "patching_rect": [
            36,
            250,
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
          "text": "jit.gl.light kin_world @type directional @direction -0.35 -0.85 -0.55 @diffuse 1.0 0.72 0.36 1. @specular 1.0 0.88 0.55 1.",
          "patching_rect": [
            36,
            286,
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
          "text": "jit.gl.light kin_world @type point @position 4.0 1.4 2.0 @diffuse 0.08 0.86 1.0 1. @specular 0.3 0.96 1.0 1.",
          "patching_rect": [
            36,
            318,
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
          "text": "jit.gl.light kin_world @type point @position -3.8 -1.6 1.8 @diffuse 0.94 0.16 0.98 1. @specular 1.0 0.35 1.0 1.",
          "patching_rect": [
            36,
            350,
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
          "text": "jit.gl.handle kin_world @auto_rotate 1 @radius 2.2",
          "patching_rect": [
            36,
            386,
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
            386,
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
          "text": "LAYER 1: 120 Metallic Kinetic Blades",
          "patching_rect": [
            36,
            424,
            320,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 1,
          "textcolor": [
            1.0,
            0.8,
            0.45,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-19",
          "maxclass": "newobj",
          "text": "jit.gl.material kin_world @mat_specular 1. 1. 1. 1. @shininess 110. @mat_emission 0.04 0.05 0.08 1.",
          "patching_rect": [
            36,
            450,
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
          "text": "jit.gl.multiple kin_world 4 @glparams position rotatexyz scale color",
          "patching_rect": [
            36,
            482,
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
          "text": "jit.gl.gridshape kin_world @shape cube @color 1. 1. 1. 1. @cull_face 1 @lighting_enable 1",
          "patching_rect": [
            36,
            514,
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
          "text": "LAYER 2: Audio-Reactive Jitter Geometry Core",
          "patching_rect": [
            36,
            558,
            340,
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
          "text": "jit.time @speed 0.45",
          "patching_rect": [
            36,
            586,
            120,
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
          "text": "prepend offset",
          "patching_rect": [
            166,
            586,
            96,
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
          "id": "obj-25",
          "maxclass": "newobj",
          "text": "jit.geom.shape @shape icosphere @icodivisions 2 @radius 0.88",
          "patching_rect": [
            36,
            618,
            380,
            22
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "jit_geometry",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-26",
          "maxclass": "newobj",
          "text": "jit.geom.waves @amp 0.10 @freq 3.2 @radial 1",
          "patching_rect": [
            36,
            650,
            280,
            22
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "jit_geometry",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-27",
          "maxclass": "newobj",
          "text": "jit.geom.twist @axis Y @angle 0.6",
          "patching_rect": [
            36,
            682,
            230,
            22
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "jit_geometry",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-28",
          "maxclass": "newobj",
          "text": "jit.geom.tomesh @auto_normals 0",
          "patching_rect": [
            36,
            714,
            220,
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
          "id": "obj-29",
          "maxclass": "newobj",
          "text": "jit.gl.mesh kin_world @draw_mode triangles @poly_mode 1 1 @line_width 1.6 @color 0.25 0.90 1. 0.55 @blend_enable 1 @lighting_enable 0",
          "patching_rect": [
            36,
            746,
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
          "id": "cmt-30",
          "maxclass": "comment",
          "text": "LAYER 3: Orbital Starfield",
          "patching_rect": [
            36,
            788,
            220,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 1,
          "textcolor": [
            0.9,
            0.65,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-31",
          "maxclass": "newobj",
          "text": "jit.op @op * @val 1.55",
          "patching_rect": [
            36,
            816,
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
          "id": "obj-32",
          "maxclass": "newobj",
          "text": "jit.gl.mesh kin_world @draw_mode points @point_size 4.5 @color 0.65 0.94 1. 0.75 @blend_enable 1 @depth_enable 0 @lighting_enable 0",
          "patching_rect": [
            192,
            816,
            270,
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
          "id": "cmt-33",
          "maxclass": "comment",
          "text": "2. KINETIC CHOREOGRAPHY & COLOR PALETTES",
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
          "id": "obj-34",
          "maxclass": "newobj",
          "text": "jit.mo.sin @freq 1. @speed 0.25 @scale 1.75",
          "patching_rect": [
            516,
            120,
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
          "id": "obj-35",
          "maxclass": "newobj",
          "text": "jit.mo.sin @freq 2. @speed 0.35 @phase 0.25 @scale 0.85",
          "patching_rect": [
            516,
            152,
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
          "id": "obj-36",
          "maxclass": "newobj",
          "text": "jit.mo.sin @freq 1. @speed 0.25 @phase 0.25 @scale 1.75",
          "patching_rect": [
            516,
            184,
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
          "id": "obj-37",
          "maxclass": "newobj",
          "text": "jit.mo.perlin @freq 0.9 @speed 0.22 @scale 0.28",
          "patching_rect": [
            516,
            220,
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
          "text": "jit.mo.perlin @freq 1.1 @speed 0.22 @scale 0.28",
          "patching_rect": [
            516,
            252,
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
          "text": "jit.mo.perlin @freq 0.9 @speed 0.22 @scale 0.28",
          "patching_rect": [
            516,
            284,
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
          "id": "obj-40",
          "maxclass": "newobj",
          "text": "jit.mo.join 3 120 @speed 0.16 @drawto kin_world",
          "patching_rect": [
            516,
            326,
            310,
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
          "id": "obj-41",
          "maxclass": "newobj",
          "text": "jit.op @op * @val 85.",
          "patching_rect": [
            516,
            370,
            140,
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
          "id": "obj-42",
          "maxclass": "newobj",
          "text": "jit.expr @expr 0.055 \"abs(in[0].p[1])*0.35+0.22\" 0.055",
          "patching_rect": [
            516,
            408,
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
          "id": "obj-43",
          "maxclass": "newobj",
          "text": "jit.op @op * @val 1.0",
          "patching_rect": [
            516,
            446,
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
          "id": "obj-44",
          "maxclass": "newobj",
          "text": "loadbang",
          "patching_rect": [
            516,
            492,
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
          "id": "obj-45",
          "maxclass": "newobj",
          "text": "jit.gradient 3 float32 120 @start 0.08 0.78 1.0 @end 0.95 0.22 0.78",
          "patching_rect": [
            516,
            526,
            388,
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
          "id": "cmt-46",
          "maxclass": "comment",
          "text": "Sculpture Formations (1-Click):",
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
          "id": "msg-47",
          "maxclass": "message",
          "text": "freq 1.",
          "patching_rect": [
            516,
            606,
            62,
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
          "text": "freq 3.",
          "patching_rect": [
            586,
            606,
            62,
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
          "text": "freq 5.",
          "patching_rect": [
            656,
            606,
            62,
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
          "id": "msg-50",
          "maxclass": "message",
          "text": "freq 9.",
          "patching_rect": [
            726,
            606,
            62,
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
          "id": "cmt-51",
          "maxclass": "comment",
          "text": "Kinetic Ring / DNA / Knot / Wave",
          "patching_rect": [
            516,
            634,
            240,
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
          "id": "cmt-52",
          "maxclass": "comment",
          "text": "Color Palettes (1-Click):",
          "patching_rect": [
            516,
            676,
            220,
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
          "id": "msg-53",
          "maxclass": "message",
          "text": "start 0.08 0.78 1.0, end 0.95 0.22 0.78, bang",
          "patching_rect": [
            516,
            704,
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
          "text": "start 1.0 0.45 0.08, end 0.06 0.82 1.0, bang",
          "patching_rect": [
            516,
            736,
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
          "text": "start 1.0 0.78 0.22, end 0.16 0.24 0.55, bang",
          "patching_rect": [
            516,
            768,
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
          "id": "msg-56",
          "maxclass": "message",
          "text": "start 0.95 0.98 1.0, end 0.10 0.45 0.98, bang",
          "patching_rect": [
            516,
            800,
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
          "id": "cmt-57",
          "maxclass": "comment",
          "text": "3. WARM MELODIC ELECTRONICA (124 BPM)",
          "patching_rect": [
            956,
            82,
            420,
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
          "id": "msg-58",
          "maxclass": "message",
          "text": "1",
          "patching_rect": [
            1196,
            112,
            32,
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
          "id": "msg-59",
          "maxclass": "message",
          "text": "0",
          "patching_rect": [
            1234,
            112,
            32,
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
          "id": "cmt-60",
          "maxclass": "comment",
          "text": "<- [1]=DROP  [0]=BREAKDOWN",
          "patching_rect": [
            1272,
            114,
            175,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 1,
          "textcolor": [
            1.0,
            0.78,
            0.35,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-61",
          "maxclass": "newobj",
          "text": "loadmess 1",
          "patching_rect": [
            1112,
            112,
            78,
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
          "id": "obj-62",
          "maxclass": "newobj",
          "text": "gate 1 1",
          "patching_rect": [
            956,
            144,
            66,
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
          "id": "obj-63",
          "maxclass": "newobj",
          "text": "metro 121",
          "patching_rect": [
            956,
            112,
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
          "id": "obj-64",
          "maxclass": "newobj",
          "text": "counter 0 15",
          "patching_rect": [
            1036,
            112,
            72,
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
          "id": "obj-65",
          "maxclass": "newobj",
          "text": "sel 0 4 8 12",
          "patching_rect": [
            1032,
            144,
            88,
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
          "id": "obj-66",
          "maxclass": "newobj",
          "text": "sel 4 12",
          "patching_rect": [
            1128,
            144,
            64,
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
          "id": "obj-67",
          "maxclass": "newobj",
          "text": "sel 2 6 10 14",
          "patching_rect": [
            1200,
            144,
            90,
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
          "id": "obj-68",
          "maxclass": "newobj",
          "text": "sel 0 2 4 6 8 10 12 14",
          "patching_rect": [
            1296,
            144,
            120,
            22
          ],
          "numinlets": 1,
          "numoutlets": 9,
          "outlettype": [
            "bang",
            "bang",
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
          "id": "msg-69",
          "maxclass": "message",
          "text": "160 3 46 58 36 140",
          "patching_rect": [
            956,
            180,
            124,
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
          "id": "obj-70",
          "maxclass": "newobj",
          "text": "line~",
          "patching_rect": [
            956,
            208,
            46,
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
          "id": "obj-71",
          "maxclass": "newobj",
          "text": "cycle~",
          "patching_rect": [
            956,
            236,
            54,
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
          "id": "msg-72",
          "maxclass": "message",
          "text": "0.88 3 0. 200",
          "patching_rect": [
            1018,
            208,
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
          "id": "obj-73",
          "maxclass": "newobj",
          "text": "line~",
          "patching_rect": [
            1018,
            236,
            46,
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
          "id": "obj-74",
          "maxclass": "newobj",
          "text": "*~",
          "patching_rect": [
            956,
            266,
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
          "id": "msg-75",
          "maxclass": "message",
          "text": "0.18 6 1.0 210",
          "patching_rect": [
            1018,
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
          "id": "obj-76",
          "maxclass": "newobj",
          "text": "line~ 1.",
          "patching_rect": [
            1018,
            294,
            56,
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
          "id": "obj-77",
          "maxclass": "newobj",
          "text": "noise~",
          "patching_rect": [
            1128,
            180,
            54,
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
          "id": "obj-78",
          "maxclass": "newobj",
          "text": "svf~ 1450. 0.45",
          "patching_rect": [
            1128,
            208,
            102,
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
          "id": "msg-79",
          "maxclass": "message",
          "text": "0.34 4 0. 110",
          "patching_rect": [
            1188,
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
          "id": "obj-80",
          "maxclass": "newobj",
          "text": "line~",
          "patching_rect": [
            1188,
            266,
            46,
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
          "id": "obj-81",
          "maxclass": "newobj",
          "text": "*~",
          "patching_rect": [
            1128,
            294,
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
          "id": "obj-82",
          "maxclass": "newobj",
          "text": "svf~ 7600. 0.35",
          "patching_rect": [
            1296,
            208,
            102,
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
          "id": "msg-83",
          "maxclass": "message",
          "text": "0.16 2 0. 45",
          "patching_rect": [
            1308,
            236,
            84,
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
          "id": "obj-84",
          "maxclass": "newobj",
          "text": "line~",
          "patching_rect": [
            1308,
            266,
            46,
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
          "id": "obj-85",
          "maxclass": "newobj",
          "text": "*~",
          "patching_rect": [
            1296,
            294,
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
          "id": "msg-86",
          "maxclass": "message",
          "text": "36 36 36 36 41 41 41 41 39 39 39 39 43 43 34 34",
          "patching_rect": [
            956,
            330,
            336,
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
          "id": "obj-87",
          "maxclass": "newobj",
          "text": "loadbang",
          "patching_rect": [
            1302,
            330,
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
          "id": "obj-88",
          "maxclass": "newobj",
          "text": "zl.lookup",
          "patching_rect": [
            956,
            358,
            70,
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
          "id": "obj-89",
          "maxclass": "newobj",
          "text": "mtof",
          "patching_rect": [
            956,
            386,
            46,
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
          "id": "obj-90",
          "maxclass": "newobj",
          "text": "saw~ 55.",
          "patching_rect": [
            956,
            414,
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
          "id": "msg-91",
          "maxclass": "message",
          "text": "1100 6 160 115",
          "patching_rect": [
            1030,
            386,
            102,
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
          "id": "obj-92",
          "maxclass": "newobj",
          "text": "line~",
          "patching_rect": [
            1030,
            414,
            46,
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
          "id": "obj-93",
          "maxclass": "newobj",
          "text": "lores~ 320. 0.52",
          "patching_rect": [
            956,
            444,
            106,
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
          "id": "msg-94",
          "maxclass": "message",
          "text": "0.34 5 0.04 115",
          "patching_rect": [
            1074,
            444,
            102,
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
          "id": "obj-95",
          "maxclass": "newobj",
          "text": "line~",
          "patching_rect": [
            1074,
            474,
            46,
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
          "id": "obj-96",
          "maxclass": "newobj",
          "text": "*~",
          "patching_rect": [
            956,
            474,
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
          "id": "obj-97",
          "maxclass": "newobj",
          "text": "*~ 1.",
          "patching_rect": [
            956,
            504,
            46,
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
          "id": "cmt-98",
          "maxclass": "comment",
          "text": "4. Warm Melodic Pluck (C Minor)",
          "patching_rect": [
            1192,
            360,
            200,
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
          "id": "obj-99",
          "maxclass": "newobj",
          "text": "counter 0 7",
          "patching_rect": [
            1192,
            386,
            74,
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
          "id": "msg-100",
          "maxclass": "message",
          "text": "60 67 63 70 67 72 63 67",
          "patching_rect": [
            1274,
            386,
            150,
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
          "id": "obj-101",
          "maxclass": "newobj",
          "text": "zl.lookup",
          "patching_rect": [
            1192,
            414,
            70,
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
          "id": "obj-102",
          "maxclass": "newobj",
          "text": "mtof",
          "patching_rect": [
            1192,
            442,
            46,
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
          "id": "obj-103",
          "maxclass": "newobj",
          "text": "tri~ 261.6",
          "patching_rect": [
            1192,
            472,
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
          "id": "obj-104",
          "maxclass": "newobj",
          "text": "* 2.0",
          "patching_rect": [
            1274,
            442,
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
          "id": "obj-105",
          "maxclass": "newobj",
          "text": "cycle~ 523.2",
          "patching_rect": [
            1274,
            472,
            76,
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
          "id": "obj-106",
          "maxclass": "newobj",
          "text": "*~ 0.35",
          "patching_rect": [
            1274,
            500,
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
          "id": "obj-107",
          "maxclass": "newobj",
          "text": "lores~ 1800. 0.28",
          "patching_rect": [
            1192,
            530,
            108,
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
          "id": "msg-108",
          "maxclass": "message",
          "text": "0.28 6 0. 280",
          "patching_rect": [
            1310,
            530,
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
          "id": "obj-109",
          "maxclass": "newobj",
          "text": "line~",
          "patching_rect": [
            1310,
            558,
            46,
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
          "id": "obj-110",
          "maxclass": "newobj",
          "text": "*~",
          "patching_rect": [
            1192,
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
          "id": "obj-111",
          "maxclass": "newobj",
          "text": "cycle~ 130.81",
          "patching_rect": [
            1192,
            606,
            82,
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
          "text": "saw~ 196.0",
          "patching_rect": [
            1282,
            606,
            78,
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
          "id": "obj-113",
          "maxclass": "newobj",
          "text": "lores~ 460. 0.25",
          "patching_rect": [
            1192,
            636,
            102,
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
          "id": "obj-114",
          "maxclass": "newobj",
          "text": "*~ 1.",
          "patching_rect": [
            1192,
            666,
            46,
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
          "id": "obj-115",
          "maxclass": "newobj",
          "text": "*~ 0.08",
          "patching_rect": [
            1246,
            666,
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
          "id": "obj-116",
          "maxclass": "newobj",
          "text": "tapin~ 1200",
          "patching_rect": [
            956,
            546,
            82,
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
          "id": "obj-117",
          "maxclass": "newobj",
          "text": "tapout~ 363 545",
          "patching_rect": [
            956,
            576,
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
          "id": "obj-118",
          "maxclass": "newobj",
          "text": "*~ 0.42",
          "patching_rect": [
            956,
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
          "id": "obj-119",
          "maxclass": "newobj",
          "text": "*~ 0.58",
          "patching_rect": [
            956,
            650,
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
          "id": "obj-120",
          "maxclass": "newobj",
          "text": "*~ 0.58",
          "patching_rect": [
            1028,
            650,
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
          "id": "obj-121",
          "maxclass": "newobj",
          "text": "tanh~",
          "patching_rect": [
            956,
            680,
            52,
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
          "id": "obj-122",
          "maxclass": "newobj",
          "text": "tanh~",
          "patching_rect": [
            1028,
            680,
            52,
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
          "id": "obj-123",
          "maxclass": "newobj",
          "text": "*~ 0.80",
          "patching_rect": [
            956,
            710,
            60,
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
          "id": "obj-124",
          "maxclass": "newobj",
          "text": "*~ 0.80",
          "patching_rect": [
            1028,
            710,
            60,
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
          "id": "dac-125",
          "maxclass": "ezdac~",
          "patching_rect": [
            956,
            746,
            48,
            48
          ],
          "numinlets": 2,
          "numoutlets": 0
        }
      },
      {
        "box": {
          "id": "cmt-126",
          "maxclass": "comment",
          "text": "Master Out",
          "patching_rect": [
            1012,
            760,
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
          "id": "obj-127",
          "maxclass": "newobj",
          "text": "peakamp~",
          "patching_rect": [
            956,
            804,
            68,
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
          "id": "obj-128",
          "maxclass": "newobj",
          "text": "peakamp~",
          "patching_rect": [
            1236,
            804,
            68,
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
          "id": "obj-129",
          "maxclass": "newobj",
          "text": "scale 0. 0.85 0.88 1.85",
          "patching_rect": [
            956,
            832,
            138,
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
          "id": "obj-130",
          "maxclass": "newobj",
          "text": "slide 1. 4.",
          "patching_rect": [
            1100,
            832,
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
          "id": "obj-131",
          "maxclass": "newobj",
          "text": "scale 0. 0.85 0.90 2.10",
          "patching_rect": [
            956,
            858,
            138,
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
          "id": "obj-132",
          "maxclass": "newobj",
          "text": "prepend upsample_scale",
          "patching_rect": [
            1100,
            858,
            146,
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
          "id": "obj-133",
          "maxclass": "newobj",
          "text": "scale 0. 0.85 0.06 0.24",
          "patching_rect": [
            1252,
            832,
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
          "id": "obj-134",
          "maxclass": "newobj",
          "text": "prepend amp",
          "patching_rect": [
            1252,
            858,
            90,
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
          "id": "obj-135",
          "maxclass": "newobj",
          "text": "scale 0. 0.25 0.4 1.8",
          "patching_rect": [
            1310,
            804,
            122,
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
          "id": "obj-136",
          "maxclass": "newobj",
          "text": "prepend angle",
          "patching_rect": [
            1346,
            858,
            90,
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
            "tgl-7",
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
            "obj-29",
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
            "obj-32",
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
            "obj-9",
            1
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
            "obj-24",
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
            "obj-31",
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
            "obj-34",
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
            "obj-35",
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
            "obj-38",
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
            "obj-36",
            0
          ],
          "destination": [
            "obj-40",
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
            2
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
            "obj-31",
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
            "obj-40",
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
            "obj-20",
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
            "obj-20",
            2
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
            "obj-45",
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
            "msg-47",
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
            "msg-47",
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
            "msg-48",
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
            "msg-48",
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
            "msg-49",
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
            "msg-49",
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
            "msg-50",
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
            "msg-50",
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
            "msg-53",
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
            "msg-54",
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
            "msg-55",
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
            "msg-56",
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
            "tgl-7",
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
            "tgl-7",
            0
          ],
          "destination": [
            "dac-125",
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
            "obj-62",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "msg-58",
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
            "msg-59",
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
            "obj-64",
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
            "obj-64",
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
            "obj-64",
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
            "obj-64",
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
            "obj-65",
            0
          ],
          "destination": [
            "obj-62",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-65",
            1
          ],
          "destination": [
            "obj-62",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-65",
            2
          ],
          "destination": [
            "obj-62",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-65",
            3
          ],
          "destination": [
            "obj-62",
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
            "msg-69",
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
            "msg-72",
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
            "msg-75",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "msg-69",
            0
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
            "obj-70",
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
            "msg-72",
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
            "obj-71",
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
            "obj-73",
            0
          ],
          "destination": [
            "obj-74",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "msg-75",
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
            "obj-66",
            0
          ],
          "destination": [
            "msg-79",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-66",
            1
          ],
          "destination": [
            "msg-79",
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
            "obj-78",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-78",
            2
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
            "msg-79",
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
            "obj-80",
            0
          ],
          "destination": [
            "obj-81",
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
            "msg-83",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-67",
            1
          ],
          "destination": [
            "msg-83",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-67",
            2
          ],
          "destination": [
            "msg-83",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-67",
            3
          ],
          "destination": [
            "msg-83",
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
            "obj-82",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-82",
            1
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
            "msg-83",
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
            "obj-84",
            0
          ],
          "destination": [
            "obj-85",
            1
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
            "msg-86",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "msg-86",
            0
          ],
          "destination": [
            "obj-88",
            1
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
            "obj-90",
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
            "msg-91",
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
            "msg-94",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "msg-91",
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
            "obj-90",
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
            "obj-92",
            0
          ],
          "destination": [
            "obj-93",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "msg-94",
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
            "obj-93",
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
            "obj-95",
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
            "obj-76",
            0
          ],
          "destination": [
            "obj-97",
            1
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
            "msg-100",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "msg-100",
            0
          ],
          "destination": [
            "obj-101",
            1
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
            "obj-99",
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
            "msg-108",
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
            "obj-99",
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
            "msg-108",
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
            "obj-99",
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
            "msg-108",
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
            "obj-99",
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
            "msg-108",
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
            "obj-99",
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
            "msg-108",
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
            "obj-99",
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
            "msg-108",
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
            "obj-99",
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
            "msg-108",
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
            "obj-99",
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
            "msg-108",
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
            "obj-101",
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
            "obj-102",
            0
          ],
          "destination": [
            "obj-104",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-104",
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
            "obj-105",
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
            "obj-103",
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
            "msg-108",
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
            "obj-107",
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
            "obj-109",
            0
          ],
          "destination": [
            "obj-110",
            1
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
            "obj-113",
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
            "obj-114",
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
            "obj-114",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-114",
            0
          ],
          "destination": [
            "obj-115",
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
            "obj-116",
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
            "obj-116",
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
            "obj-116",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-116",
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
            "obj-117",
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
            "obj-118",
            0
          ],
          "destination": [
            "obj-116",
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
            "obj-119",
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
            "obj-120",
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
            "obj-119",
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
            "obj-120",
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
            "obj-119",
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
            "obj-120",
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
            "obj-119",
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
            "obj-120",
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
            "obj-119",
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
            "obj-120",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-115",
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
            "obj-115",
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
            "obj-117",
            1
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
            "obj-119",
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
            "obj-120",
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
            "obj-121",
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
            "obj-122",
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
            "obj-123",
            0
          ],
          "destination": [
            "dac-125",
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
            "dac-125",
            1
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
            "obj-127",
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
            "obj-128",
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
            "obj-127",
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
            "obj-128",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-127",
            0
          ],
          "destination": [
            "obj-129",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-129",
            0
          ],
          "destination": [
            "obj-130",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-130",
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
            "obj-127",
            0
          ],
          "destination": [
            "obj-131",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-131",
            0
          ],
          "destination": [
            "obj-132",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-132",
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
            "obj-127",
            0
          ],
          "destination": [
            "obj-133",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-133",
            0
          ],
          "destination": [
            "obj-134",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-134",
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
            "obj-128",
            0
          ],
          "destination": [
            "obj-135",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-135",
            0
          ],
          "destination": [
            "obj-136",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-136",
            0
          ],
          "destination": [
            "obj-27",
            0
          ]
        }
      }
    ],
    "dependency_cache": [],
    "autosave": 0
  }
}