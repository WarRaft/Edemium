trigger gg_trg_Effect_4_Timer = null

function Trig_Effect_4_Timer_Actions
    DisableTrigger(gg_trg_Effect_4_Vampirism)
endfunction

function InitTrig_Effect_4_Timer
    gg_trg_Effect_4_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Effect_4_Timer, udg_AS_TimerEffect4)
    TriggerAddAction(gg_trg_Effect_4_Timer, function Trig_Effect_4_Timer_Actions)
endfunction
