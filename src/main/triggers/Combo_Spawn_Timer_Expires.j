trigger gg_trg_Combo_Spawn_Timer_Expires = null

function Trig_Combo_Spawn_Timer_Expires_Actions
    udg_ComboSpawnAllowed = false
endfunction

function InitTrig_Combo_Spawn_Timer_Expires
    gg_trg_Combo_Spawn_Timer_Expires = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Combo_Spawn_Timer_Expires, udg_ComboSpawnTimer)
    TriggerAddAction(gg_trg_Combo_Spawn_Timer_Expires, function Trig_Combo_Spawn_Timer_Expires_Actions)
endfunction
