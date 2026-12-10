trigger gg_trg_Learn_Spell_Rage = null

function Trig_Learn_Spell_Rage_Actions_Timer
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit hero = LoadUnitHandle(udg_hash, h, 1)
    texttag txt = LoadTextTagHandle(udg_hash, h, 2)
    boolean alife = LoadBoolean(udg_hash, h, 3)
    if GetUnitState(hero, UNIT_STATE_LIFE) < .405 and alife then
        alife = false
        SaveBoolean(udg_hash, h, 3, alife)
        SetTextTagVisibility(txt, false)
    endif
    if GetUnitState(hero, UNIT_STATE_LIFE) > .405 and alife == false then
        alife = true
        SaveBoolean(udg_hash, h, 3, alife)
        SetTextTagVisibility(txt, true)
    endif
    if GetUnitState(hero, UNIT_STATE_LIFE) > .405 and alife then
        alife = true
        SaveBoolean(udg_hash, h, 3, alife)
        SetTextTagText(txt, "|cFFF0692D" + I2S(udg_DrenorBugaiRage) + "|r|cFF969696/|r|cFFF0692D" + I2S('}' * GetUnitAbilityLevel(hero, 'A0B2') + 75 * GetUnitAbilityLevel(hero, 'A0AZ')) + "|r", .027)
        SetTextTagPos(txt, GetUnitX(hero) - 40., GetUnitY(hero) + 100., .0)
    endif
endfunction

function Trig_Learn_Spell_Rage_Actions
    integer lvl = GetUnitAbilityLevel(GetLearningUnit(), 'A0B2')
    timer t
    integer h
    texttag txt
    unit hero
    if lvl == 1 then
        udg_GrorTar = GetLearningUnit()
        udg_DrenorBugaiRage = 0
        EnableTrigger(gg_trg_attack_hero_Rage)
        EnableTrigger(gg_trg_kill_hero_Rage)
        EnableTrigger(gg_trg_Timer_Rage)
        EnableTrigger(gg_trg_GrogTarDead)
        t = CreateTimer()
        h = GetHandleId(t)
        txt = CreateTextTag()
        hero = GetLearningUnit()
        SetTextTagText(txt, "|cFFF0692D" + I2S(udg_DrenorBugaiRage) + "|r|cFF969696/|r|cFFF0692D" + I2S('}' * GetUnitAbilityLevel(hero, 'A0B2') + 75 * GetUnitAbilityLevel(hero, 'A0AZ')) + "|r", .027)
        SetTextTagColor(txt, $FF, $FF, $FF, $FF)
        SetTextTagPos(txt, GetUnitX(hero) - 40., GetUnitY(hero) + 50., .0)
        SetTextTagPermanent(txt, true)
        SaveUnitHandle(udg_hash, h, 1, hero)
        SaveTextTagHandle(udg_hash, h, 2, txt)
        SaveBoolean(udg_hash, h, 3, true)
        TimerStart(t, .03, true, function Trig_Learn_Spell_Rage_Actions_Timer)
    endif
endfunction

function Trig_Learn_Spell_Rage_Conditions returns boolean
    return GetUnitAbilityLevel(GetLearningUnit(), 'A0B2') >= 1 and GetUnitTypeId(GetLearningUnit()) != 'h00U' and GetLearnedSkill() == 'A0B2'
endfunction

function InitTrig_Learn_Spell_Rage
    integer index = 0
    gg_trg_Learn_Spell_Rage = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Learn_Spell_Rage, Player(index), EVENT_PLAYER_HERO_SKILL, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Learn_Spell_Rage, Condition(function Trig_Learn_Spell_Rage_Conditions))
    TriggerAddAction(gg_trg_Learn_Spell_Rage, function Trig_Learn_Spell_Rage_Actions)
endfunction
