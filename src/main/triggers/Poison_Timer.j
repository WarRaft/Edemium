timer udg_PoisonTimer = null
trigger gg_trg_Poison_Timer = null

function Trig_Poison_Timer_Actions
    DestroyGroup(udg_PoisonGroup)
    DisableTrigger(gg_trg_Poison_Damage)
endfunction

function InitTrig_Poison_Timer
    gg_trg_Poison_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Poison_Timer, udg_PoisonTimer)
    TriggerAddAction(gg_trg_Poison_Timer, function Trig_Poison_Timer_Actions)
endfunction
