trigger gg_trg_Light_Hammer = null

function Trig_Light_Hammer_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit hero = LoadUnitHandle(udg_hash, h, 1)
    integer damage = LoadInteger(udg_hash, h, 2)
    boolean first = LoadBoolean(udg_hash, h, 3)
    integer lvl = GetUnitAbilityLevel(hero, 'A0M8')
    integer newdamage = R2I(GetUnitState(hero, UNIT_STATE_MAX_LIFE) * .01 * lvl)
    if first then
        first = false
        SaveBoolean(udg_hash, h, 3, first)
        TimerStart(t, 1., true, function Trig_Light_Hammer_Periodic_Actions)
    endif
    if damage != newdamage then
        SetAttackAbilityLevel(hero, -damage)
        SetAttackAbilityLevel(hero, newdamage)
        SaveInteger(udg_hash, h, 2, newdamage)
    endif
endfunction

function Trig_Light_Hammer_Actions
    unit hero = GetLearningUnit()
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    integer damage = 0
    boolean first = true
    SaveUnitHandle(udg_hash, h, 1, hero)
    SaveInteger(udg_hash, h, 2, damage)
    SaveBoolean(udg_hash, h, 3, first)
    TimerStart(t, .0, false, function Trig_Light_Hammer_Periodic_Actions)
    AddProgressBar(hero, 235. + 3., .9 + .05, 1., true, false, 'v', $F8, $9A, 0)
endfunction

function Trig_Light_Hammer_Conditions returns boolean
    return GetLearnedSkill() == 'A0M8' and GetUnitAbilityLevel(GetLearningUnit(), 'A0M8') == 1 and GetUnitTypeId(GetLearningUnit()) != 'h00U'
endfunction

function InitTrig_Light_Hammer
    integer index = 0
    gg_trg_Light_Hammer = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Light_Hammer, Player(index), EVENT_PLAYER_HERO_SKILL, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Light_Hammer, Condition(function Trig_Light_Hammer_Conditions))
    TriggerAddAction(gg_trg_Light_Hammer, function Trig_Light_Hammer_Actions)
endfunction
