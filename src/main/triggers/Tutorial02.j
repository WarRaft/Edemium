trigger gg_trg_Tutorial02 = null

function Trig_Tutorial02_Actions
    DisableTrigger(gg_trg_Enter_Regions)
    udg_Tutorial[3] = false
    TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, gg_unit_hrif_0000, "TRIGSTR_6555", gg_snd_10F, "TRIGSTR_6556", bj_TIMETYPE_ADD, 0.00, true)
    TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, gg_unit_H000_0004, "TRIGSTR_6557", gg_snd_11F, "TRIGSTR_6558", bj_TIMETYPE_ADD, 0.00, true)
    TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, gg_unit_hrif_0000, "TRIGSTR_6559", gg_snd_12F, "TRIGSTR_6560", bj_TIMETYPE_ADD, 0.00, true)
    EnableTrigger(gg_trg_Enter_Dialog)
    EnableTrigger(gg_trg_Damage_Effects)
    DestroyTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_Tutorial02
    gg_trg_Tutorial02 = CreateTrigger()
    TriggerAddAction(gg_trg_Tutorial02, function Trig_Tutorial02_Actions)
endfunction
