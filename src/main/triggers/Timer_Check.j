integer udg_Integer_kreeps_system_check = 0
timer udg_Timer_Hint_About_Fast_Start = null
integer array udg_Bonus_Gold_ChestGold
boolean udg_Fire_Boss_Turn_On = false
trigger gg_trg_Timer_Check = null

function TimerToFunctionDestroy
    timer t2 = GetExpiredTimer()
    integer h2 = GetHandleId(t2)
    timer t = LoadTimerHandle(udg_hash, h2, 1)
    timerdialog td = LoadTimerDialogHandle(udg_hash, h2, 2)
    DestroyTimer(t)
    DestroyTimer(t2)
    DestroyTimerDialog(td)
    FlushChildHashtable(udg_hash, h2)
endfunction

function TimerToFunction takes real time, string s, code funcname
    timer t = CreateTimer()
    timerdialog td
    timer t2 = CreateTimer()
    integer h2 = GetHandleId(t2)
    if s != "" then
        td = CreateTimerDialog(t)
        TimerDialogSetTitle(td, s)
        TimerDialogDisplay(td, true)
        TimerDialogSetTimeColor(td, $FF, 45, 45, 20)
        SaveTimerDialogHandle(udg_hash, h2, 2, td)
    endif
    TimerStart(t, time, false, funcname)
    TimerStart(t2, time + 1., false, function TimerToFunctionDestroy)
    SaveTimerHandle(udg_hash, h2, 1, t)
endfunction

function Trig_Timer_Check_Func002Func001Func001Func001Func001Func001Func001Func002001001001002 returns boolean
    return GetUnitTypeId(GetFilterUnit()) != 'h00U'
endfunction

function Trig_Timer_Check_Func002Func001Func001Func001Func001Func001Func001Func003001001001002 returns boolean
    return GetUnitTypeId(GetFilterUnit()) != 'h00U'
endfunction

function Trig_Timer_Check_Func002Func001Func001Func001Func001Func001Func001Func004001001001002 returns boolean
    return GetBooleanAnd(GetUnitTypeId(GetFilterUnit()) != 'h00U', GetUnitTypeId(GetFilterUnit()) != 'h009')
endfunction

function Trig_Timer_Check_Func002Func001Func001Func001Func001Func001Func001Func034A
    AddHeroXPSwapped(80 + 'x' * udg_Nomer_samoi_volni, udg_herounit[1 + GetPlayerId(GetEnumPlayer())], true)
    SetPlayerStateBJ(GetEnumPlayer(), PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(GetEnumPlayer(), PLAYER_STATE_RESOURCE_GOLD) + ('x' + 80 * udg_Nomer_samoi_volni))
    SoundForPlayer(GetEnumPlayer(), 2)
    if 1 == 0 and UnitHasItemOfTypeBJ(udg_herounit[1 + GetPlayerId(GetEnumPlayer())], 'I00V') then
        if udg_Bonus_Gold_ChestGold[1 + GetPlayerId(GetEnumPlayer())] == 0 then
            udg_Bonus_Gold_ChestGold[1 + GetPlayerId(GetEnumPlayer())] = 60
            SetPlayerStateBJ(GetEnumPlayer(), PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(GetEnumPlayer(), PLAYER_STATE_RESOURCE_GOLD) + udg_Bonus_Gold_ChestGold[1 + GetPlayerId(GetEnumPlayer())])
        else
            udg_Bonus_Gold_ChestGold[1 + GetPlayerId(GetEnumPlayer())] = udg_Bonus_Gold_ChestGold[1 + GetPlayerId(GetEnumPlayer())] + 40
            SetPlayerStateBJ(GetEnumPlayer(), PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(GetEnumPlayer(), PLAYER_STATE_RESOURCE_GOLD) + udg_Bonus_Gold_ChestGold[1 + GetPlayerId(GetEnumPlayer())])
        endif
        CreateTexttag(udg_ColorString[23] + "+" + I2S(udg_Bonus_Gold_ChestGold[GetPlayerId(GetEnumPlayer()) + 1]) + "|r", .031, $FF, GetUnitX(udg_herounit[GetPlayerId(GetEnumPlayer()) + 1]) - 15., GetUnitY(udg_herounit[GetPlayerId(GetEnumPlayer()) + 1]), .0, .0, .04, 4.5)
    endif
endfunction

function Trig_Timer_Check_Func002Func001Func001Func001Func001Func001Func001Func036A
    udg_Temp_Real[1] = GetUnitStateSwap(UNIT_STATE_LIFE, GetEnumUnit())
    SetUnitMaxState(GetEnumUnit(), UNIT_STATE_MAX_LIFE, $AF)
    SetWidgetLife(GetEnumUnit(), udg_Temp_Real[1])
    SetWidgetLife(GetEnumUnit(), GetUnitStateSwap(UNIT_STATE_LIFE, GetEnumUnit()) + (130. + 25. * I2R(udg_Nomer_samoi_volni)))
    SetArmorAbilityLevel(GetEnumUnit(), 4)
endfunction

