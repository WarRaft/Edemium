trigger gg_trg_Sprint_Timer = null

function Trig_Sprint_Timer_Actions
    IssueImmediateOrderBJ(udg_Arct, "manashieldoff")
endfunction

function InitTrig_Sprint_Timer
    gg_trg_Sprint_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Sprint_Timer, udg_SprintTimer)
    TriggerAddAction(gg_trg_Sprint_Timer, function Trig_Sprint_Timer_Actions)
endfunction
