trigger gg_trg_Combo_Spawn_Timer = null

function Trig_Combo_Spawn_Timer_Conditions returns boolean
    return GetAttacker() == udg_Arct
endfunction

function Trig_Combo_Spawn_Timer_Actions
    udg_ComboSpawnAllowed = true
    StartTimerBJ(udg_ComboSpawnTimer, false, 3.00)
endfunction

function InitTrig_Combo_Spawn_Timer
    gg_trg_Combo_Spawn_Timer = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Combo_Spawn_Timer, EVENT_PLAYER_UNIT_ATTACKED)
    TriggerAddCondition(gg_trg_Combo_Spawn_Timer, Condition(function Trig_Combo_Spawn_Timer_Conditions))
    TriggerAddAction(gg_trg_Combo_Spawn_Timer, function Trig_Combo_Spawn_Timer_Actions)
endfunction
