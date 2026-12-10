function ShowAndFlushAllPlayerDamage takes boolean flushonly
    real maxtakendamage = .0
    real maxreciveddamage = .0
    player pmaxtakedamage = Player(0)
    player pmaxreceiveddamage = Player(0)
    integer lopa = 0
    real alltakendamage = .0
    real allreceiveddamage = .0
    player p
    real percent = .0
    real time = .0
    if flushonly == false then
        loop
            exitwhen lopa > 8
            alltakendamage = alltakendamage + udg_Player_Taken_Damage_Current[lopa]
            allreceiveddamage = allreceiveddamage + udg_Player_Received_Damage_Current[lopa]
            if udg_Player_Taken_Damage_Current[lopa] > maxtakendamage then
                maxtakendamage = udg_Player_Taken_Damage_Current[lopa]
                pmaxtakedamage = Player(lopa)
            endif
            if udg_Player_Received_Damage_Current[lopa] > maxreciveddamage then
                maxreciveddamage = udg_Player_Received_Damage_Current[lopa]
                pmaxreceiveddamage = Player(lopa)
            endif
            time = 10000. - TimerGetRemaining(udg_TimerShowAndFlushAllPlayerDmg)
            PauseTimer(udg_TimerShowAndFlushAllPlayerDmg)
            lopa = lopa + 1
        endloop
        if IsPlayerInForce(GetLocalPlayer(), bj_FORCE_ALL_PLAYERS) then
            p = GetLocalPlayer()
            DisplayTimedTextToPlayer(p, .0, .0, 20., " ")
            DisplayTimedTextToPlayer(p, .0, .0, 20., "Затраченное Время: |cff00CD00" + SubString(R2S(time), 0, StringLength(R2S(time)) - 2) + "|r секунд")
            DisplayTimedTextToPlayer(p, .0, .0, 20., "Всего урона нанесено: |cff99ccff" + I2S(R2I(alltakendamage)) + "|r урона")
            DisplayTimedTextToPlayer(p, .0, .0, 20., "Всего урона получено: |cff99ccff" + I2S(R2I(allreceiveddamage)) + "|r урона")
            percent = maxtakendamage / alltakendamage * 'd'
            DisplayTimedTextToPlayer(p, .0, .0, 20., "Больше всего нанесено урона: " + udg_ColorString[GetPlayerId(pmaxtakedamage) + 1] + GetPlayerName(pmaxtakedamage) + "|r (|cff99ccff" + I2S(R2I(maxtakendamage)) + "|r урона - |cff99ccff" + SubString(R2S(percent), 0, StringLength(R2S(percent)) - 2) + "%|r )")
            percent = maxreciveddamage / allreceiveddamage * 'd'
            DisplayTimedTextToPlayer(p, .0, .0, 20., "Больше всего урона получено: " + udg_ColorString[GetPlayerId(pmaxreceiveddamage) + 1] + GetPlayerName(pmaxreceiveddamage) + "|r (|cff99ccff" + I2S(R2I(maxreciveddamage)) + "|r урона - |cff99ccff" + SubString(R2S(percent), 0, StringLength(R2S(percent)) - 2) + "%|r )")
            if p != pmaxtakedamage then
                percent = udg_Player_Taken_Damage_Current[GetPlayerId(p)] / alltakendamage * 'd'
                DisplayTimedTextToPlayer(p, .0, .0, 20., "Ваш нанесенный урон: ( |cff99ccff" + I2S(R2I(udg_Player_Taken_Damage_Current[GetPlayerId(p)])) + "|r урона - |cff99ccff" + SubString(R2S(percent), 0, StringLength(R2S(percent)) - 2) + "%|r )")
            endif
            if p != pmaxreceiveddamage then
                percent = udg_Player_Received_Damage_Current[GetPlayerId(p)] / allreceiveddamage * 'd'
                DisplayTimedTextToPlayer(p, .0, .0, 20., "Ваш полученный урон: ( |cff99ccff" + I2S(R2I(udg_Player_Received_Damage_Current[GetPlayerId(p)])) + "|r урона - |cff99ccff" + SubString(R2S(percent), 0, StringLength(R2S(percent)) - 2) + "%|r )")
            endif
        endif
        lopa = 0
    endif
    loop
        exitwhen lopa > 8
        udg_Player_Taken_Damage_Current[lopa] = .0
        udg_Player_Received_Damage_Current[lopa] = .0
        lopa = lopa + 1
    endloop
endfunction
