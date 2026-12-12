trigger gg_trg_Effect_1_Heal = null

function Trig_Effect_1_Heal_Actions
    udg_AbilityPower = I2R(udg_CO_Power) * (0.50 + 0.20 * I2R(udg_AS_AbilityLVL[1])) + I2R(udg_CO_Combo)
    udg_AbilityPower = udg_AbilityPower + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true))
    SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + udg_AbilityPower)
    CreateTextTagUnitBJ("+" + I2S(R2I(udg_AbilityPower)), udg_Arct, 0, 8.00, 0.00, 100.00, 0.00, 0)
    SetTextTagVelocityBJ(GetLastCreatedTextTag(), 90.00, GetRandomReal(80.00, 100.00))
    SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
    SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.00)
    SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.60)
endfunction

function InitTrig_Effect_1_Heal
    gg_trg_Effect_1_Heal = CreateTrigger()
    DisableTrigger(gg_trg_Effect_1_Heal)
    TriggerRegisterTimerEventPeriodic(gg_trg_Effect_1_Heal, 2.00)
    TriggerAddAction(gg_trg_Effect_1_Heal, function Trig_Effect_1_Heal_Actions)
endfunction
