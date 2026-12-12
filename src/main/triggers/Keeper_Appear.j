trigger gg_trg_Keeper_Appear = null

function Trig_Keeper_Appear_Actions
    if not udg_CS_KeeperBool then
        udg_CS_KeeperBool = true
        SetUnitVertexColorBJ(gg_unit_n006_0028, 100, 100, 100, 100.00)
        udg_Transparent = 100.00
        EnableTrigger(gg_trg_Keeper_Transparent)
        EnableTrigger(gg_trg_Keeper_Look)
        ShowUnitShow(gg_unit_n006_0028)
        SetUnitAnimation(gg_unit_n006_0028, "Birth")
        SetUnitFacingToFaceUnitTimed(gg_unit_n006_0028, udg_Arct, 1.00)
        TriggerSleepAction(2.00)
        ResetUnitAnimation(gg_unit_n006_0028)
    else
        ShowUnitHide(gg_unit_n006_0028)
    endif
endfunction

function InitTrig_Keeper_Appear
    gg_trg_Keeper_Appear = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Keeper_Appear, udg_CS_Timer)
    TriggerAddAction(gg_trg_Keeper_Appear, function Trig_Keeper_Appear_Actions)
endfunction
