trigger gg_trg_Core_Recycle = null

function Trig_Core_Recycle_Conditions returns boolean
    return GetSpellAbilityId() == 0x4130344A
endfunction

function Trig_Core_Recycle_Actions
    ClearTextMessagesBJ(GetPlayersAll())
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 9
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_CC_Ingredient[GetForLoopIndexA()] = udg_CC_Ingredient[GetForLoopIndexA()] + udg_CC_IngredientAdded[GetForLoopIndexA()]
        udg_CC_IngredientAdded[GetForLoopIndexA()] = 0
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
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
endfunction

function InitTrig_Core_Recycle
    gg_trg_Core_Recycle = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Core_Recycle, gg_unit_h00F_0003, EVENT_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Core_Recycle, Condition(function Trig_Core_Recycle_Conditions))
    TriggerAddAction(gg_trg_Core_Recycle, function Trig_Core_Recycle_Actions)
endfunction
