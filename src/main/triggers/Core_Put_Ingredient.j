integer udg_CC_ItemLevel = 0
trigger gg_trg_Core_Put_Ingredient = null

function Trig_Core_Put_Ingredient_Conditions returns boolean
    return GetItemType(GetSoldItem()) == ITEM_TYPE_CAMPAIGN
endfunction

function Trig_Core_Put_Ingredient_Actions
    udg_CC_ItemLevel = GetItemLevel(GetSoldItem())
    udg_CC_Ingredient[udg_CC_ItemLevel] = udg_CC_Ingredient[udg_CC_ItemLevel] - 1
    udg_CC_IngredientAdded[udg_CC_ItemLevel] = udg_CC_IngredientAdded[udg_CC_ItemLevel] + 1
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 9
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        RemoveItemFromStockBJ(udg_CC_IngredientItem[bj_forLoopAIndex], gg_unit_h00F_0003)
        if udg_CC_Ingredient[bj_forLoopAIndex] > 0 then
            AddItemToStockBJ(udg_CC_IngredientItem[bj_forLoopAIndex], gg_unit_h00F_0003, udg_CC_Ingredient[bj_forLoopAIndex], udg_CC_Ingredient[bj_forLoopAIndex])
        endif
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    ClearTextMessagesBJ(bj_FORCE_ALL_PLAYERS)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 9
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        if udg_CC_IngredientAdded[bj_forLoopAIndex] > 0 then
            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 999.00, udg_CC_IngredientName[bj_forLoopAIndex] + (": " + I2S(udg_CC_IngredientAdded[bj_forLoopAIndex])))
        endif
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    RemoveItem(GetSoldItem())
endfunction

function InitTrig_Core_Put_Ingredient
    gg_trg_Core_Put_Ingredient = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Core_Put_Ingredient, gg_unit_h00F_0003, EVENT_UNIT_SELL_ITEM)
    TriggerAddCondition(gg_trg_Core_Put_Ingredient, Condition(function Trig_Core_Put_Ingredient_Conditions))
    TriggerAddAction(gg_trg_Core_Put_Ingredient, function Trig_Core_Put_Ingredient_Actions)
endfunction
