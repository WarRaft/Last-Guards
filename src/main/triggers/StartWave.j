trigger gg_trg_StartWave = null

function Trig_StartWave_Func007A
    SoundForPlayer(GetEnumPlayer(), 3)
endfunction

function Trig_StartWave_Actions
    DestroyTimerDialog(udg_TimerDialog_Nomera_Volni)
    udg_Is_Fast_Wave_Start_On_Off = false
    udg_Count_Players_Fast_Wave_Start = 0
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 16
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_Is_Player_Fast_Wave_Start[bj_forLoopAIndex] = false
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 5., "Волна №|cFFFF0000" + (I2S(udg_Nomer_samoi_volni) + " |rначалась!!!"))
    ForForce(udg_IGRAET, function Trig_StartWave_Func007A)
    EnableTrigger(gg_trg_go_mochiytb_portal)
    EnableTrigger(gg_trg_Periodic_Rune_Creation)
    StartTimerBJ(udg_Timer_Check_Forkreep_system, false, .0)
    StartTimerBJ(udg_TimerMobsAttackBase, false, .1)
    EnableTrigger(gg_trg_TeleportStuckedCreeps)
    udg_Wave_Progress_for_MultiBoard = 0
    MultiboardSetItemValueBJ(udg_MultiBoard, 3, udg_CountPlayers + 3, "|Cfffed3120|r|cFF969696/|r|Cfffed3129|r")
    MultiboardSetTitleText(udg_MultiBoard, "Последние Стражи" + (" (Волна " + (udg_ColorString[20] + (I2S(udg_Nomer_samoi_volni) + ("|r из " + (udg_ColorString[20] + "10|r)"))))))
    SetDoodadAnimationRect(bj_mapInitialPlayableArea, 'D01A', "Stand Work", false)
    ShowAndFlushAllPlayerDamage(true)
    udg_Temp_Location[1] = GetRectCenter(gg_rct_Portal_3_up_Start)
    PlaySoundAtPointBJ(udg_Game_Sound[$E], 100., udg_Temp_Location[1], .0)
    RemoveLocation(udg_Temp_Location[1])
    udg_Temp_Location[1] = null
    udg_Temp_Location[1] = GetRectCenter(gg_rct_Portal_2_down_right_Start)
    PlaySoundAtPointBJ(udg_Game_Sound[$E], 100., udg_Temp_Location[1], .0)
    RemoveLocation(udg_Temp_Location[1])
    udg_Temp_Location[1] = null
    udg_Temp_Location[1] = GetRectCenter(gg_rct_Portal_1_down_left_Start)
    PlaySoundAtPointBJ(udg_Game_Sound[$E], 100., udg_Temp_Location[1], .0)
    RemoveLocation(udg_Temp_Location[1])
    udg_Temp_Location[1] = null
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = CountPlayersInForceBJ(udg_IGRAET)
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        SetUnitAnimation(udg_Rune_On_Base_Dummy[bj_forLoopAIndex], "Stand Alternate")
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = udg_Arrow_Pointer_Guide_Count
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        DestroyEffect(udg_Arrow_Pointer_Guide_Effect[bj_forLoopAIndex])
        KillUnit(udg_Arrow_Pointer_Guide_Unit[bj_forLoopAIndex])
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    StartTimerBJ(udg_TimerShowAndFlushAllPlayerDmg, false, 10000.)
endfunction

function InitTrig_StartWave
    gg_trg_StartWave = CreateTrigger()
    TriggerRegisterTimerExpireEvent(gg_trg_StartWave, udg_Timer_Nomera_Volni)
    TriggerAddAction(gg_trg_StartWave, function Trig_StartWave_Actions)
endfunction
