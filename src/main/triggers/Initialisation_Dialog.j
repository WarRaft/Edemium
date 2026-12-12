trigger gg_trg_Initialisation_Dialog = null

function Trig_Initialisation_Dialog_Actions
    if GetClickedButtonBJ() == udg_DialogButton[1] then
        SetCameraBoundsToRect(gg_rct_Camera_Bounds_Artefactorium)
        UnitAddItemByIdSwapped(0x4930304C, gg_unit_H000_0004)
        ConditionalTriggerExecute(gg_trg_Tutorial_Initialisation)
        EnableTrigger(gg_trg_Tutorial01)
        udg_EM_Generate = 1
        ConditionalTriggerExecute(gg_trg_Map_Generate)
        udg_TargetPoint = GetUnitLoc(gg_unit_h00K_0095)
        CreateDestructableLoc(0x42303141, udg_TargetPoint, 0.00, 0.30, 0)
        udg_EM_Effect = GetLastCreatedDestructable()
        RemoveLocation(udg_TargetPoint)
        DestroyTrigger(GetTriggeringTrigger())
    else
        SetCameraBoundsToRect(gg_rct_Camera_Bound_Portal)
        DestroyTrigger(gg_trg_Tutorial01)
        DestroyTrigger(gg_trg_Tutorial_Initialisation)
        DestroyTrigger(gg_trg_Tutorial_Cinematic)
        DisableTrigger(gg_trg_Artefactorium_Damage)
        DisableTrigger(gg_trg_Artefactorium_Creep_Kill)
        EnableTrigger(gg_trg_Escape_Dialog)
        EnableTrigger(gg_trg_Enter_Dialog)
        EnableTrigger(gg_trg_Creep_Kill)
        EnableTrigger(gg_trg_Camera_Fix)
        EnableTrigger(gg_trg_Enter_Regions)
        EnableTrigger(gg_trg_Item_Pickup)
        udg_TutorialHintsOn = false
        EnablePreSelect(false, false)
        if GetClickedButtonBJ() == udg_DialogButton[2] then
            CinematicModeExBJ(false, GetPlayersAll(), 2.00)
            CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 2.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 100.00, 100.00, 100.00, 0.00)
            UnitAddItemByIdSwapped(0x4930304C, gg_unit_H000_0004)
            udg_Target = gg_unit_h006_0081
            RemoveDestructable(gg_dest_B003_2936)
            ShowDestructableBJ(true, gg_dest_B00B_1355)
            udg_Point = GetUnitLoc(gg_unit_h006_0081)
            CreateDestructableLoc(0x42303037, udg_Point, 0.00, 0.50, 0)
            RemoveLocation(udg_Point)
            udg_MagneticField[2] = GetLastCreatedDestructable()
            udg_AS_Logic[2] = true
            udg_AS_Value[GetUnitUserData(udg_Target)] = 2
            udg_AS_SeriesNumber = 2
            udg_AS_Effect[udg_AS_SeriesNumber] = 1
            udg_AS_AbilityStudied[1] = 1
            CreateTextTagUnitBJ("TRIGSTR_6331", gg_unit_h006_0081, 0, 15.00, 100, 100, 100, 0)
            udg_AS_TextNumber[2] = GetLastCreatedTextTag()
            UnitRemoveAbilityBJ(0x41303241, gg_unit_h006_0081)
            UnitAddAbilityBJ(0x41303649, gg_unit_h006_0081)
            udg_AS_Points = 300
            MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 1, "Очки навыков: " + I2S(udg_AS_Points))
            ShowUnitShow(udg_CC_SecretUnit[2])
            udg_CC_SecretUnlocked[2] = true
            udg_ART[2] = udg_ART[2] + 1
            udg_Point = GetUnitLoc(udg_CC_SecretUnit[2])
            CreateTextTagLocBJ(I2S(udg_ART[2]), udg_Point, GetUnitFlyHeight(udg_CC_SecretUnit[2]) + 40.00, 10, 100, 100, 100, 0)
            udg_CC_SecretLevel[2] = GetLastCreatedTextTag()
            RemoveLocation(udg_Point)
            CameraSetupApplyForceDuration(udg_Camera, true, 0.00)
            udg_RandomNumber = GetRandomInt(1, 20)
            if not udg_CC_SecretUnlocked[udg_RandomNumber] then
                AddItemToStockBJ(udg_SecretsList[udg_RandomNumber], gg_unit_n009_0061, 1, 1)
            endif
            udg_EM_Generate = 1
            ConditionalTriggerExecute(gg_trg_Map_Generate)
            udg_TargetPoint = GetUnitLoc(gg_unit_h00K_0095)
            CreateDestructableLoc(0x42303141, udg_TargetPoint, 0.00, 0.30, 0)
            udg_EM_Effect = GetLastCreatedDestructable()
            RemoveLocation(udg_TargetPoint)
            DestroyTrigger(GetTriggeringTrigger())
        else
            udg_LoadSucces = false
            Preloader("Edemium\\Save1.txt")
            Preloader("Edemium\\Save2.txt")
            Preloader("Edemium\\Save3.txt")
            Preloader("Edemium\\Save4.txt")
            StartTimerBJ(udg_LoadingTimer, false, 2.00)
        endif
    endif
endfunction

function InitTrig_Initialisation_Dialog
    gg_trg_Initialisation_Dialog = CreateTrigger()
    TriggerRegisterDialogEventBJ(gg_trg_Initialisation_Dialog, udg_InitDialog)
    TriggerAddAction(gg_trg_Initialisation_Dialog, function Trig_Initialisation_Dialog_Actions)
endfunction
