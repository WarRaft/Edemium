trigger gg_trg_Abilities_Remove = null

function Trig_Abilities_Remove_Actions
    AddSpecialEffectTargetUnitBJ("origin", udg_Target, "Abilities\\Spells\\Undead\\ReplenishMana\\ReplenishManaCasterOverhead.mdl")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    UnitRemoveAbilityBJ(0x4130364A, udg_Target)
    UnitRemoveAbilityBJ(0x4130364B, udg_Target)
    UnitRemoveAbilityBJ(0x4130364C, udg_Target)
    UnitRemoveAbilityBJ(0x4130364D, udg_Target)
    UnitAddAbilityBJ(0x41303649, udg_Target)
endfunction

function InitTrig_Abilities_Remove
    gg_trg_Abilities_Remove = CreateTrigger()
    TriggerAddAction(gg_trg_Abilities_Remove, function Trig_Abilities_Remove_Actions)
endfunction
