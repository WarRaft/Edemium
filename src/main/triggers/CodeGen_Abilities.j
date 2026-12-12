trigger gg_trg_CodeGen_Abilities = null

function Trig_CodeGen_Abilities_Actions
    UnitAddAbilityBJ(0x4130364A, udg_Target)
    UnitAddAbilityBJ(0x4130364B, udg_Target)
    UnitAddAbilityBJ(0x4130364C, udg_Target)
    UnitAddAbilityBJ(0x4130364D, udg_Target)
    UnitRemoveAbilityBJ(0x41303241, udg_Target)
endfunction

function InitTrig_CodeGen_Abilities
    gg_trg_CodeGen_Abilities = CreateTrigger()
    TriggerAddAction(gg_trg_CodeGen_Abilities, function Trig_CodeGen_Abilities_Actions)
endfunction
