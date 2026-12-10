trigger gg_trg_Ancient_Help = null

function Trig_Ancient_Help_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    group gdamage
    real damage
    real heal
    integer wait = LoadInteger(udg_hash, h, 5)
    integer waitgo = LoadInteger(udg_hash, h, $D)
    real face
    unit dammi
    unit wave
    real x
    real y
    player p
    group g
    unit Picked
    effect ef
    real scale
    real aoe
    wait = wait - 1
    SaveInteger(udg_hash, h, 5, wait)
    if wait == waitgo then
        SaveBoolean(udg_hash, h, $A, false)
        dammi = LoadUnitHandle(udg_hash, h, 7)
        face = LoadReal(udg_hash, h, 6)
        wave = CreateUnit(GetOwningPlayer(caster), 'h00U', GetUnitX(dammi), GetUnitY(dammi), GetUnitFacing(dammi))
        ef = AddSpecialEffectTarget("Abilities\\Spells\\Orc\\Shockwave\\ShockwaveMissile.mdl", wave, "origin")
        SaveUnitHandle(udg_hash, h, 8, wave)
        scale = LoadReal(udg_hash, h, $B)
        SetUnitScale(wave, scale, scale, scale)
        SaveEffectHandle(udg_hash, h, 9, ef)
        ef = null
        wave = null
        RemoveUnit(dammi)
    endif
    if wait > 0 and wait < waitgo then
        wave = LoadUnitHandle(udg_hash, h, 8)
        face = LoadReal(udg_hash, h, 6)
        x = GetUnitX(wave) + 30. * Cos(face * bj_DEGTORAD)
        y = GetUnitY(wave) + 30. * Sin(face * bj_DEGTORAD)
        SetUnitPosition(wave, x, y)
        g = CreateGroup()
        p = GetOwningPlayer(caster)
        damage = LoadReal(udg_hash, h, 3)
        heal = LoadReal(udg_hash, h, 4)
        gdamage = LoadGroupHandle(udg_hash, h, 2)
        aoe = LoadReal(udg_hash, h, $C)
        GroupEnumUnitsInRange(g, x, y, aoe, null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and IsUnitInGroup(Picked, gdamage) == false and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                GroupAddUnit(gdamage, Picked)
                DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodKnight.mdl", Picked, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Effects\\Burning Core.mdx", Picked, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Effects\\Burning Core.mdx", Picked, "origin"))
                StunUnitTimed(Picked, 2.5)
                UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            endif
            if IsUnitAlly(Picked, p) and IsUnitInGroup(Picked, gdamage) == false and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                GroupAddUnit(gdamage, Picked)
                SetUnitState(Picked, UNIT_STATE_LIFE, GetUnitState(Picked, UNIT_STATE_LIFE) + heal)
                DestroyEffectWithWait(AddSpecialEffectTarget("Abilities\\Spells\\Human\\Heal\\HealTarget.mdl", Picked, "origin"), 1.85)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        SaveGroupHandle(udg_hash, h, 2, gdamage)
        wave = null
        GroupClear(g)
        DestroyGroup(g)
        gdamage = null
    endif
    if wait <= 0 then
        wave = LoadUnitHandle(udg_hash, h, 8)
        ef = LoadEffectHandle(udg_hash, h, 9)
        KillUnit(wave)
        DestroyEffect(ef)
        gdamage = LoadGroupHandle(udg_hash, h, 2)
        GroupClear(gdamage)
        DestroyGroup(gdamage)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_Ancient_Help_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    unit target = GetSpellTargetUnit()
    real angle
    group gdamage = CreateGroup()
    integer lvl = GetUnitAbilityLevel(caster, 'A0OV')
    integer lvlup = GetUnitAbilityLevel(caster, 'A0PX')
    real damage
    real heal
    location loc
    real tx
    real ty
    integer wait = 40 + 20
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    unit dammi
    real scale
    real aoe
    integer waitgo
    if lvl > 0 then
        damage = -25. + 175. * lvl + GetHeroInt(caster, true) * (lvl * .75 + .25)
        heal = 200. * lvl + GetHeroInt(caster, true) * 1.25 * lvl
        scale = 1.2
        aoe = 125.
        waitgo = 40
    endif
    if lvlup > 0 then
        damage = -25. + 175. * lvlup + GetHeroInt(caster, true) * (lvlup * .75 + .25)
        heal = 200. * lvlup + GetHeroInt(caster, true) * 1.25 * lvlup
        scale = 1.6
        wait = 80 + 20
        aoe = 200.
        waitgo = 80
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
    dammi = CreateUnit(Player(5), 'h00L', x - 200. * Cos(angle * bj_DEGTORAD), y - 200. * Sin(angle * bj_DEGTORAD), angle)
    SetUnitVertexColor(dammi, $F8, $9A, 0, 'd')
    SetUnitScale(dammi, 1.5, 1.5, 1.5)
    SetUnitAnimation(dammi, "Attack Slam")
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveGroupHandle(udg_hash, h, 2, gdamage)
    SaveReal(udg_hash, h, 3, damage)
    SaveReal(udg_hash, h, 4, heal)
    SaveInteger(udg_hash, h, 5, wait)
    SaveReal(udg_hash, h, 6, angle)
    SaveUnitHandle(udg_hash, h, 7, dammi)
    SaveBoolean(udg_hash, h, $A, true)
    SaveReal(udg_hash, h, $B, scale)
    SaveReal(udg_hash, h, $C, aoe)
    SaveInteger(udg_hash, h, $D, waitgo)
    TimerStart(t, .03, true, function Trig_Ancient_Help_Move_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Ancient_Help_Conditions returns boolean
    return GetSpellAbilityId() == 'A0OV' or GetSpellAbilityId() == 'A0PX'
endfunction

function InitTrig_Ancient_Help
    integer index = 0
    gg_trg_Ancient_Help = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Ancient_Help, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Ancient_Help, Condition(function Trig_Ancient_Help_Conditions))
    TriggerAddAction(gg_trg_Ancient_Help, function Trig_Ancient_Help_Actions)
endfunction
