trigger gg_trg_Boss_III_Portal_Timer_Order = null

function Trig_Boss_III_Portal_Timer_Order_Actions
    EnableTrigger(gg_trg_Boss_III_Portal_Abort)
endfunction

function InitTrig_Boss_III_Portal_Timer_Order
    gg_trg_Boss_III_Portal_Timer_Order = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Boss_III_Portal_Timer_Order, udg_Boss3TimerOrder)
    TriggerAddAction(gg_trg_Boss_III_Portal_Timer_Order, function Trig_Boss_III_Portal_Timer_Order_Actions)
endfunction
