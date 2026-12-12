trigger gg_trg_CodeGen_Abilities = null

function Trig_CodeGen_Abilities_Actions
    UnitAddAbility(udg_Target, 0x4130364A)
    UnitAddAbility(udg_Target, 0x4130364B)
    UnitAddAbility(udg_Target, 0x4130364C)
    UnitAddAbility(udg_Target, 0x4130364D)
    UnitRemoveAbility(udg_Target, 0x41303241)
endfunction

function InitTrig_CodeGen_Abilities
    gg_trg_CodeGen_Abilities = CreateTrigger()
    TriggerAddAction(gg_trg_CodeGen_Abilities, function Trig_CodeGen_Abilities_Actions)
endfunction
