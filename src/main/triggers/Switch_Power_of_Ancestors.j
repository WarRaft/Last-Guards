trigger gg_trg_Switch_Power_of_Ancestors = null

function Trig_Switch_Power_of_Ancestors_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    boolean nodestroy = LoadBoolean(udg_hash, h, 2)
    real mana = GetUnitState(caster, UNIT_STATE_MANA)
    group g
    group g2
    unit Picked
    integer lvl
    integer h2
    integer mana2
    effect ef
    if not (mana > 5. and GetUnitState(caster, UNIT_STATE_LIFE) > .0 and nodestroy) then
        if nodestroy then
            h2 = GetHandleId(caster)
            mana2 = LoadInteger(udg_hash, h2, $8A)
            g = LoadGroupHandle(udg_hash, h2, $88)
            g2 = CreateGroup()
            GroupAddUnit(g2, caster)
            GroupAddGroup(g, g2)
            loop
                Picked = FirstOfGroup(g2)
                exitwhen Picked == null
                ef = LoadEffectHandle(udg_hash, GetHandleId(Picked), $89)
                DestroyEffect(ef)
                ef = null
                SaveEffectHandle(udg_hash, GetHandleId(Picked), $89, null)
                if GetUnitAbilityLevel(caster, 'A0OO') > 0 then
                    SetAttackSpeedAbilityLevel(Picked, -LoadInteger(udg_hash, GetHandleId(Picked), $8C))
                endif
                if GetUnitAbilityLevel(caster, 'A0OT') > 0 then
                    SetUnitLifeAndManaRegeneration(Picked, "life", -LoadInteger(udg_hash, GetHandleId(Picked), $8D))
                    SetArmorAbilityLevel(Picked, -LoadInteger(udg_hash, GetHandleId(Picked), $8E))
                endif
                GroupRemoveUnit(g2, Picked)
            endloop
            if GetUnitAbilityLevel(caster, 'A0OO') > 0 then
                lvl = GetUnitAbilityLevel(caster, 'A0OO')
                SetUnitLifeAndManaRegeneration(caster, "mana", mana2)
                UnitRemoveAbility(caster, 'A0OO')
                UnitAddAbility(caster, 'A0OS')
                SetUnitAbilityLevel(caster, 'A0OS', lvl)
                UnitMakeAbilityPermanent(caster, true, 'A0OS')
            endif
            if GetUnitAbilityLevel(caster, 'A0OT') > 0 then
                lvl = GetUnitAbilityLevel(caster, 'A0OT')
                SetUnitLifeAndManaRegeneration(caster, "mana", mana2)
                UnitRemoveAbility(caster, 'A0OT')
                UnitAddAbility(caster, 'A0OR')
                SetUnitAbilityLevel(caster, 'A0OR', lvl)
                UnitMakeAbilityPermanent(caster, true, 'A0OR')
            endif
            DestroyGroup(g2)
        endif
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_Switch_Power_of_Ancestors_Actions
    unit caster = GetSpellAbilityUnit()
    integer id = GetSpellAbilityId()
    integer lvl = GetUnitAbilityLevel(caster, id)
    effect ef
    integer h = GetHandleId(caster)
    group g = LoadGroupHandle(udg_hash, h, $88)
    group g2 = CreateGroup()
    unit Picked
    integer mana = LoadInteger(udg_hash, h, $8A)
    integer nowmana = 3 + lvl * 2
    timer t
    integer attackspeed = $A + $A * lvl
    integer hpregen = 5 + $A * lvl
    integer armor = 3 + 3 * lvl
    boolean switch = false
    boolean switch2 = false
    GroupAddUnit(g2, caster)
    GroupAddGroup(g, g2)
    if id == 'A0OS' then
        UnitRemoveAbility(caster, 'A0OS')
        UnitAddAbility(caster, 'A0OO')
        SetUnitAbilityLevel(caster, 'A0OO', lvl)
        UnitMakeAbilityPermanent(caster, true, 'A0OO')
        if GetUnitAbilityLevel(caster, 'A0OT') > 0 then
            switch2 = true
            SetUnitLifeAndManaRegeneration(caster, "mana", mana)
            UnitRemoveAbility(caster, 'A0OT')
            UnitAddAbility(caster, 'A0OR')
            SetUnitAbilityLevel(caster, 'A0OR', lvl)
            UnitMakeAbilityPermanent(caster, true, 'A0OR')
        endif
        SetUnitLifeAndManaRegeneration(caster, "mana", -nowmana)
        SaveInteger(udg_hash, h, $8A, nowmana)
        t = CreateTimer()
        SaveUnitHandle(udg_hash, GetHandleId(t), 1, caster)
        SaveBoolean(udg_hash, GetHandleId(t), 2, true)
        TimerStart(t, .04, true, function Trig_Switch_Power_of_Ancestors_Move_Actions)
        if LoadTimerHandle(udg_hash, h, $8B) != null then
            FlushChildHashtable(udg_hash, GetHandleId(LoadTimerHandle(udg_hash, h, $8B)))
            DestroyTimer(LoadTimerHandle(udg_hash, h, $8B))
        endif
        SaveTimerHandle(udg_hash, h, $8B, t)
        t = null
        loop
            Picked = FirstOfGroup(g2)
            exitwhen Picked == null
            ef = LoadEffectHandle(udg_hash, GetHandleId(Picked), $89)
            DestroyEffect(ef)
            ef = null
            ef = AddSpecialEffectTarget("Effects\\PyroMissle.mdx", Picked, "chest")
            SaveEffectHandle(udg_hash, GetHandleId(Picked), $89, ef)
            ef = null
            if switch2 then
                SetUnitLifeAndManaRegeneration(Picked, "life", -LoadInteger(udg_hash, GetHandleId(Picked), $8D))
                SetArmorAbilityLevel(Picked, -LoadInteger(udg_hash, GetHandleId(Picked), $8E))
            endif
            SetAttackSpeedAbilityLevel(Picked, attackspeed)
            SaveInteger(udg_hash, GetHandleId(Picked), $8C, attackspeed)
            GroupRemoveUnit(g2, Picked)
        endloop
    endif
    if id == 'A0OO' then
        UnitRemoveAbility(caster, 'A0OO')
        UnitAddAbility(caster, 'A0OS')
        SetUnitAbilityLevel(caster, 'A0OS', lvl)
        UnitMakeAbilityPermanent(caster, true, 'A0OS')
        SetUnitLifeAndManaRegeneration(caster, "mana", mana)
        loop
            Picked = FirstOfGroup(g2)
            exitwhen Picked == null
            ef = LoadEffectHandle(udg_hash, GetHandleId(Picked), $89)
            DestroyEffect(ef)
            ef = null
            SaveEffectHandle(udg_hash, GetHandleId(Picked), $89, null)
            SetAttackSpeedAbilityLevel(Picked, -LoadInteger(udg_hash, GetHandleId(Picked), $8C))
            GroupRemoveUnit(g2, Picked)
        endloop
    endif
    if id == 'A0OR' then
        UnitRemoveAbility(caster, 'A0OR')
        UnitAddAbility(caster, 'A0OT')
        SetUnitAbilityLevel(caster, 'A0OT', lvl)
        UnitMakeAbilityPermanent(caster, true, 'A0OT')
        SetUnitLifeAndManaRegeneration(caster, "mana", -nowmana)
        SaveInteger(udg_hash, h, $8A, nowmana)
        if GetUnitAbilityLevel(caster, 'A0OO') > 0 then
            switch = true
            SetUnitLifeAndManaRegeneration(caster, "mana", mana)
            UnitRemoveAbility(caster, 'A0OO')
            UnitAddAbility(caster, 'A0OS')
            SetUnitAbilityLevel(caster, 'A0OS', lvl)
            UnitMakeAbilityPermanent(caster, true, 'A0OS')
        endif
        t = CreateTimer()
        SaveUnitHandle(udg_hash, GetHandleId(t), 1, caster)
        SaveBoolean(udg_hash, GetHandleId(t), 2, true)
        TimerStart(t, .04, true, function Trig_Switch_Power_of_Ancestors_Move_Actions)
        if LoadTimerHandle(udg_hash, h, $8B) != null then
            FlushChildHashtable(udg_hash, GetHandleId(LoadTimerHandle(udg_hash, h, $8B)))
            DestroyTimer(LoadTimerHandle(udg_hash, h, $8B))
        endif
        SaveTimerHandle(udg_hash, h, $8B, t)
        loop
            Picked = FirstOfGroup(g2)
            exitwhen Picked == null
            ef = LoadEffectHandle(udg_hash, GetHandleId(Picked), $89)
            DestroyEffect(ef)
            ef = null
            if switch then
                SetAttackSpeedAbilityLevel(Picked, -LoadInteger(udg_hash, GetHandleId(Picked), $8C))
            endif
            SetUnitLifeAndManaRegeneration(Picked, "life", hpregen)
            SetArmorAbilityLevel(Picked, armor)
            SaveInteger(udg_hash, GetHandleId(Picked), $8D, hpregen)
            SaveInteger(udg_hash, GetHandleId(Picked), $8E, armor)
            ef = AddSpecialEffectTarget("Effects\\Nebula.mdx", Picked, "origin")
            SaveEffectHandle(udg_hash, GetHandleId(Picked), $89, ef)
            ef = null
            GroupRemoveUnit(g2, Picked)
        endloop
    endif
    if id == 'A0OT' then
        UnitRemoveAbility(caster, 'A0OT')
        UnitAddAbility(caster, 'A0OR')
        SetUnitAbilityLevel(caster, 'A0OR', lvl)
        UnitMakeAbilityPermanent(caster, true, 'A0OR')
        SetUnitLifeAndManaRegeneration(caster, "mana", mana)
        loop
            Picked = FirstOfGroup(g2)
            exitwhen Picked == null
            ef = LoadEffectHandle(udg_hash, GetHandleId(Picked), $89)
            DestroyEffect(ef)
            ef = null
            SaveEffectHandle(udg_hash, GetHandleId(Picked), $89, null)
            SetUnitLifeAndManaRegeneration(Picked, "life", -LoadInteger(udg_hash, GetHandleId(Picked), $8D))
            SetArmorAbilityLevel(Picked, -LoadInteger(udg_hash, GetHandleId(Picked), $8E))
            GroupRemoveUnit(g2, Picked)
        endloop
    endif
    DestroyGroup(g2)
endfunction

function Trig_Switch_Power_of_Ancestors_Conditions returns boolean
    return GetSpellAbilityId() == 'A0OR' or GetSpellAbilityId() == 'A0OS' or GetSpellAbilityId() == 'A0OO' or GetSpellAbilityId() == 'A0OT'
endfunction

function InitTrig_Switch_Power_of_Ancestors
    integer index = 0
    gg_trg_Switch_Power_of_Ancestors = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Switch_Power_of_Ancestors, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Switch_Power_of_Ancestors, Condition(function Trig_Switch_Power_of_Ancestors_Conditions))
    TriggerAddAction(gg_trg_Switch_Power_of_Ancestors, function Trig_Switch_Power_of_Ancestors_Actions)
endfunction
