trigger gg_trg_Game_Save_Timer = null

function Trig_Game_Save_Timer_Actions
    DialogDisplayBJ(false, udg_TeleportDialog, Player(0))
    DisplayTimedTextToForce(GetPlayersAll(), 5.00, "TRIGSTR_3857")
endfunction

function InitTrig_Game_Save_Timer
    gg_trg_Game_Save_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Game_Save_Timer, udg_SaveTimer)
    TriggerAddAction(gg_trg_Game_Save_Timer, function Trig_Game_Save_Timer_Actions)
endfunction
