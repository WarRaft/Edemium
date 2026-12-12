trigger gg_trg_Creep_Fallen_End_Cast = null

function Trig_Creep_Fallen_End_Cast_Conditions returns boolean
    return GetSpellAbilityId() == 0x41303231
endfunction

function Trig_Creep_Fallen_End_Cast_Actions
    GroupRemoveUnitSimple(GetTriggerUnit(), udg_FallenGroup)
endfunction

function InitTrig_Creep_Fallen_End_Cast
    gg_trg_Creep_Fallen_End_Cast = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Creep_Fallen_End_Cast, EVENT_PLAYER_UNIT_SPELL_FINISH)
    TriggerAddCondition(gg_trg_Creep_Fallen_End_Cast, Condition(function Trig_Creep_Fallen_End_Cast_Conditions))
    TriggerAddAction(gg_trg_Creep_Fallen_End_Cast, function Trig_Creep_Fallen_End_Cast_Actions)
endfunction
