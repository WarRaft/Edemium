trigger gg_trg_Combat_Start = null

function Trig_Combat_Start_Actions
    if not udg_Combat and udg_ART[20] > 0 then
        udg_Point = GetUnitLoc(udg_Arct)
        udg_Point2 = PolarProjectionBJ(udg_Point, 200.00, GetRandomDirectionDeg())
        CreateNUnitsAtLoc(1, 0x48303053, Player(1), udg_Point2, bj_UNIT_FACING)
        UnitApplyTimedLifeBJ(15.00, 0x42544C46, GetLastCreatedUnit())
        SetHeroLevelBJ(GetLastCreatedUnit(), udg_ART[20], false)
        SuspendHeroXPBJ(false, GetLastCreatedUnit())
        AddSpecialEffectTargetUnitBJ("origin", GetLastCreatedUnit(), "war3mapImported\\Flash.mdx")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        SetUnitVertexColorBJ(GetLastCreatedUnit(), 100, 100, 100, 40.00)
        RemoveLocation(udg_Point)
        RemoveLocation(udg_Point2)
    endif
    udg_Combat = true
    StartTimerBJ(udg_CO_CombatTimer, false, 6.50)
    EnableTrigger(gg_trg_Combo_Ability_Use)
endfunction

function InitTrig_Combat_Start
    gg_trg_Combat_Start = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Combat_Start, gg_unit_H000_0004, EVENT_UNIT_ATTACKED)
    TriggerAddAction(gg_trg_Combat_Start, function Trig_Combat_Start_Actions)
endfunction
