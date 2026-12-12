trigger gg_trg_Add_Ingredients = null

function Trig_Add_Ingredients_Actions
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 10
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_CC_Ingredient[GetForLoopIndexA()] = 10
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
endfunction

function InitTrig_Add_Ingredients
    gg_trg_Add_Ingredients = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Add_Ingredients, Player(0), "i+", true)
    TriggerAddAction(gg_trg_Add_Ingredients, function Trig_Add_Ingredients_Actions)
endfunction
