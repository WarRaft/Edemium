trigger gg_trg_Effect_4_Vampirism = null

function Trig_Effect_4_Vampirism_Conditions returns boolean
    return not udg_DamageEventOverride and udg_DamageEventSource == udg_Arct
endfunction

function Trig_Effect_4_Vampirism_Actions
    udg_AbilityPower = udg_DamageEventAmount * 0.30
    udg_AbilityPower = udg_AbilityPower + I2R(udg_CO_Combo)
    if udg_AbilityPower > 1.00 then
        SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + udg_AbilityPower)
        CreateTextTagUnitBJ("+" + I2S(R2I(udg_AbilityPower)), udg_Arct, 0, 7.50, 0.00, 100.00, 0.00, 0)
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 90.00, GetRandomReal(80.00, 100.00))
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 0.70)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.40)
    endif
endfunction

function InitTrig_Effect_4_Vampirism
    gg_trg_Effect_4_Vampirism = CreateTrigger()
    DisableTrigger(gg_trg_Effect_4_Vampirism)
    TriggerRegisterVariableEvent(gg_trg_Effect_4_Vampirism, "udg_DamageModifierEvent", EQUAL, 1.00)
    TriggerAddCondition(gg_trg_Effect_4_Vampirism, Condition(function Trig_Effect_4_Vampirism_Conditions))
    TriggerAddAction(gg_trg_Effect_4_Vampirism, function Trig_Effect_4_Vampirism_Actions)
endfunction
