trigger gg_trg_Boss_II_Throw = null

function Trig_Boss_II_Throw_Conditions returns boolean
    return GetSpellAbilityId() == 0x41303130
endfunction

function Trig_Boss_II_Throw_Func011A
    if GetEnumUnit() == udg_Arct then
        IssueTargetOrderBJ(GetLastCreatedUnit(), "firebolt", udg_Arct)
        CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 1.50, "ReplaceableTextures\\CameraMasks\\HazeAndFogFilter_Mask.blp", 0.00, 70.00, 100.00, 0.00)
    endif
endfunction

function Trig_Boss_II_Throw_Actions
    udg_Point = GetUnitLoc(GetTriggerUnit())
    CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
    UnitAddAbilityBJ(0x41303550, GetLastCreatedUnit())
    UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
    IssuePointOrderLocBJ(GetLastCreatedUnit(), "clusterrockets", udg_Boss_Ability_Point)
    TriggerSleepAction(0.60)
    CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Boss_Ability_Point, bj_UNIT_FACING)
    UnitAddAbilityBJ(0x41303552, GetLastCreatedUnit())
    UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
    udg_UnitGroup = GetUnitsInRangeOfLocAll(220.00, udg_Boss_Ability_Point)
    ForGroupBJ(udg_UnitGroup, function Trig_Boss_II_Throw_Func011A)
    GroupClear(udg_UnitGroup)
    DestroyGroup(udg_UnitGroup)
    RemoveLocation(udg_Boss_Ability_Point)
endfunction

function InitTrig_Boss_II_Throw
    gg_trg_Boss_II_Throw = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Boss_II_Throw, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Boss_II_Throw, Condition(function Trig_Boss_II_Throw_Conditions))
    TriggerAddAction(gg_trg_Boss_II_Throw, function Trig_Boss_II_Throw_Actions)
endfunction
