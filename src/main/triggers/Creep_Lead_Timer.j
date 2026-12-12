lightning udg_Lead = null
timer udg_TimerLead = null
trigger gg_trg_Creep_Lead_Timer = null

function Trig_Creep_Lead_Timer_Actions
    DestroyLightningBJ(udg_Lead)
endfunction

function InitTrig_Creep_Lead_Timer
    gg_trg_Creep_Lead_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Creep_Lead_Timer, udg_TimerLead)
    TriggerAddAction(gg_trg_Creep_Lead_Timer, function Trig_Creep_Lead_Timer_Actions)
endfunction
