trigger gg_trg_Learn_Ogre_Rage = null

function Trig_Learn_Ogre_Rage_Actions_Timer
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit hero = LoadUnitHandle(udg_hash, h, 1)
    texttag txt = LoadTextTagHandle(udg_hash, h, 2)
    boolean alife = LoadBoolean(udg_hash, h, 3)
    integer hhero = GetHandleId(hero)
    integer hpregenold = LoadInteger(udg_hash, hhero, $AE)
    integer asold = LoadInteger(udg_hash, hhero, $AF)
    integer lvl = GetUnitAbilityLevel(hero, 'A0QG')
    integer hpstack = R2I(((GetUnitState(hero, UNIT_STATE_MAX_LIFE) - GetUnitState(hero, UNIT_STATE_LIFE)) / GetUnitState(hero, UNIT_STATE_MAX_LIFE) + .1) * $A)
    integer hpregennew = (1 + 1 * lvl) * hpstack
    integer asnew = (2 + 3 * lvl) * hpstack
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
        if hpstack >= 6 and LoadBoolean(udg_hash, h, $B0) == false then
            SaveBoolean(udg_hash, h, $B0, true)
            AddUnitAnimationProperties(hero, "Alternate", true)
            PlaySoundBJ(gg_snd_AlchemistChemicalBurst1)
        endif
        if hpstack < 5 and LoadBoolean(udg_hash, h, $B0) then
            SaveBoolean(udg_hash, h, $B0, false)
            AddUnitAnimationProperties(hero, "Alternate", false)
            PlaySoundBJ(gg_snd_AlchemistMorph1)
        endif
        if hpregennew != hpregenold then
            SetUnitLifeAndManaRegeneration(hero, "life", hpregennew - hpregenold)
            SaveInteger(udg_hash, hhero, $AE, hpregennew)
        endif
        if asnew != asold then
            SetAttackSpeedAbilityLevel(hero, asnew - asold)
            SaveInteger(udg_hash, hhero, $AF, asnew)
        endif
        SetTextTagText(txt, "|cff006400" + I2S(hpstack) + "|r|cFF969696/|r|cff00640010|r", .033)
        SetTextTagPos(txt, GetUnitX(hero) - 40., GetUnitY(hero) + 50., .0)
    endif
endfunction

function Trig_Learn_Ogre_Rage_Actions
    integer lvl = GetUnitAbilityLevel(GetLearningUnit(), 'A0QG')
    timer t
    integer h
    texttag txt
    unit hero = GetLearningUnit()
    if lvl == 1 then
        t = CreateTimer()
        h = GetHandleId(t)
        txt = CreateTextTag()
        SetTextTagText(txt, "|cff006400" + I2S(0) + "|r|cFF969696/|r|cff00640010|r", .033)
        SetTextTagColor(txt, $FF, $FF, $FF, $FF)
        SetTextTagPos(txt, GetUnitX(hero) - 40., GetUnitY(hero) + 50., .0)
        SetTextTagPermanent(txt, true)
        SaveUnitHandle(udg_hash, h, 1, hero)
        SaveTextTagHandle(udg_hash, h, 2, txt)
        SaveBoolean(udg_hash, h, 3, true)
        TimerStart(t, .03, true, function Trig_Learn_Ogre_Rage_Actions_Timer)
    endif
endfunction

function Trig_Learn_Ogre_Rage_Conditions returns boolean
    return GetUnitTypeId(GetLearningUnit()) != 'h00U' and GetLearnedSkill() == 'A0QG'
endfunction

function InitTrig_Learn_Ogre_Rage
    integer index = 0
    gg_trg_Learn_Ogre_Rage = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Learn_Ogre_Rage, Player(index), EVENT_PLAYER_HERO_SKILL, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Learn_Ogre_Rage, Condition(function Trig_Learn_Ogre_Rage_Conditions))
    TriggerAddAction(gg_trg_Learn_Ogre_Rage, function Trig_Learn_Ogre_Rage_Actions)
endfunction
