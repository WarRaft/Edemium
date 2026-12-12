trigger gg_trg_Creep_Attacked = null

function Trig_Creep_Attacked_Actions
    if GetUnitTypeId(GetTriggerUnit()) == 0x6E303055 and GetRandomInt(1, 5) == 1 and GetUnitStateSwap(UNIT_STATE_MANA, GetTriggerUnit()) > 0.00 then
        IssueImmediateOrderBJ(GetTriggerUnit(), "tranquility")
    else
        if GetUnitTypeId(GetTriggerUnit()) == 0x6E30305A or GetUnitTypeId(GetTriggerUnit()) == 0x4E303133 and GetRandomInt(1, 3) == 1 and GetUnitStateSwap(UNIT_STATE_MANA, GetTriggerUnit()) > 0.00 then
            IssueTargetOrderBJ(GetTriggerUnit(), "heal", GetTriggerUnit())
        endif
    endif
endfunction

function InitTrig_Creep_Attacked
    gg_trg_Creep_Attacked = CreateTrigger()
    TriggerRegisterPlayerUnitEventSimple(gg_trg_Creep_Attacked, Player(11), EVENT_PLAYER_UNIT_ATTACKED)
    TriggerAddAction(gg_trg_Creep_Attacked, function Trig_Creep_Attacked_Actions)
endfunction
