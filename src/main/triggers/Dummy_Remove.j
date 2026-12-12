trigger gg_trg_Dummy_Remove = null

function Trig_Dummy_Remove_Conditions returns boolean
    return GetUnitTypeId(GetTriggerUnit()) == 0x68303039 or GetUnitTypeId(GetTriggerUnit()) == 0x68303045 or GetUnitTypeId(GetTriggerUnit()) == 0x68303034 or GetUnitTypeId(GetTriggerUnit()) == 0x68303133 or GetUnitTypeId(GetTriggerUnit()) == 0x68303134 or GetUnitTypeId(GetTriggerUnit()) == 0x68303035
endfunction


function InitTrig_Dummy_Remove
    gg_trg_Dummy_Remove = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Dummy_Remove, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Dummy_Remove, Condition(function Trig_Dummy_Remove_Conditions))
    TriggerAddAction(gg_trg_Dummy_Remove, function RemoveTriggerUnit)
endfunction
