trigger gg_trg_Abilities_Activate = null

function Trig_Abilities_Activate_Conditions returns boolean
    return GetSpellAbilityId() == 0x4130364A or GetSpellAbilityId() == 0x4130364B or GetSpellAbilityId() == 0x4130364C or GetSpellAbilityId() == 0x4130364D
endfunction

function Trig_Abilities_Activate_Actions
    if GetSpellAbilityId() == 0x4130364A then
        if udg_AS_Logic[1] then
            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 5.00, "TRIGSTR_4038")
        else
            RemoveDestructable(udg_MagneticField[1])
            udg_Point = GetUnitLoc(udg_Target)
            CreateDestructableLoc(0x42303037, udg_Point, 0.00, 0.50, 0)
            RemoveLocation(udg_Point)
            udg_MagneticField[1] = bj_lastCreatedDestructable
            udg_AS_Logic[1] = true
            udg_AS_Value[GetUnitUserData(udg_Target)] = 1
            udg_AS_SeriesNumber = 1
            udg_AS_Effect[udg_AS_SeriesNumber] = GetUnitUserData(udg_Target)
            CreateTextTagUnitBJ("TRIGSTR_4056", udg_Target, 0, 15.00, 100, 100, 100, 0)
            udg_AS_TextNumber[1] = bj_lastCreatedTextTag
            ConditionalTriggerExecute(gg_trg_Abilities_Remove)
            TriggerExecute(gg_trg_Abilities_Effect)
        endif
    endif
    if GetSpellAbilityId() == 0x4130364B then
        if udg_AS_Logic[2] then
            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 5.00, "TRIGSTR_4039")
        else
            RemoveDestructable(udg_MagneticField[2])
            udg_Point = GetUnitLoc(udg_Target)
            CreateDestructableLoc(0x42303037, udg_Point, 0.00, 0.50, 0)
            RemoveLocation(udg_Point)
            udg_MagneticField[2] = bj_lastCreatedDestructable
            udg_AS_Logic[2] = true
            udg_AS_Value[GetUnitUserData(udg_Target)] = 2
            udg_AS_SeriesNumber = 2
            udg_AS_Effect[udg_AS_SeriesNumber] = GetUnitUserData(udg_Target)
            CreateTextTagUnitBJ("TRIGSTR_4055", udg_Target, 0, 15.00, 100, 100, 100, 0)
            udg_AS_TextNumber[2] = bj_lastCreatedTextTag
            TriggerExecute(gg_trg_Abilities_Remove)
            TriggerExecute(gg_trg_Abilities_Effect)
        endif
    endif
    if GetSpellAbilityId() == 0x4130364C then
        if udg_AS_Logic[3] then
            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 5.00, "TRIGSTR_4042")
        else
            RemoveDestructable(udg_MagneticField[3])
            udg_Point = GetUnitLoc(udg_Target)
            CreateDestructableLoc(0x42303037, udg_Point, 0.00, 0.50, 0)
            RemoveLocation(udg_Point)
            udg_MagneticField[3] = bj_lastCreatedDestructable
            udg_AS_Logic[3] = true
            udg_AS_Value[GetUnitUserData(udg_Target)] = 3
            udg_AS_SeriesNumber = 3
            udg_AS_Effect[udg_AS_SeriesNumber] = GetUnitUserData(udg_Target)
            CreateTextTagUnitBJ("TRIGSTR_4053", udg_Target, 0, 15.00, 100, 100, 100, 0)
            udg_AS_TextNumber[3] = bj_lastCreatedTextTag
            TriggerExecute(gg_trg_Abilities_Remove)
            TriggerExecute(gg_trg_Abilities_Effect)
        endif
    endif
    if GetSpellAbilityId() == 0x4130364D then
        if udg_AS_Logic[4] then
            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 5.00, "TRIGSTR_4043")
        else
            RemoveDestructable(udg_MagneticField[4])
            udg_Point = GetUnitLoc(udg_Target)
            CreateDestructableLoc(0x42303037, udg_Point, 0.00, 0.50, 0)
            RemoveLocation(udg_Point)
            udg_MagneticField[4] = bj_lastCreatedDestructable
            udg_AS_Logic[4] = true
            udg_AS_Value[GetUnitUserData(udg_Target)] = 4
            udg_AS_SeriesNumber = 4
            udg_AS_Effect[udg_AS_SeriesNumber] = GetUnitUserData(udg_Target)
            CreateTextTagUnitBJ("TRIGSTR_4054", udg_Target, 0, 15.00, 100, 100, 100, 0)
            udg_AS_TextNumber[4] = bj_lastCreatedTextTag
            TriggerExecute(gg_trg_Abilities_Remove)
            TriggerExecute(gg_trg_Abilities_Effect)
        endif
    endif
endfunction

function InitTrig_Abilities_Activate
    gg_trg_Abilities_Activate = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Abilities_Activate, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Abilities_Activate, Condition(function Trig_Abilities_Activate_Conditions))
    TriggerAddAction(gg_trg_Abilities_Activate, function Trig_Abilities_Activate_Actions)
endfunction
