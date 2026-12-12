trigger gg_trg_Set_Ingredients = null

function Trig_Set_Ingredients_Actions
    udg_CC_Ingredient[S2I(SubStringBJ(GetEventPlayerChatString(), 2, 2))] = S2I(SubStringBJ(GetEventPlayerChatString(), 4, 5))
endfunction

function InitTrig_Set_Ingredients
    gg_trg_Set_Ingredients = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Set_Ingredients, Player(0), "i", false)
    TriggerAddAction(gg_trg_Set_Ingredients, function Trig_Set_Ingredients_Actions)
endfunction
