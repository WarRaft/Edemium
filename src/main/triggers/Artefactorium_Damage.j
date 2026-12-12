trigger gg_trg_Artefactorium_Damage = null

function Trig_Artefactorium_Damage_Conditions returns boolean
    return udg_DamageEventTarget == gg_unit_H000_0004 or udg_DamageEventTarget == gg_unit_h007_0065
endfunction

function Trig_Artefactorium_Damage_Actions
    udg_DamageEventAmount = 0.00
endfunction

function InitTrig_Artefactorium_Damage
    gg_trg_Artefactorium_Damage = CreateTrigger()
    TriggerRegisterVariableEvent(gg_trg_Artefactorium_Damage, "udg_DamageModifierEvent", EQUAL, 1.00)
    TriggerAddCondition(gg_trg_Artefactorium_Damage, Condition(function Trig_Artefactorium_Damage_Conditions))
    TriggerAddAction(gg_trg_Artefactorium_Damage, function Trig_Artefactorium_Damage_Actions)
endfunction
