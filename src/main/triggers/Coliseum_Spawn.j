trigger gg_trg_Coliseum_Spawn = null

function Trig_Coliseum_Spawn_Conditions returns boolean
    return GetSpellAbilityId() == 0x41303643
endfunction

function Trig_Coliseum_Spawn_Actions
    UnitRemoveAbility(GetTriggerUnit(), 0x41303644)
    UnitRemoveAbility(GetTriggerUnit(), GetSpellAbilityId())
    ClearTextMessagesBJ(bj_FORCE_ALL_PLAYERS)
    udg_Point = GetRandomLocInRect(gg_rct_Coliseum_Spawn)
    CreateNUnitsAtLoc(1, udg_CS_TargetUnitType[GetRandomInt(1, 5)], Player(11), udg_Point, bj_UNIT_FACING)
    udg_RandomNumber = udg_CS_Round * 10
    udg_RandomNumber = udg_RandomNumber + 100
    UnitAddAbility(bj_lastCreatedUnit, 0x41303345)
    SetUnitScalePercent(bj_lastCreatedUnit, I2R(udg_RandomNumber), I2R(udg_RandomNumber), I2R(udg_RandomNumber))
    SetHeroLevelBJ(bj_lastCreatedUnit, udg_CS_Round, false)
    ModifyHeroStat(bj_HEROSTAT_STR, bj_lastCreatedUnit, bj_MODIFYMETHOD_ADD, udg_CS_TargetPower)
    ModifyHeroStat(bj_HEROSTAT_AGI, bj_lastCreatedUnit, bj_MODIFYMETHOD_ADD, udg_CS_TargetPower)
    ModifyHeroStat(bj_HEROSTAT_INT, bj_lastCreatedUnit, bj_MODIFYMETHOD_ADD, udg_CS_TargetPower)
    IssueTargetOrder( bj_lastCreatedUnit, "attack", gg_unit_H000_0004 )
    udg_CS_TargetUnit = bj_lastCreatedUnit
    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Holy_Heal_Small.mdx")
    DestroyEffect(bj_lastCreatedEffect)
    RemoveLocation(udg_Point)
    SetUnitAnimation(gg_unit_n006_0028, "Death")
    TriggerSleepAction(2.40)
    ShowUnit(gg_unit_n006_0028, false)
endfunction

function InitTrig_Coliseum_Spawn
    gg_trg_Coliseum_Spawn = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Coliseum_Spawn, gg_unit_n006_0028, EVENT_UNIT_SPELL_FINISH)
    TriggerAddCondition(gg_trg_Coliseum_Spawn, Condition(function Trig_Coliseum_Spawn_Conditions))
    TriggerAddAction(gg_trg_Coliseum_Spawn, function Trig_Coliseum_Spawn_Actions)
endfunction
