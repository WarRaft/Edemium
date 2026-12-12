trigger gg_trg_Core_Start_Timer = null

function Trig_Core_Start_Timer_Actions
    ShowUnitHide(gg_unit_h00F_0003)
    StartTimerBJ(udg_CC_Timer, false, 3.00)
    udg_Point = GetUnitLoc(gg_unit_h00F_0003)
    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\CoreCraft.mdx")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\LaserStrike.mdx")
    udg_CC_Effect = GetLastCreatedEffectBJ()
    RemoveLocation(udg_Point)
endfunction

function InitTrig_Core_Start_Timer
    gg_trg_Core_Start_Timer = CreateTrigger()
    TriggerAddAction(gg_trg_Core_Start_Timer, function Trig_Core_Start_Timer_Actions)
endfunction
