trigger gg_trg_Release_of_Arrows = null

function Trig_Release_of_Arrows_periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 20)
    integer count = LoadInteger(udg_hash, h, 21)
    real damage = LoadReal(udg_hash, h, 22)
    integer check = LoadInteger(udg_hash, h, 23)
    integer abiltype = LoadInteger(udg_hash, h, 24)
    group gdamage = LoadGroupHandle(udg_hash, h, 25)
    player p = GetOwningPlayer(caster)
    integer lvl = GetUnitAbilityLevel(caster, 'A0EH')
    unit arrow
    real ax
    real ay
    real face
    integer lop = 0
    effect ef
    unit dammi
    string sef
    string order
    integer rawcode
    group g = CreateGroup()
    group gr = CreateGroup()
    unit Picked
    if check < 25 then
        check = check + 1
        SaveInteger(udg_hash, h, 23, check)
        if abiltype == 1 then
            sef = "Abilities\\Weapons\\RedDragonBreath\\RedDragonMissile.mdl"
            rawcode = 'A0EM'
            order = "acidbomb"
        endif
        if abiltype == 2 then
            sef = "Abilities\\Weapons\\FrostWyrmMissile\\FrostWyrmMissile.mdl"
            rawcode = 'A0EI'
            order = "slow"
        endif
        if abiltype == 3 then
            sef = "Abilities\\Spells\\Undead\\OrbOfDeath\\AnnihilationMissile.mdl"
            rawcode = 'A0EJ'
            order = "innerfire"
        endif
        loop
            exitwhen lop >= count
            arrow = LoadUnitHandle(udg_hash, h, lop)
            face = GetUnitFacing(arrow)
            ax = GetUnitX(arrow) + 36. * Cos(face * bj_DEGTORAD)
            ay = GetUnitY(arrow) + 36. * Sin(face * bj_DEGTORAD)
            if IsTerrainPathable(ax, ay, PATHING_TYPE_FLYABILITY) == false then
                SetUnitPosition(arrow, ax, ay)
                GroupEnumUnitsInRange(g, ax, ay, 100., null)
                loop
                    Picked = FirstOfGroup(g)
                    exitwhen Picked == null
                    if IsUnitEnemy(Picked, p) and IsUnitInGroup(Picked, gdamage) == false and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
                        GroupAddUnit(gdamage, Picked)
                        GroupAddUnit(gr, Picked)
                    endif
                    GroupRemoveUnit(g, Picked)
                endloop
                Picked = null
            endif
            arrow = null
            lop = lop + 1
        endloop
        loop
            Picked = FirstOfGroup(gr)
            exitwhen Picked == null
            dammi = CreateUnit(p, 'h00U', ax, ay, .0)
            UnitApplyTimedLife(dammi, 'BTLF', .34)
            UnitAddAbility(dammi, rawcode)
            SetUnitAbilityLevel(dammi, rawcode, lvl)
            IssueTargetOrder(dammi, order, Picked)
            UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            DestroyEffect(AddSpecialEffectTarget(sef, Picked, "chest"))
            dammi = null
            GroupRemoveUnit(gr, Picked)
        endloop
    else
        loop
            exitwhen lop >= count
            arrow = LoadUnitHandle(udg_hash, h, lop)
            ef = LoadEffectHandle(udg_hash, h, $A + lop)
            KillUnit(arrow)
            DestroyEffect(ef)
            arrow = null
            ef = null
            lop = lop + 1
        endloop
        GroupClear(gdamage)
        DestroyGroup(gdamage)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    GroupClear(g)
    DestroyGroup(g)
    GroupClear(gr)
    DestroyGroup(gr)
endfunction

