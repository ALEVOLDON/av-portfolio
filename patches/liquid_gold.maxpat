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
      1360.0,
      840.0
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
          "text": "JITTER GEOMETRY AUDIO-VISUAL SCULPTURE  (Max 9.2 + jit.geom.* + MSP + OSC :7400)",
          "patching_rect": [
            24,
            16,
            820,
            28
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 18.0,
          "fontface": 1,
          "textcolor": [
            0.92,
            0.96,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "cmt-2",
          "maxclass": "comment",
          "text": "Click [START VISUAL + AUDIO] below to launch! Drag inside the 3D window to orbit the sculpture.",
          "patching_rect": [
            24,
            46,
            760,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 0,
          "textcolor": [
            0.68,
            0.78,
            0.92,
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
            76,
            430,
            730
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "bgcolor": [
            0.13,
            0.15,
            0.2,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.26,
            0.45,
            0.65,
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
            470,
            76,
            460,
            730
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "bgcolor": [
            0.13,
            0.16,
            0.18,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.25,
            0.55,
            0.48,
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
            76,
            385,
            730
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "bgcolor": [
            0.16,
            0.14,
            0.2,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.5,
            0.34,
            0.65,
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
          "text": "1. JITTER GEOMETRY & PBR RENDERING",
          "patching_rect": [
            36,
            86,
            320,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 13.0,
          "fontface": 1,
          "textcolor": [
            0.55,
            0.85,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "cmt-7",
          "maxclass": "comment",
          "text": "START VISUAL + AUDIO",
          "patching_rect": [
            76,
            122,
            180,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 13.0,
          "fontface": 1,
          "textcolor": [
            0.4,
            1.0,
            0.7,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "tgl-8",
          "maxclass": "toggle",
          "patching_rect": [
            36,
            114,
            32,
            32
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
          "id": "cmt-9",
          "maxclass": "comment",
          "text": "Quick Shapes:",
          "patching_rect": [
            36,
            156,
            100,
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
          "id": "msg-10",
          "maxclass": "message",
          "text": "shape icosphere",
          "patching_rect": [
            36,
            178,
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
          "id": "msg-11",
          "maxclass": "message",
          "text": "shape torus",
          "patching_rect": [
            138,
            178,
            76,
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
          "id": "msg-12",
          "maxclass": "message",
          "text": "shape cube",
          "patching_rect": [
            220,
            178,
            74,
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
          "id": "msg-13",
          "maxclass": "message",
          "text": "shape icosahedron",
          "patching_rect": [
            300,
            178,
            116,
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
          "id": "obj-14",
          "maxclass": "newobj",
          "text": "jit.world av_world @floating 1 @fsaa 1 @erase_color 0.04 0.03 0.02 1. @size 960 600",
          "patching_rect": [
            36,
            214,
            396,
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
          "id": "obj-15",
          "maxclass": "newobj",
          "text": "jit.gl.camera av_world @position 0 0.25 4.0 @lookat 0 0 0 @lens_angle 42",
          "patching_rect": [
            36,
            246,
            396,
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
          "id": "obj-16",
          "maxclass": "newobj",
          "text": "jit.gl.light av_world @type directional @direction -0.6 -0.7 -0.8 @diffuse 1.0 0.92 0.85 1. @specular 1.0 0.95 0.9 1.",
          "patching_rect": [
            36,
            276,
            396,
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
          "text": "jit.gl.light av_world @type directional @direction 0.9 0.3 0.6 @diffuse 0.25 0.72 1.0 1. @specular 0.4 0.85 1.0 1.",
          "patching_rect": [
            36,
            306,
            396,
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
          "text": "jit.gl.light av_world @type directional @direction -0.8 0.5 0.4 @diffuse 0.95 0.22 0.72 1. @specular 1.0 0.35 0.8 1.",
          "patching_rect": [
            36,
            336,
            396,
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
          "id": "obj-19",
          "maxclass": "newobj",
          "text": "jit.time @speed 0.45",
          "patching_rect": [
            36,
            374,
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
          "id": "obj-20",
          "maxclass": "newobj",
          "text": "prepend offset",
          "patching_rect": [
            36,
            404,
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
          "id": "obj-21",
          "maxclass": "newobj",
          "text": "jit.geom.shape @shape uv_sphere @icodivisions 3 @radius 1.05 @thickness 0.38",
          "patching_rect": [
            36,
            444,
            396,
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
          "id": "obj-22",
          "maxclass": "newobj",
          "text": "jit.geom.waves @amp 0.14 @freq 2.0 @radial 1",
          "patching_rect": [
            36,
            480,
            260,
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
          "id": "obj-23",
          "maxclass": "newobj",
          "text": "jit.geom.twist @axis Y @angle 0.6",
          "patching_rect": [
            36,
            514,
            220,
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
          "id": "obj-24",
          "maxclass": "newobj",
          "text": "jit.geom.dimples @offset 0.03",
          "patching_rect": [
            36,
            548,
            200,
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
          "id": "obj-25",
          "maxclass": "newobj",
          "text": "jit.geom.tomesh @auto_normals 1 @crease_angle 45",
          "patching_rect": [
            36,
            584,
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
          "id": "obj-26",
          "maxclass": "newobj",
          "text": "jit.gl.handle av_world @auto_rotate 1 @radius 1.4",
          "patching_rect": [
            36,
            622,
            330,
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
          "id": "msg-27",
          "maxclass": "message",
          "text": "reset",
          "patching_rect": [
            374,
            622,
            48,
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
          "id": "obj-28",
          "maxclass": "newobj",
          "text": "jit.gl.pbr av_world @roughness 0.14 @metalness 0.72 @mat_diffuse 0.98 0.74 0.20 1. @mat_emission 0.22 0.14 0.02 1.",
          "patching_rect": [
            36,
            660,
            396,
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
          "id": "obj-29",
          "maxclass": "newobj",
          "text": "jit.gl.mesh av_world @draw_mode triangles @lighting_enable 1 @smooth_shading 1",
          "patching_rect": [
            36,
            704,
            396,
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
          "id": "obj-30",
          "maxclass": "newobj",
          "text": "jit.gl.mesh av_world @draw_mode triangles @poly_mode 1 1 @enable 0 @scale 1.035 1.035 1.035 @color 1.0 0.88 0.35 0.22 @blend_enable 1 @depth_enable 0 @lighting_enable 0",
          "patching_rect": [
            36,
            744,
            396,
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
          "id": "cmt-31",
          "maxclass": "comment",
          "text": "2. GENERATIVE MSP SYNTH & AUDIO REACTIVITY",
          "patching_rect": [
            486,
            86,
            360,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 13.0,
          "fontface": 1,
          "textcolor": [
            0.45,
            0.95,
            0.72,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "cmt-32",
          "maxclass": "comment",
          "text": "Step ms:",
          "patching_rect": [
            486,
            118,
            62,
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
          "id": "int-33",
          "maxclass": "number",
          "patching_rect": [
            548,
            116,
            54,
            22
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-34",
          "maxclass": "newobj",
          "text": "loadmess 310",
          "patching_rect": [
            608,
            116,
            86,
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
          "id": "obj-35",
          "maxclass": "newobj",
          "text": "metro 310",
          "patching_rect": [
            486,
            148,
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
          "id": "obj-36",
          "maxclass": "newobj",
          "text": "random 8",
          "patching_rect": [
            486,
            180,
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
          "id": "msg-37",
          "maxclass": "message",
          "text": "38 45 48 50 53 57 60 62",
          "patching_rect": [
            568,
            180,
            164,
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
          "id": "obj-38",
          "maxclass": "newobj",
          "text": "loadbang",
          "patching_rect": [
            740,
            180,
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
          "id": "obj-39",
          "maxclass": "newobj",
          "text": "zl.lookup",
          "patching_rect": [
            486,
            212,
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
          "id": "obj-40",
          "maxclass": "newobj",
          "text": "mtof",
          "patching_rect": [
            486,
            244,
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
          "id": "cmt-41",
          "maxclass": "comment",
          "text": "FM Crystal Pluck",
          "patching_rect": [
            486,
            276,
            130,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 1,
          "textcolor": [
            0.75,
            0.95,
            0.85,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-42",
          "maxclass": "newobj",
          "text": "* 2.0",
          "patching_rect": [
            548,
            300,
            48,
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
          "id": "obj-43",
          "maxclass": "newobj",
          "text": "cycle~",
          "patching_rect": [
            548,
            330,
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
          "id": "msg-44",
          "maxclass": "message",
          "text": "140 5 12 220",
          "patching_rect": [
            618,
            300,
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
          "id": "obj-45",
          "maxclass": "newobj",
          "text": "line~",
          "patching_rect": [
            618,
            330,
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
          "id": "obj-46",
          "maxclass": "newobj",
          "text": "*~",
          "patching_rect": [
            548,
            362,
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
          "id": "obj-47",
          "maxclass": "newobj",
          "text": "sig~",
          "patching_rect": [
            486,
            362,
            48,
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
          "id": "obj-48",
          "maxclass": "newobj",
          "text": "+~",
          "patching_rect": [
            486,
            392,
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
          "id": "obj-49",
          "maxclass": "newobj",
          "text": "cycle~",
          "patching_rect": [
            486,
            422,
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
          "id": "msg-50",
          "maxclass": "message",
          "text": "0.42 4 0. 280",
          "patching_rect": [
            562,
            392,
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
          "id": "obj-51",
          "maxclass": "newobj",
          "text": "line~",
          "patching_rect": [
            562,
            422,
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
          "id": "obj-52",
          "maxclass": "newobj",
          "text": "*~",
          "patching_rect": [
            486,
            456,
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
          "id": "cmt-53",
          "maxclass": "comment",
          "text": "Sub-Bass & Drone",
          "patching_rect": [
            726,
            276,
            140,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 1,
          "textcolor": [
            0.75,
            0.95,
            0.85,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-54",
          "maxclass": "newobj",
          "text": "* 0.5",
          "patching_rect": [
            726,
            300,
            48,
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
          "id": "obj-55",
          "maxclass": "newobj",
          "text": "cycle~ 55.",
          "patching_rect": [
            726,
            330,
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
          "id": "msg-56",
          "maxclass": "message",
          "text": "0.55 12 0.14 380",
          "patching_rect": [
            806,
            300,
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
          "id": "obj-57",
          "maxclass": "newobj",
          "text": "line~",
          "patching_rect": [
            806,
            330,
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
          "id": "obj-58",
          "maxclass": "newobj",
          "text": "*~",
          "patching_rect": [
            726,
            366,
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
          "id": "obj-59",
          "maxclass": "newobj",
          "text": "saw~ 73.42",
          "patching_rect": [
            726,
            404,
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
          "id": "obj-60",
          "maxclass": "newobj",
          "text": "saw~ 110.25",
          "patching_rect": [
            812,
            404,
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
          "id": "obj-61",
          "maxclass": "newobj",
          "text": "cycle~ 0.09",
          "patching_rect": [
            812,
            434,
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
          "id": "obj-62",
          "maxclass": "newobj",
          "text": "scale~ -1. 1. 280. 1400.",
          "patching_rect": [
            760,
            464,
            150,
            22
          ],
          "numinlets": 6,
          "numoutlets": 1,
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-63",
          "maxclass": "newobj",
          "text": "lores~ 650. 0.48",
          "patching_rect": [
            726,
            496,
            104,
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
          "id": "obj-64",
          "maxclass": "newobj",
          "text": "*~ 0.16",
          "patching_rect": [
            726,
            528,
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
          "id": "obj-65",
          "maxclass": "newobj",
          "text": "tapin~ 1200",
          "patching_rect": [
            486,
            496,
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
          "id": "obj-66",
          "maxclass": "newobj",
          "text": "tapout~ 330 495",
          "patching_rect": [
            486,
            528,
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
          "id": "obj-67",
          "maxclass": "newobj",
          "text": "*~ 0.36",
          "patching_rect": [
            486,
            560,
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
          "id": "obj-68",
          "maxclass": "newobj",
          "text": "*~ 0.32",
          "patching_rect": [
            554,
            560,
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
          "id": "obj-69",
          "maxclass": "newobj",
          "text": "*~ 0.45",
          "patching_rect": [
            486,
            608,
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
          "id": "obj-70",
          "maxclass": "newobj",
          "text": "*~ 0.45",
          "patching_rect": [
            574,
            608,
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
          "id": "obj-71",
          "maxclass": "newobj",
          "text": "clip~ -0.92 0.92",
          "patching_rect": [
            486,
            642,
            100,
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
          "id": "obj-72",
          "maxclass": "newobj",
          "text": "clip~ -0.92 0.92",
          "patching_rect": [
            594,
            642,
            100,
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
          "id": "dac-73",
          "maxclass": "ezdac~",
          "patching_rect": [
            486,
            682,
            54,
            54
          ],
          "numinlets": 2,
          "numoutlets": 0
        }
      },
      {
        "box": {
          "id": "cmt-74",
          "maxclass": "comment",
          "text": "Audio Output",
          "patching_rect": [
            550,
            700,
            100,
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
          "id": "cmt-75",
          "maxclass": "comment",
          "text": "Audio -> Geometry Envelope Followers",
          "patching_rect": [
            696,
            574,
            220,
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
          "id": "obj-76",
          "maxclass": "newobj",
          "text": "peakamp~",
          "patching_rect": [
            696,
            604,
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
          "id": "obj-77",
          "maxclass": "newobj",
          "text": "peakamp~",
          "patching_rect": [
            814,
            604,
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
          "id": "obj-78",
          "maxclass": "newobj",
          "text": "scale 0. 0.5 0.06 0.42",
          "patching_rect": [
            696,
            638,
            134,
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
          "id": "obj-79",
          "maxclass": "newobj",
          "text": "slide 2. 6.",
          "patching_rect": [
            696,
            668,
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
          "id": "obj-80",
          "maxclass": "newobj",
          "text": "prepend amp",
          "patching_rect": [
            696,
            700,
            88,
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
          "id": "obj-81",
          "maxclass": "newobj",
          "text": "scale 0. 0.4 0.0 0.22",
          "patching_rect": [
            814,
            668,
            116,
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
          "id": "obj-82",
          "maxclass": "newobj",
          "text": "slide 1. 8.",
          "patching_rect": [
            814,
            700,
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
          "id": "obj-83",
          "maxclass": "newobj",
          "text": "prepend offset",
          "patching_rect": [
            814,
            732,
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
          "id": "obj-84",
          "maxclass": "newobj",
          "text": "scale 0. 0.5 0.04 0.45",
          "patching_rect": [
            696,
            734,
            112,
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
          "id": "obj-85",
          "maxclass": "newobj",
          "text": "pak mat_emission 0.05 0.18 0.35 1.",
          "patching_rect": [
            696,
            766,
            220,
            22
          ],
          "numinlets": 5,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "cmt-86",
          "maxclass": "comment",
          "text": "3. LIVE OSC CONTROL  (UDP :7400)",
          "patching_rect": [
            966,
            86,
            320,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 13.0,
          "fontface": 1,
          "textcolor": [
            0.85,
            0.68,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "cmt-87",
          "maxclass": "comment",
          "text": "Allows external Python/AI control of geometry, PBR, lights & synth in real time.",
          "patching_rect": [
            966,
            112,
            350,
            32
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 0,
          "textcolor": [
            0.78,
            0.78,
            0.88,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-88",
          "maxclass": "newobj",
          "text": "udpreceive 7400",
          "patching_rect": [
            966,
            154,
            120,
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
          "id": "obj-89",
          "maxclass": "newobj",
          "text": "route /shape /wave_freq /twist /roughness /metalness /diffuse /wireframe /tempo /volume /bg /speed",
          "patching_rect": [
            966,
            192,
            355,
            22
          ],
          "numinlets": 12,
          "numoutlets": 12,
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
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-90",
          "maxclass": "newobj",
          "text": "prepend shape",
          "patching_rect": [
            966,
            240,
            96,
            22
          ],
          "numinlets": 1,
          "numoutlets": 1
        }
      },
      {
        "box": {
          "id": "obj-91",
          "maxclass": "newobj",
          "text": "prepend freq",
          "patching_rect": [
            966,
            274,
            90,
            22
          ],
          "numinlets": 1,
          "numoutlets": 1
        }
      },
      {
        "box": {
          "id": "obj-92",
          "maxclass": "newobj",
          "text": "prepend angle",
          "patching_rect": [
            966,
            308,
            96,
            22
          ],
          "numinlets": 1,
          "numoutlets": 1
        }
      },
      {
        "box": {
          "id": "obj-93",
          "maxclass": "newobj",
          "text": "prepend roughness",
          "patching_rect": [
            966,
            342,
            122,
            22
          ],
          "numinlets": 1,
          "numoutlets": 1
        }
      },
      {
        "box": {
          "id": "obj-94",
          "maxclass": "newobj",
          "text": "prepend metalness",
          "patching_rect": [
            966,
            376,
            122,
            22
          ],
          "numinlets": 1,
          "numoutlets": 1
        }
      },
      {
        "box": {
          "id": "obj-95",
          "maxclass": "newobj",
          "text": "prepend mat_diffuse",
          "patching_rect": [
            966,
            410,
            130,
            22
          ],
          "numinlets": 1,
          "numoutlets": 1
        }
      },
      {
        "box": {
          "id": "obj-96",
          "maxclass": "newobj",
          "text": "prepend enable",
          "patching_rect": [
            966,
            444,
            104,
            22
          ],
          "numinlets": 1,
          "numoutlets": 1
        }
      },
      {
        "box": {
          "id": "obj-97",
          "maxclass": "newobj",
          "text": "prepend erase_color",
          "patching_rect": [
            966,
            478,
            132,
            22
          ],
          "numinlets": 1,
          "numoutlets": 1
        }
      },
      {
        "box": {
          "id": "obj-98",
          "maxclass": "newobj",
          "text": "prepend speed",
          "patching_rect": [
            966,
            512,
            98,
            22
          ],
          "numinlets": 1,
          "numoutlets": 1
        }
      },
      {
        "box": {
          "id": "cmt-99",
          "maxclass": "comment",
          "text": "Quick Live Tweaks:",
          "patching_rect": [
            1120,
            240,
            160,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 1,
          "textcolor": [
            0.9,
            0.85,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "cmt-100",
          "maxclass": "comment",
          "text": "Wave Freq:",
          "patching_rect": [
            1120,
            276,
            80,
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
          "id": "num-101",
          "maxclass": "flonum",
          "patching_rect": [
            1206,
            274,
            56,
            22
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "cmt-102",
          "maxclass": "comment",
          "text": "Twist Angle:",
          "patching_rect": [
            1120,
            310,
            80,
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
          "id": "num-103",
          "maxclass": "flonum",
          "patching_rect": [
            1206,
            308,
            56,
            22
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "cmt-104",
          "maxclass": "comment",
          "text": "Roughness:",
          "patching_rect": [
            1120,
            344,
            80,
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
          "id": "num-105",
          "maxclass": "flonum",
          "patching_rect": [
            1206,
            342,
            56,
            22
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "cmt-106",
          "maxclass": "comment",
          "text": "Metalness:",
          "patching_rect": [
            1120,
            378,
            80,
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
          "id": "num-107",
          "maxclass": "flonum",
          "patching_rect": [
            1206,
            376,
            56,
            22
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "cmt-108",
          "maxclass": "comment",
          "text": "Wireframe:",
          "patching_rect": [
            1120,
            446,
            80,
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
          "id": "tgl-109",
          "maxclass": "toggle",
          "patching_rect": [
            1206,
            442,
            24,
            24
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
          "id": "cmt-110",
          "maxclass": "comment",
          "text": "One-Click Mood Presets:",
          "patching_rect": [
            966,
            560,
            200,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 1,
          "textcolor": [
            0.95,
            0.8,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "msg-111",
          "maxclass": "message",
          "text": "shape icosphere",
          "patching_rect": [
            966,
            590,
            110,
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
          "id": "msg-112",
          "maxclass": "message",
          "text": "shape torus",
          "patching_rect": [
            1084,
            590,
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
          "id": "msg-113",
          "maxclass": "message",
          "text": "mat_diffuse 0.95 0.72 0.22 1., roughness 0.12, metalness 0.95",
          "patching_rect": [
            966,
            624,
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
          "id": "msg-114",
          "maxclass": "message",
          "text": "mat_diffuse 0.12 0.62 0.95 1., roughness 0.16, metalness 0.85",
          "patching_rect": [
            966,
            656,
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
          "id": "msg-115",
          "maxclass": "message",
          "text": "mat_diffuse 0.95 0.15 0.35 1., roughness 0.22, metalness 0.8",
          "patching_rect": [
            966,
            688,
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
          "id": "msg-116",
          "maxclass": "message",
          "text": "mat_diffuse 0.92 0.94 0.98 1., roughness 0.08, metalness 0.15",
          "patching_rect": [
            966,
            720,
            340,
            22
          ],
          "numinlets": 2,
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
            "tgl-8",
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
            "tgl-8",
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
            "obj-14",
            1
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
            "obj-19",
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
            "msg-10",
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
            "msg-11",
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
            "msg-12",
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
            "msg-13",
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
            "obj-29",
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
            "obj-30",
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
            "obj-26",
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
            "obj-26",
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
            "msg-27",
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
            "tgl-8",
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
            "tgl-8",
            0
          ],
          "destination": [
            "dac-73",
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
            "int-33",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "int-33",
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
            "obj-38",
            0
          ],
          "destination": [
            "msg-37",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "msg-37",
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
            "msg-44",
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
            "msg-50",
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
            "msg-56",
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
            "msg-44",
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
            "obj-43",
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
            "obj-46",
            1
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
            "msg-50",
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
            "obj-49",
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
            "obj-51",
            0
          ],
          "destination": [
            "obj-52",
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
            "msg-56",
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
            "obj-55",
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
            "obj-57",
            0
          ],
          "destination": [
            "obj-58",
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
            "obj-63",
            0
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
            "obj-63",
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
            "obj-52",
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
            "obj-66",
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
            "obj-66",
            1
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
            "obj-67",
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
            "obj-68",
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
            "obj-52",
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
            "obj-52",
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
            "obj-66",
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
            "obj-58",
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
            "obj-58",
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
            "obj-64",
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
            "obj-64",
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
            "obj-69",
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
            "obj-70",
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
            "dac-73",
            0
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
            "dac-73",
            1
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
            "obj-76",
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
            "obj-77",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-14",
            1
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
            "obj-14",
            1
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
            "obj-76",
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
            "obj-22",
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
            "obj-24",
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
            2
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
            "obj-28",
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
            "obj-90",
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
            "obj-91",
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
            "obj-92",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-89",
            3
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
            "obj-89",
            5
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
            "obj-89",
            6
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
            "obj-89",
            7
          ],
          "destination": [
            "int-33",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-89",
            8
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
            "obj-89",
            8
          ],
          "destination": [
            "obj-70",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-89",
            9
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
            "obj-89",
            10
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
            "num-101",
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
            "num-103",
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
            "num-105",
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
            "num-107",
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
            "tgl-109",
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
            "obj-90",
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
            "obj-91",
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
            "obj-92",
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
            "obj-93",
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
            "obj-94",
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
            "obj-95",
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
            "obj-96",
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
            "obj-97",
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
            "obj-98",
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
            "msg-111",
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
            "msg-112",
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
            "msg-113",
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
            "msg-114",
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
            "msg-115",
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
            "msg-116",
            0
          ],
          "destination": [
            "obj-28",
            0
          ]
        }
      }
    ],
    "dependency_cache": [],
    "autosave": 0
  }
}