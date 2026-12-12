trigger gg_trg_Combo_Disappear = null

function Trig_Combo_Disappear_Conditions returns boolean
    return GetOwningPlayer(GetTriggerUnit()) == Player(9)
endfunction


function InitTrig_Combo_Disappear
    gg_trg_Combo_Disappear = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Combo_Disappear, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Combo_Disappear, Condition(function Trig_Combo_Disappear_Conditions))
    TriggerAddAction(gg_trg_Combo_Disappear, function RemoveTriggerUnit)
endfunction
