trigger gg_trg_Game_Save_Timer = null

function Trig_Game_Save_Timer_Actions
    DialogDisplay(Player(0), udg_TeleportDialog, false)
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 5.00, "TRIGSTR_3857")
endfunction

function InitTrig_Game_Save_Timer
    gg_trg_Game_Save_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEvent(gg_trg_Game_Save_Timer, udg_SaveTimer)
    TriggerAddAction(gg_trg_Game_Save_Timer, function Trig_Game_Save_Timer_Actions)
endfunction
