trigger gg_trg_Secret_Search = null

function Trig_Secret_Search_Actions
    if UnitHasBuffBJ(udg_Arct, 0x42303039) then
        UnitAddAbility(udg_Arct, 0x4130335A)
    else
        UnitRemoveAbility(udg_Arct, 0x4130335A)
    endif
endfunction

function InitTrig_Secret_Search
    gg_trg_Secret_Search = CreateTrigger()
    DisableTrigger(gg_trg_Secret_Search)
    TriggerRegisterTimerEvent(gg_trg_Secret_Search, 0.30, true)
    TriggerAddAction(gg_trg_Secret_Search, function Trig_Secret_Search_Actions)
endfunction
