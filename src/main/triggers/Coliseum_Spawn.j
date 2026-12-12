trigger gg_trg_Coliseum_Spawn = null

function Trig_Coliseum_Spawn_Conditions returns boolean
    return GetSpellAbilityId() == 0x41303643
endfunction

function Trig_Coliseum_Spawn_Actions
    UnitRemoveAbilityBJ(0x41303644, GetTriggerUnit())
    UnitRemoveAbilityBJ(GetSpellAbilityId(), GetTriggerUnit())
    ClearTextMessagesBJ(GetPlayersAll())
    udg_Point = GetRandomLocInRect(gg_rct_Coliseum_Spawn)
    CreateNUnitsAtLoc(1, udg_CS_TargetUnitType[GetRandomInt(1, 5)], Player(11), udg_Point, bj_UNIT_FACING)
    udg_RandomNumber = udg_CS_Round * 10
    udg_RandomNumber = udg_RandomNumber + 100
    UnitAddAbilityBJ(0x41303345, GetLastCreatedUnit())
    SetUnitScalePercent(GetLastCreatedUnit(), I2R(udg_RandomNumber), I2R(udg_RandomNumber), I2R(udg_RandomNumber))
    SetHeroLevelBJ(GetLastCreatedUnit(), udg_CS_Round, false)
    ModifyHeroStat(bj_HEROSTAT_STR, GetLastCreatedUnit(), bj_MODIFYMETHOD_ADD, udg_CS_TargetPower)
    ModifyHeroStat(bj_HEROSTAT_AGI, GetLastCreatedUnit(), bj_MODIFYMETHOD_ADD, udg_CS_TargetPower)
    ModifyHeroStat(bj_HEROSTAT_INT, GetLastCreatedUnit(), bj_MODIFYMETHOD_ADD, udg_CS_TargetPower)
    IssueTargetOrderBJ(GetLastCreatedUnit(), "attack", gg_unit_H000_0004)
    udg_CS_TargetUnit = GetLastCreatedUnit()
    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Holy_Heal_Small.mdx")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    RemoveLocation(udg_Point)
    SetUnitAnimation(gg_unit_n006_0028, "Death")
    TriggerSleepAction(2.40)
    ShowUnitHide(gg_unit_n006_0028)
endfunction

function InitTrig_Coliseum_Spawn
    gg_trg_Coliseum_Spawn = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Coliseum_Spawn, gg_unit_n006_0028, EVENT_UNIT_SPELL_FINISH)
    TriggerAddCondition(gg_trg_Coliseum_Spawn, Condition(function Trig_Coliseum_Spawn_Conditions))
    TriggerAddAction(gg_trg_Coliseum_Spawn, function Trig_Coliseum_Spawn_Actions)
endfunction
