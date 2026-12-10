trigger gg_trg_Learn_Marshal_Armor = null

function Trig_Learn_Marshal_Armor_Actions_Timer
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit hero = LoadUnitHandle(udg_hash, h, 1)
    texttag txt = LoadTextTagHandle(udg_hash, h, 2)
    boolean alife = LoadBoolean(udg_hash, h, 3)
    integer stack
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
        stack = LoadInteger(udg_hash, GetHandleId(hero), $99)
        SetTextTagText(txt, "|cFFDCDC32" + I2S(stack) + "|r|cFF969696/|r|cFFDCDC32" + I2S(5 * GetUnitAbilityLevel(hero, 'A0P9')) + "|r", .027)
        SetTextTagPos(txt, GetUnitX(hero) - 40., GetUnitY(hero) + 50., .0)
    endif
endfunction

function Trig_Learn_Marshal_Armor_Actions
    integer lvl = GetUnitAbilityLevel(GetLearningUnit(), 'A0P9')
    timer t
    integer h
    texttag txt
    unit hero = GetLearningUnit()
    integer stack = LoadInteger(udg_hash, GetHandleId(hero), $99)
    if lvl == 1 then
        t = CreateTimer()
        h = GetHandleId(t)
        txt = CreateTextTag()
        SetTextTagText(txt, "|cFFDCDC32" + I2S(stack) + "|r|cFF969696/|r|cFFDCDC32" + I2S(5 * GetUnitAbilityLevel(hero, 'A0P9')) + "|r", .033)
        SetTextTagColor(txt, $FF, $FF, $FF, $FF)
        SetTextTagPos(txt, GetUnitX(hero) - 40., GetUnitY(hero) + 50., .0)
        SetTextTagPermanent(txt, true)
        SaveUnitHandle(udg_hash, h, 1, hero)
        SaveTextTagHandle(udg_hash, h, 2, txt)
        SaveBoolean(udg_hash, h, 3, true)
        TimerStart(t, .03, true, function Trig_Learn_Marshal_Armor_Actions_Timer)
    endif
    //hero = null
endfunction

function Trig_Learn_Marshal_Armor_Conditions returns boolean
    return GetUnitTypeId(GetLearningUnit()) != 'h00U' and GetLearnedSkill() == 'A0P9'
endfunction

function InitTrig_Learn_Marshal_Armor
    integer index = 0
    gg_trg_Learn_Marshal_Armor = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Learn_Marshal_Armor, Player(index), EVENT_PLAYER_HERO_SKILL, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Learn_Marshal_Armor, Condition(function Trig_Learn_Marshal_Armor_Conditions))
    TriggerAddAction(gg_trg_Learn_Marshal_Armor, function Trig_Learn_Marshal_Armor_Actions)
endfunction
