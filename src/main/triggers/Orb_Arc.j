boolean udg_JDA_Collusion = false
trigger gg_trg_Orb_Arc = null

function Trig_Orb_Arc_Conditions returns boolean
    return GetSpellAbilityId() == 0x4130334A
endfunction

function Trig_Orb_Arc_Actions
    udg_JDA_JumpHigh_Distance = 0.60
    udg_JDA_Collusion = true
    udg_JDA_TargetPoint = GetSpellTargetLoc()
    udg_JDA_Unit = GetTriggerUnit()
    udg_JDA_Speed = 9.00
    udg_JDA_Animation = "walk"
    udg_JDA_AnimationSpeed = 0.60
    ConditionalTriggerExecute(gg_trg_Orbs_System_1)
endfunction

function InitTrig_Orb_Arc
    gg_trg_Orb_Arc = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Orb_Arc, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Orb_Arc, Condition(function Trig_Orb_Arc_Conditions))
    TriggerAddAction(gg_trg_Orb_Arc, function Trig_Orb_Arc_Actions)
endfunction
