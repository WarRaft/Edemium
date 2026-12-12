trigger gg_trg_Artefactorium_Creep_Kill = null


function Trig_Artefactorium_Creep_Kill_Actions
    GroupAddUnitSimple(GetTriggerUnit(), udg_FadeSystemGroup)
    SaveRealBJ(0.00, udg_FadeUnitKey, StringHashBJ("FadeStart"), udg_FadeSystemHash)
    SaveRealBJ(100.00, udg_FadeUnitKey, StringHashBJ("FadeEnd"), udg_FadeSystemHash)
    SaveRealBJ(2.50, udg_FadeUnitKey, StringHashBJ("FadeSpeed"), udg_FadeSystemHash)
    SaveBooleanBJ(false, udg_FadeUnitKey, StringHashBJ("FadeIn"), udg_FadeSystemHash)
    EnableTrigger(gg_trg_Fade_Loop)
    RemoveUnit(udg_CO_OpportunityUnit[GetUnitUserData(GetDyingUnit())])
    if GetTriggerUnit() == udg_TutorialCreep then
        TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_hrif_0000, "TRIGSTR_4776", gg_snd_6F, "TRIGSTR_4777", bj_TIMETYPE_ADD, 0.00, true)
        EnableTrigger(gg_trg_Artefactorium_Spawn)
        EnableTrigger(gg_trg_Enter_Regions)
        udg_Target = gg_unit_h006_0081
        RemoveDestructable(gg_dest_B003_2936)
        ShowDestructableBJ(true, gg_dest_B00B_1355)
        udg_Point = GetUnitLoc(gg_unit_h006_0081)
        CreateDestructableLoc(0x42303037, udg_Point, 0.00, 0.50, 0)
        RemoveLocation(udg_Point)
        udg_MagneticField[2] = GetLastCreatedDestructable()
        udg_AS_Logic[2] = true
        udg_AS_Value[GetUnitUserData(udg_Target)] = 2
        udg_AS_SeriesNumber = 2
        udg_AS_Effect[udg_AS_SeriesNumber] = 1
        udg_AS_AbilityStudied[1] = 1
        CreateTextTagUnitBJ("TRIGSTR_4780", gg_unit_h006_0081, 0, 15.00, 100, 100, 100, 0)
        udg_AS_TextNumber[2] = GetLastCreatedTextTag()
        UnitRemoveAbilityBJ(0x41303241, gg_unit_h006_0081)
        UnitAddAbilityBJ(0x41303649, gg_unit_h006_0081)
        udg_AS_Points = 300
        MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 1, "Очки навыков: " + I2S(udg_AS_Points))
        TransmissionFromUnitWithNameBJ(GetPlayersAll(), gg_unit_hrif_0000, "TRIGSTR_4778", gg_snd_7F, "TRIGSTR_4779", bj_TIMETYPE_ADD, 0.00, true)
    endif
endfunction

function InitTrig_Artefactorium_Creep_Kill
    gg_trg_Artefactorium_Creep_Kill = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Artefactorium_Creep_Kill, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Artefactorium_Creep_Kill, Condition(function IsTriggerUnitCreep))
    TriggerAddAction(gg_trg_Artefactorium_Creep_Kill, function Trig_Artefactorium_Creep_Kill_Actions)
endfunction
