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
      80.0,
      80.0,
      920.0,
      480.0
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
            440.0,
            420.0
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
          "text": "RNBO AV ENGINE // MODULAR AUDIO + MODULATION BUS",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            35.0,
            25.0,
            410.0,
            24.0
          ],
          "fontname": "Arial",
          "fontsize": 13.0,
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
          "id": "obj-lbl-freq",
          "maxclass": "comment",
          "text": "1. Base Frequency (Hz)",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            35.0,
            62.0,
            170.0,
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
          "id": "obj-sld-freq",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            35.0,
            84.0,
            190.0,
            22.0
          ],
          "floatoutput": 1,
          "min": 30.0,
          "size": 90.0,
          "orientation": 1
        }
      },
      {
        "box": {
          "id": "obj-num-freq",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "patching_rect": [
            235.0,
            84.0,
            55.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-prep-freq",
          "maxclass": "newobj",
          "text": "prepend base_freq",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            300.0,
            84.0,
            110.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-lbl-cut",
          "maxclass": "comment",
          "text": "2. Filter Cutoff (Hz)",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            35.0,
            118.0,
            170.0,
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
          "id": "obj-sld-cut",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            35.0,
            140.0,
            190.0,
            22.0
          ],
          "floatoutput": 1,
          "min": 80.0,
          "size": 3920.0,
          "orientation": 1
        }
      },
      {
        "box": {
          "id": "obj-num-cut",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "patching_rect": [
            235.0,
            140.0,
            55.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-prep-cut",
          "maxclass": "newobj",
          "text": "prepend cutoff",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            300.0,
            140.0,
            95.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-lbl-rate",
          "maxclass": "comment",
          "text": "3. Pulse Rate (Hz)",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            35.0,
            174.0,
            170.0,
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
          "id": "obj-sld-rate",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            35.0,
            196.0,
            190.0,
            22.0
          ],
          "floatoutput": 1,
          "min": 0.25,
          "size": 11.75,
          "orientation": 1
        }
      },
      {
        "box": {
          "id": "obj-num-rate",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "patching_rect": [
            235.0,
            196.0,
            55.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-prep-rate",
          "maxclass": "newobj",
          "text": "prepend rate",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            300.0,
            196.0,
            85.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-lbl-gain",
          "maxclass": "comment",
          "text": "4. Master Gain",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            35.0,
            230.0,
            170.0,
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
          "id": "obj-sld-gain",
          "maxclass": "slider",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            35.0,
            252.0,
            190.0,
            22.0
          ],
          "floatoutput": 1,
          "min": 0.0,
          "size": 1.0,
          "orientation": 1
        }
      },
      {
        "box": {
          "id": "obj-num-gain",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "patching_rect": [
            235.0,
            252.0,
            55.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-prep-gain",
          "maxclass": "newobj",
          "text": "prepend gain",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            300.0,
            252.0,
            85.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-lbl-dac",
          "maxclass": "comment",
          "text": "Audio DSP On/Off",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            35.0,
            295.0,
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
          "id": "obj-ezdac",
          "maxclass": "ezdac~",
          "numinlets": 2,
          "numoutlets": 0,
          "outlettype": [],
          "patching_rect": [
            35.0,
            320.0,
            48.0,
            48.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-rnbo",
          "maxclass": "newobj",
          "text": "rnbo~",
          "numinlets": 1,
          "numoutlets": 4,
          "outlettype": [
            "signal",
            "signal",
            "list",
            ""
          ],
          "patching_rect": [
            500.0,
            160.0,
            80.0,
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
              1020.0,
              540.0
            ],
            "boxes": [
              {
                "box": {
                  "id": "r-p-freq",
                  "maxclass": "newobj",
                  "text": "param base_freq @value 55. @minimum 30. @maximum 120.",
                  "numinlets": 2,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    ""
                  ],
                  "patching_rect": [
                    40.0,
                    20.0,
                    310.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-p-cut",
                  "maxclass": "newobj",
                  "text": "param cutoff @value 420. @minimum 80. @maximum 4000.",
                  "numinlets": 2,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    ""
                  ],
                  "patching_rect": [
                    380.0,
                    20.0,
                    310.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-p-rate",
                  "maxclass": "newobj",
                  "text": "param rate @value 2.0 @minimum 0.25 @maximum 12.",
                  "numinlets": 2,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    ""
                  ],
                  "patching_rect": [
                    710.0,
                    20.0,
                    280.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-p-gain",
                  "maxclass": "newobj",
                  "text": "param gain @value 0.35 @minimum 0. @maximum 1.",
                  "numinlets": 2,
                  "numoutlets": 2,
                  "outlettype": [
                    "",
                    ""
                  ],
                  "patching_rect": [
                    710.0,
                    50.0,
                    270.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-osc1",
                  "maxclass": "newobj",
                  "text": "cycle~ 55.",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    40.0,
                    80.0,
                    65.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-fadd",
                  "maxclass": "newobj",
                  "text": "+ 0.35",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    130.0,
                    55.0,
                    50.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-osc2",
                  "maxclass": "newobj",
                  "text": "saw~ 55.35",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    130.0,
                    85.0,
                    72.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-mix1",
                  "maxclass": "newobj",
                  "text": "+~",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    40.0,
                    125.0,
                    32.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-lfo",
                  "maxclass": "newobj",
                  "text": "cycle~ 0.11",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    230.0,
                    60.0,
                    72.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-lfomul",
                  "maxclass": "newobj",
                  "text": "*~ 180.",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    230.0,
                    90.0,
                    55.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-cutsig",
                  "maxclass": "newobj",
                  "text": "+~ 420.",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    230.0,
                    120.0,
                    58.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-lores",
                  "maxclass": "newobj",
                  "text": "lores~ 420. 0.65",
                  "numinlets": 3,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    40.0,
                    165.0,
                    95.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-phasor",
                  "maxclass": "newobj",
                  "text": "phasor~ 2.",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    410.0,
                    85.0,
                    68.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-invp",
                  "maxclass": "newobj",
                  "text": "!-~ 1.",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    410.0,
                    120.0,
                    48.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-env",
                  "maxclass": "newobj",
                  "text": "pow~ 3.",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    410.0,
                    155.0,
                    55.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-fmul5",
                  "maxclass": "newobj",
                  "text": "* 1.5",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    520.0,
                    55.0,
                    42.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-osc3",
                  "maxclass": "newobj",
                  "text": "saw~ 82.5",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    520.0,
                    85.0,
                    68.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-pulsemul",
                  "maxclass": "newobj",
                  "text": "*~",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    480.0,
                    195.0,
                    32.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-svf",
                  "maxclass": "newobj",
                  "text": "svf~ 1200. 0.45",
                  "numinlets": 3,
                  "numoutlets": 4,
                  "outlettype": [
                    "signal",
                    "signal",
                    "signal",
                    "signal"
                  ],
                  "patching_rect": [
                    480.0,
                    230.0,
                    95.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-sum",
                  "maxclass": "newobj",
                  "text": "+~",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    40.0,
                    265.0,
                    32.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-delL",
                  "maxclass": "newobj",
                  "text": "delay~ 44100 7938",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    120.0,
                    300.0,
                    110.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-delR",
                  "maxclass": "newobj",
                  "text": "delay~ 44100 11907",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    250.0,
                    300.0,
                    115.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-fbL",
                  "maxclass": "newobj",
                  "text": "*~ 0.35",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    120.0,
                    335.0,
                    52.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-fbR",
                  "maxclass": "newobj",
                  "text": "*~ 0.35",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    250.0,
                    335.0,
                    52.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-mixL",
                  "maxclass": "newobj",
                  "text": "+~",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    40.0,
                    370.0,
                    32.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-mixR",
                  "maxclass": "newobj",
                  "text": "+~",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    210.0,
                    370.0,
                    32.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-satL",
                  "maxclass": "newobj",
                  "text": "tanh~",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    40.0,
                    405.0,
                    45.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-satR",
                  "maxclass": "newobj",
                  "text": "tanh~",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    210.0,
                    405.0,
                    45.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-gL",
                  "maxclass": "newobj",
                  "text": "*~ 0.35",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    40.0,
                    440.0,
                    52.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-gR",
                  "maxclass": "newobj",
                  "text": "*~ 0.35",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    210.0,
                    440.0,
                    52.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-out1",
                  "maxclass": "newobj",
                  "text": "out~ 1",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    40.0,
                    480.0,
                    45.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-out2",
                  "maxclass": "newobj",
                  "text": "out~ 2",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    210.0,
                    480.0,
                    45.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-metro",
                  "maxclass": "newobj",
                  "text": "metro 16",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    620.0,
                    260.0,
                    62.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-load",
                  "maxclass": "newobj",
                  "text": "loadbang",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    "bang"
                  ],
                  "patching_rect": [
                    620.0,
                    225.0,
                    60.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-amp-abs",
                  "maxclass": "newobj",
                  "text": "abs~",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    430.0,
                    330.0,
                    38.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-amp-lp",
                  "maxclass": "newobj",
                  "text": "onepole~ 8.",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    430.0,
                    365.0,
                    72.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-amp-sn",
                  "maxclass": "newobj",
                  "text": "snapshot~",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    430.0,
                    400.0,
                    68.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-out-amp",
                  "maxclass": "newobj",
                  "text": "outport amp",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    430.0,
                    440.0,
                    78.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-band-svf",
                  "maxclass": "newobj",
                  "text": "svf~ 220. 0.4",
                  "numinlets": 3,
                  "numoutlets": 4,
                  "outlettype": [
                    "signal",
                    "signal",
                    "signal",
                    "signal"
                  ],
                  "patching_rect": [
                    545.0,
                    295.0,
                    88.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-low-abs",
                  "maxclass": "newobj",
                  "text": "abs~",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    545.0,
                    330.0,
                    38.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-low-lp",
                  "maxclass": "newobj",
                  "text": "onepole~ 10.",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    545.0,
                    365.0,
                    78.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-low-sn",
                  "maxclass": "newobj",
                  "text": "snapshot~",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    545.0,
                    400.0,
                    68.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-out-low",
                  "maxclass": "newobj",
                  "text": "outport low",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    545.0,
                    440.0,
                    76.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-hi-abs",
                  "maxclass": "newobj",
                  "text": "abs~",
                  "numinlets": 1,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    650.0,
                    330.0,
                    38.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-hi-lp",
                  "maxclass": "newobj",
                  "text": "onepole~ 12.",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    "signal"
                  ],
                  "patching_rect": [
                    650.0,
                    365.0,
                    78.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-hi-sn",
                  "maxclass": "newobj",
                  "text": "snapshot~",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    650.0,
                    400.0,
                    68.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-out-hi",
                  "maxclass": "newobj",
                  "text": "outport high",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    650.0,
                    440.0,
                    80.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-pls-sn",
                  "maxclass": "newobj",
                  "text": "snapshot~",
                  "numinlets": 2,
                  "numoutlets": 1,
                  "outlettype": [
                    ""
                  ],
                  "patching_rect": [
                    755.0,
                    400.0,
                    68.0,
                    22.0
                  ],
                  "fontname": "Arial",
                  "fontsize": 12.0
                }
              },
              {
                "box": {
                  "id": "r-out-pls",
                  "maxclass": "newobj",
                  "text": "outport pulse",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "outlettype": [],
                  "patching_rect": [
                    755.0,
                    440.0,
                    85.0,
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
                    "r-p-freq",
                    0
                  ],
                  "destination": [
                    "r-osc1",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-p-freq",
                    0
                  ],
                  "destination": [
                    "r-fadd",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-fadd",
                    0
                  ],
                  "destination": [
                    "r-osc2",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-p-freq",
                    0
                  ],
                  "destination": [
                    "r-fmul5",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-fmul5",
                    0
                  ],
                  "destination": [
                    "r-osc3",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-p-cut",
                    0
                  ],
                  "destination": [
                    "r-cutsig",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-p-rate",
                    0
                  ],
                  "destination": [
                    "r-phasor",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-p-gain",
                    0
                  ],
                  "destination": [
                    "r-gL",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-p-gain",
                    0
                  ],
                  "destination": [
                    "r-gR",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-osc1",
                    0
                  ],
                  "destination": [
                    "r-mix1",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-osc2",
                    0
                  ],
                  "destination": [
                    "r-mix1",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-lfo",
                    0
                  ],
                  "destination": [
                    "r-lfomul",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-lfomul",
                    0
                  ],
                  "destination": [
                    "r-cutsig",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-cutsig",
                    0
                  ],
                  "destination": [
                    "r-lores",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-mix1",
                    0
                  ],
                  "destination": [
                    "r-lores",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-phasor",
                    0
                  ],
                  "destination": [
                    "r-invp",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-invp",
                    0
                  ],
                  "destination": [
                    "r-env",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-osc3",
                    0
                  ],
                  "destination": [
                    "r-pulsemul",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-env",
                    0
                  ],
                  "destination": [
                    "r-pulsemul",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-pulsemul",
                    0
                  ],
                  "destination": [
                    "r-svf",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-lores",
                    0
                  ],
                  "destination": [
                    "r-sum",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-svf",
                    2
                  ],
                  "destination": [
                    "r-sum",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-sum",
                    0
                  ],
                  "destination": [
                    "r-delL",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-sum",
                    0
                  ],
                  "destination": [
                    "r-delR",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-delL",
                    0
                  ],
                  "destination": [
                    "r-fbL",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-delR",
                    0
                  ],
                  "destination": [
                    "r-fbR",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-sum",
                    0
                  ],
                  "destination": [
                    "r-mixL",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-fbL",
                    0
                  ],
                  "destination": [
                    "r-mixL",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-sum",
                    0
                  ],
                  "destination": [
                    "r-mixR",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-fbR",
                    0
                  ],
                  "destination": [
                    "r-mixR",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-mixL",
                    0
                  ],
                  "destination": [
                    "r-satL",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-mixR",
                    0
                  ],
                  "destination": [
                    "r-satR",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-satL",
                    0
                  ],
                  "destination": [
                    "r-gL",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-satR",
                    0
                  ],
                  "destination": [
                    "r-gR",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-gL",
                    0
                  ],
                  "destination": [
                    "r-out1",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-gR",
                    0
                  ],
                  "destination": [
                    "r-out2",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-load",
                    0
                  ],
                  "destination": [
                    "r-metro",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-metro",
                    0
                  ],
                  "destination": [
                    "r-amp-sn",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-metro",
                    0
                  ],
                  "destination": [
                    "r-low-sn",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-metro",
                    0
                  ],
                  "destination": [
                    "r-hi-sn",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-metro",
                    0
                  ],
                  "destination": [
                    "r-pls-sn",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-satL",
                    0
                  ],
                  "destination": [
                    "r-amp-abs",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-amp-abs",
                    0
                  ],
                  "destination": [
                    "r-amp-lp",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-amp-lp",
                    0
                  ],
                  "destination": [
                    "r-amp-sn",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-amp-sn",
                    0
                  ],
                  "destination": [
                    "r-out-amp",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-satL",
                    0
                  ],
                  "destination": [
                    "r-band-svf",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-band-svf",
                    0
                  ],
                  "destination": [
                    "r-low-abs",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-low-abs",
                    0
                  ],
                  "destination": [
                    "r-low-lp",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-low-lp",
                    0
                  ],
                  "destination": [
                    "r-low-sn",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-low-sn",
                    0
                  ],
                  "destination": [
                    "r-out-low",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-band-svf",
                    1
                  ],
                  "destination": [
                    "r-hi-abs",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-hi-abs",
                    0
                  ],
                  "destination": [
                    "r-hi-lp",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-hi-lp",
                    0
                  ],
                  "destination": [
                    "r-hi-sn",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-hi-sn",
                    0
                  ],
                  "destination": [
                    "r-out-hi",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-env",
                    0
                  ],
                  "destination": [
                    "r-pls-sn",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "r-pls-sn",
                    0
                  ],
                  "destination": [
                    "r-out-pls",
                    0
                  ]
                }
              }
            ]
          },
          "rnboversion": "1.3.0"
        }
      },
      {
        "box": {
          "id": "obj-lbl-bus",
          "maxclass": "comment",
          "text": "GLOBAL MODULATION BUS (send -> receive)",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            500.0,
            220.0,
            300.0,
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
          "id": "obj-route",
          "maxclass": "newobj",
          "text": "route amp low high pulse",
          "numinlets": 1,
          "numoutlets": 5,
          "outlettype": [
            "",
            "",
            "",
            "",
            ""
          ],
          "patching_rect": [
            500.0,
            250.0,
            175.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-mon-amp",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "patching_rect": [
            500.0,
            295.0,
            55.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-mon-low",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "patching_rect": [
            565.0,
            295.0,
            55.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-mon-hi",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "patching_rect": [
            630.0,
            295.0,
            55.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-mon-pls",
          "maxclass": "flonum",
          "numinlets": 1,
          "numoutlets": 2,
          "outlettype": [
            "",
            "bang"
          ],
          "patching_rect": [
            695.0,
            295.0,
            55.0,
            22.0
          ]
        }
      },
      {
        "box": {
          "id": "obj-snd-amp",
          "maxclass": "newobj",
          "text": "send av_amp",
          "numinlets": 1,
          "numoutlets": 0,
          "outlettype": [],
          "patching_rect": [
            500.0,
            330.0,
            75.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-snd-low",
          "maxclass": "newobj",
          "text": "send av_low",
          "numinlets": 1,
          "numoutlets": 0,
          "outlettype": [],
          "patching_rect": [
            585.0,
            330.0,
            72.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-snd-hi",
          "maxclass": "newobj",
          "text": "send av_high",
          "numinlets": 1,
          "numoutlets": 0,
          "outlettype": [],
          "patching_rect": [
            665.0,
            330.0,
            76.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-snd-pls",
          "maxclass": "newobj",
          "text": "send av_pulse",
          "numinlets": 1,
          "numoutlets": 0,
          "outlettype": [],
          "patching_rect": [
            750.0,
            330.0,
            82.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-lb",
          "maxclass": "newobj",
          "text": "loadbang",
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            "bang"
          ],
          "patching_rect": [
            140.0,
            300.0,
            60.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-lb-t",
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
            140.0,
            330.0,
            65.0,
            22.0
          ],
          "fontname": "Arial",
          "fontsize": 12.0
        }
      },
      {
        "box": {
          "id": "obj-d-freq",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            140.0,
            365.0,
            35.0,
            22.0
          ],
          "text": "55."
        }
      },
      {
        "box": {
          "id": "obj-d-cut",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            180.0,
            365.0,
            42.0,
            22.0
          ],
          "text": "420."
        }
      },
      {
        "box": {
          "id": "obj-d-rate",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            227.0,
            365.0,
            32.0,
            22.0
          ],
          "text": "2."
        }
      },
      {
        "box": {
          "id": "obj-d-gain",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "outlettype": [
            ""
          ],
          "patching_rect": [
            264.0,
            365.0,
            38.0,
            22.0
          ],
          "text": "0.35"
        }
      }
    ],
    "lines": [
      {
        "patchline": {
          "source": [
            "obj-lb",
            0
          ],
          "destination": [
            "obj-lb-t",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-lb-t",
            0
          ],
          "destination": [
            "obj-d-freq",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-lb-t",
            1
          ],
          "destination": [
            "obj-d-cut",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-lb-t",
            2
          ],
          "destination": [
            "obj-d-rate",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-lb-t",
            3
          ],
          "destination": [
            "obj-d-gain",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-d-freq",
            0
          ],
          "destination": [
            "obj-sld-freq",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-d-cut",
            0
          ],
          "destination": [
            "obj-sld-cut",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-d-rate",
            0
          ],
          "destination": [
            "obj-sld-rate",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-d-gain",
            0
          ],
          "destination": [
            "obj-sld-gain",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-sld-freq",
            0
          ],
          "destination": [
            "obj-num-freq",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-num-freq",
            0
          ],
          "destination": [
            "obj-prep-freq",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-prep-freq",
            0
          ],
          "destination": [
            "obj-rnbo",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-sld-cut",
            0
          ],
          "destination": [
            "obj-num-cut",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-num-cut",
            0
          ],
          "destination": [
            "obj-prep-cut",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-prep-cut",
            0
          ],
          "destination": [
            "obj-rnbo",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-sld-rate",
            0
          ],
          "destination": [
            "obj-num-rate",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-num-rate",
            0
          ],
          "destination": [
            "obj-prep-rate",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-prep-rate",
            0
          ],
          "destination": [
            "obj-rnbo",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-sld-gain",
            0
          ],
          "destination": [
            "obj-num-gain",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-num-gain",
            0
          ],
          "destination": [
            "obj-prep-gain",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-prep-gain",
            0
          ],
          "destination": [
            "obj-rnbo",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-rnbo",
            0
          ],
          "destination": [
            "obj-ezdac",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-rnbo",
            1
          ],
          "destination": [
            "obj-ezdac",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-rnbo",
            2
          ],
          "destination": [
            "obj-route",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-route",
            0
          ],
          "destination": [
            "obj-mon-amp",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-route",
            1
          ],
          "destination": [
            "obj-mon-low",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-route",
            2
          ],
          "destination": [
            "obj-mon-hi",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-route",
            3
          ],
          "destination": [
            "obj-mon-pls",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-mon-amp",
            0
          ],
          "destination": [
            "obj-snd-amp",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-mon-low",
            0
          ],
          "destination": [
            "obj-snd-low",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-mon-hi",
            0
          ],
          "destination": [
            "obj-snd-hi",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-mon-pls",
            0
          ],
          "destination": [
            "obj-snd-pls",
            0
          ]
        }
      }
    ]
  }
}