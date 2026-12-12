trigger gg_trg_Artefactorium_Spawn = null

function Trig_Artefactorium_Spawn_Conditions returns boolean
    return GetOrderTargetUnit() == gg_unit_h007_0065
endfunction

function Trig_Artefactorium_Spawn_Actions
    udg_UnitGroup = GetUnitsInRectOfPlayer(gg_rct_Artefactorium_Pick, Player(11))
    if CountUnitsInGroup(udg_UnitGroup) < 5 then
        udg_Point = GetRandomLocInRect(gg_rct_Artefactorium_Spawn)
        CreateNUnitsAtLoc(1, udg_D_CreepType[GetRandomInt(1, 5)], Player(11), udg_Point, bj_UNIT_FACING)
        IssueTargetOrderBJ(GetLastCreatedUnit(), "attack", udg_Arct)
        AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Holy_Heal_Small.mdx")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        RemoveLocation(udg_Point)
    endif
    DestroyGroup(udg_UnitGroup)
endfunction

function InitTrig_Artefactorium_Spawn
    gg_trg_Artefactorium_Spawn = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Artefactorium_Spawn, gg_unit_H000_0004, EVENT_UNIT_ISSUED_TARGET_ORDER)
    TriggerAddCondition(gg_trg_Artefactorium_Spawn, Condition(function Trig_Artefactorium_Spawn_Conditions))
    TriggerAddAction(gg_trg_Artefactorium_Spawn, function Trig_Artefactorium_Spawn_Actions)
endfunction
