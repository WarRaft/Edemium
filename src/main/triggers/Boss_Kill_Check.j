trigger gg_trg_Boss_Kill_Check = null

function Trig_Boss_Kill_Check_Actions
    udg_QG_Count[5] = udg_QG_Count[5] + 1
    ConditionalTriggerExecute(gg_trg_QG_Change_Text)
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 2.00, "ReplaceableTextures\\CameraMasks\\White_mask.blp", 100.00, 100.00, 100.00, 20.00)
    udg_Point = GetRectCenter(gg_rct_Boss_Zone_1)
    SetTerrainTypeBJ(udg_Point, 0x51647272, -1, 6, 1)
    RemoveLocation(udg_Point)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 5
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_Point = GetRandomLocInRect(gg_rct_Boss_Zone_1)
        SetTerrainTypeBJ(udg_Point, 0x58626C6D, -1, 2, 0)
        RemoveLocation(udg_Point)
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    if udg_EM_BossLevel == gg_unit_h00K_0105 then
        if not udg_EM_Boss[1] then
            udg_EM_Generate = 2
            udg_EM_Boss[1] = true
            ConditionalTriggerExecute(gg_trg_Map_Generate)
        endif
    else
        if udg_EM_BossLevel == gg_unit_h00K_0123 then
            if not udg_EM_Boss[2] then
                udg_EM_Generate = 3
                udg_EM_Boss[2] = true
                ConditionalTriggerExecute(gg_trg_Map_Generate)
            endif
        else
            if not udg_EM_Boss[3] then
                udg_EM_Boss[3] = true
            endif
        endif
    endif
    SetUnitLifePercentBJ(udg_Arct, 100)
    SetUnitManaPercentBJ(udg_Arct, 100)
    udg_RandomNumber = 10 * udg_Difficulty
    udg_LightOrbs[2] = udg_LightOrbs[2] + udg_RandomNumber
    udg_LightIterations = udg_LightIterations + udg_RandomNumber
    EnableTrigger(gg_trg_Orbs_Spawn)
    StopMusicBJ(true)
    DisableTrigger(gg_trg_Boss_II_Channel_Periodic)
    DisableTrigger(gg_trg_Boss_II_Channel_Init)
    UnitAddAbilityBJ(0x4176756C, udg_Arct)
    ConditionalTriggerExecute(gg_trg_Boss_Units_Remove)
endfunction

function InitTrig_Boss_Kill_Check
    gg_trg_Boss_Kill_Check = CreateTrigger()
    TriggerAddAction(gg_trg_Boss_Kill_Check, function Trig_Boss_Kill_Check_Actions)
endfunction
