trigger gg_trg_Chest_Unlock = null

function Trig_Chest_Unlock_Conditions returns boolean
    return GetUnitTypeId(GetOrderTargetUnit()) == 0x6E303044 or GetUnitTypeId(GetOrderTargetUnit()) == 0x6E303045 or GetUnitTypeId(GetOrderTargetUnit()) == 0x6E303046
endfunction

function Trig_Chest_Unlock_Actions
    udg_D_Point1 = GetUnitLoc(GetTriggerUnit())
    udg_D_Point2 = GetUnitLoc(GetOrderTargetUnit())
    udg_Chest = GetOrderTargetUnit()
    if DistanceBetweenPoints(udg_D_Point1, udg_D_Point2) < 300.00 then
        if GetUnitTypeId(GetOrderTargetUnit()) == 0x6E303044 then
            udg_ChestEnergy = 10
        else
            if GetUnitTypeId(GetOrderTargetUnit()) == 0x6E303045 then
                udg_ChestEnergy = 20
            endif
            if GetUnitTypeId(GetOrderTargetUnit()) == 0x6E303046 then
                udg_ChestEnergy = 30
            endif
        endif
        udg_Chest = GetOrderTargetUnit()
        DialogClear(udg_ChestDialog)
        DialogSetMessage(udg_ChestDialog, GetUnitName(udg_Chest))
        DialogAddButtonBJ(udg_ChestDialog, "Открыть потратив |cFF449EFF" + (I2S(udg_ChestEnergy) + " |rэнергии."))
        udg_ChestButtonEnergy = bj_lastCreatedButton
        DialogAddButtonBJ(udg_ChestDialog, "TRIGSTR_5267")
        udg_ChestButtonKey = bj_lastCreatedButton
        DialogAddButtonBJ(udg_ChestDialog, "TRIGSTR_5268")
        BlzEnableCursor(true)
        DialogDisplay(Player(0), udg_ChestDialog, true)
    else
        CreateTextTagUnitBJ("TRIGSTR_5269", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
        SetTextTagVelocityBJ(bj_lastCreatedTextTag, 45.00, 90.00)
        SetTextTagPermanent(bj_lastCreatedTextTag, false)
        SetTextTagLifespan(bj_lastCreatedTextTag, 2.00)
        SetTextTagFadepoint(bj_lastCreatedTextTag, 1.50)
    endif
    RemoveLocation(udg_D_Point1)
    RemoveLocation(udg_D_Point2)
endfunction

function InitTrig_Chest_Unlock
    gg_trg_Chest_Unlock = CreateTrigger()
    DisableTrigger(gg_trg_Chest_Unlock)
    TriggerRegisterUnitEvent(gg_trg_Chest_Unlock, gg_unit_H000_0004, EVENT_UNIT_ISSUED_TARGET_ORDER)
    TriggerAddCondition(gg_trg_Chest_Unlock, Condition(function Trig_Chest_Unlock_Conditions))
    TriggerAddAction(gg_trg_Chest_Unlock, function Trig_Chest_Unlock_Actions)
endfunction
