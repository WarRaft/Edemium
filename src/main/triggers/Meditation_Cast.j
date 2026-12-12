trigger gg_trg_Meditation_Cast = null

function Trig_Meditation_Cast_Conditions returns boolean
    return GetSpellAbilityId() == 0x41303147
endfunction

function Trig_Meditation_Cast_Actions
    if GetUnitState(GetTriggerUnit(), UNIT_STATE_MANA) == 0.00 then
        CreateTextTagUnitBJ("TRIGSTR_6360", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
        SetTextTagVelocityBJ(bj_lastCreatedTextTag, 45.00, 90.00)
        SetTextTagPermanent(bj_lastCreatedTextTag, false)
        SetTextTagLifespan(bj_lastCreatedTextTag, 1.00)
        SetTextTagFadepoint(bj_lastCreatedTextTag, 0.50)
    else
        udg_MeditationPower = GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true)
        if not IsTriggerEnabled(gg_trg_Combo_Ability_Use) then
            udg_MeditationLogic = true
            AddUnitAnimationProperties(gg_unit_H000_0004, "gold", true)
            SetUnitMoveSpeed(GetTriggerUnit(), 0.00)
            SetUnitTurnSpeed(GetTriggerUnit(), 0.00)
            AddSpecialEffectTargetUnitBJ("origin", GetTriggerUnit(), "Abilities\\Spells\\NightElf\\Tranquility\\TranquilityTarget.mdl")
            udg_MeditationEffect = bj_lastCreatedEffect
            udg_SprintLogic = false
            DisableTrigger(gg_trg_Sprint_Energy)
            EnableTrigger(gg_trg_Meditation_Heal)
            EnableTrigger(gg_trg_Meditation_Turn_Off)
            SetPlayerAbilityAvailable(Player(0), 0x41303555, false)
            SetPlayerAbilityAvailable(Player(0), 0x41303147, false)
            DisableTrigger(gg_trg_Camera_Hero)
            DisableTrigger(gg_trg_Camera_Angle_Increase)
            DisableTrigger(gg_trg_Camera_Angle_Decrease)
            DisableTrigger(gg_trg_Camera_Increase)
            DisableTrigger(gg_trg_Camera_Decrease)
            udg_Point = GetUnitLoc(udg_Arct)
            PanCameraToTimedLocForPlayer(Player(0), udg_Point, 0)
            RemoveLocation(udg_Point)
        else
            CreateTextTagUnitBJ("TRIGSTR_6359", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
            SetTextTagVelocityBJ(bj_lastCreatedTextTag, 45.00, 90.00)
            SetTextTagPermanent(bj_lastCreatedTextTag, false)
            SetTextTagLifespan(bj_lastCreatedTextTag, 1.00)
            SetTextTagFadepoint(bj_lastCreatedTextTag, 0.50)
        endif
    endif
endfunction

function InitTrig_Meditation_Cast
    gg_trg_Meditation_Cast = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Meditation_Cast, gg_unit_H000_0004, EVENT_UNIT_SPELL_CHANNEL)
    TriggerAddCondition(gg_trg_Meditation_Cast, Condition(function Trig_Meditation_Cast_Conditions))
    TriggerAddAction(gg_trg_Meditation_Cast, function Trig_Meditation_Cast_Actions)
endfunction
