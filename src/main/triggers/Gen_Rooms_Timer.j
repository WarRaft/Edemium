trigger gg_trg_Gen_Rooms_Timer = null

function Trig_Gen_Rooms_Timer_Actions
    ConditionalTriggerExecute(gg_trg_Gen_Rooms)
endfunction

function InitTrig_Gen_Rooms_Timer
    gg_trg_Gen_Rooms_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Gen_Rooms_Timer, udg_D_Timer3)
    TriggerAddAction(gg_trg_Gen_Rooms_Timer, function Trig_Gen_Rooms_Timer_Actions)
endfunction
