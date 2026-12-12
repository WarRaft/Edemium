trigger gg_trg_CodeGen_Save_3 = null

function Trig_CodeGen_Save_3_Func007A
    udg_EM_LevelCV[R2I(GetUnitState(GetEnumUnit(), UNIT_STATE_LIFE))] = GetUnitUserData(GetEnumUnit())
endfunction

function Trig_CodeGen_Save_3_Actions
    udg_SaveCount = 0
    udg_Hero = gg_unit_H000_0004
    udg_Save[udg_SaveCount] = CodeGen_ConvertUnit(GetUnitTypeId(udg_Hero))
    udg_UnitGroup = GetUnitsInRectMatching(gg_rct_Tier_3_Camera, null)
    ForGroupBJ(udg_UnitGroup, function Trig_CodeGen_Save_3_Func007A)
    DestroyGroup(udg_UnitGroup)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 60
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_SaveCount = udg_SaveCount + 1
        udg_Save[udg_SaveCount] = udg_EM_LevelCV[bj_forLoopAIndex]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_Code = CodeGen_Compile()
    Preload("\")\ncall SetPlayerName(Player(15),\"" + udg_Code + "\")\ncall ExecuteFunc(\"Load3\")\n//")
    PreloadGenEnd("Edemium\\Save3.txt")
    ConditionalTriggerExecute(gg_trg_CodeGen_Save_4)
endfunction

function InitTrig_CodeGen_Save_3
    gg_trg_CodeGen_Save_3 = CreateTrigger()
    TriggerAddAction(gg_trg_CodeGen_Save_3, function Trig_CodeGen_Save_3_Actions)
endfunction