function Trig_Release_of_Arrows_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    unit target = GetSpellTargetUnit()
    real tx
    real ty
    location loc
    real angle
    player p = GetOwningPlayer(caster)
    integer abilityid = GetSpellAbilityId()
    integer abiltype
    integer count = GetUnitAbilityLevel(caster, GetSpellAbilityId()) + 2
    integer lop = 0
    real damage = count * 25. - 35.
    integer lvlult = GetUnitAbilityLevel(caster, 'A0EP')
    unit arrow
    integer check = 0
    effect ef
    string s
    group gdamage = CreateGroup()
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    boolean perekluchatelangle = false
    integer counterangle = 0
    integer hcaster = GetHandleId(caster)
    integer agility
    integer bonus
    if lvlult > 0 then
        damage = damage * (1. + .15 * GetUnitAbilityLevel(caster, 'A0EP') + .05)
    endif
    if target == null then
        loc = GetSpellTargetLoc()
        tx = GetLocationX(loc)
        ty = GetLocationY(loc)
    else
        tx = GetUnitX(target)
        ty = GetUnitY(target)
    endif
    angle = bj_RADTODEG * Atan2(ty - y, tx - x)
    if target == caster then
        angle = GetUnitFacing(caster)
    endif
    if count - count / 2 * 2 == 0 then
        angle = angle + 6.
    endif
    if abilityid == 'A0EK' then
        abiltype = 1
        s = "Abilities\\Weapons\\SearingArrow\\SearingArrowMissile.mdl"
    endif
    if abilityid == 'A0EL' then
        abiltype = 2
        s = "Abilities\\Weapons\\ColdArrow\\ColdArrowMissile.mdl"
    endif
    if abilityid == 'A0EG' then
        abiltype = 3
        s = "Abilities\\Spells\\Other\\BlackArrow\\BlackArrowMissile.mdl"
    endif
    loop
        exitwhen lop >= count
        if perekluchatelangle then
            perekluchatelangle = false
            angle = angle - counterangle * 12.
        else
            perekluchatelangle = true
            angle = angle + counterangle * 12.
        endif
        arrow = CreateUnit(p, 'h00U', x, y, angle)
        SetUnitScale(arrow, 1.2, 1.2, 1.2)
        ef = AddSpecialEffectTarget(s, arrow, "chest")
        SaveUnitHandle(udg_hash, h, lop, arrow)
        SaveEffectHandle(udg_hash, h, $A + lop, ef)
        arrow = null
        ef = null
        lop = lop + 1
        counterangle = counterangle + 1
    endloop
    if GetUnitAbilityLevel(caster, 'A0EO') > 0 then
        hcaster = GetHandleId(caster)
        agility = LoadInteger(udg_hash, hcaster, 52)
        bonus = LoadInteger(udg_hash, hcaster, 53)
        if agility <= 30 * GetUnitAbilityLevel(caster, 'A0EN') - 5 - count * bonus then
            agility = agility + count * bonus
            SetHeroAgi(caster, GetHeroAgi(caster, false) + count * bonus, true)
            SaveInteger(udg_hash, hcaster, 52, agility)
            ProgressBarAddPercentComplete(LoadUnitHandle(udg_hash, GetHandleId(caster), 'u'), count * bonus * 100. / (30 * GetUnitAbilityLevel(caster, 'A0EN') - 5 - count * bonus))
        else
            SetHeroAgi(caster, GetHeroAgi(caster, false) - agility + 30 * GetUnitAbilityLevel(caster, 'A0EN') - 5, true)
            agility = 30 * GetUnitAbilityLevel(caster, 'A0EN') - 5
            SaveInteger(udg_hash, hcaster, 52, agility)
        endif
    endif
    SaveUnitHandle(udg_hash, h, 20, caster)
    SaveInteger(udg_hash, h, 21, count)
    SaveReal(udg_hash, h, 22, damage)
    SaveInteger(udg_hash, h, 23, check)
    SaveInteger(udg_hash, h, 24, abiltype)
    SaveGroupHandle(udg_hash, h, 25, gdamage)
    TimerStart(t, .04, true, function Trig_Release_of_Arrows_periodic_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Release_of_Arrows_Conditions returns boolean
    return GetSpellAbilityId() == 'A0EK' or GetSpellAbilityId() == 'A0EL' or GetSpellAbilityId() == 'A0EG'
endfunction

function InitTrig_Release_of_Arrows
    integer index = 0
    gg_trg_Release_of_Arrows = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Release_of_Arrows, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Release_of_Arrows, Condition(function Trig_Release_of_Arrows_Conditions))
    TriggerAddAction(gg_trg_Release_of_Arrows, function Trig_Release_of_Arrows_Actions)
endfunction
