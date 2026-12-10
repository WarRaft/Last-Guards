trigger gg_trg_FlameSpells = null

function Trig_FlameSpells_Conditions returns boolean
    return GetSpellAbilityId() == 'A05T' or GetSpellAbilityId() == 'A05U'
endfunction

function Trig_FlameSpells_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    real xu = LoadReal(udg_hash, h, 1)
    real yu = LoadReal(udg_hash, h, 2)
    real angle = LoadReal(udg_hash, h, 3)
    integer i = LoadInteger(udg_hash, h, 4)
    unit caster = LoadUnitHandle(udg_hash, h, 5)
    real x = xu + 400 * Cos((angle + i * 'x') * bj_DEGTORAD)
    real y = yu + 400 * Sin((angle + i * 'x') * bj_DEGTORAD)
    unit u
    unit un
    boolean zaniat = LoadBoolean(udg_hash, GetHandleId(caster), $A)
    effect ef = LoadEffectHandle(udg_hash, GetHandleId(caster), $F)
    i = i + 1
    SaveInteger(udg_hash, h, 4, i)
    if i < 4 then
        u = CreateUnit(GetOwningPlayer(caster), 'h00U', xu, yu, .0)
        un = CreateUnit(GetOwningPlayer(caster), 'h00U', xu, yu, .0)
        UnitApplyTimedLife(u, 'BTLF', 2.)
        UnitAddAbility(u, 'A055')
        UnitAddAbility(un, 'A05A')
        SetUnitAbilityLevel(u, 'A055', 1)
        IssuePointOrderById(u, $D0100, x, y)
        IssuePointOrderById(un, $D0208, x, y)
    else
        zaniat = false
        SaveBoolean(udg_hash, GetHandleId(caster), $A, zaniat)
        DestroyTimer(t)
        FlushChildHashtable(udg_hash, h)
        PauseUnit(caster, false)
        UnitRemoveAbility(caster, 'Avul')
        SetUnitAnimation(caster, "stand")
        DestroyEffect(ef)
    endif
endfunction

function Trig_FlameSpells_Actions
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    real x
    real y
    real angle = 0
    integer lop = 0
    location loc
    unit u = GetSpellAbilityUnit()
    effect ef
    if GetSpellAbilityId() == 'A05T' then
        PauseUnit(u, true)
        UnitAddAbility(u, 'Avul')
        ef = AddSpecialEffectTarget("Abilities\\Spells\\Other\\ImmolationRed\\ImmolationRedTarget.mdl", u, "chest")
        SaveEffectHandle(udg_hash, GetHandleId(u), $F, ef)
        SetUnitAnimationByIndex(u, 7)
        SaveReal(udg_hash, h, 1, GetUnitX(u))
        SaveReal(udg_hash, h, 2, GetUnitY(u))
        SaveReal(udg_hash, h, 3, GetUnitFacing(u))
        SaveInteger(udg_hash, h, 4, 0)
        SaveUnitHandle(udg_hash, h, 5, u)
        TimerStart(t, 1., true, function Trig_FlameSpells_Periodic_Actions)
    endif
    if GetSpellAbilityId() == 'A05U' then
        loc = GetSpellTargetLoc()
        x = GetLocationX(loc)
        y = GetLocationY(loc)
        loop
            exitwhen lop > 4
            lop = lop + 1
            CreateUnit(GetOwningPlayer(u), 'n00L', x + $96 * Cos(angle * bj_DEGTORAD), y + $96 * Sin(angle * bj_DEGTORAD), GetUnitFacing(u))
            DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Human\\MarkOfChaos\\MarkOfChaosTarget.mdl", x + $96 * Cos(angle * bj_DEGTORAD), y + $96 * Sin(angle * bj_DEGTORAD)))
            UnitApplyTimedLife(bj_lastCreatedUnit, 'BTLF', GetRandomReal(40., 60.))
            angle = angle + 72
        endloop
        RemoveLocation(loc)
    endif
endfunction

function InitTrig_FlameSpells
    integer index = 0
    gg_trg_FlameSpells = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_FlameSpells, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_FlameSpells, Condition(function Trig_FlameSpells_Conditions))
    TriggerAddAction(gg_trg_FlameSpells, function Trig_FlameSpells_Actions)
endfunction
