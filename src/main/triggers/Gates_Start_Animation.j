trigger gg_trg_Gates_Start_Animation = null

function Trig_Gates_Start_Animation_Actions
    SetDoodadAnimationRect(bj_mapInitialPlayableArea, 'D01A', "stand alternate", false)
endfunction

function InitTrig_Gates_Start_Animation
    gg_trg_Gates_Start_Animation = CreateTrigger()
    TriggerRegisterTimerEventSingle(gg_trg_Gates_Start_Animation, 2.)
    TriggerAddAction(gg_trg_Gates_Start_Animation, function Trig_Gates_Start_Animation_Actions)
endfunction
