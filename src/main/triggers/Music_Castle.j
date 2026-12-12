trigger gg_trg_Music_Castle = null

function Trig_Music_Castle_Actions
    StopMusicBJ(false)
    ClearMapMusicBJ()
    udg_RandomNumber = GetRandomInt(1, 4)
    if udg_RandomNumber == 1 then
        PlayMusic("/Edemium/MusicCastle1.mp3")
    else
        if udg_RandomNumber == 2 then
            PlayMusic("/Edemium/MusicCastle2.mp3")
        else
            if udg_RandomNumber == 3 then
                PlayMusic("/Edemium/MusicCastle3.mp3")
            else
                PlayMusic("/Edemium/MusicCastle4.mp3")
            endif
        endif
    endif
endfunction

function InitTrig_Music_Castle
    gg_trg_Music_Castle = CreateTrigger()
    TriggerAddAction(gg_trg_Music_Castle, function Trig_Music_Castle_Actions)
endfunction
