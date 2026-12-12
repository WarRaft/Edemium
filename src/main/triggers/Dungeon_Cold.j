trigger gg_trg_Dungeon_Cold = null

function Trig_Dungeon_Cold_Actions
    if udg_DungeonColdLevel < 3 then
        udg_DungeonColdLevel = udg_DungeonColdLevel + 1
        udg_Point = GetUnitLoc(udg_Arct)
        CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
        UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
        RemoveLocation(udg_Point)
        if udg_DungeonColdLevel == 1 then
            UnitAddAbilityBJ(0x41303146, GetLastCreatedUnit())
            IssueTargetOrderBJ(GetLastCreatedUnit(), "faeriefire", udg_Arct)
        else
            if udg_DungeonColdLevel == 2 then
                UnitAddAbilityBJ(0x41303337, GetLastCreatedUnit())
                IssueTargetOrderBJ(GetLastCreatedUnit(), "slow", udg_Arct)
            else
                if udg_DungeonColdLevel == 3 then
                    UnitAddAbilityBJ(0x41303339, GetLastCreatedUnit())
                    IssueTargetOrderBJ(GetLastCreatedUnit(), "acidbomb", udg_Arct)
                endif
            endif
        endif
    endif
    StartTimerBJ(udg_DungeonColdTimer, false, 30)
endfunction

function InitTrig_Dungeon_Cold
    gg_trg_Dungeon_Cold = CreateTrigger()
    DisableTrigger(gg_trg_Dungeon_Cold)
    TriggerRegisterTimerExpireEventBJ(gg_trg_Dungeon_Cold, udg_DungeonColdTimer)
    TriggerAddAction(gg_trg_Dungeon_Cold, function Trig_Dungeon_Cold_Actions)
endfunction
