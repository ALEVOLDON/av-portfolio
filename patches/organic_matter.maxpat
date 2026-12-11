{
  "patcher": {
    "fileversion": 1,
    "appversion": {
      "major": 9,
      "minor": 0,
      "revision": 0,
      "architecture": "x64",
      "modernui": 1
    },
    "rect": [
      60.0,
      60.0,
      1280.0,
      620.0
    ],
    "bgcolor": [
      0.04,
      0.035,
      0.07,
      1.0
    ],
    "editing_bgcolor": [
      0.04,
      0.035,
      0.07,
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
          "id": "obj-bg",
          "maxclass": "panel",
          "numinlets": 1,
          "numoutlets": 0,
          "outlettype": [],
          "patching_rect": [
            20.0,
            15.0,
            420.0,
            420.0
          ],
          "bgcolor": [
            0.06,
            0.05,
            0.11,
            1.0
          ],
          "bordercolor": [
            0.1,
            0.85,
            0.95,
            0.6
          ],
          "border": 2,
          "rounded": 8,
          "background": 1
        }
      },
      {
        "box": {
          "id": "obj-title",
          "maxclass": "comment",
          "text": "ORGANIC MATTER // GENERATIVE JITTER SCENE",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            35.0,
            25.0,
            360.0,
            24.0
          ],
          "fontname": "Arial",
          "fontsize": 14.0,
          "textcolor": [
            0.1,
            0.95,
            1.0,
            1.0
          ],
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-lbl-anim",
          "maxclass": "comment",
          "text": "1. Animation (On/Off)",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            35.0,
            65.0,
            160.0,
            20.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0,
          "textcolor": [
            0.85,
            0.92,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-anim-tog",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "patching_rect": [
            35.0,
            88.0,
            28.0,
            28.0
          ],
          "bgcolor": [
            0.1,
            0.1,
            0.18,
            1.0
          ],
          "checkedcolor": [
            0.1,
            0.95,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-lbl-rot",
          "maxclass": "comment",
          "text": "2. Rotation Speed",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            35.0,
            130.0,
            160.0,
            20.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0,
          "textcolor": [
            0.85,
            0.92,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-rot-slider",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            35.0,
            153.0,
            180.0,
            22.0
          ],
          "floatoutput": 1,
          "min": 0.0,
          "size": 2.5,
          "orientation": 1,
          "bgcolor": [
            0.1,
            0.1,
            0.18,
            1.0
          ],
          "knobcolor": [
            0.1,
            0.95,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-rot-num",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "patching_rect": [
            225.0,
            153.0,
            55.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-lbl-def",
          "maxclass": "comment",
          "text": "3. Deformation",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            35.0,
            190.0,
            160.0,
            20.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0,
          "textcolor": [
            0.85,
            0.92,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-def-slider",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            35.0,
            213.0,
            180.0,
            22.0
          ],
          "floatoutput": 1,
          "min": 0.0,
          "size": 0.8,
          "orientation": 1,
          "bgcolor": [
            0.1,
            0.1,
            0.18,
            1.0
          ],
          "knobcolor": [
            0.95,
            0.15,
            0.75,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-def-num",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "patching_rect": [
            225.0,
            213.0,
            55.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-lbl-scale",
          "maxclass": "comment",
          "text": "4. Scale",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            35.0,
            250.0,
            160.0,
            20.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0,
          "textcolor": [
            0.85,
            0.92,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-scale-slider",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            35.0,
            273.0,
            180.0,
            22.0
          ],
          "floatoutput": 1,
          "min": 0.3,
          "size": 1.7,
          "orientation": 1,
          "bgcolor": [
            0.1,
            0.1,
            0.18,
            1.0
          ],
          "knobcolor": [
            0.55,
            0.25,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-scale-num",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "patching_rect": [
            225.0,
            273.0,
            55.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-lbl-col",
          "maxclass": "comment",
          "text": "5. Color (Material Diffuse)",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            35.0,
            310.0,
            180.0,
            20.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0,
          "textcolor": [
            0.85,
            0.92,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-color-swatch",
          "maxclass": "swatch",
          "numinlets": 3,
          "numoutlets": 2,
          "outlettype": [
            "list",
            "float"
          ],
          "patching_rect": [
            35.0,
            333.0,
            180.0,
            38.0
          ],
          "compatibility": 1
        }
      },
      {
        "box": {
          "id": "obj-lbl-rst",
          "maxclass": "comment",
          "text": "6. Reset Defaults",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            250.0,
            65.0,
            140.0,
            20.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0,
          "textcolor": [
            0.85,
            0.92,
            1.0,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-reset-btn",
          "maxclass": "button",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "bang"
          ],
          "patching_rect": [
            250.0,
            88.0,
            28.0,
            28.0
          ],
          "bgcolor": [
            0.15,
            0.08,
            0.2,
            1.0
          ],
          "blinkcolor": [
            1.0,
            0.2,
            0.8,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-loadbang",
          "maxclass": "newobj",
          "text": "loadbang",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "bang"
          ],
          "patching_rect": [
            310.0,
            88.0,
            60.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-rst-trig",
          "maxclass": "newobj",
          "text": "t b b b b b b",
          "numinlets": 1,
          "numoutlets": 6,
          "outlettype": [
            "bang",
            "bang",
            "bang",
            "bang",
            "bang",
            "bang"
          ],
          "patching_rect": [
            250.0,
            385.0,
            130.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-def-anim",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            35.0,
            455.0,
            25.0,
            22.0
          ],
          "text": "1"
        }
      },
      {
        "box": {
          "id": "obj-def-rot",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            70.0,
            455.0,
            35.0,
            22.0
          ],
          "text": "0.5"
        }
      },
      {
        "box": {
          "id": "obj-def-amp",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            115.0,
            455.0,
            35.0,
            22.0
          ],
          "text": "0.25"
        }
      },
      {
        "box": {
          "id": "obj-def-scl",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            160.0,
            455.0,
            35.0,
            22.0
          ],
          "text": "1."
        }
      },
      {
        "box": {
          "id": "obj-def-col",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            205.0,
            455.0,
            110.0,
            22.0
          ],
          "text": "0.05 0.85 1. 1."
        }
      },
      {
        "box": {
          "id": "obj-def-rot0",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            325.0,
            455.0,
            25.0,
            22.0
          ],
          "text": "0."
        }
      },
      {
        "box": {
          "id": "obj-lbl-ctx",
          "maxclass": "comment",
          "text": "OPENGL CONTEXT & NEON LIGHTING",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            470.0,
            25.0,
            260.0,
            20.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0,
          "textcolor": [
            0.85,
            0.92,
            1.0,
            1.0
          ],
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-world",
          "maxclass": "newobj",
          "text": "jit.world organic_world @enable 1 @floating 1 @size 1280 720 @fsaa 1 @erase_color 0.02 0.015 0.04 1.",
          "numinlets": 1,
          "numoutlets": 3,
          "outlettype": [
            "",
            "bang",
            ""
          ],
          "patching_rect": [
            470.0,
            55.0,
            510.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-cam",
          "maxclass": "newobj",
          "text": "jit.gl.camera organic_world @position 0. 0. 4.2 @lookat 0. 0. 0.",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ],
          "patching_rect": [
            470.0,
            90.0,
            360.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-light1",
          "maxclass": "newobj",
          "text": "jit.gl.light organic_world @type directional @direction -1. 0.8 -1. @diffuse 0.05 0.95 1. 1. @specular 0.4 1. 1. 1.",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            470.0,
            125.0,
            550.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-light2",
          "maxclass": "newobj",
          "text": "jit.gl.light organic_world @type directional @direction 1. -0.6 -0.5 @diffuse 1. 0.1 0.75 1. @specular 1. 0.3 0.9 1.",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            470.0,
            160.0,
            550.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-light3",
          "maxclass": "newobj",
          "text": "jit.gl.light organic_world @type directional @direction 0. 1. 0.5 @diffuse 0.35 0.08 0.85 1. @ambient 0.08 0.03 0.14 1.",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            470.0,
            195.0,
            560.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-lbl-eng",
          "maxclass": "comment",
          "text": "ANIMATION & PROCEDURAL GEOMETRY ENGINE",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            470.0,
            240.0,
            320.0,
            20.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0,
          "textcolor": [
            0.85,
            0.92,
            1.0,
            1.0
          ],
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-gate",
          "maxclass": "newobj",
          "text": "gate 1 1",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            470.0,
            270.0,
            58.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-frame-trig",
          "maxclass": "newobj",
          "text": "t b b",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "bang",
            "bang"
          ],
          "patching_rect": [
            470.0,
            305.0,
            45.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-time-f",
          "maxclass": "newobj",
          "text": "f 0.",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ],
          "patching_rect": [
            610.0,
            305.0,
            35.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-time-add",
          "maxclass": "newobj",
          "text": "+ 0.018",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ],
          "patching_rect": [
            610.0,
            340.0,
            52.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-time-prep",
          "maxclass": "newobj",
          "text": "prepend time",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            610.0,
            375.0,
            82.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-rot-f",
          "maxclass": "newobj",
          "text": "f 0.",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ],
          "patching_rect": [
            740.0,
            305.0,
            35.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-rot-add",
          "maxclass": "newobj",
          "text": "+ 0.5",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ],
          "patching_rect": [
            740.0,
            340.0,
            45.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-rot-msg",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            740.0,
            375.0,
            115.0,
            22.0
          ],
          "text": "rotatexyz 0. $1 0."
        }
      },
      {
        "box": {
          "id": "obj-def-trig",
          "maxclass": "newobj",
          "text": "t b f",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "bang",
            "float"
          ],
          "patching_rect": [
            470.0,
            345.0,
            40.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-amp-prep",
          "maxclass": "newobj",
          "text": "prepend amp",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            505.0,
            375.0,
            80.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-scale-msg",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            740.0,
            415.0,
            95.0,
            22.0
          ],
          "text": "scale $1 $1 $1"
        }
      },
      {
        "box": {
          "id": "obj-col-prep",
          "maxclass": "newobj",
          "text": "prepend mat_diffuse",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            865.0,
            375.0,
            120.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-pbr",
          "maxclass": "newobj",
          "text": "jit.gl.pbr organic_world @name organic_mat @metalness 0.35 @roughness 0.25",
          "numinlets": 8,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ],
          "patching_rect": [
            865.0,
            415.0,
            390.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-grid",
          "maxclass": "newobj",
          "text": "jit.gl.gridshape organic_world @shape sphere @dim 72 72 @matrixoutput 1 @automatic 0",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ],
          "patching_rect": [
            470.0,
            420.0,
            430.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-gen",
          "maxclass": "newobj",
          "text": "jit.gen",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ],
          "patching_rect": [
            470.0,
            460.0,
            55.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0,
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 9,
              "minor": 0,
              "revision": 0,
              "architecture": "x64",
              "modernui": 1
            },
            "rect": [
              120.0,
              120.0,
              520.0,
              380.0
            ],
            "boxes": [
              {
                "box": {
                  "id": "obj-1",
                  "maxclass": "newobj",
                  "text": "in 1",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    40.0,
                    30.0,
                    35.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "obj-2",
                  "maxclass": "codebox",
                  "code": "Param amp(0.25);\r\nParam time(0.0);\r\npos = vec(in1.x, in1.y, in1.z);\r\ndir = normalize(pos);\r\nn1 = sin(pos.x * 3.1 + time * 1.1) * cos(pos.y * 2.7 - time * 0.8);\r\nn2 = sin(pos.z * 4.3 + time * 1.4) * cos(pos.x * 2.1 + pos.y * 3.3);\r\nn3 = sin((pos.x + pos.y + pos.z) * 5.0 - time * 1.7) * 0.35;\r\ndisp = (n1 + n2 + n3) * 0.33 * amp;\r\nout1 = pos + dir * disp;",
                  "fontface": 0,
                  "fontname": "<Monospaced>",
                  "fontsize": 12.0,
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    40.0,
                    80.0,
                    420.0,
                    210.0
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-3",
                  "maxclass": "newobj",
                  "text": "out 1",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    40.0,
                    320.0,
                    38.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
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
              }
            ]
          }
        }
      },
      {
        "box": {
          "id": "obj-mesh",
          "maxclass": "newobj",
          "text": "jit.gl.mesh organic_world @draw_mode tri_grid @auto_normals 1 @lighting_enable 1 @smooth_shading 1 @material organic_mat",
          "numinlets": 9,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ],
          "patching_rect": [
            470.0,
            505.0,
            580.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      }
    ],
    "lines": [
      {
        "patchline": {
          "source": [
            "obj-loadbang",
            0
          ],
          "destination": [
            "obj-reset-btn",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-reset-btn",
            0
          ],
          "destination": [
            "obj-rst-trig",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-rst-trig",
            0
          ],
          "destination": [
            "obj-def-anim",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-rst-trig",
            1
          ],
          "destination": [
            "obj-def-rot",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-rst-trig",
            2
          ],
          "destination": [
            "obj-def-amp",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-rst-trig",
            3
          ],
          "destination": [
            "obj-def-scl",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-rst-trig",
            4
          ],
          "destination": [
            "obj-def-col",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-rst-trig",
            5
          ],
          "destination": [
            "obj-def-rot0",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-def-anim",
            0
          ],
          "destination": [
            "obj-anim-tog",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-def-rot",
            0
          ],
          "destination": [
            "obj-rot-slider",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-def-amp",
            0
          ],
          "destination": [
            "obj-def-slider",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-def-scl",
            0
          ],
          "destination": [
            "obj-scale-slider",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-def-col",
            0
          ],
          "destination": [
            "obj-color-swatch",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-def-rot0",
            0
          ],
          "destination": [
            "obj-rot-f",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-anim-tog",
            0
          ],
          "destination": [
            "obj-gate",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-world",
            1
          ],
          "destination": [
            "obj-gate",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-gate",
            0
          ],
          "destination": [
            "obj-frame-trig",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-frame-trig",
            1
          ],
          "destination": [
            "obj-time-f",
            0
          ],
          "order": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-frame-trig",
            1
          ],
          "destination": [
            "obj-rot-f",
            0
          ],
          "order": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-frame-trig",
            0
          ],
          "destination": [
            "obj-grid",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-time-f",
            0
          ],
          "destination": [
            "obj-time-add",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-time-add",
            0
          ],
          "destination": [
            "obj-time-f",
            1
          ],
          "order": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-time-add",
            0
          ],
          "destination": [
            "obj-time-prep",
            0
          ],
          "order": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-time-prep",
            0
          ],
          "destination": [
            "obj-gen",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-rot-slider",
            0
          ],
          "destination": [
            "obj-rot-num",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-rot-num",
            0
          ],
          "destination": [
            "obj-rot-add",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-rot-f",
            0
          ],
          "destination": [
            "obj-rot-add",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-rot-add",
            0
          ],
          "destination": [
            "obj-rot-f",
            1
          ],
          "order": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-rot-add",
            0
          ],
          "destination": [
            "obj-rot-msg",
            0
          ],
          "order": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-rot-msg",
            0
          ],
          "destination": [
            "obj-mesh",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-def-slider",
            0
          ],
          "destination": [
            "obj-def-num",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-def-num",
            0
          ],
          "destination": [
            "obj-def-trig",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-def-trig",
            1
          ],
          "destination": [
            "obj-amp-prep",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-def-trig",
            0
          ],
          "destination": [
            "obj-grid",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-amp-prep",
            0
          ],
          "destination": [
            "obj-gen",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-scale-slider",
            0
          ],
          "destination": [
            "obj-scale-num",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-scale-num",
            0
          ],
          "destination": [
            "obj-scale-msg",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-scale-msg",
            0
          ],
          "destination": [
            "obj-mesh",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-color-swatch",
            0
          ],
          "destination": [
            "obj-col-prep",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-col-prep",
            0
          ],
          "destination": [
            "obj-pbr",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-grid",
            0
          ],
          "destination": [
            "obj-gen",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-gen",
            0
          ],
          "destination": [
            "obj-mesh",
            0
          ]
        }
      }
    ]
  }
}