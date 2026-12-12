trigger gg_trg_Trees_Specialeffects = null

function Trig_Trees_Specialeffects_Actions
    TriggerSleepAction(0.05)
    AddSpecialEffectTargetUnitBJ("chest", gg_unit_h001_0037, "Stomp.mdx")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
endfunction

function InitTrig_Trees_Specialeffects
    gg_trg_Trees_Specialeffects = CreateTrigger()
    TriggerAddAction(gg_trg_Trees_Specialeffects, function Trig_Trees_Specialeffects_Actions)
endfunction
