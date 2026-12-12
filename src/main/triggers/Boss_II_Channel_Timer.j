trigger gg_trg_Boss_II_Channel_Timer = null

function Trig_Boss_II_Channel_Timer_Actions
    DisableTrigger(gg_trg_Boss_II_Channel_Periodic)
endfunction

function InitTrig_Boss_II_Channel_Timer
    gg_trg_Boss_II_Channel_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Boss_II_Channel_Timer, udg_Boss2Timer)
    TriggerAddAction(gg_trg_Boss_II_Channel_Timer, function Trig_Boss_II_Channel_Timer_Actions)
endfunction
