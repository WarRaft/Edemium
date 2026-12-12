trigger gg_trg_Effect_1_Timer = null

function Trig_Effect_1_Timer_Actions
    DisableTrigger(gg_trg_Effect_1_Heal)
endfunction

function InitTrig_Effect_1_Timer
    gg_trg_Effect_1_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Effect_1_Timer, udg_AS_TimerEffect1)
    TriggerAddAction(gg_trg_Effect_1_Timer, function Trig_Effect_1_Timer_Actions)
endfunction
