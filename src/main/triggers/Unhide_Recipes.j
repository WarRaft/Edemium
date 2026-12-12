trigger gg_trg_Unhide_Recipes = null

function Trig_Unhide_Recipes_Func002002
    ShowUnitShow(GetEnumUnit())
endfunction

function Trig_Unhide_Recipes_Actions
    udg_UnitGroup = GetUnitsInRectOfPlayer(gg_rct_Secrets, Player(PLAYER_NEUTRAL_PASSIVE))
    ForGroupBJ(udg_UnitGroup, function Trig_Unhide_Recipes_Func002002)
    DestroyGroup(udg_UnitGroup)
endfunction

function InitTrig_Unhide_Recipes
    gg_trg_Unhide_Recipes = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Unhide_Recipes, Player(0), "ur", true)
    TriggerAddAction(gg_trg_Unhide_Recipes, function Trig_Unhide_Recipes_Actions)
endfunction
