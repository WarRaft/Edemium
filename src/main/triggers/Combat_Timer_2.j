trigger gg_trg_Combat_Timer_2 = null

function Trig_Combat_Timer_2_Actions
    UnitRemoveAbilityBJ(0x41303445, udg_Arct)
    DestroyEffectBJ(udg_CO_SweapEffect[1])
    DestroyEffectBJ(udg_CO_SweapEffect[2])
endfunction

function InitTrig_Combat_Timer_2
    gg_trg_Combat_Timer_2 = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Combat_Timer_2, udg_CO_CombatTimer2)
    TriggerAddAction(gg_trg_Combat_Timer_2, function Trig_Combat_Timer_2_Actions)
endfunction
