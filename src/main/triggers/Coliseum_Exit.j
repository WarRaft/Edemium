trigger gg_trg_Coliseum_Exit = null

function Trig_Coliseum_Exit_Conditions returns boolean
    return GetSpellAbilityId() == 0x41303644
endfunction


function Trig_Coliseum_Exit_Actions
    EnableTrigger(gg_trg_Escape_Dialog_Dummy)
    EnableTrigger(gg_trg_Escape_Dialog)
    udg_CS_Bool = false
    ClearTextMessagesBJ(bj_FORCE_ALL_PLAYERS)
    AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "war3mapImported\\Holy_Heal.mdx")
    DestroyEffect(bj_lastCreatedEffect)
    udg_CS_RewardReal = udg_CS_RewardReal * udg_EX_Rate
    AdjustPlayerStateBJ(R2I(udg_CS_RewardReal), Player(0), PLAYER_STATE_RESOURCE_GOLD)
    udg_CS_Reward = R2I(udg_CS_RewardReal)
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 5.00, "Получено: |cFFFFFF89" + (I2S(udg_CS_Reward) + " |rСвета."))
    UnitRemoveAbility(GetTriggerUnit(), 0x41303643)
    UnitRemoveAbility(GetTriggerUnit(), GetSpellAbilityId())
    EnumItemsInRect(gg_rct_Coliseum, null, function RemoveEnumItem)
endfunction

function InitTrig_Coliseum_Exit
    gg_trg_Coliseum_Exit = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Coliseum_Exit, gg_unit_n006_0028, EVENT_UNIT_SPELL_FINISH)
    TriggerAddCondition(gg_trg_Coliseum_Exit, Condition(function Trig_Coliseum_Exit_Conditions))
    TriggerAddAction(gg_trg_Coliseum_Exit, function Trig_Coliseum_Exit_Actions)
endfunction
