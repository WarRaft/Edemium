trigger gg_trg_Creep_Exp = null

function Trig_Creep_Exp_Actions
    if GetUnitAbilityLevelSwapped(0x41303345, GetTriggerUnit()) == 1 then
        AddHeroXPSwapped(R2I(10.00 * udg_EX_Rate), udg_Arct, false)
    else
        if GetUnitAbilityLevelSwapped(0x41303559, GetTriggerUnit()) == 1 then
            AddHeroXPSwapped(R2I(20.00 * udg_EX_Rate), udg_Arct, false)
        endif
    endif
endfunction

function InitTrig_Creep_Exp
    gg_trg_Creep_Exp = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Creep_Exp, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddAction(gg_trg_Creep_Exp, function Trig_Creep_Exp_Actions)
endfunction
