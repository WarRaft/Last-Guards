trigger gg_trg_Save_Sounds = null

function Trig_Save_Sounds_Actions
    udg_Game_Sound[1] = CreateSoundFromLabel("Hint", false, false, false, $A, $A)
    udg_Game_Sound[2] = CreateSoundFromLabel("GoodJob", false, false, false, $A, $A)
    udg_Game_Sound[3] = CreateSoundFromLabel("Warning", false, false, false, $A, $A)
    udg_Game_Sound[4] = CreateSoundFromLabel("ClanInvitation", false, false, false, $A, $A)
    udg_Game_Sound[5] = CreateSoundFromLabel("NewTournament", false, false, false, $A, $A)
    udg_Game_Sound[6] = CreateSoundFromLabel("ArrangedTeamInvitation", false, false, false, $A, $A)
    udg_Game_Sound[7] = CreateSoundFromLabel("GameFound", false, false, false, $A, $A)
    udg_Game_Sound[8] = gg_snd_HeroStep1
    udg_Game_Sound[$B] = gg_snd_HeroStep2
    udg_Game_Sound[$A] = gg_snd_HeroStep3
    udg_Game_Sound[$B] = gg_snd_HeroStep4
    udg_Game_Sound[$C] = gg_snd_KnightInventoryFull1
    udg_Game_Sound[$D] = gg_snd_KnightNoGold1
    udg_Game_Sound[$E] = CreateSoundFromLabel("ShimmeringPortalBirth", false, false, false, $A, $A)
    udg_Game_Sound[$F] = CreateSoundFromLabel("ShimmeringPortalDeath", false, false, false, $A, $A)
    udg_Game_Sound[16] = CreateSoundFromLabel("ShimmeringPortalEntrance", false, false, false, $A, $A)
    udg_Game_Sound[18] = CreateSoundFromLabel("Tranquility", false, false, false, $A, $A)
    udg_Game_Sound[19] = CreateSoundFromLabel("AlchemistChemicalBurst1", false, false, false, $A, $A)
    udg_Game_Sound[20] = CreateSoundFromLabel("AlchemistMorph1", false, false, false, $A, $A)
endfunction

function InitTrig_Save_Sounds
    gg_trg_Save_Sounds = CreateTrigger()
    TriggerRegisterTimerEvent(gg_trg_Save_Sounds, 5., false)
    TriggerAddAction(gg_trg_Save_Sounds, function Trig_Save_Sounds_Actions)
endfunction
