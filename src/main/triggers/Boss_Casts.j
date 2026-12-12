trigger gg_trg_Boss_Casts = null


function Trig_Boss_Casts_Actions
    if GetSpellAbilityId() == 0x41303053 or GetSpellAbilityId() == 0x41303130 then
        udg_Boss_Ability_Point = GetUnitLoc(GetSpellTargetUnit())
        CreateTextTagUnitBJ("TRIGSTR_6055", GetTriggerUnit(), 0, 12.00, 100.00, 0.00, 0.00, 0)
        SetTextTagVelocityBJ(bj_lastCreatedTextTag, 30.00, 90.00)
        SetTextTagPermanent(bj_lastCreatedTextTag, false)
        SetTextTagLifespan(bj_lastCreatedTextTag, 1.00)
        SetTextTagFadepoint(bj_lastCreatedTextTag, 1.00)
    else
        if GetSpellAbilityId() == 0x4130354F then
            SetUnitLifeBJ(GetTriggerUnit(), GetUnitState(GetTriggerUnit(), UNIT_STATE_LIFE) + GetUnitState(GetSpellTargetUnit(), UNIT_STATE_MAX_LIFE))
        endif
    endif
endfunction

function InitTrig_Boss_Casts
    gg_trg_Boss_Casts = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Boss_Casts, EVENT_PLAYER_UNIT_SPELL_CHANNEL)
    TriggerAddCondition(gg_trg_Boss_Casts, Condition(function IsTriggerUnitCreep))
    TriggerAddAction(gg_trg_Boss_Casts, function Trig_Boss_Casts_Actions)
endfunction
