trigger gg_trg_Onkie_List = null

function Trig_Onkie_List_Actions
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 20
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        RemoveItemFromStockBJ(udg_SecretsList[GetForLoopIndexA()], gg_unit_n009_0061)
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_RandomNumber = GetRandomInt(1, 20)
    if not udg_CC_SecretUnlocked[udg_RandomNumber] then
        AddItemToStockBJ(udg_SecretsList[udg_RandomNumber], gg_unit_n009_0061, 1, 1)
    endif
endfunction

function InitTrig_Onkie_List
    gg_trg_Onkie_List = CreateTrigger()
    TriggerRegisterTimerEventPeriodic(gg_trg_Onkie_List, 300.00)
    TriggerAddAction(gg_trg_Onkie_List, function Trig_Onkie_List_Actions)
endfunction
