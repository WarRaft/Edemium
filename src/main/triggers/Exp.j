trigger gg_trg_Exp = null

function Trig_Exp_Actions
    AddHeroXPSwapped(100, gg_unit_H000_0004, false)
endfunction

function InitTrig_Exp
    gg_trg_Exp = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Exp, Player(0), "ex", true)
    TriggerAddAction(gg_trg_Exp, function Trig_Exp_Actions)
endfunction
