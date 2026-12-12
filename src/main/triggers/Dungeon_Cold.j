trigger gg_trg_Dungeon_Cold = null

function Trig_Dungeon_Cold_Actions
    if udg_DungeonColdLevel < 3 then
        udg_DungeonColdLevel = udg_DungeonColdLevel + 1
        udg_Point = GetUnitLoc(udg_Arct)
        CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
        UnitApplyTimedLife(bj_lastCreatedUnit, 0x42544C46, 1.00)
        RemoveLocation(udg_Point)
        if udg_DungeonColdLevel == 1 then
            UnitAddAbility(bj_lastCreatedUnit, 0x41303146)
            IssueTargetOrder( bj_lastCreatedUnit, "faeriefire", udg_Arct )
        else
            if udg_DungeonColdLevel == 2 then
                UnitAddAbility(bj_lastCreatedUnit, 0x41303337)
                IssueTargetOrder( bj_lastCreatedUnit, "slow", udg_Arct )
            else
                if udg_DungeonColdLevel == 3 then
                    UnitAddAbility(bj_lastCreatedUnit, 0x41303339)
                    IssueTargetOrder( bj_lastCreatedUnit, "acidbomb", udg_Arct )
                endif
            endif
        endif
    endif
    StartTimerBJ(udg_DungeonColdTimer, false, 30)
endfunction

function InitTrig_Dungeon_Cold
    gg_trg_Dungeon_Cold = CreateTrigger()
    DisableTrigger(gg_trg_Dungeon_Cold)
    TriggerRegisterTimerExpireEvent(gg_trg_Dungeon_Cold, udg_DungeonColdTimer)
    TriggerAddAction(gg_trg_Dungeon_Cold, function Trig_Dungeon_Cold_Actions)
endfunction
