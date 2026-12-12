trigger gg_trg_Abilities_Deactivate = null

function Trig_Abilities_Deactivate_Conditions returns boolean
    return GetSpellAbilityId() == 0x41303649
endfunction

function Trig_Abilities_Deactivate_Actions
    UnitRemoveAbilityBJ(0x41303649, GetTriggerUnit())
    UnitAddAbilityBJ(0x4130364A, udg_Target)
    UnitAddAbilityBJ(0x4130364B, udg_Target)
    UnitAddAbilityBJ(0x4130364C, udg_Target)
    UnitAddAbilityBJ(0x4130364D, udg_Target)
    if udg_AS_Value[GetUnitUserData(udg_Target)] == 1 then
        RemoveDestructable(udg_MagneticField[1])
        DestroyTextTagBJ(udg_AS_TextNumber[1])
        udg_AS_Logic[1] = false
        udg_AS_Effect[1] = 0
    else
        if udg_AS_Value[GetUnitUserData(udg_Target)] == 2 then
            RemoveDestructable(udg_MagneticField[2])
            DestroyTextTagBJ(udg_AS_TextNumber[2])
            udg_AS_Logic[2] = false
            udg_AS_Effect[2] = 0
        else
            if udg_AS_Value[GetUnitUserData(udg_Target)] == 3 then
                RemoveDestructable(udg_MagneticField[3])
                DestroyTextTagBJ(udg_AS_TextNumber[3])
                udg_AS_Logic[3] = false
                udg_AS_Effect[3] = 0
            else
                if udg_AS_Value[GetUnitUserData(udg_Target)] == 4 then
                    RemoveDestructable(udg_MagneticField[4])
                    DestroyTextTagBJ(udg_AS_TextNumber[4])
                    udg_AS_Logic[4] = false
                    udg_AS_Effect[4] = 0
                endif
            endif
        endif
    endif
    udg_AS_Value[GetUnitUserData(udg_Target)] = 0
endfunction

function InitTrig_Abilities_Deactivate
    gg_trg_Abilities_Deactivate = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Abilities_Deactivate, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Abilities_Deactivate, Condition(function Trig_Abilities_Deactivate_Conditions))
    TriggerAddAction(gg_trg_Abilities_Deactivate, function Trig_Abilities_Deactivate_Actions)
endfunction
