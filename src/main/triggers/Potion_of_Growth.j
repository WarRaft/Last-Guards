trigger gg_trg_Potion_of_Growth = null

function Trig_Potion_of_Growth_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    integer str = LoadInteger(udg_hash, h, 2)
    integer wait = LoadInteger(udg_hash, h, 3)
    integer wait2 = LoadInteger(udg_hash, h, 4)
    real percent
    if wait > 0 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 3, wait)
        if wait >= $A then
            percent = GetUnitState(caster, UNIT_STATE_LIFE) / GetUnitState(caster, UNIT_STATE_MAX_LIFE)
            SetHeroStr(caster, GetHeroStr(caster, false) + str, true)
            SetUnitState(caster, UNIT_STATE_LIFE, GetUnitState(caster, UNIT_STATE_MAX_LIFE) * percent)
            SetUnitScale(caster, .9 + (20 - wait) * .05, .9 + (20 - wait) * .05, .9 + (20 - wait) * .05)
        endif
    else
        if wait2 == 20 then
            TimerStart(t, .05, true, function Trig_Potion_of_Growth_Periodic_Actions)
        endif
        if wait2 > 0 then
            wait2 = wait2 - 1
            SaveInteger(udg_hash, h, 4, wait2)
            SetUnitScale(caster, 1.4 - (20 - wait2) * .025, 1.4 - (20 - wait2) * .025, 1.4 - (20 - wait2) * .025)
        endif
        if wait2 == 0 then
            percent = GetUnitState(caster, UNIT_STATE_LIFE) / GetUnitState(caster, UNIT_STATE_MAX_LIFE)
            SetHeroStr(caster, GetHeroStr(caster, false) - str * $A, true)
            SetUnitState(caster, UNIT_STATE_LIFE, GetUnitState(caster, UNIT_STATE_MAX_LIFE) * percent)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\NightElf\\ManaBurn\\ManaBurnTarget.mdl", caster, "origin"))
            FlushChildHashtable(udg_hash, h)
            DestroyTimer(t)
        endif
    endif
endfunction

function Trig_Potion_of_Growth_Actions
    unit caster = GetSpellAbilityUnit()
    integer wait = 20
    integer lvl = GetUnitAbilityLevel(caster, 'A0QH')
    integer str = 5 + 5 * lvl
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    PlaySoundBJ(gg_snd_HeroAlchemistYesAttack1)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveInteger(udg_hash, h, 2, str)
    SaveInteger(udg_hash, h, 3, wait)
    SaveInteger(udg_hash, h, 4, 20)
    TimerStart(t, 1., true, function Trig_Potion_of_Growth_Periodic_Actions)
endfunction

function Trig_Potion_of_Growth_Conditions returns boolean
    return GetSpellAbilityId() == 'A0QH'
endfunction

function InitTrig_Potion_of_Growth
    integer index = 0
    gg_trg_Potion_of_Growth = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Potion_of_Growth, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Potion_of_Growth, Condition(function Trig_Potion_of_Growth_Conditions))
    TriggerAddAction(gg_trg_Potion_of_Growth, function Trig_Potion_of_Growth_Actions)
endfunction
