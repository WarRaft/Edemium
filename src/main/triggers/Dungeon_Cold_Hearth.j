trigger gg_trg_Dungeon_Cold_Hearth = null

function Trig_Dungeon_Cold_Hearth_Conditions returns boolean
    return GetUnitTypeId(GetOrderTargetUnit()) == 0x6E303134
endfunction

function Trig_Dungeon_Cold_Hearth_Actions
    udg_Point = GetUnitLoc(GetOrderTargetUnit())
    udg_Point2 = GetUnitLoc(udg_Arct)
    if DistanceBetweenPoints(udg_Point, udg_Point2) < 300.00 then
        AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\BlinkCaster.mdx")
        DestroyEffect(bj_lastCreatedEffect)
        if udg_DungeonColdLevel > 0 then
            udg_DungeonColdLevel = udg_DungeonColdLevel - 1
            if udg_DungeonColdLevel == 2 then
                UnitRemoveAbility(udg_Arct, 0x4230304C)
            else
                if udg_DungeonColdLevel == 1 then
                    UnitRemoveAbility(udg_Arct, 0x4230304B)
                else
                    if udg_DungeonColdLevel == 0 then
                        UnitRemoveAbility(udg_Arct, 0x42303047)
                    endif
                endif
            endif
            StartTimerBJ(udg_DungeonColdTimer, false, 30)
        endif
        RemoveUnit(GetOrderTargetUnit())
    else
        IssuePointOrderLoc( udg_Arct, "move", udg_Point )
        if GetRandomInt(1, 2) == 1 then
            CreateTextTagUnitBJ("TRIGSTR_6644", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
        else
            CreateTextTagUnitBJ("TRIGSTR_6643", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
        endif
        SetTextTagVelocityBJ(bj_lastCreatedTextTag, 45.00, 90.00)
        SetTextTagPermanent(bj_lastCreatedTextTag, false)
        SetTextTagLifespan(bj_lastCreatedTextTag, 2.00)
        SetTextTagFadepoint(bj_lastCreatedTextTag, 1.50)
    endif
    RemoveLocation(udg_Point)
    RemoveLocation(udg_Point2)
endfunction

function InitTrig_Dungeon_Cold_Hearth
    gg_trg_Dungeon_Cold_Hearth = CreateTrigger()
    DisableTrigger(gg_trg_Dungeon_Cold_Hearth)
    TriggerRegisterUnitEvent(gg_trg_Dungeon_Cold_Hearth, gg_unit_H000_0004, EVENT_UNIT_ISSUED_TARGET_ORDER)
    TriggerAddCondition(gg_trg_Dungeon_Cold_Hearth, Condition(function Trig_Dungeon_Cold_Hearth_Conditions))
    TriggerAddAction(gg_trg_Dungeon_Cold_Hearth, function Trig_Dungeon_Cold_Hearth_Actions)
endfunction
