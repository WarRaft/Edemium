trigger gg_trg_Izurods_Damage = null

function Trig_Izurods_Damage_Actions
    if GetUnitTypeId(udg_DamageEventTarget) == 0x6E30304F then
        udg_RandomNumber = R2I(GetUnitStateSwap(UNIT_STATE_MAX_LIFE, GetTriggerUnit())) * 85
        udg_RandomNumber = udg_RandomNumber / 100
        if GetUnitStateSwap(UNIT_STATE_LIFE, GetTriggerUnit()) <= I2R(udg_RandomNumber) and GetUnitUserData(GetTriggerUnit()) == 70 then
            SetUnitUserData(GetTriggerUnit(), 71)
            UnitRemoveBuffBJ(0x42303045, GetTriggerUnit())
            ResetUnitAnimation(GetTriggerUnit())
            AddSpecialEffectTargetUnitBJ("chest", GetTriggerUnit(), "war3mapImported\\StompRed.mdx")
            DestroyEffectBJ(GetLastCreatedEffectBJ())
        endif
    endif
    if UnitHasBuffBJ(GetTriggerUnit(), 0x42486162) then
        SetUnitManaBJ(GetTriggerUnit(), GetUnitStateSwap(UNIT_STATE_MANA, GetTriggerUnit()) + 10.00)
    endif
endfunction

function InitTrig_Izurods_Damage
    gg_trg_Izurods_Damage = CreateTrigger()
    TriggerRegisterVariableEvent(gg_trg_Izurods_Damage, "udg_DamageModifierEvent", EQUAL, 1.00)
    TriggerAddAction(gg_trg_Izurods_Damage, function Trig_Izurods_Damage_Actions)
endfunction
