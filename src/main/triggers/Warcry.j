trigger gg_trg_Warcry = null

function Trig_Warcry_Buff_Removes_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit target = LoadUnitHandle(udg_hash, h, 2)
    integer stuck = LoadInteger(udg_hash, h, 1)
    SetAttackSpeedAbilityLevel(target, -stuck * $A)
    SetArmorAbilityLevel(target, -stuck * 3)
    SetAttackAbilityLevel(target, -stuck * 7)
    if GetUnitAbilityLevel(target, 'A0EY') > 0 then
        SetUnitLifeAndManaRegeneration(target, "life", -(3 * stuck))
        SetHeroStr(target, GetHeroStr(target, false) - $A * stuck, true)
    endif
    SaveInteger(udg_hash, h, 1, 0)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Warcry_Actions
    unit caster = GetSpellAbilityUnit()
    player p = GetOwningPlayer(caster)
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    integer lvl = GetUnitAbilityLevel(caster, 'A0EY') * 2
    integer stuck = 0
    group g = CreateGroup()
    unit Picked
    unit dammi
    timer t
    integer h
    GroupEnumUnitsInRange(g, x, y, 500., null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if IsUnitAlly(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
            t = LoadTimerHandle(udg_hash, GetHandleId(Picked), 59)
            stuck = LoadInteger(udg_hash, GetHandleId(t), 1)
            if t == null then
                t = CreateTimer()
                stuck = 0
                SaveUnitHandle(udg_hash, GetHandleId(t), 2, Picked)
                SaveTimerHandle(udg_hash, GetHandleId(Picked), 59, t)
            endif
            h = GetHandleId(t)
            if stuck < lvl then
                if Picked == caster then
                    SetHeroStr(caster, GetHeroStr(caster, false) + $A, true)
                    SetUnitLifeAndManaRegeneration(caster, "life", 3)
                endif
                SetAttackSpeedAbilityLevel(Picked, $A)
                SetArmorAbilityLevel(Picked, 3)
                SetAttackAbilityLevel(Picked, 7)
                stuck = stuck + 1
                SaveInteger(udg_hash, h, 1, stuck)
            endif
            dammi = CreateUnit(p, 'h00U', x, y, .0)
            UnitApplyTimedLife(dammi, 'BTLF', 1.5)
            UnitAddAbility(dammi, 'A0F0')
            SetUnitAbilityLevel(dammi, 'A0F0', stuck)
            UnitRemoveAbility(Picked, 'B02J')
            IssueTargetOrderById(dammi, $D0085, Picked)
            dammi = null
            TimerStart(t, 10., false, function Trig_Warcry_Buff_Removes_Actions)
            t = null
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Warcry_Conditions returns boolean
    return GetSpellAbilityId() == 'A0EY'
endfunction

function InitTrig_Warcry
    integer index = 0
    gg_trg_Warcry = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Warcry, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Warcry, Condition(function Trig_Warcry_Conditions))
    TriggerAddAction(gg_trg_Warcry, function Trig_Warcry_Actions)
endfunction
