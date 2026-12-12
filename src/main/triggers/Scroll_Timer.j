trigger gg_trg_Scroll_Timer = null

function Trig_Scroll_Timer_Actions
    DisableTrigger(gg_trg_Scroll_Periodic)
endfunction

function InitTrig_Scroll_Timer
    gg_trg_Scroll_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Scroll_Timer, udg_ScrollTimer)
    TriggerAddAction(gg_trg_Scroll_Timer, function Trig_Scroll_Timer_Actions)
endfunction
