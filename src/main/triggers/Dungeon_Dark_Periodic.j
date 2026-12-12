trigger gg_trg_Dungeon_Dark_Periodic = null

function Trig_Dungeon_Dark_Periodic_Actions
    CinematicFadeBJ(bj_CINEFADETYPE_FADEOUT, 1.00, "ReplaceableTextures\\CameraMasks\\Scope_Mask.blp", 0, 0, 0, 0)
    SetUnitOwner(udg_Arct, Player(1), false)
    udg_Point = GetUnitLoc(udg_Arct)
    udg_Point2 = PolarProjectionBJ(udg_Point, 1200.00, GetRandomDirectionDeg())
    IssuePointOrderLocBJ(udg_Arct, "move", udg_Point2)
    RemoveLocation(udg_Point)
    RemoveLocation(udg_Point2)
    TriggerSleepAction(5.00)
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 1.00, "ReplaceableTextures\\CameraMasks\\HazeAndFogFilter_Mask.blp", 0, 0, 0, 0)
    SetUnitOwner(udg_Arct, Player(0), false)
    SelectUnitForPlayerSingle(udg_Arct, Player(0))
endfunction

function InitTrig_Dungeon_Dark_Periodic
    gg_trg_Dungeon_Dark_Periodic = CreateTrigger()
    DisableTrigger(gg_trg_Dungeon_Dark_Periodic)
    TriggerRegisterTimerEventPeriodic(gg_trg_Dungeon_Dark_Periodic, 30.00)
    TriggerAddAction(gg_trg_Dungeon_Dark_Periodic, function Trig_Dungeon_Dark_Periodic_Actions)
endfunction
