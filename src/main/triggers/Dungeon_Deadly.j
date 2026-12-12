location udg_PointCleansing = null
trigger gg_trg_Dungeon_Deadly = null

function Trig_Dungeon_Deadly_Conditions returns boolean
    return GetSpellAbilityId() == 0x41303348
endfunction

function Trig_Dungeon_Deadly_Actions
    udg_DungeonDeadlyCleansing = udg_DungeonDeadlyCleansing - 1
    if udg_DungeonDeadlyCleansing == 0 then
        UnitRemoveAbilityBJ(0x41303348, GetTriggerUnit())
    endif
    udg_PointCleansing = GetSpellTargetLoc()
    TriggerSleepAction(0.70)
    if udg_D_DungeonTier == 1 then
        udg_D_TextureType = 0x51647272
    else
        if udg_D_DungeonTier == 2 then
            udg_D_TextureType = 0x416C7664
        else
            udg_D_TextureType = 0x4762726B
        endif
    endif
    SetTerrainTypeBJ(udg_PointCleansing, udg_D_TextureType, -1, 4, 0)
    RemoveLocation(udg_PointCleansing)
endfunction

function InitTrig_Dungeon_Deadly
    gg_trg_Dungeon_Deadly = CreateTrigger()
    DisableTrigger(gg_trg_Dungeon_Deadly)
    TriggerRegisterUnitEvent(gg_trg_Dungeon_Deadly, gg_unit_H000_0004, EVENT_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Dungeon_Deadly, Condition(function Trig_Dungeon_Deadly_Conditions))
    TriggerAddAction(gg_trg_Dungeon_Deadly, function Trig_Dungeon_Deadly_Actions)
endfunction
