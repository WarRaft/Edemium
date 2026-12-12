trigger gg_trg_Item_Clear = null


function Trig_Item_Clear_Actions
    EnumItemsInRect(gg_rct_Ambient_Portal_Room, null, function RemoveEnumItem)
endfunction

function InitTrig_Item_Clear
    gg_trg_Item_Clear = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Item_Clear, Player(0), "//", true)
    TriggerAddAction(gg_trg_Item_Clear, function Trig_Item_Clear_Actions)
endfunction
