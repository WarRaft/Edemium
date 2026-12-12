trigger gg_trg_Damage = null

function Trig_Damage_Actions
    SetUnitLifePercentBJ(udg_Arct, 50.00)
    SetUnitManaPercentBJ(udg_Arct, 0.00)
endfunction

function InitTrig_Damage
    gg_trg_Damage = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Damage, Player(0), "d", true)
    TriggerAddAction(gg_trg_Damage, function Trig_Damage_Actions)
endfunction
