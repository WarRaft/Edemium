trigger gg_trg_Creep_Attacking = null

function Trig_Creep_Attacking_Actions
    if GetUnitTypeId(GetAttacker()) == 0x6E303056 or GetUnitTypeId(GetAttacker()) == 0x6E303047 then
        udg_Point = GetUnitLoc(udg_Arct)
        udg_Point2 = GetUnitLoc(GetAttacker())
        CreateNUnitsAtLoc(1, 0x68303134, Player(11), udg_Point2, bj_UNIT_FACING)
        if GetUnitTypeId(GetAttacker()) == 0x6E303047 then
            SetUnitUserData(GetLastCreatedUnit(), 22)
        endif
        UnitAddAbilityBJ(0x4130354B, GetLastCreatedUnit())
        UnitApplyTimedLifeBJ(1.20, 0x42544C46, GetLastCreatedUnit())
        IssuePointOrderLocBJ(GetLastCreatedUnit(), "carrionswarm", udg_Point)
        RemoveLocation(udg_Point)
        RemoveLocation(udg_Point2)
    endif
endfunction

function InitTrig_Creep_Attacking
    gg_trg_Creep_Attacking = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Creep_Attacking, gg_unit_H000_0004, EVENT_UNIT_ATTACKED)
    TriggerAddAction(gg_trg_Creep_Attacking, function Trig_Creep_Attacking_Actions)
endfunction
