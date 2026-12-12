trigger gg_trg_Check_Lvl = null

function Trig_Check_Lvl_Actions
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 1.00, I2S(GetHeroLevel(udg_Arct)))
endfunction

function InitTrig_Check_Lvl
    gg_trg_Check_Lvl = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Check_Lvl, Player(0), "cl", true)
    TriggerAddAction(gg_trg_Check_Lvl, function Trig_Check_Lvl_Actions)
endfunction
