trigger gg_trg_Trees_Camera_Off = null

function Trig_Trees_Camera_Off_Actions
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 1.50, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 0, 0, 0, 0)
    CameraSetSmoothingFactor(0.00)
    SelectUnitSingle(udg_Arct)
    ClearTextMessagesBJ(bj_FORCE_ALL_PLAYERS)
    DisableTrigger(gg_trg_Camera_Tree)
    EnableTrigger(gg_trg_Camera_Fix)
    EnableTrigger(gg_trg_Leave_Hero_Regions)
    AddUnitAnimationProperties(gg_unit_H000_0004, "gold", false)
    if udg_EnchantingRoom then
        SetCameraBoundsToRect(gg_rct_Camera_Bounds_Cavern)
        udg_Point = GetRectCenter(gg_rct_Enchanting_Room_Enter)
        udg_Camera = gg_cam_Enchanting_Cavern
    else
        if udg_OnkieRoom then
            SetCameraBoundsToRect(gg_rct_Camera_Bounds_Onkie)
            udg_Point = GetRectCenter(gg_rct_Onkie_Room_Enter)
            udg_Camera = gg_cam_Onkie_Room
        else
            SetCameraBoundsToRect(bj_mapInitialPlayableArea)
            if udg_CS_Bool then
                ConditionalTriggerExecute(gg_trg_Coliseum_Start)
                udg_Point = GetRectCenter(gg_rct_Coliseum_Enter)
                CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 3.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 0, 0, 0, 0)
            else
                if udg_EM_BossRoom then
                    SetCameraBoundsToRect(bj_mapInitialPlayableArea)
                    CinematicFadeBJ(bj_CINEFADETYPE_FADEOUT, 0.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 0, 0, 0, 0)
                    udg_Point = GetRectCenter(gg_rct_Boss_Room_Enter)
                    if udg_EM_BossCreate[3] then
                        RemoveLocation(udg_Point)
                        udg_Point = GetRectCenter(gg_rct_Boss_3_Room_Enter)
                        EnableTrigger(gg_trg_Camera_Boss)
                    else
                        EnableTrigger(gg_trg_Camera_Hero)
                        if udg_EM_BossCreate[2] then
                            RemoveLocation(udg_Point)
                            udg_Point = GetRectCenter(gg_rct_Boss_2_Room_Enter)
                        endif
                    endif
                    DisableTrigger(gg_trg_Camera_Fix)
                else
                    if udg_ER_Logic then
                        udg_Point = GetRectCenter(gg_rct_Arena_Enter)
                        EnableTrigger(gg_trg_Camera_Hero)
                        DisableTrigger(gg_trg_Camera_Fix)
                    else
                        SetCameraBoundsToRect(gg_rct_Camera_Bound_Portal)
                        udg_Point = GetRectCenter(gg_rct_Trees_Leave)
                        udg_Camera = gg_cam_Camera_Portal_Room
                    endif
                endif
            endif
        endif
    endif
    SetDayNightModels("DNCLordaeronTerrain.mdx", "DNCLordaeronUnit.mdx")
    SetTerrainFogExBJ(0, 1100.00, 15000.00, 0.50, 0.00, 20.00, 100)
    SetUnitPositionLoc(udg_Arct, udg_Point)
    RemoveLocation(udg_Point)
    CameraSetupApplyForceDuration(udg_Camera, true, 0.00)
    udg_CameraDistance = 1700
    udg_CameraAngle = 300
    TriggerSleepAction(0.10)
    if udg_Tutorial[3] then
        ConditionalTriggerExecute(gg_trg_Tutorial02)
    endif
    DisableTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_Trees_Camera_Off
    gg_trg_Trees_Camera_Off = CreateTrigger()
    DisableTrigger(gg_trg_Trees_Camera_Off)
    TriggerRegisterPlayerEvent(gg_trg_Trees_Camera_Off, Player(0), EVENT_PLAYER_END_CINEMATIC)
    TriggerAddAction(gg_trg_Trees_Camera_Off, function Trig_Trees_Camera_Off_Actions)
endfunction
