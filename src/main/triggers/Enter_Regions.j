effect udg_AR_SealEffect = null
trigger gg_trg_Enter_Regions = null

function Trig_Enter_Regions_Conditions returns boolean
    return GetEnteringUnit() == gg_unit_H000_0004
endfunction



function Trig_Enter_Regions_Actions
    SetPlayerAbilityAvailable(Player(0), 0x41303138, false)
    SetPlayerAbilityAvailable(Player(0), 0x41303537, false)
    SetPlayerAbilityAvailable(Player(0), 0x41303530, false)
    DisableTrigger(gg_trg_Artefactorium_Damage)
    SetTerrainFogExBJ(0, 1100.00, 15000.00, 0.50, 0.00, 20.00, 100)
    SetUnitManaPercentBJ(udg_Arct, 100)
    if IsUnitInRegion(udg_Region1, gg_unit_H000_0004) then
        SetCameraBoundsToRect(gg_rct_Camera_Bound_Meditate)
        AddUnitAnimationProperties(gg_unit_H000_0004, "gold", true)
        udg_Camera = gg_cam_Camera_Abilities
        EnableTrigger(gg_trg_Trees_Choose_ESC)
        DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 5.00, "TRIGSTR_3849")
    endif
    if IsUnitInRegion(udg_Region2, gg_unit_H000_0004) then
        SetCameraBoundsToRect(gg_rct_Camera_Bounds_Workshop_2)
        udg_Camera = gg_cam_Camera_Workshop_2
    endif
    if IsUnitInRegion(udg_Region10, gg_unit_H000_0004) then
        SetCameraBoundsToRect(gg_rct_Camera_Bounds_Workshop)
        udg_Camera = gg_cam_Camera_Workshop
    endif
    if IsUnitInRegion(udg_Region11, gg_unit_H000_0004) then
        SetCameraBoundsToRect(gg_rct_Camera_Bounds_Workshop_1)
        udg_Camera = gg_cam_Camera_Workshop_1
        if udg_TutorialHintsOn and not udg_TutorialHint[6] then
            udg_TutorialHint[6] = true
            DialogClear(udg_TeleportDialog)
            DialogSetMessage(udg_TeleportDialog, "TRIGSTR_5348")
            DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_5349")
            BlzEnableCursor(true)
            DialogDisplay(Player(0), udg_TeleportDialog, true)
            udg_Point = GetRectCenter(gg_rct_Workshop_Core)
            CreateItemLoc(0x49303132, udg_Point)
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 3
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                CreateItemLoc(0x4930305A, udg_Point)
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 2
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                CreateItemLoc(0x49303130, udg_Point)
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
            RemoveLocation(udg_Point)
        endif
        EnableTrigger(gg_trg_Core_Item_Pickup)
        DisableTrigger(gg_trg_Item_Pickup)
    endif
    if IsUnitInRegion(udg_Region9, gg_unit_H000_0004) then
        SetDayNightModels("DNCLordaeronTerrain.mdx", "DNCLordaeronUnit.mdx")
        SetCameraBoundsToRect(gg_rct_Camera_Bound_Portal)
        udg_Camera = gg_cam_Camera_Portal_Room
        udg_Point = GetRectCenter(gg_rct_Room_Portal_Enter)
        SetUnitPositionLoc(GetEnteringUnit(), udg_Point)
        RemoveLocation(udg_Point)
        udg_Point = GetRectCenter(gg_rct_Trees_Leave)
        SetUnitFacingToFaceLocTimed(GetEnteringUnit(), udg_Point, 0)
        RemoveLocation(udg_Point)
        if udg_Tutorial[1] then
            TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, gg_unit_hrif_0000, "TRIGSTR_4783", gg_snd_8F, "TRIGSTR_4784", bj_TIMETYPE_ADD, 0.00, false)
            udg_Tutorial[1] = false
        endif
    endif
    if IsUnitInRegion(udg_Region4, gg_unit_H000_0004) then
        SetDayNightModels("DNCLordaeronTerrain.mdx", "DNCLordaeronUnit.mdx")
        SetTerrainFogExBJ(0, 1500.00, 10000.00, 0.50, 0.00, 50.00, 100)
        SetCameraBoundsToRect(gg_rct_Camera_Bounds_Workshop)
        udg_Camera = gg_cam_Camera_Workshop
        udg_Point = GetRectCenter(gg_rct_Room_Workshop_Enter)
        SetUnitPositionLoc(GetEnteringUnit(), udg_Point)
        RemoveLocation(udg_Point)
        udg_Point = GetRectCenter(gg_rct_Training)
        SetUnitFacingToFaceLocTimed(GetEnteringUnit(), udg_Point, 0)
        RemoveLocation(udg_Point)
    endif
    if IsUnitInRegion(udg_Region5, gg_unit_H000_0004) then
        SetCameraBoundsToRect(gg_rct_Camera_Bound_Gate)
        udg_Camera = gg_cam_Camera_Portal
        if udg_TutorialHintsOn and not udg_TutorialHint[1] then
            udg_TutorialHint[1] = true
            DialogClear(udg_TeleportDialog)
            DialogSetMessage(udg_TeleportDialog, "TRIGSTR_5100")
            DialogAddButtonBJ(udg_TeleportDialog, "TRIGSTR_5101")
            BlzEnableCursor(true)
            DialogDisplay(Player(0), udg_TeleportDialog, true)
        endif
    endif
    if IsUnitInRegion(udg_Region8, gg_unit_H000_0004) then
        SuspendHeroXPBJ(false, udg_Arct)
        SetDayNightModels("Environment\\DNC\\DNCLordaeron\\DNCLordaeronTerrain\\DNCLordaeronTerrain.mdl", "Environment\\DNC\\DNCLordaeron\\DNCLordaeronUnit\\DNCLordaeronUnit.mdl")
        LeaderboardDisplay(udg_CO_ComboBoard, true)
        EnablePreSelect(true, true)
        udg_Target = udg_Arct
        SetCameraBoundsToRect(gg_rct_Camera_Bounds_Artefactorium)
        udg_Camera = gg_cam_Camera_Artefactorium
        udg_Artefactorium = true
        udg_Point = GetRectCenter(gg_rct_Artefactorium_Enter)
        SetUnitPositionLoc(GetEnteringUnit(), udg_Point)
        RemoveLocation(udg_Point)
        udg_Point = GetRectCenter(gg_rct_Artefactorium_Spawn)
        SetUnitFacingToFaceLocTimed(GetEnteringUnit(), udg_Point, 0)
        RemoveLocation(udg_Point)
        SetPlayerAbilityAvailable(Player(0), 0x41303138, true)
        SetPlayerAbilityAvailable(Player(0), 0x41303537, true)
        SetPlayerAbilityAvailable(Player(0), 0x41303530, true)
        EnableTrigger(gg_trg_Artefactorium_Damage)
    endif
    if IsUnitInRegion(udg_Region7, gg_unit_H000_0004) then
        SetDayNightModels("DNCLordaeronTerrain.mdx", "DNCLordaeronUnit.mdx")
        SetTerrainFogExBJ(0, 1500.00, 10000.00, 0.50, 0.00, 50.00, 100)
        LeaderboardDisplay(udg_CO_ComboBoard, false)
        EnablePreSelect(false, false)
        SetTerrainFogExBJ(0, 500.00, 10000.00, 0.50, 0.00, 50.00, 100)
        SetCameraBoundsToRect(gg_rct_Camera_Bounds_Workshop_2)
        udg_Camera = gg_cam_Camera_Workshop_2
        udg_Artefactorium = false
        udg_Point = GetRectCenter(gg_rct_Vault_Machinery_Enter)
        SetUnitPositionLoc(GetEnteringUnit(), udg_Point)
        RemoveLocation(udg_Point)
        udg_Point = GetRectCenter(gg_rct_Room_Portal_Enter_2)
        SetUnitFacingToFaceLocTimed(GetEnteringUnit(), udg_Point, 0)
        RemoveLocation(udg_Point)
        DestroyEffect(udg_AR_SealEffect)
        ClearTextMessagesBJ(bj_FORCE_ALL_PLAYERS)
    endif
    CameraSetupApplyForceDuration(udg_Camera, true, 0.00)
    udg_UnitGroup = GetUnitsOfPlayerMatching(Player(11), null)
    ForGroupBJ(udg_UnitGroup, function RemoveEnumUnit)
    DestroyGroup(udg_UnitGroup)
    udg_UnitGroup = GetUnitsOfPlayerMatching(Player(9), null)
    ForGroupBJ(udg_UnitGroup, function RemoveEnumUnit)
    DestroyGroup(udg_UnitGroup)
