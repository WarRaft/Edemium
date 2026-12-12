trigger gg_trg_Tile_Damage = null

function Trig_Tile_Damage_Actions
    udg_Point = GetUnitLoc(udg_Arct)
    if not UnitHasBuffBJ(udg_Arct, 0x42486473) and GetTerrainTypeBJ(udg_Point) == 0x43706F73 then
        udg_AbilityPower = 15.00
        udg_AbilityPower = udg_AbilityPower * I2R(udg_Difficulty)
        SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) - udg_AbilityPower)
        AddSpecialEffectTargetUnitBJ("chest", udg_Arct, "Abilities\\Weapons\\snapMissile\\snapMissile.mdl")
        DestroyEffect(bj_lastCreatedEffect)
    else
        if GetTerrainTypeBJ(udg_Point) == 0x446C6176 then
            udg_AbilityPower = 25.00
            udg_AbilityPower = udg_AbilityPower * I2R(udg_Difficulty)
            SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) - udg_AbilityPower)
            AddSpecialEffectTargetUnitBJ("chest", udg_Arct, "Abilities\\Weapons\\LavaSpawnMissile\\LavaSpawnMissile.mdl")
            DestroyEffect(bj_lastCreatedEffect)
        endif
    endif
    RemoveLocation(udg_Point)
endfunction

function InitTrig_Tile_Damage
    gg_trg_Tile_Damage = CreateTrigger()
    DisableTrigger(gg_trg_Tile_Damage)
    TriggerRegisterTimerEvent(gg_trg_Tile_Damage, 0.75, true)
    TriggerAddAction(gg_trg_Tile_Damage, function Trig_Tile_Damage_Actions)
endfunction
