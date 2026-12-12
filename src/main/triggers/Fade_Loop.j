boolean udg_TempBool = false
trigger gg_trg_Fade_Loop = null

function Trig_Fade_Loop_Func001A
    udg_TempUnit = GetEnumUnit()
    udg_FadeUnitKey = GetHandleId(udg_TempUnit)
    udg_TempBool = LoadBooleanBJ(udg_FadeUnitKey, StringHashBJ("FadeIn"), udg_FadeSystemHash)
    SetUnitVertexColorBJ(udg_TempUnit, 100.00, 100.00, 100.00, LoadRealBJ(udg_FadeUnitKey, StringHashBJ("FadeStart"), udg_FadeSystemHash))
    if udg_TempBool then
        SaveRealBJ(LoadRealBJ(udg_FadeUnitKey, StringHashBJ("FadeStart"), udg_FadeSystemHash) - LoadRealBJ(udg_FadeUnitKey, StringHashBJ("FadeSpeed"), udg_FadeSystemHash), udg_FadeUnitKey, StringHashBJ("FadeStart"), udg_FadeSystemHash)
    else
        SaveRealBJ(LoadRealBJ(udg_FadeUnitKey, StringHashBJ("FadeStart"), udg_FadeSystemHash) + LoadRealBJ(udg_FadeUnitKey, StringHashBJ("FadeSpeed"), udg_FadeSystemHash), udg_FadeUnitKey, StringHashBJ("FadeStart"), udg_FadeSystemHash)
    endif
    if GetBooleanOr(GetBooleanAnd(udg_TempBool, LoadRealBJ(udg_FadeUnitKey, StringHashBJ("FadeStart"), udg_FadeSystemHash) <= LoadRealBJ(udg_FadeUnitKey, StringHashBJ("FadeEnd"), udg_FadeSystemHash)), GetBooleanAnd(not udg_TempBool, LoadRealBJ(udg_FadeUnitKey, StringHashBJ("FadeStart"), udg_FadeSystemHash) >= LoadRealBJ(udg_FadeUnitKey, StringHashBJ("FadeEnd"), udg_FadeSystemHash))) then
        GroupRemoveUnitSimple(udg_TempUnit, udg_FadeSystemGroup)
        RemoveUnit(udg_TempUnit)
        FlushChildHashtableBJ(udg_FadeUnitKey, udg_FadeSystemHash)
    endif
endfunction

function Trig_Fade_Loop_Actions
    ForGroupBJ(udg_FadeSystemGroup, function Trig_Fade_Loop_Func001A)
    if CountUnitsInGroup(udg_FadeSystemGroup) == 0 then
        DisableTrigger(GetTriggeringTrigger())
    endif
endfunction

function InitTrig_Fade_Loop
    gg_trg_Fade_Loop = CreateTrigger()
    DisableTrigger(gg_trg_Fade_Loop)
    TriggerRegisterTimerEventPeriodic(gg_trg_Fade_Loop, 0.05)
    TriggerAddAction(gg_trg_Fade_Loop, function Trig_Fade_Loop_Actions)
endfunction