function Trig_Timer_Check_Actions
    udg_Integer_kreeps_system_check = udg_Integer_kreeps_system_check + 1
    if udg_Integer_kreeps_system_check == 1 then
        udg_number_of_otriad_mobs = udg_number_of_otriad_mobs + 1
        StartTimerBJ(udg_Timer_Check_Forkreep_system, false, udg_Time_Before_Creeps_Spawn * 2.)
    else
        if udg_Integer_kreeps_system_check == 2 then
            udg_number_of_otriad_mobs = udg_number_of_otriad_mobs + 1
            StartTimerBJ(udg_Timer_Check_Forkreep_system, false, udg_Time_Before_Creeps_Spawn * 1.)
        else
            if udg_Integer_kreeps_system_check == 3 then
                udg_number_of_otriad_mobs = udg_number_of_otriad_mobs - 1
                StartTimerBJ(udg_Timer_Check_Forkreep_system, false, udg_Time_Before_Creeps_Spawn * 2.)
            else
                if udg_Integer_kreeps_system_check == 4 then
                    udg_number_of_otriad_mobs = udg_number_of_otriad_mobs + 1
                    StartTimerBJ(udg_Timer_Check_Forkreep_system, false, udg_Time_Before_Creeps_Spawn * 1.)
                else
                    if udg_Integer_kreeps_system_check == 5 then
                        udg_number_of_otriad_mobs = udg_number_of_otriad_mobs - 1
                        StartTimerBJ(udg_Timer_Check_Forkreep_system, false, udg_Time_Before_Creeps_Spawn * 2.)
                    else
                        if udg_Integer_kreeps_system_check == 6 then
                            udg_number_of_otriad_mobs = udg_number_of_otriad_mobs + 2
                            StartTimerBJ(udg_Timer_Check_Forkreep_system, false, udg_Time_Before_Creeps_Spawn * 1.)
                        else
                            if udg_Integer_kreeps_system_check == 7 then
                                PauseTimerBJ(true, udg_TimerMobsAttackBase)
                                loop
                                    exitwhen IsUnitGroupDeadBJ(GetUnitsOfPlayerMatching(Player(9), Condition(function Trig_Timer_Check_Func002Func001Func001Func001Func001Func001Func001Func002001001001002)))
                                    TriggerSleepAction(RMaxBJ(bj_WAIT_FOR_COND_MIN_INTERVAL, 1))
                                endloop
                                loop
                                    exitwhen IsUnitGroupDeadBJ(GetUnitsOfPlayerMatching(Player($A), Condition(function Trig_Timer_Check_Func002Func001Func001Func001Func001Func001Func001Func003001001001002)))
                                    TriggerSleepAction(RMaxBJ(bj_WAIT_FOR_COND_MIN_INTERVAL, 1))
                                endloop
                                loop
                                    exitwhen IsUnitGroupDeadBJ(GetUnitsOfPlayerMatching(Player($B), Condition(function Trig_Timer_Check_Func002Func001Func001Func001Func001Func001Func001Func004001001001002)))
                                    TriggerSleepAction(RMaxBJ(bj_WAIT_FOR_COND_MIN_INTERVAL, 1))
                                endloop
                                udg_Temp_Location[1] = GetRectCenter(gg_rct_Portal_3_up_Start)
                                PlaySoundAtPointBJ(udg_Game_Sound[$F], 100., udg_Temp_Location[1], .0)
                                RemoveLocation(udg_Temp_Location[1])
                                udg_Temp_Location[1] = null
                                udg_Temp_Location[1] = GetRectCenter(gg_rct_Portal_2_down_right_Start)
                                PlaySoundAtPointBJ(udg_Game_Sound[$F], 100., udg_Temp_Location[1], .0)
                                RemoveLocation(udg_Temp_Location[1])
                                udg_Temp_Location[1] = null
                                udg_Temp_Location[1] = GetRectCenter(gg_rct_Portal_1_down_left_Start)
                                PlaySoundAtPointBJ(udg_Game_Sound[$F], 100., udg_Temp_Location[1], .0)
                                RemoveLocation(udg_Temp_Location[1])
                                udg_Temp_Location[1] = null
                                SetAttackAbilityLevel(udg_Dammy_Portal[1], 50)
                                SetAttackAbilityLevel(udg_Dammy_Portal[2], 50)
                                SetAttackAbilityLevel(udg_Dammy_Portal[3], 50)
                                DisableTrigger(gg_trg_TeleportStuckedCreeps)
                                DisableTrigger(gg_trg_go_mochiytb_portal)
                                DisableTrigger(gg_trg_Periodic_Rune_Creation)
                                udg_Arrow_Pointer_Guide_Count = CountPlayersInForceBJ(udg_IGRAET)
                                bj_forLoopAIndex = 1
                                bj_forLoopAIndexEnd = CountPlayersInForceBJ(udg_IGRAET)
                                loop
                                    exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                                    CreateNUnitsAtLoc(1, 'h00U', Player($F), Location(I2R(udg_Arrow_Pointer_Guide_X[bj_forLoopAIndex]), I2R(udg_Arrow_Pointer_Guide_Y[bj_forLoopAIndex])), I2R(udg_Arrow_Pointer_Guide_Angle[bj_forLoopAIndex]))
                                    udg_Arrow_Pointer_Guide_Unit[bj_forLoopAIndex] = bj_lastCreatedUnit
                                    AddSpecialEffectTargetUnitBJ("origin", bj_lastCreatedUnit, "Effects\\Arrow - Chapter Browse - Rotated.mdx")
                                    udg_Arrow_Pointer_Guide_Effect[bj_forLoopAIndex] = bj_lastCreatedEffect
                                    bj_forLoopAIndex = bj_forLoopAIndex + 1
                                endloop
                                bj_forLoopAIndex = 1
                                bj_forLoopAIndexEnd = 9
                                loop
                                    exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                                    SetWidgetLife(udg_herounit[bj_forLoopAIndex], GetUnitStateSwap(UNIT_STATE_MAX_LIFE, udg_herounit[bj_forLoopAIndex]))
                                    SetUnitManaBJ(udg_herounit[bj_forLoopAIndex], GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_herounit[bj_forLoopAIndex]))
                                    bj_forLoopAIndex = bj_forLoopAIndex + 1
                                endloop
                                DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "|cff99ccffВНИМАНИЕ!|r")
                                DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "За успешное прохождение волны герои получают |cFFFFDC00" + (I2S('x' + 80 * udg_Nomer_samoi_volni) + (" золота|r и |cFFFFDC00" + (I2S(80 + 'x' * udg_Nomer_samoi_volni) + " опыта|r!!!"))))
                                ForForce(udg_IGRAET, function Trig_Timer_Check_Func002Func001Func001Func001Func001Func001Func001Func034A)
                                DisplayTextToForce(bj_FORCE_ALL_PLAYERS, "Стражам-заклинателям восстановлено|cff99ccff " + (I2S($82 + 25 * udg_Nomer_samoi_volni) + " |rздоровья. А их защита и максимальный запас здоровье повышены на |cff99ccff4|r и |cff99ccff175|r соответсвенно."))
                                ForGroupBJ(udg_PortalCastersMagi, function Trig_Timer_Check_Func002Func001Func001Func001Func001Func001Func001Func036A)
                                ShowAndFlushAllPlayerDamage(false)
                                udg_Time_Before_Creeps_Spawn = udg_Time_Before_Creeps_Spawn - 1.
                                udg_number_of_otriad_mobs = 0
                                udg_Integer_kreeps_system_check = 0
                                udg_Nomer_samoi_volni = udg_Nomer_samoi_volni + 1
                                SetDoodadAnimationRect(bj_mapInitialPlayableArea, 'D01A', "Stand", false)
                                if udg_Nomer_samoi_volni == 4 or udg_Nomer_samoi_volni == 8 or udg_Nomer_samoi_volni == $A then
                                    TimerToFunction(50., "Дуэли Героев", function Trig_Start_Duel_Actions)
                                else
                                    if udg_Nomer_samoi_volni == 5 then
                                        TimerToFunction(70., "Золотая Поляна", function Trig_Nachalo_Eiti_aren_Actions)
                                    else
                                        if udg_Nomer_samoi_volni == 6 then
                                            TimerToFunction(50., "Битва с Боссом", function Trig_BossStart_Actions)
                                        else
                                            if udg_Nomer_samoi_volni == $B then
                                                TimerToFunction(90., "Битва с Боссом", function Trig_IceBoss_Actions)
                                            else
                                                if udg_Nomer_samoi_volni == 3 then
                                                    TimerToFunction(40., "Битва с Беорнами", function Trig_Start_Beorn_Den_Actions)
                                                else
                                                    StartTimerBJ(udg_Timer_Nomera_Volni, false, 60.)
                                                    if udg_Nomer_samoi_volni == 2 or udg_Nomer_samoi_volni == 7 or (udg_Nomer_samoi_volni == 6 and udg_Fire_Boss_Turn_On == false) then
                                                        StartTimerBJ(udg_Timer_Hint_About_Fast_Start, false, 15.)
                                                    endif
                                                    CreateTimerDialogBJ(udg_Timer_Nomera_Volni, "Волна № |cFFFF0000" + (I2S(udg_Nomer_samoi_volni) + "|r"))
                                                    udg_TimerDialog_Nomera_Volni = bj_lastCreatedTimerDialog
                                                    TimerDialogSetTimeColorBJ(udg_TimerDialog_Nomera_Volni, 'd', 90., 30., 20.)
                                                    udg_Is_Fast_Wave_Start_On_Off = true
                                                endif
                                            endif
                                        endif
                                    endif
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
endfunction

function InitTrig_Timer_Check
    gg_trg_Timer_Check = CreateTrigger()
    TriggerRegisterTimerExpireEvent(gg_trg_Timer_Check, udg_Timer_Check_Forkreep_system)
    TriggerAddAction(gg_trg_Timer_Check, function Trig_Timer_Check_Actions)
endfunction
