trigger gg_trg_Night_Weather = null

function Trig_Night_Weather_Actions
    RemoveWeatherEffect(udg_Weather[1])
    udg_Temp_Integer[1] = GetRandomInt(1, 5)
    if udg_Temp_Integer[1] == 1 then
        AddWeatherEffectSaveLast(bj_mapInitialPlayableArea, 'RAhr')
        udg_Weather[1] = bj_lastCreatedWeatherEffect
        udg_Boolean_Is_Rain = true
        if true == false then
            StartTimerBJ(udg_Timer_Lightning_Strike_Weather, false, 17. + GetRandomReal(0, 25.))
        endif
    endif
    if udg_Temp_Integer[1] == 2 then
        AddWeatherEffectSaveLast(bj_mapInitialPlayableArea, 'RAlr')
        udg_Weather[1] = bj_lastCreatedWeatherEffect
        udg_Boolean_Is_Rain = true
        if true == false then
            StartTimerBJ(udg_Timer_Lightning_Strike_Weather, false, 17. + GetRandomReal(0, 25.))
        endif
    endif
    if udg_Temp_Integer[1] == 3 or udg_Temp_Integer[1] == 4 or udg_Temp_Integer[1] == 5 then
        AddWeatherEffectSaveLast(bj_mapInitialPlayableArea, 'LRma')
        udg_Weather[1] = bj_lastCreatedWeatherEffect
        udg_Boolean_Is_Rain = false
    endif
    EnableWeatherEffect(udg_Weather[1], true)
endfunction

function InitTrig_Night_Weather
    gg_trg_Night_Weather = CreateTrigger()
    TriggerRegisterGameStateEventTimeOfDay(gg_trg_Night_Weather, EQUAL, 18.)
    TriggerRegisterGameStateEventTimeOfDay(gg_trg_Night_Weather, EQUAL, .0)
    TriggerAddAction(gg_trg_Night_Weather, function Trig_Night_Weather_Actions)
endfunction
