trigger gg_trg_Sprint_Energy = null

function Trig_Sprint_Energy_Actions
    if GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > 0.00 then
        SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - 2.00)
        CreateTextTagUnitBJ(I2S(R2I(GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct))), udg_Arct, 0, 10.00, 0.00, 80.00, 100.00, 0)
        SetTextTagVelocityBJ(bj_lastCreatedTextTag, 90.00, 90.00)
        SetTextTagPermanent(bj_lastCreatedTextTag, false)
        SetTextTagLifespan(bj_lastCreatedTextTag, 1.00)
        SetTextTagFadepoint(bj_lastCreatedTextTag, 0.50)
    else
        udg_SprintLogic = false
        SetUnitMoveSpeed(udg_Arct, GetUnitDefaultMoveSpeed(udg_Arct))
        IssueImmediateOrder( udg_Arct, "manashieldoff" )
        DisableTrigger(GetTriggeringTrigger())
    endif
endfunction

function InitTrig_Sprint_Energy
    gg_trg_Sprint_Energy = CreateTrigger()
    DisableTrigger(gg_trg_Sprint_Energy)
    TriggerRegisterTimerEvent(gg_trg_Sprint_Energy, 2.00, true)
    TriggerAddAction(gg_trg_Sprint_Energy, function Trig_Sprint_Energy_Actions)
endfunction
