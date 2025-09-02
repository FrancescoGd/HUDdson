REM =========================================================================
REM HUDdson.bas - Easy HUD management for IntyBASIC games
REM https://github.com/FrancescoGd/HUDdson
REM
REM Version             : 1.0.0
REM Author              : Peter Pepper aka Nibunnoichi
REM Copy[left | right]  : 2025, present
REM =========================================================================


REM =========================================================================
REM Helper functions
REM NOTE: I usually am against reinventing the wheel, but I also wanted to
REM avoid dependencies on other libraries.
REM =========================================================================

REM Convert (Column, Row) -> screen position
DEF FN HudHelperXY(Column, Row) = (Row * 20) + Column


REM =========================================================================
REM Initialize HUD parameters
REM =========================================================================
HudInit: PROCEDURE
    HudRow          = 0      ' HUD row
    HudLeftMargin   = 0      ' Column start for "SCORE:"
    HudScoreColumn  = 6      ' Column start for score value
    HudLevelColumn  = 13     ' Column start for "LVL:"

    REM Draw initial HUD
    GOSUB HudClear
    GOSUB HudUpdate
END


REM =========================================================================
REM Clear the HUD row
REM =========================================================================
HudClear: PROCEDURE
    FOR Column = 0 TO 19
        PRINT AT HudHelperXY(Column, HudRow), " "
    NEXT
END


REM =========================================================================
REM Print SCORE label and score value
REM =========================================================================
HudPrintScore: PROCEDURE
    PRINT AT HudHelperXY(HudLeftMargin, HudRow), "SCORE:"
    PRINT AT HudHelperXY(HudScoreColumn, HudRow), <>HUD_SCORE
END


REM =========================================================================
REM Print LVL label and level value
REM =========================================================================
HudPrintLevel: PROCEDURE
    PRINT AT HudHelperXY(HudLevelColumn, HudRow), "LVL:"
    PRINT AT HudHelperXY(HudLevelColumn + 4, HudRow), <>HUD_LEVEL
END


REM =========================================================================
REM Update all HUD sections
REM =========================================================================
HudUpdate: PROCEDURE
    GOSUB HudClear
    GOSUB HudPrintScore
    GOSUB HudPrintLevel
END
