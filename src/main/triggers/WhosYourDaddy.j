trigger gg_trg_WhosYourDaddy = null

function Trig_WhosYourDaddy_Conditions returns boolean
    return GetTriggerUnit() == udg_AntiCheatUnit[2]
endfunction

function Trig_WhosYourDaddy_Actions
    CustomDefeatBJ(Player(0), "TRIGSTR_3881")
endfunction

function InitTrig_WhosYourDaddy
    gg_trg_WhosYourDaddy = CreateTrigger()
    TriggerRegisterPlayerUnitEvent(gg_trg_WhosYourDaddy, Player(10), EVENT_PLAYER_UNIT_DEATH, null)
    TriggerAddCondition(gg_trg_WhosYourDaddy, Condition(function Trig_WhosYourDaddy_Conditions))
    TriggerAddAction(gg_trg_WhosYourDaddy, function Trig_WhosYourDaddy_Actions)
endfunction
