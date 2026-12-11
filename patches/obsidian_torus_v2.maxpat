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
          "text": "OBSIDIAN CHROME TORUS v2  \u2014  HDRI Chrome + Bloom + Crystal Prisms + Cyan Cage",
          "patching_rect": [
            24,
            14,
            920,
            28
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 18.0,
          "fontface": 1,
          "textcolor": [
            0.94,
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
          "text": "Click [START SCENE + AUDIO]! Now with 2K HDRI reflections, Bloom glow, real crystal shards & crisp point-cloud stars.",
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
            0.85,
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
            800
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
            0.18,
            0.62,
            0.85,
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
            440,
            800
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "bgcolor": [
            0.14,
            0.12,
            0.19,
            1.0
          ],
          "border": 1,
          "bordercolor": [
            0.65,
            0.25,
            0.78,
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
            960,
            72,
            395,
            800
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
            0.65,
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
          "text": "1. HDRI STUDIO, BLOOM & LIQUID-CHROME TORUS",
          "patching_rect": [
            36,
            82,
            420,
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
          "text": "START SCENE + AUDIO",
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
          "text": "jit.world obs_world @floating 1 @fsaa 1 @erase_color 0.012 0.012 0.025 1. @size 1120 630",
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
          "text": "jit.gl.camera obs_world @position 0. 0.06 4.65 @lookat 0. 0. 0. @lens_angle 38",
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
          "text": "jit.gl.environment obs_world @file photo_studio_loft_hall_2k.exr",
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
          "text": "jit.gl.pass obs_world @fxname bloom @bloom_amt 0.55 @threshold 0.42",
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
          "text": "jit.gl.light obs_world @type directional @direction -0.1 -0.85 -0.6 @diffuse 1.0 0.72 0.32 1. @specular 1.0 0.82 0.42 1.",
          "patching_rect": [
            36,
            276,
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
          "text": "jit.gl.light obs_world @type point @position 3.4 1.1 1.6 @diffuse 0.05 0.86 1.0 1. @specular 0.2 0.96 1.0 1.",
          "patching_rect": [
            36,
            306,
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
          "text": "jit.gl.light obs_world @type point @position -3.3 -1.2 1.6 @diffuse 0.98 0.12 1.0 1. @specular 1.0 0.25 1.0 1.",
          "patching_rect": [
            36,
            336,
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
          "text": "jit.gl.light obs_world @type directional @direction 0.15 0.35 1.0 @diffuse 0.12 0.30 0.90 1. @specular 0.2 0.4 1.0 1.",
          "patching_rect": [
            36,
            366,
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
          "text": "jit.gl.handle obs_world @auto_rotate 1 @radius 1.6",
          "patching_rect": [
            36,
            400,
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
          "id": "msg-18",
          "maxclass": "message",
          "text": "reset",
          "patching_rect": [
            364,
            400,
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
          "id": "obj-19",
          "maxclass": "newobj",
          "text": "jit.time @speed 0.42",
          "patching_rect": [
            36,
            434,
            124,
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
            170,
            434,
            100,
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
          "id": "cmt-21",
          "maxclass": "comment",
          "text": "LAYER 1: High-Res Liquid-Obsidian Chrome Torus (96x48)",
          "patching_rect": [
            36,
            468,
            380,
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
          "id": "obj-22",
          "maxclass": "newobj",
          "text": "jit.geom.shape @shape torus @radius 1.02 @thickness 0.34 @dim 96 48",
          "patching_rect": [
            36,
            494,
            426,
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
          "text": "jit.geom.waves @amp 0.13 @freq 4.6 @radial 1",
          "patching_rect": [
            36,
            526,
            290,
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
          "text": "jit.geom.twist @axis Z @angle 2.8",
          "patching_rect": [
            36,
            558,
            240,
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
          "text": "jit.geom.waves @amp 0.055 @freq 7.5 @radial 0 @dir 0.6 0.8 0.2",
          "patching_rect": [
            36,
            590,
            370,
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
          "text": "jit.geom.tomesh @auto_normals 1 @crease_angle 165",
          "patching_rect": [
            36,
            622,
            310,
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
          "id": "obj-27",
          "maxclass": "newobj",
          "text": "jit.gl.pbr obs_world @roughness 0.06 @metalness 0.95 @mat_diffuse 0.16 0.18 0.26 1. @mat_emission 0.01 0.02 0.04 1.",
          "patching_rect": [
            36,
            656,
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
          "id": "obj-28",
          "maxclass": "newobj",
          "text": "jit.gl.mesh obs_world @draw_mode triangles @lighting_enable 1 @smooth_shading 1",
          "patching_rect": [
            36,
            694,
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
          "id": "cmt-29",
          "maxclass": "comment",
          "text": "LAYER 5: Glossy Dark Studio Floor",
          "patching_rect": [
            36,
            738,
            300,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 1,
          "textcolor": [
            0.75,
            0.72,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-30",
          "maxclass": "newobj",
          "text": "jit.gl.pbr obs_world @roughness 0.14 @metalness 0.85 @mat_diffuse 0.04 0.05 0.08 1.",
          "patching_rect": [
            36,
            764,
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
          "id": "obj-31",
          "maxclass": "newobj",
          "text": "jit.gl.gridshape obs_world @shape plane @position 0. -1.78 0. @rotatexyz -90. 0. 0. @scale 7. 7. 1. @lighting_enable 1",
          "patching_rect": [
            36,
            800,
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
          "id": "cmt-32",
          "maxclass": "comment",
          "text": "2. CRYSTAL PRISMS, CYAN CAGE & STAR PARTICLES",
          "patching_rect": [
            516,
            82,
            390,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.5,
          "fontface": 1,
          "textcolor": [
            0.9,
            0.55,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "cmt-33",
          "maxclass": "comment",
          "text": "LAYER 2: Slender Glowing Crystal Prisms (jit.geom.distribute)",
          "patching_rect": [
            516,
            114,
            400,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 1,
          "textcolor": [
            0.78,
            0.65,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-34",
          "maxclass": "newobj",
          "text": "jit.geom.distribute @count 38 @seed 17",
          "patching_rect": [
            516,
            142,
            250,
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
          "id": "obj-35",
          "maxclass": "newobj",
          "text": "jit.geom.topoints",
          "patching_rect": [
            516,
            176,
            130,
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
          "text": "jit.gl.multiple obs_world 1 @glparams position @targetname crystal_prism",
          "patching_rect": [
            516,
            210,
            408,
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
          "id": "obj-37",
          "maxclass": "newobj",
          "text": "jit.gl.pbr obs_world @roughness 0.05 @metalness 0.25 @mat_diffuse 0.52 0.45 1.0 1. @mat_emission 0.42 0.28 0.95 1.",
          "patching_rect": [
            516,
            246,
            408,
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
          "id": "obj-38",
          "maxclass": "newobj",
          "text": "jit.gl.gridshape obs_world @name crystal_prism @automatic 0 @shape cone @dim 6 2 @scale 0.045 0.26 0.045 @rotatexyz 22 0 -28 @lighting_enable 1",
          "patching_rect": [
            516,
            286,
            408,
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
          "id": "cmt-39",
          "maxclass": "comment",
          "text": "LAYER 3: Electric-Cyan Geometric Cage + Vertex Stars",
          "patching_rect": [
            516,
            344,
            380,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 1,
          "textcolor": [
            0.3,
            0.92,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-40",
          "maxclass": "newobj",
          "text": "jit.geom.shape @shape icosahedron @radius 1.65",
          "patching_rect": [
            516,
            372,
            310,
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
          "id": "obj-41",
          "maxclass": "newobj",
          "text": "jit.geom.tomesh @auto_normals 0",
          "patching_rect": [
            516,
            406,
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
          "id": "obj-42",
          "maxclass": "newobj",
          "text": "jit.geom.topoints",
          "patching_rect": [
            746,
            406,
            130,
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
          "text": "jit.gl.mesh obs_world @draw_mode triangles @poly_mode 1 1 @line_width 2.2 @color 0.10 0.90 1.0 0.95 @blend_enable 1 @lighting_enable 0",
          "patching_rect": [
            516,
            444,
            408,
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
          "id": "obj-44",
          "maxclass": "newobj",
          "text": "jit.gl.mesh obs_world @draw_mode points @point_size 13. @color 0.75 0.99 1.0 1. @blend_enable 1 @depth_enable 0 @lighting_enable 0",
          "patching_rect": [
            516,
            486,
            408,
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
          "id": "cmt-45",
          "maxclass": "comment",
          "text": "LAYER 4: Floating Cosmic Star Particles (jit.geom.topoints)",
          "patching_rect": [
            516,
            544,
            390,
            20
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "fontsize": 12.0,
          "fontface": 1,
          "textcolor": [
            0.65,
            0.85,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-46",
          "maxclass": "newobj",
          "text": "jit.geom.shape @shape icosphere @icodivisions 2 @radius 2.2",
          "patching_rect": [
            516,
            574,
            360,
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
          "id": "obj-47",
          "maxclass": "newobj",
          "text": "jit.geom.waves @amp 0.55 @freq 3.6 @radial 1",
          "patching_rect": [
            516,
            608,
            290,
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
          "id": "obj-48",
          "maxclass": "newobj",
          "text": "jit.geom.topoints",
          "patching_rect": [
            516,
            642,
            140,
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
          "id": "obj-49",
          "maxclass": "newobj",
          "text": "jit.gl.mesh obs_world @draw_mode points @point_size 5. @color 0.25 0.92 1.0 0.9 @blend_enable 1 @depth_enable 0 @lighting_enable 0",
          "patching_rect": [
            516,
            680,
            408,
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
          "id": "obj-50",
          "maxclass": "newobj",
          "text": "jit.gl.mesh obs_world @draw_mode points @point_size 4.5 @rotatexyz 42. 68. 15. @scale 1.06 1.06 1.06 @color 0.95 0.28 1.0 0.85 @blend_enable 1 @depth_enable 0 @lighting_enable 0",
          "patching_rect": [
            516,
            722,
            408,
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
          "id": "cmt-51",
          "maxclass": "comment",
          "text": "3. DARK SCI-FI AUDIO & REACTIVITY",
          "patching_rect": [
            976,
            82,
            340,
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
          "id": "obj-52",
          "maxclass": "newobj",
          "text": "metro 260",
          "patching_rect": [
            976,
            118,
            80,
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
          "id": "obj-53",
          "maxclass": "newobj",
          "text": "random 8",
          "patching_rect": [
            976,
            150,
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
          "id": "msg-54",
          "maxclass": "message",
          "text": "36 43 46 48 51 55 58 63",
          "patching_rect": [
            1058,
            150,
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
          "id": "obj-55",
          "maxclass": "newobj",
          "text": "loadbang",
          "patching_rect": [
            1230,
            150,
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
          "id": "obj-56",
          "maxclass": "newobj",
          "text": "zl.lookup",
          "patching_rect": [
            976,
            182,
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
          "id": "obj-57",
          "maxclass": "newobj",
          "text": "mtof",
          "patching_rect": [
            976,
            214,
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
          "id": "obj-58",
          "maxclass": "newobj",
          "text": "* 3.0",
          "patching_rect": [
            1044,
            246,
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
          "id": "obj-59",
          "maxclass": "newobj",
          "text": "cycle~",
          "patching_rect": [
            1044,
            276,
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
          "id": "msg-60",
          "maxclass": "message",
          "text": "190 6 10 260",
          "patching_rect": [
            1114,
            246,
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
          "id": "obj-61",
          "maxclass": "newobj",
          "text": "line~",
          "patching_rect": [
            1114,
            276,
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
          "id": "obj-62",
          "maxclass": "newobj",
          "text": "*~",
          "patching_rect": [
            1044,
            308,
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
          "id": "obj-63",
          "maxclass": "newobj",
          "text": "sig~",
          "patching_rect": [
            976,
            308,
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
          "id": "obj-64",
          "maxclass": "newobj",
          "text": "+~",
          "patching_rect": [
            976,
            340,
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
          "id": "obj-65",
          "maxclass": "newobj",
          "text": "cycle~",
          "patching_rect": [
            976,
            370,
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
          "id": "msg-66",
          "maxclass": "message",
          "text": "0.36 5 0. 340",
          "patching_rect": [
            1052,
            340,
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
          "id": "obj-67",
          "maxclass": "newobj",
          "text": "line~",
          "patching_rect": [
            1052,
            370,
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
          "id": "obj-68",
          "maxclass": "newobj",
          "text": "*~",
          "patching_rect": [
            976,
            404,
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
          "id": "obj-69",
          "maxclass": "newobj",
          "text": "* 0.5",
          "patching_rect": [
            1196,
            246,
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
          "id": "obj-70",
          "maxclass": "newobj",
          "text": "cycle~ 48.",
          "patching_rect": [
            1196,
            276,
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
          "id": "msg-71",
          "maxclass": "message",
          "text": "0.52 15 0.16 420",
          "patching_rect": [
            1226,
            308,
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
          "id": "obj-72",
          "maxclass": "newobj",
          "text": "line~",
          "patching_rect": [
            1226,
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
          "id": "obj-73",
          "maxclass": "newobj",
          "text": "*~",
          "patching_rect": [
            1196,
            374,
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
          "id": "obj-74",
          "maxclass": "newobj",
          "text": "saw~ 65.41",
          "patching_rect": [
            1168,
            414,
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
          "id": "obj-75",
          "maxclass": "newobj",
          "text": "saw~ 98.25",
          "patching_rect": [
            1254,
            414,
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
          "id": "obj-76",
          "maxclass": "newobj",
          "text": "cycle~ 0.07",
          "patching_rect": [
            1254,
            446,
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
          "id": "obj-77",
          "maxclass": "newobj",
          "text": "scale~ -1. 1. 220. 1150.",
          "patching_rect": [
            1180,
            478,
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
          "id": "obj-78",
          "maxclass": "newobj",
          "text": "lores~ 550. 0.52",
          "patching_rect": [
            1168,
            510,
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
          "id": "obj-79",
          "maxclass": "newobj",
          "text": "*~ 0.18",
          "patching_rect": [
            1168,
            542,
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
          "id": "obj-80",
          "maxclass": "newobj",
          "text": "tapin~ 1400",
          "patching_rect": [
            976,
            444,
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
          "id": "obj-81",
          "maxclass": "newobj",
          "text": "tapout~ 390 585",
          "patching_rect": [
            976,
            476,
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
          "id": "obj-82",
          "maxclass": "newobj",
          "text": "*~ 0.42",
          "patching_rect": [
            976,
            510,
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
          "id": "obj-83",
          "maxclass": "newobj",
          "text": "*~ 0.38",
          "patching_rect": [
            1044,
            510,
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
          "id": "obj-84",
          "maxclass": "newobj",
          "text": "*~ 0.45",
          "patching_rect": [
            976,
            558,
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
          "id": "obj-85",
          "maxclass": "newobj",
          "text": "*~ 0.45",
          "patching_rect": [
            1054,
            558,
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
          "id": "obj-86",
          "maxclass": "newobj",
          "text": "clip~ -0.92 0.92",
          "patching_rect": [
            976,
            592,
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
          "id": "obj-87",
          "maxclass": "newobj",
          "text": "clip~ -0.92 0.92",
          "patching_rect": [
            1080,
            592,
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
          "id": "dac-88",
          "maxclass": "ezdac~",
          "patching_rect": [
            976,
            632,
            54,
            54
          ],
          "numinlets": 2,
          "numoutlets": 0
        }
      },
      {
        "box": {
          "id": "cmt-89",
          "maxclass": "comment",
          "text": "Audio Output",
          "patching_rect": [
            1040,
            650,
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
          "id": "cmt-90",
          "maxclass": "comment",
          "text": "Audio -> Liquid Chrome Waves & Bloom",
          "patching_rect": [
            976,
            700,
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
          "id": "obj-91",
          "maxclass": "newobj",
          "text": "peakamp~",
          "patching_rect": [
            976,
            728,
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
          "id": "obj-92",
          "maxclass": "newobj",
          "text": "peakamp~",
          "patching_rect": [
            1164,
            728,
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
          "id": "obj-93",
          "maxclass": "newobj",
          "text": "scale 0. 0.45 0.08 0.24",
          "patching_rect": [
            976,
            760,
            140,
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
          "id": "obj-94",
          "maxclass": "newobj",
          "text": "slide 2. 6.",
          "patching_rect": [
            976,
            790,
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
          "id": "obj-95",
          "maxclass": "newobj",
          "text": "prepend amp",
          "patching_rect": [
            976,
            822,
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
          "id": "obj-96",
          "maxclass": "newobj",
          "text": "scale 0. 0.35 0.45 1.15",
          "patching_rect": [
            1164,
            760,
            140,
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
          "id": "obj-97",
          "maxclass": "newobj",
          "text": "slide 1. 7.",
          "patching_rect": [
            1164,
            790,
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
          "id": "obj-98",
          "maxclass": "newobj",
          "text": "prepend bloom_amt",
          "patching_rect": [
            1164,
            822,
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
            "tgl-7",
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
            "obj-9",
            1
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
            "obj-28",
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
            "obj-17",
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
            "msg-18",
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
            "obj-24",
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
            "obj-17",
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
            "obj-9",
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
            "obj-17",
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
            "obj-17",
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
            1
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
            "obj-20",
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
            "tgl-7",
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
            "tgl-7",
            0
          ],
          "destination": [
            "dac-88",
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
            "msg-54",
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
            "obj-56",
            1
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
            "obj-53",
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
            "obj-52",
            0
          ],
          "destination": [
            "msg-60",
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
            "msg-66",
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
            "msg-71",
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
            "obj-57",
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
            "msg-60",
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
            "obj-59",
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
            "obj-62",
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
            "obj-62",
            0
          ],
          "destination": [
            "obj-64",
            1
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
            "msg-66",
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
            "obj-65",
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
            "obj-67",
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
            "obj-57",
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
            "obj-69",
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
            "msg-71",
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
            "obj-70",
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
            "obj-72",
            0
          ],
          "destination": [
            "obj-73",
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
            "obj-78",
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
            "obj-78",
            1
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
            "obj-68",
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
            "obj-81",
            1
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
            "obj-82",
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
            "obj-83",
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
            "obj-68",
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
            "obj-68",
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
            "obj-73",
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
            "obj-73",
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
            "obj-79",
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
            "obj-79",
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
            "obj-81",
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
            "obj-81",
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
            "obj-84",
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
            "obj-86",
            0
          ],
          "destination": [
            "dac-88",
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
            "dac-88",
            1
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
            "obj-91",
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
            "obj-92",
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
            "obj-91",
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
            "obj-93",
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
            "obj-95",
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
            "obj-23",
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
            "obj-12",
            0
          ]
        }
      }
    ],
    "dependency_cache": [],
    "autosave": 0
  }
}