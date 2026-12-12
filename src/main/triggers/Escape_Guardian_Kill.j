trigger gg_trg_Escape_Guardian_Kill = null

function Trig_Escape_Guardian_Kill_Conditions returns boolean
    return GetTriggerUnit() == udg_D_Guardian
endfunction

function Trig_Escape_Guardian_Kill_Actions
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 2.00, "ReplaceableTextures\\CameraMasks\\White_mask.blp", 100.00, 100.00, 100.00, 20.00)
    EnableWeatherEffect(bj_lastCreatedWeatherEffect, true)
    DisableTrigger(gg_trg_Dungeon_Dark)
    DisableTrigger(gg_trg_Dungeon_Dark_Periodic)
    DestroyTimerDialog(udg_DungeonDarkTimerWindow)
    DestroyFogModifier(bj_lastCreatedFogModifier)
    FogEnable(false)
    FogMaskEnable(false)
    CreateFogModifierRectBJ(true, Player(0), FOG_OF_WAR_VISIBLE, bj_mapInitialPlayableArea)
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 30.00, "TRIGSTR_4945")
    SetDayNightModels("DNCLordaeronTerrain.mdx", "DNCLordaeronUnit.mdx")
    EnableTrigger(gg_trg_Escape_Dialog_Dummy)
    EnableTrigger(gg_trg_Escape_Dialog)
endfunction

function InitTrig_Escape_Guardian_Kill
    gg_trg_Escape_Guardian_Kill = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Escape_Guardian_Kill, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Escape_Guardian_Kill, Condition(function Trig_Escape_Guardian_Kill_Conditions))
    TriggerAddAction(gg_trg_Escape_Guardian_Kill, function Trig_Escape_Guardian_Kill_Actions)
endfunction
