trigger gg_trg_Core_Item_Pickup = null

function Trig_Core_Item_Pickup_Actions
    if GetItemType(GetManipulatedItem()) == ITEM_TYPE_CAMPAIGN then
        udg_CC_Ingredient[GetItemLevel(GetManipulatedItem())] = udg_CC_Ingredient[GetItemLevel(GetManipulatedItem())] + 1
        RemoveItem(GetManipulatedItem())
    endif
    if GetItemType(GetManipulatedItem()) == ITEM_TYPE_PURCHASABLE then
        ShowUnitShow(udg_CC_SecretUnit[GetItemLevel(GetManipulatedItem())])
        udg_CC_SecretUnlocked[GetItemLevel(GetManipulatedItem())] = true
        RemoveItem(GetManipulatedItem())
        AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "Abilities\\Spells\\Human\\Slow\\SlowCaster.mdl")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        AddSpecialEffectTargetUnitBJ("overhead", gg_unit_H000_0004, "war3mapImported\\SoundEffect3.mdx")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        CreateTextTagUnitBJ("TRIGSTR_6197", udg_Arct, 0, 11.00, 100.00, 100.00, 100.00, 0)
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.50)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 1.30)
    endif
endfunction

function InitTrig_Core_Item_Pickup
    gg_trg_Core_Item_Pickup = CreateTrigger()
    DisableTrigger(gg_trg_Core_Item_Pickup)
    TriggerRegisterUnitEvent(gg_trg_Core_Item_Pickup, gg_unit_H000_0004, EVENT_UNIT_PICKUP_ITEM)
    TriggerAddAction(gg_trg_Core_Item_Pickup, function Trig_Core_Item_Pickup_Actions)
endfunction
