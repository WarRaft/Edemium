trigger gg_trg_Core_Select = null

function Trig_Core_Select_Conditions returns boolean
    return GetTriggerUnit() == gg_unit_h00F_0003
endfunction

function Trig_Core_Select_Actions
    UnitRemoveAbility(GetTriggerUnit(), 0x4130344A)
    UnitRemoveAbility(GetTriggerUnit(), 0x41303449)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 9
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        RemoveItemFromAllStock(udg_CC_IngredientItem[bj_forLoopAIndex])
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 9
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_CC_Ingredient[bj_forLoopAIndex] = udg_CC_Ingredient[bj_forLoopAIndex] + udg_CC_IngredientAdded[bj_forLoopAIndex]
        udg_CC_IngredientAdded[bj_forLoopAIndex] = 0
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    ClearTextMessagesBJ(bj_FORCE_ALL_PLAYERS)
    UnitAddAbility(GetTriggerUnit(), 0x4130344A)
    UnitAddAbility(GetTriggerUnit(), 0x41303449)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 10
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        if udg_CC_Ingredient[bj_forLoopAIndex] > 0 then
            AddItemToStockBJ(udg_CC_IngredientItem[bj_forLoopAIndex], gg_unit_h00F_0003, udg_CC_Ingredient[bj_forLoopAIndex], udg_CC_Ingredient[bj_forLoopAIndex])
        endif
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
endfunction

function InitTrig_Core_Select
    gg_trg_Core_Select = CreateTrigger()
    TriggerRegisterPlayerSelectionEventBJ(gg_trg_Core_Select, Player(0), true)
    TriggerAddCondition(gg_trg_Core_Select, Condition(function Trig_Core_Select_Conditions))
    TriggerAddAction(gg_trg_Core_Select, function Trig_Core_Select_Actions)
endfunction
