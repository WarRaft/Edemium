trigger gg_trg_Abilities_Remove = null

function Trig_Abilities_Remove_Actions
    AddSpecialEffectTargetUnitBJ("origin", udg_Target, "Abilities\\Spells\\Undead\\ReplenishMana\\ReplenishManaCasterOverhead.mdl")
    DestroyEffect(bj_lastCreatedEffect)
    UnitRemoveAbility(udg_Target, 0x4130364A)
    UnitRemoveAbility(udg_Target, 0x4130364B)
    UnitRemoveAbility(udg_Target, 0x4130364C)
    UnitRemoveAbility(udg_Target, 0x4130364D)
    UnitAddAbility(udg_Target, 0x41303649)
endfunction

function InitTrig_Abilities_Remove
    gg_trg_Abilities_Remove = CreateTrigger()
    TriggerAddAction(gg_trg_Abilities_Remove, function Trig_Abilities_Remove_Actions)
endfunction
