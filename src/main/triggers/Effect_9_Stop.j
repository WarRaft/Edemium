trigger gg_trg_Effect_9_Stop = null

function Trig_Effect_9_Stop_Actions
    DisableTrigger(gg_trg_Effect_9_Periodic)
    GroupClear(udg_AS_Effect9Group)
endfunction

function InitTrig_Effect_9_Stop
    gg_trg_Effect_9_Stop = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Effect_9_Stop, udg_AS_TimerEffect9)
    TriggerAddAction(gg_trg_Effect_9_Stop, function Trig_Effect_9_Stop_Actions)
endfunction
