trigger gg_trg_Talent_Kill = null

function Trig_Talent_Kill_Conditions returns boolean
    return GetOwningPlayer(GetTriggerUnit()) == Player(11) and GetUnitTypeId(GetTriggerUnit()) != 0x68303039 and GetUnitTypeId(GetTriggerUnit()) != 0x68303133 and GetUnitTypeId(GetTriggerUnit()) != 0x68303134 and GetUnitTypeId(GetTriggerUnit()) != 0x7567686F and GetUnitTypeId(GetTriggerUnit()) != 0x6F737031 and GetUnitTypeId(GetTriggerUnit()) != 0x6E303039
endfunction

function Trig_Talent_Kill_Actions
    if udg_ART[4] > 0 then
        udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_LIFE, udg_Arct) * (2.00 * I2R(udg_ART[4]))
        udg_AbilityPower = udg_AbilityPower / 100.00
        AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "Abilities\\Spells\\Undead\\VampiricAura\\VampiricAuraTarget.mdl")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + udg_AbilityPower)
    endif
    if udg_ART[5] > 0 then
        if GetRandomInt(1, 100) <= 3 * udg_ART[5] then
            udg_AS_SeriesNumber = GetRandomInt(1, 4)
            ConditionalTriggerExecute(gg_trg_Abilities_Effects)
        endif
    endif
endfunction

function InitTrig_Talent_Kill
    gg_trg_Talent_Kill = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Talent_Kill, EVENT_PLAYER_UNIT_DEATH)
    TriggerAddCondition(gg_trg_Talent_Kill, Condition(function Trig_Talent_Kill_Conditions))
    TriggerAddAction(gg_trg_Talent_Kill, function Trig_Talent_Kill_Actions)
endfunction
