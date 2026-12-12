trigger gg_trg_Sprint_Energy = null

function Trig_Sprint_Energy_Actions
    if GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > 0.00 then
        SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - 2.00)
        CreateTextTagUnitBJ(I2S(R2I(GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct))), udg_Arct, 0, 10.00, 0.00, 80.00, 100.00, 0)
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 90.00, 90.00)
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.00)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.50)
    else
        udg_SprintLogic = false
        SetUnitMoveSpeed(udg_Arct, GetUnitDefaultMoveSpeed(udg_Arct))
        IssueImmediateOrderBJ(udg_Arct, "manashieldoff")
        DisableTrigger(GetTriggeringTrigger())
    endif
endfunction

function InitTrig_Sprint_Energy
    gg_trg_Sprint_Energy = CreateTrigger()
    DisableTrigger(gg_trg_Sprint_Energy)
    TriggerRegisterTimerEventPeriodic(gg_trg_Sprint_Energy, 2.00)
    TriggerAddAction(gg_trg_Sprint_Energy, function Trig_Sprint_Energy_Actions)
endfunction
