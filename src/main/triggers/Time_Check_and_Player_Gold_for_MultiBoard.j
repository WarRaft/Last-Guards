integer udg_Time_second = 0
integer udg_Time_minuts = 0
integer udg_Time_hours = 0
trigger gg_trg_Time_Check_and_Player_Gold_for_MultiBoard = null

function Trig_Time_Check_and_Player_Gold_for_MultiBoard_Func005A
    MultiboardSetItemValueBJ(udg_MultiBoard, 7, udg_PlayerNumberInMB[1 + GetPlayerId(GetEnumPlayer())], udg_ColorString[23] + (I2S(GetPlayerState(GetEnumPlayer(), PLAYER_STATE_RESOURCE_GOLD)) + "|r"))
endfunction

function Trig_Time_Check_and_Player_Gold_for_MultiBoard_Actions
    udg_Time_second = udg_Time_second + 1
    if udg_Time_second >= 60 then
        udg_Time_minuts = udg_Time_minuts + 1
        udg_Time_second = 0
    endif
    if udg_Time_minuts >= 60 then
        udg_Time_hours = udg_Time_hours + 1
        udg_Time_minuts = 0
    endif
    if udg_Time_hours > 0 then
        MultiboardSetItemValueBJ(udg_MultiBoard, 3, udg_CountPlayers + 2, "|cff00CD00" + (I2S(udg_Time_hours) + ":") + (I2S(udg_Time_minuts) + (":" + (I2S(udg_Time_second) + "|r"))))
    else
        MultiboardSetItemValueBJ(udg_MultiBoard, 3, udg_CountPlayers + 2, "|cff00CD00" + (I2S(udg_Time_minuts) + (":" + (I2S(udg_Time_second) + "|r"))))
    endif
    ForForce(udg_Players_Ally_Group, function Trig_Time_Check_and_Player_Gold_for_MultiBoard_Func005A)
endfunction

function InitTrig_Time_Check_and_Player_Gold_for_MultiBoard
    gg_trg_Time_Check_and_Player_Gold_for_MultiBoard = CreateTrigger()
    TriggerRegisterTimerEventPeriodic(gg_trg_Time_Check_and_Player_Gold_for_MultiBoard, 1.)
    TriggerAddAction(gg_trg_Time_Check_and_Player_Gold_for_MultiBoard, function Trig_Time_Check_and_Player_Gold_for_MultiBoard_Actions)
endfunction
