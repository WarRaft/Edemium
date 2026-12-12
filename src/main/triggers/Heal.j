trigger gg_trg_Heal = null

function Trig_Heal_Actions
    SetUnitLifePercentBJ(udg_Arct, 100)
    SetUnitManaPercentBJ(udg_Arct, 100)
endfunction

function InitTrig_Heal
    gg_trg_Heal = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Heal, Player(0), "q", true)
    TriggerAddAction(gg_trg_Heal, function Trig_Heal_Actions)
endfunction
