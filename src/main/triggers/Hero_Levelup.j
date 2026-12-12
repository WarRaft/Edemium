trigger gg_trg_Hero_Levelup = null

function Trig_Hero_Levelup_Actions
    udg_EX_LevelUp = udg_EX_LevelUp + 1
    AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "war3mapImported\\Holy_Retribution.mdx")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    SetUnitManaPercentBJ(GetTriggerUnit(), 100)
    SetUnitLifePercentBJ(GetTriggerUnit(), 100)
endfunction

function InitTrig_Hero_Levelup
    gg_trg_Hero_Levelup = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Hero_Levelup, gg_unit_H000_0004, EVENT_UNIT_HERO_LEVEL)
    TriggerAddAction(gg_trg_Hero_Levelup, function Trig_Hero_Levelup_Actions)
endfunction
