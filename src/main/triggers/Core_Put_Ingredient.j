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
        RemoveItemFromStockBJ(udg_CC_IngredientItem[GetForLoopIndexA()], gg_unit_h00F_0003)
        if udg_CC_Ingredient[GetForLoopIndexA()] > 0 then
            AddItemToStockBJ(udg_CC_IngredientItem[GetForLoopIndexA()], gg_unit_h00F_0003, udg_CC_Ingredient[GetForLoopIndexA()], udg_CC_Ingredient[GetForLoopIndexA()])
        endif
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    ClearTextMessagesBJ(GetPlayersAll())
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 9
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        if udg_CC_IngredientAdded[GetForLoopIndexA()] > 0 then
            DisplayTimedTextToForce(GetPlayersAll(), 999.00, udg_CC_IngredientName[GetForLoopIndexA()] + (": " + I2S(udg_CC_IngredientAdded[GetForLoopIndexA()])))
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
