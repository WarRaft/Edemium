trigger gg_trg_Trap_Effect = null

function Trig_Trap_Effect_Conditions returns boolean
    return GetUnitTypeId(GetTriggerUnit()) == 0x68303039 and GetSpellAbilityId() == 0x4130344C
endfunction

function Trig_Trap_Effect_Actions
    udg_Point = GetUnitLoc(GetTriggerUnit())
    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Thunder Slam.mdx")
    DestroyEffect(bj_lastCreatedEffect)
    RemoveLocation(udg_Point)
endfunction

function InitTrig_Trap_Effect
    gg_trg_Trap_Effect = CreateTrigger()
    TriggerRegisterPlayerUnitEvent(gg_trg_Trap_Effect, Player(11), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
    TriggerAddCondition(gg_trg_Trap_Effect, Condition(function Trig_Trap_Effect_Conditions))
    TriggerAddAction(gg_trg_Trap_Effect, function Trig_Trap_Effect_Actions)
endfunction
