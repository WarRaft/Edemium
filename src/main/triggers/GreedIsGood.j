trigger gg_trg_GreedIsGood = null

function Trig_GreedIsGood_Conditions returns boolean
    return GetPlayerState(Player(10), PLAYER_STATE_RESOURCE_GOLD) > 0
endfunction

function Trig_GreedIsGood_Actions
    CustomDefeatBJ(Player(0), "TRIGSTR_3879")
endfunction

function InitTrig_GreedIsGood
    gg_trg_GreedIsGood = CreateTrigger()
    TriggerRegisterTimerEventPeriodic(gg_trg_GreedIsGood, 2.00)
    TriggerAddCondition(gg_trg_GreedIsGood, Condition(function Trig_GreedIsGood_Conditions))
    TriggerAddAction(gg_trg_GreedIsGood, function Trig_GreedIsGood_Actions)
endfunction
