trigger gg_trg_Augment_Buy = null

function Trig_Augment_Buy_Conditions returns boolean
    return GetItemTypeId(GetSoldItem()) == 0x49303047
endfunction

function Trig_Augment_Buy_Actions
    if GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_GOLD) >= udg_AugmentCost[udg_AugmentValue] then
        udg_AugmentValue = GetUnitUserData(udg_Target)
        udg_AugmentLevel[udg_AugmentValue] = udg_AugmentLevel[udg_AugmentValue] + 1
        DestroyTextTagBJ(udg_GiftText[udg_AugmentValue])
        udg_Point = GetUnitLoc(udg_Target)
        CreateTextTagLocBJ(I2S(udg_AugmentLevel[udg_AugmentValue]), udg_Point, 150.00, 10, 100, 100, 100, 0)
        RemoveLocation(udg_Point)
        udg_GiftText[udg_AugmentValue] = GetLastCreatedTextTag()
        udg_AugmentPrice = udg_AugmentCost[udg_AugmentValue]
        ClearTextMessagesBJ(GetPlayersAll())
        if udg_Target == gg_unit_h012_0012 then
            ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
            DisplayTimedTextToForce(GetPlayersAll(), 5.00, "TRIGSTR_5838")
        else
            if udg_Target == gg_unit_h012_0011 then
                ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
                DisplayTimedTextToForce(GetPlayersAll(), 5.00, "TRIGSTR_5837")
            else
                if udg_Target == gg_unit_h012_0013 then
                    ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
                    DisplayTimedTextToForce(GetPlayersAll(), 5.00, "TRIGSTR_5836")
                endif
            endif
        endif
        udg_AugmentCost[udg_AugmentValue] = udg_AugmentCost[udg_AugmentValue] + 10
        DisplayTimedTextToForce(GetPlayersAll(), 5.00, "Стоимость: " + I2S(udg_AugmentCost[udg_AugmentValue]))
        SetPlayerStateBJ(Player(0), PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_GOLD) - udg_AugmentPrice)
    else
        PlaySoundOnUnitBJ(gg_snd_Error, 100, udg_Target)
    endif
    AddItemToStockBJ(0x49303047, GetTriggerUnit(), 0, 1)
endfunction

function InitTrig_Augment_Buy
    gg_trg_Augment_Buy = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Augment_Buy, EVENT_PLAYER_UNIT_SELL_ITEM)
    TriggerAddCondition(gg_trg_Augment_Buy, Condition(function Trig_Augment_Buy_Conditions))
    TriggerAddAction(gg_trg_Augment_Buy, function Trig_Augment_Buy_Actions)
endfunction
