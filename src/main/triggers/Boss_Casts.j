trigger gg_trg_Boss_Casts = null


function Trig_Boss_Casts_Actions
    if GetSpellAbilityId() == 0x41303053 or GetSpellAbilityId() == 0x41303130 then
        udg_Boss_Ability_Point = GetUnitLoc(GetSpellTargetUnit())
        CreateTextTagUnitBJ("TRIGSTR_6055", GetTriggerUnit(), 0, 12.00, 100.00, 0.00, 0.00, 0)
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 30.00, 90.00)
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.00)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 1.00)
    else
        if GetSpellAbilityId() == 0x4130354F then
            SetUnitLifeBJ(GetTriggerUnit(), GetUnitStateSwap(UNIT_STATE_LIFE, GetTriggerUnit()) + GetUnitStateSwap(UNIT_STATE_MAX_LIFE, GetSpellTargetUnit()))
        endif
    endif
endfunction

function InitTrig_Boss_Casts
    gg_trg_Boss_Casts = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Boss_Casts, EVENT_PLAYER_UNIT_SPELL_CHANNEL)
    TriggerAddCondition(gg_trg_Boss_Casts, Condition(function IsTriggerUnitCreep))
    TriggerAddAction(gg_trg_Boss_Casts, function Trig_Boss_Casts_Actions)
endfunction
