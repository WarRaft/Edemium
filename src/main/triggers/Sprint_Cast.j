trigger gg_trg_Sprint_Cast = null

function Trig_Sprint_Cast_Conditions returns boolean
    return GetIssuedOrderIdBJ() == String2OrderIdBJ("manashieldon") or GetIssuedOrderIdBJ() == String2OrderIdBJ("manashieldoff")
endfunction

function Trig_Sprint_Cast_Actions
    if GetUnitStateSwap(UNIT_STATE_MANA, GetTriggerUnit()) == 0.00 then
        CreateTextTagUnitBJ("TRIGSTR_4133", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.00)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.50)
        StartTimerBJ(udg_SprintTimer, false, 0.00)
    else
        if GetIssuedOrderIdBJ() == String2OrderIdBJ("manashieldon") then
            udg_SprintLogic = true
            SetUnitMoveSpeed(GetTriggerUnit(), GetUnitMoveSpeed(GetTriggerUnit()) + 120.00)
            EnableTrigger(gg_trg_Sprint_Energy)
            SetPlayerAbilityAvailableBJ(false, 0x41303147, Player(0))
            if udg_ART[19] > 0 then
                udg_ChanceBlock = udg_ChanceBlock + 3.00 * I2R(udg_ART[19])
            endif
        else
            if GetIssuedOrderIdBJ() == String2OrderIdBJ("manashieldoff") then
                udg_SprintLogic = false
                SetUnitMoveSpeed(GetTriggerUnit(), GetUnitDefaultMoveSpeed(GetTriggerUnit()))
                DisableTrigger(gg_trg_Sprint_Energy)
                SetPlayerAbilityAvailableBJ(true, 0x41303147, Player(0))
                if udg_ART[19] > 0 then
                    udg_ChanceBlock = udg_ChanceBlock - 3.00 * I2R(udg_ART[19])
                endif
            endif
        endif
    endif
endfunction

function InitTrig_Sprint_Cast
    gg_trg_Sprint_Cast = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Sprint_Cast, gg_unit_H000_0004, EVENT_UNIT_ISSUED_ORDER)
    TriggerAddCondition(gg_trg_Sprint_Cast, Condition(function Trig_Sprint_Cast_Conditions))
    TriggerAddAction(gg_trg_Sprint_Cast, function Trig_Sprint_Cast_Actions)
endfunction
