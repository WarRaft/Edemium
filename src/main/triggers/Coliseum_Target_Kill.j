trigger gg_trg_Coliseum_Target_Kill = null

function Trig_Coliseum_Target_Kill_Conditions returns boolean
    return GetTriggerUnit() == udg_CS_TargetUnit
endfunction

function Trig_Coliseum_Target_Kill_Actions
    udg_CS_Bool = false
    udg_CS_Reward = udg_CS_Reward * 2
    udg_CS_RewardReal = udg_CS_RewardReal * 2.00
    udg_CS_TargetPower = udg_CS_TargetPower + 15
    udg_CS_Round = udg_CS_Round + 1
    udg_QG_Count[1] = udg_QG_Count[1] + 1
    DisplayTimedTextToForce(GetPlayersAll(), 30.00, "Текущая награда: |cFFFFFF89" + (I2S(udg_CS_Reward) + " |rСвета."))
    StartTimerBJ(udg_CS_Timer, false, 1.50)
    UnitAddAbilityBJ(0x41303644, gg_unit_n006_0028)
    UnitAddAbilityBJ(0x41303643, gg_unit_n006_0028)
    udg_CS_KeeperBool = false
    SetUnitLifePercentBJ(udg_Arct, 100)
    AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "Abilities\\Spells\\Human\\Resurrect\\ResurrectTarget.mdl")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
endfunction

function InitTrig_Coliseum_Target_Kill
    gg_trg_Coliseum_Target_Kill = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Coliseum_Target_Kill, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Coliseum_Target_Kill, Condition(function Trig_Coliseum_Target_Kill_Conditions))
    TriggerAddAction(gg_trg_Coliseum_Target_Kill, function Trig_Coliseum_Target_Kill_Actions)
endfunction
