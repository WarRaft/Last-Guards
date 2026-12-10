trigger gg_trg_Start_game = null

function Trig_Start_game_Actions
    RemoveAllGuardPositions(Player($B))
    udg_Nomer_samoi_volni = 1
    udg_Time_Before_Creeps_Spawn = 21.
    StartTimerBJ(udg_Timer_Nomera_Volni, false, 180.)
    CreateTimerDialogBJ(bj_lastStartedTimer, "Волна № |cFFFF0000" + (I2S(udg_Nomer_samoi_volni) + "|r"))
    udg_TimerDialog_Nomera_Volni = bj_lastCreatedTimerDialog
    TimerDialogSetTimeColorBJ(udg_TimerDialog_Nomera_Volni, 'd', 90., 30., 20.)
    udg_Is_Fast_Wave_Start_On_Off = true
    udg_Wave_Unit_tape[1] = 'u001'
    udg_Wave_Unit_tape[2] = 'u002'
    udg_Wave_Unit_tape[3] = 'u003'
    udg_Wave_Unit_tape[4] = 'n00K'
    udg_Wave_Unit_tape[5] = 'n00H'
    udg_Wave_Unit_tape[6] = 'n00P'
    udg_Wave_Unit_tape[7] = 'u005'
    udg_Wave_Unit_tape[8] = 'n00O'
    udg_Wave_Unit_tape[9] = 'u006'
    udg_Wave_Unit_tape[$A] = 'u004'
    udg_Wave_Unit_tape[$B] = 'u007'
    udg_Wave_Unit_tape[$C] = 'u008'
    udg_Wave_Unit_tape[$D] = 'u00D'
    udg_Wave_Unit_tape[$E] = 'n00R'
    udg_Wave_Unit_tape[$F] = 'n00U'
    udg_Wave_Unit_tape[16] = 'n00V'
    udg_Wave_Unit_tape[17] = 'u009'
    udg_Wave_Unit_tape[18] = 'u00B'
    udg_Wave_Unit_tape[19] = 'u00A'
    udg_Wave_Unit_tape[20] = 'u00C'
    udg_Wave_Unit_tape[21] = 'u00E'
    udg_Wave_Unit_tape[22] = 'n013'
    udg_Wave_Unit_tape[23] = 'n014'
    udg_Wave_Unit_tape[24] = 'n015'
    udg_Wave_Unit_tape[25] = 'n016'
    udg_Wave_Unit_tape[26] = 'n017'
    udg_Wave_Unit_tape[27] = 'n018'
    udg_Wave_Unit_tape[28] = 'n019'
    udg_Wave_Unit_tape[29] = 'n01A'
    udg_Wave_Unit_tape[30] = 'n01B'
    udg_Wave_Unit_tape[31] = 'n01E'
    udg_Wave_Unit_tape[32] = 'n01C'
    udg_Wave_Unit_tape[33] = 'n003'
    udg_Wave_Unit_tape[34] = 'n00D'
    udg_Wave_Unit_tape[35] = 'n008'
    udg_Wave_Unit_tape[36] = 'n009'
    udg_Wave_Unit_tape[37] = 'n00F'
    udg_Wave_Unit_tape[38] = 'n00I'
    udg_Wave_Unit_tape[39] = 'n00G'
    udg_Wave_Unit_tape[40] = 'n00E'
    TriggerExecute(gg_trg_Init_System_Receiving_Experience_for_Creeps)
    TriggerExecute(gg_trg_Init_System_Receiving_Gold_for_Creeps)
endfunction

function InitTrig_Start_game
    gg_trg_Start_game = CreateTrigger()
    TriggerAddAction(gg_trg_Start_game, function Trig_Start_game_Actions)
endfunction
