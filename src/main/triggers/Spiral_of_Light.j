trigger gg_trg_Spiral_of_Light = null

function Trig_Spiral_of_Light_Remove_Bonus_Armor_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit target = LoadUnitHandle(udg_hash, h, 1)
    integer armor = LoadInteger(udg_hash, h, 2)
    effect ef = LoadEffectHandle(udg_hash, h, 3)
    SetArmorAbilityLevel(target, -armor)
    DestroyEffect(ef)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Spiral_of_Light_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    unit target
    unit dammi
    integer stage = LoadInteger(udg_hash, h, 5)
    effect ef
    player p
    group gdammi
    group gdammi2
    group g
    unit Picked
    unit dammi2
    real x
    real y
    real xt
    real yt
    real angle
    real angle2
    real dist
    real damage
    real heal
    boolean destroy1 = false
    boolean remove
    integer armor
    timer tarmor
    integer harmor
    real time
    if stage == 0 then
        target = LoadUnitHandle(udg_hash, h, 2)
        dammi = LoadUnitHandle(udg_hash, h, 3)
        x = GetUnitX(dammi)
        y = GetUnitY(dammi)
        xt = GetUnitX(target)
        yt = GetUnitY(target)
        angle = bj_RADTODEG * Atan2(yt - y, xt - x)
        if GetUnitState(target, UNIT_STATE_LIFE) > .405 then
            x = x + 22. * Cos(angle * bj_DEGTORAD)
            y = y + 22. * Sin(angle * bj_DEGTORAD)
            SetUnitPosition(dammi, x, y)
            dist = SquareRoot((xt - x) * (xt - x) + (yt - y) * (yt - y))
            if dist < 23. then
                destroy1 = true
                SetUnitPosition(dammi, xt, yt)
                DestroyEffect(AddSpecialEffect("Effects\\Holy Nova.mdl", xt, yt))
            endif
        else
            destroy1 = true
        endif
    endif
    if destroy1 then
        KillUnit(dammi)
        ef = LoadEffectHandle(udg_hash, h, 4)
        DestroyEffect(ef)
        stage = 1
        SaveInteger(udg_hash, h, 5, stage)
        heal = LoadReal(udg_hash, h, 6)
        SetUnitState(target, UNIT_STATE_LIFE, GetUnitState(target, UNIT_STATE_LIFE) + heal)
        DestroyEffect(AddSpecialEffectTarget("Effects\\MegaHeal.mdx", target, "origin"))
        DestroyEffectWithWait(AddSpecialEffectTarget("Abilities\\Spells\\Human\\Heal\\HealTarget.mdl", target, "origin"), 2.)
        armor = R2I(GetUnitState(target, UNIT_STATE_MAX_LIFE) * .02)
        tarmor = CreateTimer()
        harmor = GetHandleId(tarmor)
        SetArmorAbilityLevel(target, armor)
        time = LoadReal(udg_hash, h, $A)
        ef = AddSpecialEffectTarget("Effects\\RunicShield.mdx", target, "chest")
        SaveUnitHandle(udg_hash, harmor, 1, target)
        SaveInteger(udg_hash, harmor, 2, armor)
        SaveEffectHandle(udg_hash, harmor, 3, ef)
        TimerStart(tarmor, time, false, function Trig_Spiral_of_Light_Remove_Bonus_Armor_Actions)
        ef = null
        p = GetOwningPlayer(caster)
        g = CreateGroup()
        gdammi = CreateGroup()
        GroupEnumUnitsInRange(g, xt, yt, 400., null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                if IsUnitEnemy(Picked, p) then
                    angle2 = bj_RADTODEG * Atan2(GetUnitY(Picked) - yt, GetUnitX(Picked) - xt)
                    dammi2 = CreateUnit(p, 'h00U', xt, yt, angle2)
                    UnitAddAbility(dammi2, 'Amrf')
                    UnitRemoveAbility(dammi2, 'Amrf')
                    SetUnitFlyHeight(dammi2, 50., .0)
                    ef = AddSpecialEffectTarget("Effects\\HolyPhoenixMissle.mdx", dammi2, "chest")
                    GroupAddUnit(gdammi, dammi2)
                    SaveUnitHandle(udg_hash, GetHandleId(dammi2), 1, Picked)
                    SaveStr(udg_hash, GetHandleId(dammi2), 2, "damage")
                    SaveEffectHandle(udg_hash, GetHandleId(dammi2), 3, ef)
                    ef = null
                    dammi2 = null
                endif
                if IsUnitAlly(Picked, p) and Picked != target then
                    angle2 = bj_RADTODEG * Atan2(GetUnitY(Picked) - yt, GetUnitX(Picked) - xt)
                    dammi2 = CreateUnit(p, 'h00U', xt, yt, angle2)
                    UnitAddAbility(dammi2, 'Amrf')
                    UnitRemoveAbility(dammi2, 'Amrf')
                    SetUnitFlyHeight(dammi2, 50., .0)
                    ef = AddSpecialEffectTarget("Effects\\HolyPhoenixMissle.mdx", dammi2, "chest")
                    GroupAddUnit(gdammi, dammi2)
                    SaveUnitHandle(udg_hash, GetHandleId(dammi2), 1, Picked)
                    SaveStr(udg_hash, GetHandleId(dammi2), 2, "heal")
                    SaveEffectHandle(udg_hash, GetHandleId(dammi2), 3, ef)
                    ef = null
                    dammi2 = null
                endif
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        SaveGroupHandle(udg_hash, h, 9, gdammi)
        GroupClear(g)
        DestroyGroup(g)
        gdammi = null
    endif
    if stage == 1 then
        p = GetOwningPlayer(caster)
        gdammi = LoadGroupHandle(udg_hash, h, 9)
        gdammi2 = CreateGroup()
        GroupAddGroup(gdammi, gdammi2)
        loop
            dammi2 = FirstOfGroup(gdammi2)
            exitwhen dammi2 == null
            remove = false
            target = LoadUnitHandle(udg_hash, GetHandleId(dammi2), 1)
            x = GetUnitX(dammi2)
            y = GetUnitY(dammi2)
            xt = GetUnitX(target)
            yt = GetUnitY(target)
            angle = bj_RADTODEG * Atan2(yt - y, xt - x)
            x = x + 22. * Cos(angle * bj_DEGTORAD)
            y = y + 22. * Sin(angle * bj_DEGTORAD)
            SetUnitPosition(dammi2, x, y)
            dist = SquareRoot((xt - x) * (xt - x) + (yt - y) * (yt - y))
            if dist < 23. or GetUnitState(target, UNIT_STATE_LIFE) < .405 then
                SetUnitScale(dammi2, .6, .6, .6)
                ef = LoadEffectHandle(udg_hash, GetHandleId(dammi2), 3)
                DestroyEffect(ef)
                ef = null
                if GetUnitState(target, UNIT_STATE_LIFE) > .405 then
                    if LoadStr(udg_hash, GetHandleId(dammi2), 2) == "damage" then
                        damage = LoadReal(udg_hash, h, 8)
                        remove = true
                        DestroyEffect(AddSpecialEffectTarget("Effects\\HolyPhoenixMissle.mdx", target, "origin"))
                        UnitDamageTarget(caster, target, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                    else
                        heal = LoadReal(udg_hash, h, 7)
                        SetUnitState(target, UNIT_STATE_LIFE, GetUnitState(target, UNIT_STATE_LIFE) + heal)
                        DestroyEffect(AddSpecialEffectTarget("Effects\\MegaHeal.mdx", target, "origin"))
                        DestroyEffectWithWait(AddSpecialEffectTarget("Abilities\\Spells\\Human\\Heal\\HealTarget.mdl", target, "origin"), 2.)
                        remove = true
                    endif
                else
                    remove = true
                    DestroyEffect(AddSpecialEffect("Effects\\HolyPhoenixMissle.mdx", x, y))
                endif
                GroupRemoveUnit(gdammi, dammi2)
                FlushChildHashtable(udg_hash, GetHandleId(dammi2))
                if remove then
                    RemoveUnit(dammi2)
                endif
            endif
            GroupRemoveUnit(gdammi2, dammi2)
            target = null
        endloop
        SaveGroupHandle(udg_hash, h, 9, gdammi)
        if CountUnitsInGroup(gdammi) == 0 then
            stage = 2
            SaveInteger(udg_hash, h, 5, stage)
        endif
        gdammi = null
        GroupClear(gdammi2)
        DestroyGroup(gdammi2)
    endif
    if stage == 2 then
        gdammi = LoadGroupHandle(udg_hash, h, 9)
        GroupClear(gdammi)
        DestroyGroup(gdammi)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_Spiral_of_Light_Actions
    unit caster = GetSpellAbilityUnit()
    unit target = GetSpellTargetUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    real xt = GetUnitX(target)
    real yt = GetUnitY(target)
    real angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    unit dammi
    effect ef
    integer lvl = GetUnitAbilityLevel(caster, 'A0M6')
    real healmain = 50 + 70 * lvl + (GetHeroStr(caster, true) + GetHeroInt(caster, true)) / 2
    real heal = 30 + 50 * lvl
    real damage = $A + 30 * lvl
    real time = 2. + 1. * lvl
    integer stage = 0
    integer hcaster = GetHandleId(caster)
    effect hammeref
    dammi = CreateUnit(GetOwningPlayer(caster), 'h00U', x, y, angle)
    UnitAddAbility(dammi, 'Amrf')
    UnitRemoveAbility(dammi, 'Amrf')
    SetUnitScale(dammi, 1.25, 1.25, 1.25)
    ef = AddSpecialEffectTarget("Effects\\HolySpiral.mdl", dammi, "chest")
    if GetRandomInt(1, 'd') <= 6 + GetUnitAbilityLevel(caster, 'A0M8') * 4 and GetUnitAbilityLevel(caster, 'A0M8') > 0 and LoadBoolean(udg_hash, hcaster, 'q') == false then
        SaveReal(udg_hash, hcaster, 'p', .0)
        SaveBoolean(udg_hash, hcaster, 'q', true)
        hammeref = AddSpecialEffectTarget("Abilities\\Spells\\Human\\slow\\slowtarget.mdl", caster, "weapon")
        SaveEffectHandle(udg_hash, hcaster, 'r', hammeref)
        hammeref = AddSpecialEffectTarget("Effects\\LifeHigh.mdx", caster, "weapon")
        SaveEffectHandle(udg_hash, hcaster, 's', hammeref)
    endif
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveUnitHandle(udg_hash, h, 2, target)
    SaveUnitHandle(udg_hash, h, 3, dammi)
    SaveEffectHandle(udg_hash, h, 4, ef)
    SaveInteger(udg_hash, h, 5, stage)
    SaveReal(udg_hash, h, 6, healmain)
    SaveReal(udg_hash, h, 7, heal)
    SaveReal(udg_hash, h, 8, damage)
    SaveReal(udg_hash, h, $A, time)
    TimerStart(t, .03, true, function Trig_Spiral_of_Light_Periodic_Actions)
endfunction

function Trig_Spiral_of_Light_Conditions returns boolean
    return GetSpellAbilityId() == 'A0M6'
endfunction

function InitTrig_Spiral_of_Light
    integer index = 0
    gg_trg_Spiral_of_Light = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Spiral_of_Light, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Spiral_of_Light, Condition(function Trig_Spiral_of_Light_Conditions))
    TriggerAddAction(gg_trg_Spiral_of_Light, function Trig_Spiral_of_Light_Actions)
endfunction
