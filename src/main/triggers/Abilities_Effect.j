effect udg_Starfall = null
trigger gg_trg_Abilities_Effect = null

function Trig_Abilities_Effect_Actions
    udg_Point = GetUnitLoc(udg_Target)
    DestroyEffectBJ(udg_Starfall)
    AddSpecialEffectLocBJ(udg_Point, "StarfallTarget.mdx")
    udg_Starfall = GetLastCreatedEffectBJ()
    RemoveLocation(udg_Point)
endfunction

function InitTrig_Abilities_Effect
    gg_trg_Abilities_Effect = CreateTrigger()
    DisableTrigger(gg_trg_Abilities_Effect)
    TriggerAddAction(gg_trg_Abilities_Effect, function Trig_Abilities_Effect_Actions)
endfunction
