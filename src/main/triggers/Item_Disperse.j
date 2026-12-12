trigger gg_trg_Item_Disperse = null

function Trig_Item_Disperse_Conditions returns boolean
    return GetSpellAbilityId() == 0x41303349 and GetItemType(GetSpellTargetItem()) == ITEM_TYPE_CHARGED or GetItemType(GetSpellTargetItem()) == ITEM_TYPE_ARTIFACT
endfunction

function Trig_Item_Disperse_Actions
    integer price
    if GetItemType(GetSpellTargetItem()) == ITEM_TYPE_CHARGED then
        if GetItemLevel(GetSpellTargetItem()) == 4 then
            price = S2I(SubStringBJ(I2S(GetItemUserData(GetSpellTargetItem())), 1, 1)) + S2I(SubStringBJ(I2S(GetItemUserData(GetSpellTargetItem())), 2, 2)) + S2I(SubStringBJ(I2S(GetItemUserData(GetSpellTargetItem())), 3, 3))
            price = price + S2I(SubStringBJ(I2S(GetItemUserData(GetSpellTargetItem())), 4, 4)) + S2I(SubStringBJ(I2S(GetItemUserData(GetSpellTargetItem())), 5, 5)) + S2I(SubStringBJ(I2S(GetItemUserData(GetSpellTargetItem())), 6, 6))
            price = price + S2I(SubStringBJ(I2S(GetItemUserData(GetSpellTargetItem())), 7, 7)) + S2I(SubStringBJ(I2S(GetItemUserData(GetSpellTargetItem())), 8, 8))
            price = price + 3 * udg_ART[6]
            AdjustPlayerStateBJ(price, GetOwningPlayer(GetSpellAbilityUnit()), PLAYER_STATE_RESOURCE_GOLD)
            CreateTextTagUnitBJ("+" + I2S(price), udg_Arct, 0, 12.00, 100.00, 100.00, 0.00, 0.00)
        else
            price = S2I(SubStringBJ(I2S(GetItemUserData(GetSpellTargetItem())), 1, 1)) + S2I(SubStringBJ(I2S(GetItemUserData(GetSpellTargetItem())), 2, 2)) + S2I(SubStringBJ(I2S(GetItemUserData(GetSpellTargetItem())), 3, 3))
            price = price + S2I(SubStringBJ(I2S(GetItemUserData(GetSpellTargetItem())), 4, 4))
            price = price + 3 * udg_ART[6]
            AdjustPlayerStateBJ(price, GetOwningPlayer(GetSpellAbilityUnit()), PLAYER_STATE_RESOURCE_GOLD)
            CreateTextTagUnitBJ("+" + I2S(price), udg_Arct, 0, 12.00, 100.00, 100.00, 0.00, 0.00)
        endif
    endif
    udg_QG_Count[6] = udg_QG_Count[6] + 1
    ConditionalTriggerExecute(gg_trg_QG_Change_Text)
    SetTextTagVelocityBJ(GetLastCreatedTextTag(), 75.00, 90.00)
    SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
    SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.50)
    SetTextTagFadepointBJ(GetLastCreatedTextTag(), 1.00)
    udg_Point = GetItemLoc(GetSpellTargetItem())
    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Holy_Heal_Small.mdx")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    RemoveLocation(udg_Point)
    RemoveItem(GetSpellTargetItem())
endfunction

function InitTrig_Item_Disperse
    gg_trg_Item_Disperse = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Item_Disperse, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Item_Disperse, Condition(function Trig_Item_Disperse_Conditions))
    TriggerAddAction(gg_trg_Item_Disperse, function Trig_Item_Disperse_Actions)
endfunction
