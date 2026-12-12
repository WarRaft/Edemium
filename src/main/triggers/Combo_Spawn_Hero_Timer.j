trigger gg_trg_Combo_Spawn_Hero_Timer = null

function Trig_Combo_Spawn_Hero_Timer_Actions
    EnableTrigger(gg_trg_Combo_Spawn_Hero)
endfunction

function InitTrig_Combo_Spawn_Hero_Timer
    gg_trg_Combo_Spawn_Hero_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Combo_Spawn_Hero_Timer, udg_CO_Timer)
    TriggerAddAction(gg_trg_Combo_Spawn_Hero_Timer, function Trig_Combo_Spawn_Hero_Timer_Actions)
endfunction
