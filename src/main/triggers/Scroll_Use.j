trigger gg_trg_Scroll_Use = null

function Trig_Scroll_Use_Conditions returns boolean
    return GetSpellAbilityId() == 0x41303648 or GetSpellAbilityId() == 0x41303645 or GetSpellAbilityId() == 0x41303646
endfunction

function Trig_Scroll_Use_Actions
    UnitRemoveAbilityBJ(GetSpellAbilityId(), GetTriggerUnit())
endfunction

function InitTrig_Scroll_Use
    gg_trg_Scroll_Use = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Scroll_Use, gg_unit_H000_0004, EVENT_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Scroll_Use, Condition(function Trig_Scroll_Use_Conditions))
    TriggerAddAction(gg_trg_Scroll_Use, function Trig_Scroll_Use_Actions)
endfunction
