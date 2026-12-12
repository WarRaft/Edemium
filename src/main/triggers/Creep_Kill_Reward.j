trigger gg_trg_Creep_Kill_Reward = null

function Trig_Creep_Kill_Reward_Actions
    if GetRandomInt(1, 2) == 1 then
        udg_RandomNumber = GetRandomInt(2, 4)
        udg_RewardDustReal = udg_RewardDustReal + I2R(udg_RandomNumber)
        udg_LightOrbs[1] = udg_LightOrbs[1] + udg_RandomNumber
        udg_LightIterations = udg_LightIterations + udg_RandomNumber
        EnableTrigger(gg_trg_Orbs_Spawn)
    else
        udg_IG_RandomNumber = GetRandomInt(1, 100)
        udg_IG_Point = GetUnitLoc(udg_IG_Monster)
        if udg_IG_RandomNumber <= 85 then
            udg_IG_ItemQuality = 1
            ConditionalTriggerExecute(gg_trg_IG_Generate)
        else
            if GetBooleanAnd(udg_IG_RandomNumber > 85, udg_IG_RandomNumber < 94) then
                udg_IG_ItemQuality = 2
                ConditionalTriggerExecute(gg_trg_IG_Generate)
            else
                udg_IG_ItemQuality = 3
                ConditionalTriggerExecute(gg_trg_IG_Generate)
            endif
        endif
        AddSpecialEffectLocBJ(udg_IG_Point, "war3mapImported\\Holy_Heal_Small.mdx")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
    endif
endfunction

function InitTrig_Creep_Kill_Reward
    gg_trg_Creep_Kill_Reward = CreateTrigger()
    TriggerAddAction(gg_trg_Creep_Kill_Reward, function Trig_Creep_Kill_Reward_Actions)
endfunction
