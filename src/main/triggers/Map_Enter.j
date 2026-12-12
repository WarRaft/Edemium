trigger gg_trg_Map_Enter = null

function Trig_Map_Enter_Conditions returns boolean
    return GetClickedButtonBJ() == udg_DialogButton[1]
endfunction

function Trig_Map_Enter_Actions
    VolumeGroupSetVolumeBJ(SOUND_VOLUMEGROUP_FIRE, 0.00)
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 2.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 0, 0, 0, 0)
    ClearTextMessagesBJ(GetPlayersAll())
    SetDayNightModels("Environment\\DNC\\DNCLordaeron\\DNCLordaeronTerrain\\DNCLordaeronTerrain.mdl", "Environment\\DNC\\DNCLordaeron\\DNCLordaeronUnit\\DNCLordaeronUnit.mdl")
    ResetTerrainFogBJ()
    EnableTrigger(gg_trg_Trees_Camera_Off)
    udg_Point = GetRectCenter(gg_rct_Stop_Unit)
    SetUnitPositionLoc(udg_Arct, udg_Point)
    RemoveLocation(udg_Point)
    DisableTrigger(gg_trg_Camera_Increase)
    DisableTrigger(gg_trg_Camera_Hero)
    DisableTrigger(gg_trg_Camera_Fix)
    DisableTrigger(gg_trg_Camera_Decrease)
    DisableTrigger(gg_trg_Leave_Hero_Regions)
    EnableTrigger(gg_trg_Camera_Tree)
    udg_Target = udg_EM_Target
    RemoveLocation(udg_TargetPoint)
    udg_TargetPoint = GetUnitLoc(udg_Target)
    udg_Camera = gg_cam_Dungeon_Camera
    if udg_EM_Boss[2] then
        SetCameraBoundsToRect(gg_rct_Tier_3_Camera)
    else
        if udg_EM_Boss[1] then
            SetCameraBoundsToRect(gg_rct_Tier_2_Camera)
        else
            if not udg_EM_Boss[1] then
                SetCameraBoundsToRect(gg_rct_Tier_1_Camera)
            endif
        endif
    endif
    CameraSetSmoothingFactor(10.00)
    CameraSetupApplyForceDuration(gg_cam_Dungeon_Camera, true, 0.00)
    PanCameraToTimed(GetLocationX(udg_TargetPoint), GetLocationY(udg_TargetPoint), 0.0)
    SelectUnitSingle(udg_EM_Target)
    udg_CameraDistance = 1150
    udg_CameraAngle = 275
    UnitAddAbilityBJ(0x4130354D, udg_EM_Target)
endfunction

function InitTrig_Map_Enter
    gg_trg_Map_Enter = CreateTrigger()
    TriggerRegisterDialogEventBJ(gg_trg_Map_Enter, udg_TeleportDialog)
    TriggerAddCondition(gg_trg_Map_Enter, Condition(function Trig_Map_Enter_Conditions))
    TriggerAddAction(gg_trg_Map_Enter, function Trig_Map_Enter_Actions)
endfunction
