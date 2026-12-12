real array udg_BE_CDamage
real array udg_BE_CHeal
unit udg_BE_PreloadUnit = null
trigger gg_trg_Effect_8_Config = null

function Trig_Effect_8_Config_Actions
    udg_BE_DummyType = 0x6E303053
    udg_BE_Model = "Abilities\\Weapons\\FaerieDragonMissile\\FaerieDragonMissile.mdl"
    udg_BE_Bounces[1] = 4
    udg_BE_Bounces[2] = 5
    udg_BE_Bounces[3] = 6
    udg_BE_Bounces[4] = 7
    udg_BE_Bounces[5] = 8
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 5
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_BE_SearchAoE[GetForLoopIndexA()] = 400.00
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_BE_CDamage[1] = 0.00
    udg_BE_CHeal[1] = 0.00
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 5
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_BE_DamageAddition[GetForLoopIndexA()] = 3.00
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 5
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_BE_HealAddition[GetForLoopIndexA()] = 0.00
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 5
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_BE_Speed[GetForLoopIndexA()] = 400.00 * 0.03
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 5
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_BE_Height[GetForLoopIndexA()] = 300.00
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_BE_CSizeIncrement = 10.00
    udg_BE_PosSpecialEffect = "war3mapImported\\HolySmiteMissileNew.mdx"
    udg_BE_DamageType = DAMAGE_TYPE_MAGIC
    udg_BE_AttackType = ATTACK_TYPE_NORMAL
    udg_BE_TempPoint = GetRectCenter(GetPlayableMapRect())
    CreateNUnitsAtLoc(1, 0x6E303053, Player(PLAYER_NEUTRAL_PASSIVE), udg_BE_TempPoint, bj_UNIT_FACING)
    udg_BE_PreloadUnit = GetLastCreatedUnit()
    RemoveUnit(GetLastCreatedUnit())
    RemoveLocation(udg_BE_TempPoint)
endfunction

function InitTrig_Effect_8_Config
    gg_trg_Effect_8_Config = CreateTrigger()
    TriggerAddAction(gg_trg_Effect_8_Config, function Trig_Effect_8_Config_Actions)
endfunction
