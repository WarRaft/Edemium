trigger gg_trg_Edemium_Hero_Dies = null

function Trig_Edemium_Hero_Dies_Actions
    udg_Dead = true
    CinematicFadeBJ(bj_CINEFADETYPE_FADEOUT, 2.50, "ReplaceableTextures\\CameraMasks\\White_mask.blp", 100.00, 100.00, 100.00, 0)
    SetDayNightModels("Environment\\DNC\\DNCLordaeron\\DNCLordaeronTerrain\\DNCLordaeronTerrain.mdl", "Environment\\DNC\\DNCLordaeron\\DNCLordaeronUnit\\DNCLordaeronUnit.mdl")
    DisableTrigger(gg_trg_Escape_Dialog)
    DisableTrigger(gg_trg_Escape_Dialog_Dummy)
    DisableTrigger(gg_trg_Edemor_Check)
    DisableTrigger(gg_trg_Boss_II_Phase_2_Init)
    StopMusicBJ(true)
    RemoveUnit(udg_AS_Effect10Unit)
    udg_AS_Effect10 = false
    AdjustPlayerStateBJ(1, Player(0), PLAYER_STATE_RESOURCE_FOOD_USED)
    SetUnitLifePercentBJ(udg_EM_BossUnit, 100)
    if udg_AS_Effect2 then
        udg_AS_Effect2 = false
        udg_ChanceCrit = udg_ChanceCrit - 10.00
    endif
    if udg_AS_Effect11 then
        udg_AS_Effect11 = false
        udg_ChanceBlock = udg_ChanceBlock - 20.00
        DestroyEffectBJ(udg_AS_Effect11SE)
        SetUnitVertexColorBJ(udg_Arct, 100.00, 100.00, 100, 0)
    endif
    ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_SUB, udg_AS_Effect9Count2)
    ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_SUB, udg_AS_Effect9Count2)
    ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_SUB, udg_AS_Effect9Count2)
    udg_AS_Effect9Count2 = 0
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 24
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_AS_AbilityLVL[GetForLoopIndexA()] = udg_AS_AbilityLVL_Base[GetForLoopIndexA()]
        udg_AS_AbilityEXP[GetForLoopIndexA()] = udg_AS_AbilityEXP_Base[GetForLoopIndexA()]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_AS_AbilityCountLVL = udg_AS_AbilityCountLVL_Base
    udg_AS_Points = udg_AS_Points_Base
    SetHeroLevelBJ(udg_Arct, udg_EX_Level_Base, false)
    SetHeroXP(udg_Arct, udg_EX_Exp_Base, false)
    udg_EX_LevelUp = 0
    if udg_MeditationLogic then
        udg_MeditationLogic = false
        AddUnitAnimationPropertiesBJ(false, "gold", gg_unit_H000_0004)
        SetUnitMoveSpeed(gg_unit_H000_0004, GetUnitDefaultMoveSpeed(gg_unit_H000_0004))
        SetUnitTurnSpeedBJ(gg_unit_H000_0004, 1.00)
        DestroyEffectBJ(udg_MeditationEffect)
        DisableTrigger(gg_trg_Meditation_Heal)
        DisableTrigger(gg_trg_Meditation_Cast)
        DisableTrigger(gg_trg_Meditation_Turn_Off)
    endif
    if udg_SprintLogic then
        udg_SprintLogic = false
        SetUnitMoveSpeed(udg_Arct, GetUnitDefaultMoveSpeed(udg_Arct))
        DisableTrigger(gg_trg_Sprint_Energy)
    endif
    TriggerSleepAction(5.00)
    udg_RewardDustReal = 0.00
    udg_EM_EncounterChance = -4
    udg_EM_Encounter = false
    if udg_ER_Logic then
        udg_ER_Logic = false
        TriggerExecute(gg_trg_Edemor_Exit)
    else
        TriggerExecute(gg_trg_Gen_Exit)
    endif
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 2.50, "ReplaceableTextures\\CameraMasks\\White_mask.blp", 100.00, 100.00, 100.00, 0)
    SetDayNightModels("DNCLordaeronTerrain.mdx", "DNCLordaeronUnit.mdx")
    DisableTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_Edemium_Hero_Dies
    gg_trg_Edemium_Hero_Dies = CreateTrigger()
    DisableTrigger(gg_trg_Edemium_Hero_Dies)
    TriggerRegisterUnitEvent(gg_trg_Edemium_Hero_Dies, gg_unit_H000_0004, EVENT_UNIT_DEATH)
    TriggerAddAction(gg_trg_Edemium_Hero_Dies, function Trig_Edemium_Hero_Dies_Actions)
endfunction
