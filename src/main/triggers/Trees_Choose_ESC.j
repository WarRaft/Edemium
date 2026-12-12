trigger gg_trg_Trees_Choose_ESC = null

function Trig_Trees_Choose_ESC_Actions
    CameraSetSmoothingFactor(10.00)
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 1.50, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 0, 0, 0, 0)
    ClearTextMessagesBJ(bj_FORCE_ALL_PLAYERS)
    SetDayNightModels("Environment\\DNC\\DNCLordaeron\\DNCLordaeronTerrain\\DNCLordaeronTerrain.mdl", "Environment\\DNC\\DNCLordaeron\\DNCLordaeronUnit\\DNCLordaeronUnit.mdl")
    ResetTerrainFog()
    EnableTrigger(gg_trg_Trees_Camera_Off)
    DisableTrigger(gg_trg_Camera_Fix)
    udg_Point = GetRectCenter(gg_rct_Stop_Unit)
    SetUnitPositionLoc(udg_Arct, udg_Point)
    RemoveLocation(udg_Point)
    DisableTrigger(gg_trg_Camera_Increase)
    DisableTrigger(gg_trg_Camera_Hero)
    DisableTrigger(gg_trg_Camera_Boss)
    DisableTrigger(gg_trg_Camera_Fix)
    DisableTrigger(gg_trg_Camera_Decrease)
    SetCameraBoundsToRect(gg_rct_Abilities)
    EnableTrigger(gg_trg_Camera_Tree)
    udg_Target = gg_unit_h006_0035
    RemoveLocation(udg_TargetPoint)
    udg_TargetPoint = GetUnitLoc(udg_Target)
    DisableTrigger(gg_trg_Leave_Hero_Regions)
    udg_Camera = gg_cam_Abilities_Tree
    CameraSetupApplyForceDuration(udg_Camera, true, 0.00)
    SelectUnitSingle(gg_unit_h006_0035)
    udg_CameraDistance = 1400
    udg_CameraAngle = 270
    TriggerExecute(gg_trg_Trees_Specialeffects)
    DisableTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_Trees_Choose_ESC
    gg_trg_Trees_Choose_ESC = CreateTrigger()
    DisableTrigger(gg_trg_Trees_Choose_ESC)
    TriggerRegisterPlayerEvent(gg_trg_Trees_Choose_ESC, Player(0), EVENT_PLAYER_END_CINEMATIC)
    TriggerAddAction(gg_trg_Trees_Choose_ESC, function Trig_Trees_Choose_ESC_Actions)
endfunction