endfunction

function InitTrig_Enter_Regions
    gg_trg_Enter_Regions = CreateTrigger()
    DisableTrigger(gg_trg_Enter_Regions)
    TriggerRegisterEnterRectSimple(gg_trg_Enter_Regions, gg_rct_Training)
    TriggerRegisterEnterRectSimple(gg_trg_Enter_Regions, gg_rct_Vault_Leave)
    TriggerRegisterEnterRectSimple(gg_trg_Enter_Regions, gg_rct_Room_Portal_Leave)
    TriggerRegisterEnterRectSimple(gg_trg_Enter_Regions, gg_rct_Portal)
    TriggerRegisterEnterRectSimple(gg_trg_Enter_Regions, gg_rct_Artefatorium_Leave)
    TriggerRegisterEnterRectSimple(gg_trg_Enter_Regions, gg_rct_Artefatorium_Leave_2)
    TriggerRegisterEnterRectSimple(gg_trg_Enter_Regions, gg_rct_Vault_Machinery_Leave)
    TriggerRegisterEnterRectSimple(gg_trg_Enter_Regions, gg_rct_Room_Workshop_Leave)
    TriggerRegisterEnterRectSimple(gg_trg_Enter_Regions, gg_rct_Vault_Machinery)
    TriggerRegisterEnterRectSimple(gg_trg_Enter_Regions, gg_rct_Workshop_Machinery)
    TriggerRegisterEnterRectSimple(gg_trg_Enter_Regions, gg_rct_Workshop_Core)
    TriggerAddCondition(gg_trg_Enter_Regions, Condition(function Trig_Enter_Regions_Conditions))
    TriggerAddAction(gg_trg_Enter_Regions, function Trig_Enter_Regions_Actions)
endfunction
