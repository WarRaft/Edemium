trigger gg_trg_Core_Select = null

function Trig_Core_Select_Conditions returns boolean
    return GetTriggerUnit() == gg_unit_h00F_0003
endfunction

function Trig_Core_Select_Actions
    UnitRemoveAbilityBJ(0x4130344A, GetTriggerUnit())
    UnitRemoveAbilityBJ(0x41303449, GetTriggerUnit())
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 9
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        RemoveItemFromAllStock(udg_CC_IngredientItem[GetForLoopIndexA()])
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 9
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_CC_Ingredient[GetForLoopIndexA()] = udg_CC_Ingredient[GetForLoopIndexA()] + udg_CC_IngredientAdded[GetForLoopIndexA()]
        udg_CC_IngredientAdded[GetForLoopIndexA()] = 0
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    ClearTextMessagesBJ(GetPlayersAll())
    UnitAddAbilityBJ(0x4130344A, GetTriggerUnit())
    UnitAddAbilityBJ(0x41303449, GetTriggerUnit())
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 10
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        if udg_CC_Ingredient[GetForLoopIndexA()] > 0 then
            AddItemToStockBJ(udg_CC_IngredientItem[GetForLoopIndexA()], gg_unit_h00F_0003, udg_CC_Ingredient[GetForLoopIndexA()], udg_CC_Ingredient[GetForLoopIndexA()])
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
