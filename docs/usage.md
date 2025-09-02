# HUDdson Usage Guide

## Including HUD
Include the library:
```basic
include "HUDdson.bas"
```
**please note that this library is usually included at the end of the main source file!**

## Initialization
Call `HudInit` at the start of your game to set up the HUD. This also sets some global variables.

## Updating the HUD
Whenever the _score_ or _level_ changes, update the variables `HUD_SCORE` and/or `HUD_LEVEL` and call `HudUpdate`.

## Customization
You can change the positions of labels and values by modifying the following variables after calling `HudInit` to override the default values.

This might lead to unwanted behaviour though, as it is not very well supported yet (I'm working on it).
- `HudRow`
- `HUD_LM`
- `HUD_SCOL`
- `HUD_LCOL`

## Examples
In the `examples` directory you can find a very simple `example.bas`
Note that it needs the usual `intybasic_epilogue.asm` and `intybasic_prologue.asm` that come with _IntyBASIC_ (not included here).