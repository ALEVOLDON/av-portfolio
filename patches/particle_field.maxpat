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
      40.0,
      40.0,
      1480.0,
      760.0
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
            560.0
          ],
          "bgcolor": [
            0.05,
            0.04,
            0.09,
            1.0
          ],
          "bordercolor": [
            0.1,
            0.9,
            1.0,
            0.55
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
          "text": "PARTICLE FIELD // 3D GENERATIVE SYSTEM",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            35.0,
            25.0,
            370.0,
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
          "id": "obj-lbl-cnt",
          "maxclass": "comment",
          "text": "1. Particle Count (1000 - 5000)",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            35.0,
            60.0,
            210.0,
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
          "id": "obj-cnt-1k",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            35.0,
            84.0,
            42.0,
            22.0
          ],
          "text": "1000"
        }
      },
      {
        "box": {
          "id": "obj-cnt-2k",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            82.0,
            84.0,
            42.0,
            22.0
          ],
          "text": "2000"
        }
      },
      {
        "box": {
          "id": "obj-cnt-3k",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            129.0,
            84.0,
            42.0,
            22.0
          ],
          "text": "3500"
        }
      },
      {
        "box": {
          "id": "obj-cnt-5k",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            176.0,
            84.0,
            42.0,
            22.0
          ],
          "text": "5000"
        }
      },
      {
        "box": {
          "id": "obj-cnt-num",
          "maxclass": "number",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "patching_rect": [
            230.0,
            84.0,
            55.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-lbl-spd",
          "maxclass": "comment",
          "text": "2. Simulation Speed",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            35.0,
            120.0,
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
          "id": "obj-spd-sld",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            35.0,
            143.0,
            185.0,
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
          "id": "obj-spd-num",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "patching_rect": [
            230.0,
            143.0,
            55.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-lbl-att",
          "maxclass": "comment",
          "text": "3. Attraction Force",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            35.0,
            178.0,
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
          "id": "obj-att-sld",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            35.0,
            201.0,
            185.0,
            22.0
          ],
          "floatoutput": 1,
          "min": 0.0,
          "size": 0.06,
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
          "id": "obj-att-num",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "patching_rect": [
            230.0,
            201.0,
            55.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-lbl-rep",
          "maxclass": "comment",
          "text": "4. Repulsion Force",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            35.0,
            236.0,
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
          "id": "obj-rep-sld",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            35.0,
            259.0,
            185.0,
            22.0
          ],
          "floatoutput": 1,
          "min": 0.0,
          "size": 0.06,
          "orientation": 1,
          "bgcolor": [
            0.1,
            0.1,
            0.18,
            1.0
          ],
          "knobcolor": [
            1.0,
            0.15,
            0.75,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-rep-num",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "patching_rect": [
            230.0,
            259.0,
            55.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-lbl-trb",
          "maxclass": "comment",
          "text": "5. Turbulence",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            35.0,
            294.0,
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
          "id": "obj-trb-sld",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            35.0,
            317.0,
            185.0,
            22.0
          ],
          "floatoutput": 1,
          "min": 0.0,
          "size": 0.04,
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
          "id": "obj-trb-num",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "patching_rect": [
            230.0,
            317.0,
            55.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-lbl-trl",
          "maxclass": "comment",
          "text": "6. Trail Intensity",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            35.0,
            352.0,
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
          "id": "obj-trl-sld",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            35.0,
            375.0,
            185.0,
            22.0
          ],
          "floatoutput": 1,
          "min": 0.0,
          "size": 0.94,
          "orientation": 1,
          "bgcolor": [
            0.1,
            0.1,
            0.18,
            1.0
          ],
          "knobcolor": [
            1.0,
            0.2,
            0.85,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-trl-num",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "patching_rect": [
            230.0,
            375.0,
            55.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-lbl-pal",
          "maxclass": "comment",
          "text": "7. Color Palette",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            35.0,
            412.0,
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
          "id": "obj-pal-menu",
          "maxclass": "umenu",
          "numinlets": 1,
          "numoutlets": 3,
          "outlettype": [
            "int",
            "",
            ""
          ],
          "patching_rect": [
            35.0,
            435.0,
            250.0,
            22.0
          ],
          "items": [
            "Neon Triad (Cyan/Violet/Magenta)",
            ",",
            "Electric Cyan",
            ",",
            "Magenta-Violet Pulse"
          ]
        }
      },
      {
        "box": {
          "id": "obj-lbl-cam",
          "maxclass": "comment",
          "text": "8. Camera Rotation",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            35.0,
            475.0,
            130.0,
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
          "id": "obj-cam-tog",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "patching_rect": [
            35.0,
            498.0,
            28.0,
            28.0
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
          "id": "obj-lbl-fxb",
          "maxclass": "comment",
          "text": "FX Bypass (Perf)",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            175.0,
            475.0,
            115.0,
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
          "id": "obj-fxb-tog",
          "maxclass": "toggle",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "int"
          ],
          "patching_rect": [
            175.0,
            498.0,
            28.0,
            28.0
          ],
          "checkedcolor": [
            1.0,
            0.25,
            0.65,
            1.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-lbl-rst",
          "maxclass": "comment",
          "text": "9. Reset Simulation",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            300.0,
            475.0,
            120.0,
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
          "id": "obj-rst-btn",
          "maxclass": "button",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "bang"
          ],
          "patching_rect": [
            300.0,
            498.0,
            28.0,
            28.0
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
            345.0,
            498.0,
            60.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-init-trig",
          "maxclass": "newobj",
          "text": "t b b b b b b b b b",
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
            "bang"
          ],
          "patching_rect": [
            300.0,
            540.0,
            135.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-def-cnt",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            20.0,
            590.0,
            40.0,
            22.0
          ],
          "text": "1000"
        }
      },
      {
        "box": {
          "id": "obj-def-spd",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            65.0,
            590.0,
            32.0,
            22.0
          ],
          "text": "1."
        }
      },
      {
        "box": {
          "id": "obj-def-att",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            102.0,
            590.0,
            42.0,
            22.0
          ],
          "text": "0.015"
        }
      },
      {
        "box": {
          "id": "obj-def-rep",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            149.0,
            590.0,
            42.0,
            22.0
          ],
          "text": "0.01"
        }
      },
      {
        "box": {
          "id": "obj-def-trb",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            196.0,
            590.0,
            42.0,
            22.0
          ],
          "text": "0.008"
        }
      },
      {
        "box": {
          "id": "obj-def-trl",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            243.0,
            590.0,
            35.0,
            22.0
          ],
          "text": "0.78"
        }
      },
      {
        "box": {
          "id": "obj-def-pal",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            283.0,
            590.0,
            25.0,
            22.0
          ],
          "text": "0"
        }
      },
      {
        "box": {
          "id": "obj-def-cam",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            313.0,
            590.0,
            25.0,
            22.0
          ],
          "text": "1"
        }
      },
      {
        "box": {
          "id": "obj-def-fxb",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            343.0,
            590.0,
            25.0,
            22.0
          ],
          "text": "0"
        }
      },
      {
        "box": {
          "id": "obj-cnt-trig",
          "maxclass": "newobj",
          "text": "t b i",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "bang",
            "int"
          ],
          "patching_rect": [
            470.0,
            60.0,
            45.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-dim-msg",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            530.0,
            60.0,
            55.0,
            22.0
          ],
          "text": "dim $1"
        }
      },
      {
        "box": {
          "id": "obj-seed-trig",
          "maxclass": "newobj",
          "text": "t b b b b",
          "numinlets": 1,
          "numoutlets": 4,
          "outlettype": [
            "bang",
            "bang",
            "bang",
            "bang"
          ],
          "patching_rect": [
            470.0,
            100.0,
            70.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-noise-pos",
          "maxclass": "newobj",
          "text": "jit.noise 3 float32 1000",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ],
          "patching_rect": [
            470.0,
            145.0,
            135.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-pos-sub",
          "maxclass": "newobj",
          "text": "jit.op @op - @val 0.5",
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ],
          "patching_rect": [
            470.0,
            175.0,
            125.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-pos-mul",
          "maxclass": "newobj",
          "text": "jit.op @op * @val 4.0",
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ],
          "patching_rect": [
            470.0,
            205.0,
            125.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-noise-vel",
          "maxclass": "newobj",
          "text": "jit.noise 3 float32 1000",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ],
          "patching_rect": [
            620.0,
            145.0,
            135.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-vel-sub",
          "maxclass": "newobj",
          "text": "jit.op @op - @val 0.5",
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ],
          "patching_rect": [
            620.0,
            175.0,
            125.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-vel-mul",
          "maxclass": "newobj",
          "text": "jit.op @op * @val 0.02",
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ],
          "patching_rect": [
            620.0,
            205.0,
            130.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-noise-scl",
          "maxclass": "newobj",
          "text": "jit.noise 3 float32 1000",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ],
          "patching_rect": [
            770.0,
            145.0,
            135.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-scl-mul",
          "maxclass": "newobj",
          "text": "jit.op @op * @val 0.045",
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ],
          "patching_rect": [
            770.0,
            175.0,
            135.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-scl-add",
          "maxclass": "newobj",
          "text": "jit.op @op + @val 0.015",
          "numinlets": 2,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ],
          "patching_rect": [
            770.0,
            205.0,
            135.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-mat-scl",
          "maxclass": "newobj",
          "text": "jit.matrix pf_scl 3 float32 1000 @thru 1",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ],
          "patching_rect": [
            770.0,
            240.0,
            210.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-mat-col-in",
          "maxclass": "newobj",
          "text": "jit.matrix pf_col_src 4 float32 1000",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ],
          "patching_rect": [
            995.0,
            145.0,
            195.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-gen-col",
          "maxclass": "newobj",
          "text": "jit.gen",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ],
          "patching_rect": [
            995.0,
            185.0,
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
              140.0,
              140.0,
              560.0,
              360.0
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
                    25.0,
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
                  "code": "Param palette(0);\r\nt = norm.x;\r\nc1 = vec(0.05, 0.92, 1.0, 1.0);\r\nc2 = vec(0.45, 0.12, 0.95, 1.0);\r\nc3 = vec(1.0, 0.12, 0.72, 1.0);\r\ntriad = (t < 0.5) ? mix(c1, c2, t * 2.0) : mix(c2, c3, (t - 0.5) * 2.0);\r\ncyan_only = mix(vec(0.02, 0.55, 0.85, 1.0), c1, 0.5 + 0.5 * sin(t * 18.0));\r\nmag_only = mix(c2, c3, 0.5 + 0.5 * cos(t * 18.0));\r\nout1 = (palette < 0.5) ? triad : ((palette < 1.5) ? cyan_only : mag_only);",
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
                    70.0,
                    470.0,
                    200.0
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
                    295.0,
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
          "id": "obj-mat-col",
          "maxclass": "newobj",
          "text": "jit.matrix pf_col 4 float32 1000 @thru 1",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ],
          "patching_rect": [
            995.0,
            225.0,
            210.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-step-trig",
          "maxclass": "newobj",
          "text": "t b b b",
          "numinlets": 1,
          "numoutlets": 3,
          "outlettype": [
            "bang",
            "bang",
            "bang"
          ],
          "patching_rect": [
            470.0,
            290.0,
            55.0,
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
            545.0,
            290.0,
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
          "text": "+ 0.016",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            "float"
          ],
          "patching_rect": [
            545.0,
            320.0,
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
            545.0,
            350.0,
            82.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-mat-pos",
          "maxclass": "newobj",
          "text": "jit.matrix pf_pos 3 float32 1000 @thru 0",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ],
          "patching_rect": [
            470.0,
            250.0,
            220.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-mat-vel",
          "maxclass": "newobj",
          "text": "jit.matrix pf_vel 3 float32 1000 @thru 0",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ],
          "patching_rect": [
            620.0,
            290.0,
            220.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-gen-phys",
          "maxclass": "newobj",
          "text": "jit.gen",
          "numinlets": 2,
          "numoutlets": 3,
          "outlettype": [
            "jit_matrix",
            "jit_matrix",
            ""
          ],
          "patching_rect": [
            470.0,
            385.0,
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
              100.0,
              100.0,
              640.0,
              520.0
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
                    25.0,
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
                  "maxclass": "newobj",
                  "text": "in 2",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    140.0,
                    25.0,
                    35.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "obj-3",
                  "maxclass": "codebox",
                  "code": "Param dt(1.0);\r\nParam attract(0.015);\r\nParam repel(0.010);\r\nParam turb(0.008);\r\nParam time(0.0);\r\n\r\npos = vec(in1.x, in1.y, in1.z);\r\nvel = vec(in2.x, in2.y, in2.z);\r\n\r\n// 3 orbiting attractors\r\na1 = vec(cos(time * 0.7) * 1.4, sin(time * 0.5) * 0.9, sin(time * 0.6) * 1.2);\r\na2 = vec(-cos(time * 0.4) * 1.3, cos(time * 0.8) * 1.0, -sin(time * 0.5) * 1.1);\r\na3 = vec(sin(time * 0.3) * 0.8, sin(time * 0.9) * 1.2, cos(time * 0.4) * 1.3);\r\n\r\nd1 = a1 - pos; l1 = length(d1) + 0.001;\r\nd2 = a2 - pos; l2 = length(d2) + 0.001;\r\nd3 = a3 - pos; l3 = length(d3) + 0.001;\r\n\r\nf_att = (d1 / (l1 * l1 + 0.35) + d2 / (l2 * l2 + 0.35) + d3 / (l3 * l3 + 0.35)) * attract;\r\nf_rep = -(d1 / (l1 * l1 * l1 + 0.08) + d2 / (l2 * l2 * l2 + 0.08)) * repel;\r\n\r\n// Smooth 3D trigonometric turbulence\r\ntx = sin(pos.y * 2.1 + time) * cos(pos.z * 1.7 - time * 0.6);\r\nty = sin(pos.z * 2.3 - time * 0.8) * cos(pos.x * 1.9 + time * 0.5);\r\ntz = sin(pos.x * 2.0 + time * 0.7) * cos(pos.y * 2.2 - time * 0.4);\r\nf_turb = vec(tx, ty, tz) * turb;\r\n\r\n// Soft boundary containment\r\ndist_o = length(pos) + 0.001;\r\nf_bound = (dist_o > 4.2) ? (-pos / dist_o) * (dist_o - 4.2) * 0.04 : vec(0., 0., 0.);\r\n\r\nnew_vel = (vel + (f_att + f_rep + f_turb + f_bound) * dt) * 0.982;\r\nnew_pos = pos + new_vel * dt;\r\n\r\nout1 = new_pos;\r\nout2 = new_vel;",
                  "fontface": 0,
                  "fontname": "<Monospaced>",
                  "fontsize": 12.0,
                  "numinlets": 2,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    ""
                  ],
                  "patching_rect": [
                    40.0,
                    70.0,
                    540.0,
                    360.0
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-4",
                  "maxclass": "newobj",
                  "text": "out 1",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    40.0,
                    455.0,
                    38.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "obj-5",
                  "maxclass": "newobj",
                  "text": "out 2",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    140.0,
                    455.0,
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
                    "obj-3",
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
                    1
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
                    "obj-3",
                    1
                  ],
                  "destination": [
                    "obj-5",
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
          "id": "obj-prep-dt",
          "maxclass": "newobj",
          "text": "prepend dt",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            645.0,
            350.0,
            72.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-prep-att",
          "maxclass": "newobj",
          "text": "prepend attract",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            725.0,
            350.0,
            95.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-prep-rep",
          "maxclass": "newobj",
          "text": "prepend repel",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            828.0,
            350.0,
            88.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-prep-trb",
          "maxclass": "newobj",
          "text": "prepend turb",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            924.0,
            350.0,
            82.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-prep-pal",
          "maxclass": "newobj",
          "text": "prepend palette",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            1060.0,
            145.0,
            95.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-pal-trig",
          "maxclass": "newobj",
          "text": "t b i",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "bang",
            "int"
          ],
          "patching_rect": [
            1060.0,
            105.0,
            45.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-prep-fb",
          "maxclass": "newobj",
          "text": "prepend fb",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            880.0,
            445.0,
            72.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-prep-byp",
          "maxclass": "newobj",
          "text": "prepend bypass",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            960.0,
            445.0,
            92.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-prep-rot",
          "maxclass": "newobj",
          "text": "prepend auto_rotate",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            1060.0,
            445.0,
            118.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-world",
          "maxclass": "newobj",
          "text": "jit.world pf_world @enable 1 @floating 1 @size 1280 720 @fsaa 1 @erase_color 0.015 0.01 0.035 1.",
          "numinlets": 1,
          "numoutlets": 3,
          "outlettype": [
            "",
            "bang",
            ""
          ],
          "patching_rect": [
            470.0,
            445.0,
            395.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-node",
          "maxclass": "newobj",
          "text": "jit.gl.node pf_world @name pf_node @capture 1 @fsaa 1 @erase_color 0.015 0.01 0.035 1.",
          "numinlets": 1,
          "numoutlets": 3,
          "outlettype": [
            "jit_gl_texture",
            "",
            ""
          ],
          "patching_rect": [
            470.0,
            485.0,
            460.0,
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
          "text": "jit.gl.camera pf_node @position 0. 0. 6.5 @lookat 0. 0. 0.",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ],
          "patching_rect": [
            470.0,
            520.0,
            340.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-handle",
          "maxclass": "newobj",
          "text": "jit.gl.handle pf_node @auto_rotate 1 @radius 2.5 @damping 0.92",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ],
          "patching_rect": [
            820.0,
            520.0,
            340.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-l1",
          "maxclass": "newobj",
          "text": "jit.gl.light pf_node @type directional @direction -1. 0.8 -1. @diffuse 0.05 0.95 1. 1.",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            470.0,
            555.0,
            440.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-l2",
          "maxclass": "newobj",
          "text": "jit.gl.light pf_node @type directional @direction 1. -0.7 -0.6 @diffuse 1. 0.12 0.78 1.",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            920.0,
            555.0,
            440.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-l3",
          "maxclass": "newobj",
          "text": "jit.gl.light pf_node @type directional @direction 0. 1. 0.5 @diffuse 0.4 0.1 0.9 1. @ambient 0.12 0.06 0.2 1.",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            470.0,
            585.0,
            520.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-mult",
          "maxclass": "newobj",
          "text": "jit.gl.multiple pf_node 3 @glparams position scale color @targetname pf_part",
          "numinlets": 3,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ],
          "patching_rect": [
            470.0,
            620.0,
            420.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-part",
          "maxclass": "newobj",
          "text": "jit.gl.gridshape pf_node @name pf_part @shape sphere @dim 10 10 @automatic 0 @lighting_enable 1 @smooth_shading 1",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "jit_matrix",
            ""
          ],
          "patching_rect": [
            900.0,
            620.0,
            560.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-wake",
          "maxclass": "newobj",
          "text": "jit.fx.wake pf_world @ff 0.65 @fb 0.78 @bleed 0.015 @gain 1.04",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "jit_gl_texture"
          ],
          "patching_rect": [
            470.0,
            660.0,
            380.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-vplane",
          "maxclass": "newobj",
          "text": "jit.gl.videoplane pf_world @transform_reset 2 @depth_enable 0 @blend_enable 0",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ],
          "patching_rect": [
            865.0,
            660.0,
            410.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-pass",
          "maxclass": "newobj",
          "text": "jit.gl.pass pf_world @fxname bloom-hq @amount 0.65",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            ""
          ],
          "patching_rect": [
            470.0,
            695.0,
            320.0,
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
            "obj-rst-btn",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-rst-btn",
            0
          ],
          "destination": [
            "obj-init-trig",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-init-trig",
            0
          ],
          "destination": [
            "obj-def-cnt",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-init-trig",
            1
          ],
          "destination": [
            "obj-def-spd",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-init-trig",
            2
          ],
          "destination": [
            "obj-def-att",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-init-trig",
            3
          ],
          "destination": [
            "obj-def-rep",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-init-trig",
            4
          ],
          "destination": [
            "obj-def-trb",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-init-trig",
            5
          ],
          "destination": [
            "obj-def-trl",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-init-trig",
            6
          ],
          "destination": [
            "obj-def-pal",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-init-trig",
            7
          ],
          "destination": [
            "obj-def-cam",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-init-trig",
            8
          ],
          "destination": [
            "obj-def-fxb",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-def-cnt",
            0
          ],
          "destination": [
            "obj-cnt-num",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-def-spd",
            0
          ],
          "destination": [
            "obj-spd-sld",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-def-att",
            0
          ],
          "destination": [
            "obj-att-sld",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-def-rep",
            0
          ],
          "destination": [
            "obj-rep-sld",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-def-trb",
            0
          ],
          "destination": [
            "obj-trb-sld",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-def-trl",
            0
          ],
          "destination": [
            "obj-trl-sld",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-def-pal",
            0
          ],
          "destination": [
            "obj-pal-menu",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-def-cam",
            0
          ],
          "destination": [
            "obj-cam-tog",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-def-fxb",
            0
          ],
          "destination": [
            "obj-fxb-tog",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-cnt-1k",
            0
          ],
          "destination": [
            "obj-cnt-num",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-cnt-2k",
            0
          ],
          "destination": [
            "obj-cnt-num",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-cnt-3k",
            0
          ],
          "destination": [
            "obj-cnt-num",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-cnt-5k",
            0
          ],
          "destination": [
            "obj-cnt-num",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-cnt-num",
            0
          ],
          "destination": [
            "obj-cnt-trig",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-cnt-trig",
            1
          ],
          "destination": [
            "obj-dim-msg",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-cnt-trig",
            0
          ],
          "destination": [
            "obj-seed-trig",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-dim-msg",
            0
          ],
          "destination": [
            "obj-noise-pos",
            0
          ],
          "order": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-dim-msg",
            0
          ],
          "destination": [
            "obj-noise-vel",
            0
          ],
          "order": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-dim-msg",
            0
          ],
          "destination": [
            "obj-noise-scl",
            0
          ],
          "order": 2
        }
      },
      {
        "patchline": {
          "source": [
            "obj-dim-msg",
            0
          ],
          "destination": [
            "obj-mat-pos",
            0
          ],
          "order": 3
        }
      },
      {
        "patchline": {
          "source": [
            "obj-dim-msg",
            0
          ],
          "destination": [
            "obj-mat-vel",
            0
          ],
          "order": 4
        }
      },
      {
        "patchline": {
          "source": [
            "obj-dim-msg",
            0
          ],
          "destination": [
            "obj-mat-scl",
            0
          ],
          "order": 5
        }
      },
      {
        "patchline": {
          "source": [
            "obj-dim-msg",
            0
          ],
          "destination": [
            "obj-mat-col-in",
            0
          ],
          "order": 6
        }
      },
      {
        "patchline": {
          "source": [
            "obj-dim-msg",
            0
          ],
          "destination": [
            "obj-mat-col",
            0
          ],
          "order": 7
        }
      },
      {
        "patchline": {
          "source": [
            "obj-seed-trig",
            0
          ],
          "destination": [
            "obj-noise-pos",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-noise-pos",
            0
          ],
          "destination": [
            "obj-pos-sub",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-pos-sub",
            0
          ],
          "destination": [
            "obj-pos-mul",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-pos-mul",
            0
          ],
          "destination": [
            "obj-mat-pos",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-seed-trig",
            1
          ],
          "destination": [
            "obj-noise-vel",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-noise-vel",
            0
          ],
          "destination": [
            "obj-vel-sub",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-vel-sub",
            0
          ],
          "destination": [
            "obj-vel-mul",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-vel-mul",
            0
          ],
          "destination": [
            "obj-mat-vel",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-seed-trig",
            2
          ],
          "destination": [
            "obj-noise-scl",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-noise-scl",
            0
          ],
          "destination": [
            "obj-scl-mul",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-scl-mul",
            0
          ],
          "destination": [
            "obj-scl-add",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-scl-add",
            0
          ],
          "destination": [
            "obj-mat-scl",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-mat-scl",
            0
          ],
          "destination": [
            "obj-mult",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-seed-trig",
            3
          ],
          "destination": [
            "obj-mat-col-in",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-mat-col-in",
            0
          ],
          "destination": [
            "obj-gen-col",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-gen-col",
            0
          ],
          "destination": [
            "obj-mat-col",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-mat-col",
            0
          ],
          "destination": [
            "obj-mult",
            2
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-pal-menu",
            0
          ],
          "destination": [
            "obj-pal-trig",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-pal-trig",
            1
          ],
          "destination": [
            "obj-prep-pal",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-prep-pal",
            0
          ],
          "destination": [
            "obj-gen-col",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-pal-trig",
            0
          ],
          "destination": [
            "obj-mat-col-in",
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
            "obj-step-trig",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-step-trig",
            2
          ],
          "destination": [
            "obj-time-f",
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
            "obj-gen-phys",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-step-trig",
            1
          ],
          "destination": [
            "obj-mat-vel",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-mat-vel",
            0
          ],
          "destination": [
            "obj-gen-phys",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-step-trig",
            0
          ],
          "destination": [
            "obj-mat-pos",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-mat-pos",
            0
          ],
          "destination": [
            "obj-gen-phys",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-gen-phys",
            0
          ],
          "destination": [
            "obj-mat-pos",
            0
          ],
          "order": 0
        }
      },
      {
        "patchline": {
          "source": [
            "obj-gen-phys",
            0
          ],
          "destination": [
            "obj-mult",
            0
          ],
          "order": 1
        }
      },
      {
        "patchline": {
          "source": [
            "obj-gen-phys",
            1
          ],
          "destination": [
            "obj-mat-vel",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-spd-sld",
            0
          ],
          "destination": [
            "obj-spd-num",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-spd-num",
            0
          ],
          "destination": [
            "obj-prep-dt",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-prep-dt",
            0
          ],
          "destination": [
            "obj-gen-phys",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-att-sld",
            0
          ],
          "destination": [
            "obj-att-num",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-att-num",
            0
          ],
          "destination": [
            "obj-prep-att",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-prep-att",
            0
          ],
          "destination": [
            "obj-gen-phys",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-rep-sld",
            0
          ],
          "destination": [
            "obj-rep-num",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-rep-num",
            0
          ],
          "destination": [
            "obj-prep-rep",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-prep-rep",
            0
          ],
          "destination": [
            "obj-gen-phys",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-trb-sld",
            0
          ],
          "destination": [
            "obj-trb-num",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-trb-num",
            0
          ],
          "destination": [
            "obj-prep-trb",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-prep-trb",
            0
          ],
          "destination": [
            "obj-gen-phys",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-trl-sld",
            0
          ],
          "destination": [
            "obj-trl-num",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-trl-num",
            0
          ],
          "destination": [
            "obj-prep-fb",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-prep-fb",
            0
          ],
          "destination": [
            "obj-wake",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-fxb-tog",
            0
          ],
          "destination": [
            "obj-prep-byp",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-prep-byp",
            0
          ],
          "destination": [
            "obj-wake",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-cam-tog",
            0
          ],
          "destination": [
            "obj-prep-rot",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-prep-rot",
            0
          ],
          "destination": [
            "obj-handle",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-node",
            0
          ],
          "destination": [
            "obj-wake",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-wake",
            0
          ],
          "destination": [
            "obj-vplane",
            0
          ]
        }
      }
    ]
  }
}