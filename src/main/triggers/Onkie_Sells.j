trigger gg_trg_Onkie_Sells = null

function Trig_Onkie_Sells_Actions
    if GetItemTypeId(GetSoldItem()) == 0x49303156 then
        udg_IG_ItemQuality = 1
        udg_IG_Point = GetUnitLoc(udg_Arct)
        ConditionalTriggerExecute(gg_trg_IG_Generate)
    else
        if GetItemTypeId(GetSoldItem()) == 0x49303056 then
            udg_IG_ItemQuality = 2
            udg_IG_Point = GetUnitLoc(udg_Arct)
            ConditionalTriggerExecute(gg_trg_IG_Generate)
        else
            if GetItemTypeId(GetSoldItem()) == 0x49303057 then
                udg_IG_ItemQuality = 3
                udg_IG_Point = GetUnitLoc(udg_Arct)
                ConditionalTriggerExecute(gg_trg_IG_Generate)
            endif
        endif
    endif
    if GetItemTypeId(GetSoldItem()) == 0x49303051 then
        udg_IG_Point = GetUnitLoc(udg_Arct)
        CreateItemLoc(udg_CC_IngredientItem[GetRandomInt(1, 3)], udg_IG_Point)
    else
        if GetItemTypeId(GetSoldItem()) == 0x49303052 then
            udg_IG_Point = GetUnitLoc(udg_Arct)
            CreateItemLoc(udg_CC_IngredientItem[GetRandomInt(4, 5)], udg_IG_Point)
        else
            if GetItemTypeId(GetSoldItem()) == 0x49303053 then
                udg_IG_Point = GetUnitLoc(udg_Arct)
                CreateItemLoc(udg_CC_IngredientItem[GetRandomInt(6, 9)], udg_IG_Point)
            endif
        endif
    endif
    RemoveLocation(udg_IG_Point)
endfunction

function InitTrig_Onkie_Sells
    gg_trg_Onkie_Sells = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Onkie_Sells, gg_unit_n009_0061, EVENT_UNIT_SELL_ITEM)
    TriggerAddAction(gg_trg_Onkie_Sells, function Trig_Onkie_Sells_Actions)
endfunction
