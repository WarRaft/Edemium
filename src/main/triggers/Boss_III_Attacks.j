trigger gg_trg_Boss_III_Attacks = null

function Trig_Boss_III_Attacks_Conditions returns boolean
    return GetUnitTypeId(GetAttacker()) == 0x6E303038
endfunction

function Trig_Boss_III_Attacks_Actions
    udg_Point = GetUnitLoc(GetAttacker())
    CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
    UnitAddAbilityBJ(0x41303634, GetLastCreatedUnit())
    RemoveLocation(udg_Point)
    UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
    udg_RandomNumber = GetRandomInt(1, 3)
    if udg_RandomNumber == 1 then
        udg_CO_Point = GetRandomLocInRect(gg_rct_Boss_3_Area_Left)
    else
        if udg_RandomNumber == 2 then
            udg_CO_Point = GetRandomLocInRect(gg_rct_Boss_3_Area_Center)
        else
            udg_CO_Point = GetRandomLocInRect(gg_rct_Boss_3_Area_Right)
        endif
    endif
    IssuePointOrderLocBJ(GetLastCreatedUnit(), "clusterrockets", udg_CO_Point)
    CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_CO_Point, bj_UNIT_FACING)
    UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
    UnitAddAbilityBJ(0x41303635, GetLastCreatedUnit())
    IssueImmediateOrderBJ(GetLastCreatedUnit(), "stomp")
    RemoveLocation(udg_CO_Point)
endfunction

function InitTrig_Boss_III_Attacks
    gg_trg_Boss_III_Attacks = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Boss_III_Attacks, EVENT_PLAYER_UNIT_ATTACKED)
    TriggerAddCondition(gg_trg_Boss_III_Attacks, Condition(function Trig_Boss_III_Attacks_Conditions))
    TriggerAddAction(gg_trg_Boss_III_Attacks, function Trig_Boss_III_Attacks_Actions)
endfunction
