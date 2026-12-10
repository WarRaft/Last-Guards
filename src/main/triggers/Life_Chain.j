trigger gg_trg_Life_Chain = null

function Trig_Life_Chain_Remove_Effect_Actions
    timer tef = GetExpiredTimer()
    integer hef = GetHandleId(tef)
    effect ef = LoadEffectHandle(udg_hash, hef, 1)
    unit target = LoadUnitHandle(udg_hash, hef, 2)
    integer regen = LoadInteger(udg_hash, hef, 3)
    SetUnitLifeAndManaRegeneration(target, "life", -regen)
    FlushChildHashtable(udg_hash, hef)
    DestroyEffect(ef)
endfunction

function Trig_Life_Chain_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    unit target = LoadUnitHandle(udg_hash, h, 8)
    integer wait2 = LoadInteger(udg_hash, h, 4)
    integer count = LoadInteger(udg_hash, h, 5)
    unit orb = LoadUnitHandle(udg_hash, h, 6)
    unit target2
    real damage
    real heal
    group gdamage
    effect ef
    real x = GetUnitX(orb)
    real y = GetUnitY(orb)
    real xt = GetUnitX(target)
    real yt = GetUnitY(target)
    real xorb
    real yorb
    real angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    real dist = SquareRoot((xt - x) * (xt - x) + (yt - y) * (yt - y))
    player p
    group g
    group grup
    unit Picked
    timer tef
    integer hef
    integer regen
    boolean remove = false
    boolean reselect = false
    unit orb2
    effect ef2
    if GetUnitState(target, UNIT_STATE_LIFE) > .405 then
        wait2 = wait2 - 1
        SaveInteger(udg_hash, h, 4, wait2)
        xorb = x + 30.3 * Cos(angle * bj_DEGTORAD)
        yorb = y + 30.3 * Sin(angle * bj_DEGTORAD)
        SetUnitPosition(orb, xorb, yorb)
        dist = SquareRoot((xt - xorb) * (xt - xorb) + (yt - yorb) * (yt - yorb))
        SetUnitFacing(orb, angle)
        if dist < 21. then
            SetUnitPosition(orb, xt, yt)
            p = GetOwningPlayer(caster)
            gdamage = LoadGroupHandle(udg_hash, h, $E)
            if IsUnitEnemy(target, p) and IsUnitInGroup(target, gdamage) == false and GetUnitState(target, UNIT_STATE_LIFE) > .0 and IsUnitType(target, UNIT_TYPE_STRUCTURE) == false and IsUnitType(target, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(target) != 'h00U' then
                damage = LoadReal(udg_hash, h, 2)
                DestroyEffect(AddSpecialEffectTarget("Effects\\SoulshotC-gradeTarget.mdl", target, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Effects\\naturebeam.mdl", target, "chest"))
                UnitDamageTarget(caster, target, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                GroupAddUnit(gdamage, target)
                if GetUnitState(target, UNIT_STATE_LIFE) < .5 then
                    count = count + 1
                    SaveInteger(udg_hash, h, 5, count)
                endif
            endif
            if IsUnitAlly(target, p) and IsUnitInGroup(target, gdamage) == false and GetUnitState(target, UNIT_STATE_LIFE) > .0 and IsUnitType(target, UNIT_TYPE_STRUCTURE) == false and IsUnitType(target, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(target) != 'h00U' then
                heal = LoadReal(udg_hash, h, 3)
                regen = LoadInteger(udg_hash, h, $D)
                DestroyEffect(AddSpecialEffectTarget("Effects\\Healing Touch.mdl", target, "origin"))
                SetUnitState(target, UNIT_STATE_LIFE, GetUnitState(target, UNIT_STATE_LIFE) + heal)
                ef = AddSpecialEffectTarget("Effects\\NatureBlessing.mdl", target, "chest")
                tef = CreateTimer()
                hef = GetHandleId(tef)
                SaveEffectHandle(udg_hash, hef, 1, ef)
                SaveUnitHandle(udg_hash, hef, 2, target)
                SaveInteger(udg_hash, hef, 3, regen)
                SetUnitLifeAndManaRegeneration(target, "life", regen)
                TimerStart(tef, 8., false, function Trig_Life_Chain_Remove_Effect_Actions)
                ef = null
                GroupAddUnit(gdamage, target)
            endif
            SaveGroupHandle(udg_hash, h, $E, gdamage)
            count = count - 1
            SaveInteger(udg_hash, h, 5, count)
            reselect = true
            p = null
            gdamage = null
        endif
    endif
    if (count > 0 and GetUnitState(target, UNIT_STATE_LIFE) < .405) or reselect then
        g = CreateGroup()
        grup = CreateGroup()
        GroupEnumUnitsInRange(g, xt, yt, 600., null)
        gdamage = LoadGroupHandle(udg_hash, h, $E)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitInGroup(Picked, gdamage) == false and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                GroupAddUnit(grup, Picked)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        RandomUnitFromGroup(1, grup)
        GroupAddGroup(udg_GroupRandomUnitFromGroup, g)
        target2 = FirstOfGroup(udg_GroupRandomUnitFromGroup)
        if target2 != null then
            x = GetUnitX(orb)
            y = GetUnitY(orb)
            xt = GetUnitX(target2)
            yt = GetUnitY(target2)
            dist = SquareRoot((xt - x) * (xt - x) + (yt - y) * (yt - y))
            angle = bj_RADTODEG * Atan2(yt - y, xt - x)
            p = GetOwningPlayer(caster)
            KillUnit(orb)
            ef = LoadEffectHandle(udg_hash, h, 7)
            DestroyEffect(ef)
            ef = null
            orb2 = CreateUnit(p, 'h00E', x, y, angle)
            ef2 = AddSpecialEffectTarget("Effects\\LifeWave.mdl", orb2, "origin")
            SetUnitFlyHeight(orb2, 60., .0)
            SaveUnitHandle(udg_hash, h, 6, orb2)
            SaveEffectHandle(udg_hash, h, 7, ef2)
            SaveInteger(udg_hash, h, 4, R2I(dist / (1000. * 2)))
            SaveUnitHandle(udg_hash, h, 8, target2)
            SaveReal(udg_hash, h, 9, dist / 3)
            SaveInteger(udg_hash, h, $A, R2I(dist / 2000.))
        else
            remove = true
        endif
        GroupClear(g)
        DestroyGroup(g)
        g = null
        GroupClear(grup)
        DestroyGroup(grup)
    endif
    if count <= 0 then
        remove = true
    endif
    if remove then
        KillUnit(orb)
        ef = LoadEffectHandle(udg_hash, h, 7)
        DestroyEffect(ef)
        GroupClear(g)
        DestroyGroup(g)
        DestroyTimer(t)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_Life_Chain_Actions
    unit caster = GetSpellAbilityUnit()
    player p = GetOwningPlayer(caster)
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    unit target = GetSpellTargetUnit()
    real xt = GetUnitX(target)
    real yt = GetUnitY(target)
    real angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    real dist = SquareRoot((xt - x) * (xt - x) + (yt - y) * (yt - y))
    integer lvl = GetUnitAbilityLevel(caster, 'A0MP')
    real damage = $F + $F * lvl + GetHeroInt(caster, true) * (.1 + .1 * lvl)
    real heal = 30 + 30 * lvl + GetHeroInt(caster, true) * (.2 + .2 * lvl)
    integer regen = 2 + 3 * lvl
    real speed = 1000.
    real time = dist / speed
    real height = dist / 3
    integer count = 3 + lvl * 3
    integer wait2 = R2I(time / 2)
    unit orb = CreateUnit(p, 'h00E', x, y, angle)
    effect ef = AddSpecialEffectTarget("Effects\\LifeWave.mdl", orb, "origin")
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    group gdamage = CreateGroup()
    SetUnitX(orb, x + 30. * Cos(angle * bj_DEGTORAD))
    SetUnitY(orb, y + 30. * Sin(angle * bj_DEGTORAD))
    SetUnitFlyHeight(orb, 60., .0)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveReal(udg_hash, h, 2, damage)
    SaveReal(udg_hash, h, 3, heal)
    SaveInteger(udg_hash, h, 4, wait2)
    SaveInteger(udg_hash, h, 5, count)
    SaveUnitHandle(udg_hash, h, 6, orb)
    SaveEffectHandle(udg_hash, h, 7, ef)
    SaveUnitHandle(udg_hash, h, 8, target)
    SaveReal(udg_hash, h, 9, height)
    SaveInteger(udg_hash, h, $D, regen)
    SaveGroupHandle(udg_hash, h, $E, gdamage)
    TimerStart(t, .03, true, function Trig_Life_Chain_Move_Actions)
endfunction

function Trig_Life_Chain_Conditions returns boolean
    return GetSpellAbilityId() == 'A0MP'
endfunction

function InitTrig_Life_Chain
    integer index = 0
    gg_trg_Life_Chain = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Life_Chain, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Life_Chain, Condition(function Trig_Life_Chain_Conditions))
    TriggerAddAction(gg_trg_Life_Chain, function Trig_Life_Chain_Actions)
endfunction
