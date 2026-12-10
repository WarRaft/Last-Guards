boolean udg_IsMinimapPingGuardsAttacked = false
real array udg_Player_Taken_Damage_All
trigger gg_trg_AddDamage = null

function ConvertMagicAndChaosDamageInClear takes unit target, real magicdamage, real chaosdamage returns real
    real itog = magicdamage
    if IsUnitType(target, UNIT_TYPE_MAGIC_IMMUNE) == false then
        if IsUnitType(target, UNIT_TYPE_HERO) then
            magicdamage = magicdamage * .75
        endif
        if GetUnitAbilityLevel(target, 'A0HD') > 0 then
            magicdamage = magicdamage * 1.5
        endif
        if GetUnitAbilityLevel(target, 'A0CZ') > 0 then
            magicdamage = magicdamage * .75
        endif
        if GetUnitAbilityLevel(target, 'A017') > 0 then
            magicdamage = magicdamage * .85
        endif
        if GetUnitAbilityLevel(target, 'A01C') > 0 then
            magicdamage = magicdamage * .7
        endif
        if GetUnitAbilityLevel(target, 'A09T') > 0 then
            magicdamage = magicdamage * .7
        endif
    else
        magicdamage = .0
    endif
    itog = magicdamage + chaosdamage
    return itog
endfunction

function Trig_Remove_Bonus_Marshal_Armor_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit damaged = LoadUnitHandle(udg_hash, h, 1)
    SetUnitLifeAndManaRegeneration(damaged, "life", -1)
    SetArmorAbilityLevel(damaged, -1)
    SaveInteger(udg_hash, GetHandleId(damaged), $99, LoadInteger(udg_hash, GetHandleId(damaged), $99) - 1)
    t = CreateTimer()
    h = GetHandleId(t)
    SaveUnitHandle(udg_hash, h, 1, damaged)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Remove_ASBonus_Double_Attack_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit damager = LoadUnitHandle(udg_hash, h, 1)
    DestroyEffect(LoadEffectHandle(udg_hash, h, 2))
    DestroyEffect(LoadEffectHandle(udg_hash, h, 3))
    UnitRemoveAbility(damager, 'A0P4')
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Remove_Lightning_From_Staff_Of_Lightning_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit Picked = LoadUnitHandle(udg_hash, h, 1)
    integer wait = LoadInteger(udg_hash, h, 2)
    unit damaged = LoadUnitHandle(udg_hash, h, 3)
    lightning l = LoadLightningHandle(udg_hash, h, 4)
    location locr = GetUnitLoc(damaged)
    location locd = GetUnitLoc(Picked)
    wait = wait - 1
    SaveInteger(udg_hash, h, 2, wait)
    MoveLightningEx(l, true, GetUnitX(damaged), GetUnitY(damaged), GetUnitFlyHeight(damaged) + 25. + GetLocationZ(locr), GetUnitX(Picked), GetUnitY(Picked), GetUnitFlyHeight(Picked) + 25. + GetLocationZ(locd))
    if wait <= 0 then
        DestroyLightning(l)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    RemoveLocation(locr)
    RemoveLocation(locd)
endfunction

function Trig_Beorn_Rage_Remove_Effects_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit damaged = LoadUnitHandle(udg_hash, h, 1)
    effect ef
    ef = LoadEffectHandle(udg_hash, h, 2)
    DestroyEffect(ef)
    ef = LoadEffectHandle(udg_hash, h, 3)
    DestroyEffect(ef)
    SaveBoolean(udg_hash, GetHandleId(damaged), $84, false)
    SetAttackSpeedAbilityLevel(damaged, -50)
    SetAttackAbilityLevel(damaged, -$A)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Moon_Chackrum_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit damager = LoadUnitHandle(udg_hash, h, 1)
    unit target = LoadUnitHandle(udg_hash, h, $C)
    integer count = LoadInteger(udg_hash, h, 3)
    unit glaive = LoadUnitHandle(udg_hash, h, $A)
    unit target2
    real damage
    real damagemagic
    group gdamage
    effect ef
    real x = GetUnitX(glaive)
    real y = GetUnitY(glaive)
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
    boolean remove = false
    boolean reselect = false
    unit orb2
    effect ef2
    boolean night
    string str
    real resist
    if GetUnitState(target, UNIT_STATE_LIFE) > .405 then
        xorb = x + 27. * Cos(angle * bj_DEGTORAD)
        yorb = y + 27. * Sin(angle * bj_DEGTORAD)
        SetUnitPosition(glaive, xorb, yorb)
        dist = SquareRoot((xt - xorb) * (xt - xorb) + (yt - yorb) * (yt - yorb))
        SetUnitFacing(glaive, angle)
        if dist < 21. then
            SetUnitPosition(glaive, xt, yt)
            p = GetOwningPlayer(damager)
            gdamage = LoadGroupHandle(udg_hash, h, 9)
            night = LoadBoolean(udg_hash, h, 4)
            SetUnitPosition(glaive, xt, yt)
            if GetUnitState(target, UNIT_STATE_LIFE) > .0 and IsUnitType(target, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(target) != 'h00U' and GetUnitTypeId(target) != 'uplg' then
                damage = LoadReal(udg_hash, h, 2)
                damagemagic = LoadReal(udg_hash, h, 20)
                resist = LoadReal(udg_hash, h, 21)
                damage = damage * resist
                damagemagic = damagemagic * resist
                SaveReal(udg_hash, h, 2, damage)
                SaveReal(udg_hash, h, 20, damagemagic)
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\SentinelMissile\\SentinelMissile.mdl", target, "chest"))
                UnitDamageTarget(damager, target, ConvertMagicAndChaosDamageInClear(target, damagemagic, damage), false, false, ATTACK_TYPE_CHAOS, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                if night then
                    DestroyEffect(AddSpecialEffectTarget("Effects\\SoundTrauma.mdl", target, "chest"))
                endif
                GroupAddUnit(gdamage, target)
            endif
            count = count - 1
            SaveInteger(udg_hash, h, 3, count)
            SaveGroupHandle(udg_hash, h, 9, gdamage)
            reselect = true
            p = null
            gdamage = null
        endif
    endif
    if count > 0 and reselect then
        grup = CreateGroup()
        p = GetOwningPlayer(damager)
        g = CreateGroup()
        GroupEnumUnitsInRange(g, xt, yt, 350., null)
        gdamage = LoadGroupHandle(udg_hash, h, 9)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitInGroup(Picked, gdamage) == false and IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' and GetUnitTypeId(Picked) != 'uplg' then
                GroupAddUnit(grup, Picked)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        RandomUnitFromGroup(1, grup)
        target2 = FirstOfGroup(udg_GroupRandomUnitFromGroup)
        p = null
        GroupClear(g)
        DestroyGroup(g)
        if target2 != null then
            x = GetUnitX(glaive)
            y = GetUnitY(glaive)
            xt = GetUnitX(target2)
            yt = GetUnitY(target2)
            dist = SquareRoot((xt - x) * (xt - x) + (yt - y) * (yt - y))
            angle = bj_RADTODEG * Atan2(yt - y, xt - x)
            p = GetOwningPlayer(damager)
            ef = LoadEffectHandle(udg_hash, h, $B)
            DestroyEffect(ef)
            ef = null
            orb2 = CreateUnit(p, 'h00U', x, y, angle)
            RemoveUnit(glaive)
            glaive = null
            if night then
                str = "Effects\\BlueGlaivie.mdl"
                SetUnitScale(orb2, .6, .6, .6)
            else
                str = "Abilities\\Weapons\\SentinelMissile\\SentinelMissile.mdl"
            endif
            ef2 = AddSpecialEffectTarget(str, orb2, "origin")
            DestroyEffect(AddSpecialEffectTarget(str, target2, "chest"))
            UnitAddAbility(orb2, 'Amrf')
            UnitRemoveAbility(orb2, 'Amrf')
            SetUnitFlyHeight(orb2, 45., .0)
            SaveUnitHandle(udg_hash, h, $A, orb2)
            SaveEffectHandle(udg_hash, h, $B, ef2)
            SaveUnitHandle(udg_hash, h, $C, target2)
        else
            remove = true
        endif
        gdamage = null
    endif
    if count <= 0 or GetUnitState(target, UNIT_STATE_LIFE) < .405 then
        remove = true
    endif
    if remove then
        RemoveUnit(glaive)
        ef = LoadEffectHandle(udg_hash, h, $B)
        DestroyEffect(ef)
        gdamage = LoadGroupHandle(udg_hash, h, 9)
        GroupClear(gdamage)
        DestroyGroup(gdamage)
        DestroyTimer(t)
        FlushChildHashtable(udg_hash, h)
    endif
endfunction

function Trig_Stone_Armor_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster
    unit dammi = LoadUnitHandle(udg_hash, h, 2)
    integer wait2 = LoadInteger(udg_hash, h, 3)
    unit target = LoadUnitHandle(udg_hash, h, 4)
    real damage
    real height
    effect ef
    real x = GetUnitX(dammi)
    real y = GetUnitY(dammi)
    real xt = GetUnitX(target)
    real yt = GetUnitY(target)
    real angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    real dist
    boolean destroy = false
    if GetUnitState(target, UNIT_STATE_LIFE) > .405 then
        wait2 = wait2 - 1
        SaveInteger(udg_hash, h, 3, wait2)
        if wait2 == 0 then
            height = LoadReal(udg_hash, h, 6)
            SetUnitFlyHeight(dammi, .0, height * 3.33)
        endif
        x = x + 24. * Cos(angle * bj_DEGTORAD)
        y = y + 24. * Sin(angle * bj_DEGTORAD)
        SetUnitFacing(dammi, GetUnitFacing(dammi) + 30.)
        if IsTerrainPathable(x, y, PATHING_TYPE_FLYABILITY) == false then
            SetUnitPosition(dammi, x, y)
        endif
        dist = SquareRoot((xt - x) * (xt - x) + (yt - y) * (yt - y))
        if dist < 25. then
            caster = LoadUnitHandle(udg_hash, h, 1)
            damage = LoadReal(udg_hash, h, 5)
            destroy = true
            SetUnitFlyHeight(dammi, GetUnitFlyHeight(target) + 50., .0)
            SetUnitPosition(dammi, xt, yt)
            UnitDamageTarget(caster, target, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\AncientProtectorMissile\\AncientProtectorMissile.mdl", target, "chest"))
            DestroyEffect(AddSpecialEffect("Abilities\\Weapons\\AncientProtectorMissile\\AncientProtectorMissile.mdl", GetUnitX(target), GetUnitY(target)))
            MoveUnit(target, .3, 600., 900., angle, .0, true)
        endif
    else
        destroy = true
    endif
    if destroy then
        RemoveUnit(dammi)
        ef = LoadEffectHandle(udg_hash, h, 7)
        DestroyEffect(ef)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_IsMinimapPingGuardsAttacked_Refresh_Actions
    timer t = GetExpiredTimer()
    udg_IsMinimapPingGuardsAttacked = false
    DestroyTimer(t)
endfunction

function Trig_Archimagus_Armor_Timer_Death_Denial_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit damaged = LoadUnitHandle(udg_hash, h, 1)
    integer hd = GetHandleId(damaged)
    effect ef
    if LoadBoolean(udg_hash, hd, 'f') then
        ef = AddSpecialEffectTarget("Effects\\MagicShieldBlue.mdx", damaged, "origin")
        SaveEffectHandle(udg_hash, hd, 'g', ef)
        SaveReal(udg_hash, hd, 'i', 500. + GetHeroInt(damaged, true) * 3.)
    endif
    SaveReal(udg_hash, hd, 'h', .0)
    SaveBoolean(udg_hash, hd, 'j', false)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Cuirass_of_Invulnerable_Timer_Death_Denial_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit damaged = LoadUnitHandle(udg_hash, h, 1)
    integer hd = GetHandleId(damaged)
    effect ef
    if LoadBoolean(udg_hash, hd, 94) then
        ef = AddSpecialEffectTarget("Effects\\PurpleSphere.mdx", damaged, "chest")
        SaveEffectHandle(udg_hash, hd, 95, ef)
    endif
    SaveBoolean(udg_hash, hd, $A2, false)
    SaveReal(udg_hash, hd, 96, .0)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Wind_Bow_Remove_Attack_Speed_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    integer attackspeed = LoadInteger(udg_hash, h, 1)
    unit damager = LoadUnitHandle(udg_hash, h, 2)
    effect ef = LoadEffectHandle(udg_hash, h, 3)
    DestroyEffect(ef)
    ef = LoadEffectHandle(udg_hash, h, 4)
    DestroyEffect(ef)
    SetAttackSpeedAbilityLevel(damager, -attackspeed)
    SaveTimerHandle(udg_hash, GetHandleId(damager), 92, null)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Pancir_Iachera_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit damaged = LoadUnitHandle(udg_hash, h, 1)
    unit dammi = LoadUnitHandle(udg_hash, h, 2)
    integer wait = LoadInteger(udg_hash, h, 3)
    real angle = LoadReal(udg_hash, h, 4)
    real damage
    real stuntime
    effect ef
    real x = GetUnitX(dammi)
    real y = GetUnitY(dammi)
    real xnew = x + 24. * Cos(angle * bj_DEGTORAD)
    real ynew = y + 24. * Sin(angle * bj_DEGTORAD)
    player p = GetOwningPlayer(damaged)
    unit Picked
    group g = CreateGroup()
    boolean destroy = false
    wait = wait - 1
    SaveInteger(udg_hash, h, 3, wait)
    if wait > 0 then
        if IsTerrainPathable(xnew, ynew, PATHING_TYPE_FLYABILITY) == false then
            SetUnitPosition(dammi, xnew, ynew)
        endif
        GroupEnumUnitsInRange(g, xnew, ynew, 100., null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                damage = LoadReal(udg_hash, h, 5)
                stuntime = LoadReal(udg_hash, h, 6)
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\FireBallMissile\\FireBallMissile.mdl", Picked, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\RedDragonBreath\\RedDragonMissile.mdl", Picked, "chest"))
                UnitDamageTarget(damaged, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                StunUnitTimed(Picked, stuntime)
                destroy = true
            endif
            GroupRemoveUnit(g, Picked)
        endloop
    else
        destroy = true
    endif
    if destroy then
        ef = LoadEffectHandle(udg_hash, h, 7)
        DestroyEffect(ef)
        KillUnit(dammi)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Pancir_Iachera_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit damager = LoadUnitHandle(udg_hash, h, 1)
    SetAttackAbilityLevel(damager, $E)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Spirit_of_Absorption_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit damager = LoadUnitHandle(udg_hash, h, 1)
    real damage = LoadReal(udg_hash, h, 2)
    real manaburn = LoadReal(udg_hash, h, 3)
    integer wait = LoadInteger(udg_hash, h, 4)
    unit dammi = LoadUnitHandle(udg_hash, h, 5)
    group gdamage = LoadGroupHandle(udg_hash, h, 6)
    effect ef
    real x = GetUnitX(dammi)
    real y = GetUnitY(dammi)
    player p = GetOwningPlayer(damager)
    unit Picked
    group g = CreateGroup()
    wait = wait - 1
    SaveInteger(udg_hash, h, 4, wait)
    if wait > 0 then
        GroupEnumUnitsInRange(g, x, y, 100., null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and IsUnitInGroup(Picked, udg_PortalCastersMagi) == false and IsUnitInGroup(Picked, gdamage) == false and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Human\\Feedback\\ArcaneTowerAttack.mdl", Picked, "origin"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\OrbOfDeath\\OrbOfDeathMissile.mdl", Picked, "chest"))
                UnitDamageTarget(damager, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                SetUnitState(Picked, UNIT_STATE_MANA, GetUnitState(Picked, UNIT_STATE_MANA) - manaburn)
                GroupAddUnit(gdamage, Picked)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        SaveGroupHandle(udg_hash, h, 6, gdamage)
    else
        SetUnitTimeScale(dammi, 1.)
        ef = LoadEffectHandle(udg_hash, h, 7)
        DestroyEffect(ef)
        DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Undead\\OrbOfDeath\\OrbOfDeathMissile.mdl", x, y))
        DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Undead\\OrbOfDeath\\AnnihilationMissile.mdl", x, y))
        RemoveUnit(dammi)
        GroupClear(gdamage)
        DestroyGroup(gdamage)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Triple_Strike_Move_And_Attack_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit damager = LoadUnitHandle(udg_hash, h, 1)
    unit damaged = LoadUnitHandle(udg_hash, h, 2)
    real damage = LoadReal(udg_hash, h, 3)
    integer wait = LoadInteger(udg_hash, h, 4)
    integer lvl = LoadInteger(udg_hash, h, $A)
    real xdd = GetUnitX(damaged)
    real ydd = GetUnitY(damaged)
    real angle = LoadReal(udg_hash, h, 5) + 120.
    real x = xdd + 100. * Cos(angle * bj_DEGTORAD)
    real y = ydd + 100. * Sin(angle * bj_DEGTORAD)
    group g
    unit Picked
    player p
    SaveReal(udg_hash, h, 5, angle)
    wait = wait + 1
    SaveInteger(udg_hash, h, 4, wait)
    if wait <= 4 then
        damage = damage * (.3 + .1 * lvl)
        if wait == 3 then
            SetUnitX(damager, x)
            SetUnitY(damager, y)
            SetUnitFacing(damager, angle + 180.)
            SaveReal(udg_hash, h, 8, xdd)
            SaveReal(udg_hash, h, 9, ydd)
            SetUnitTimeScale(damager, 1.4)
            SetUnitAnimationByIndex(damager, 3)
            TimerStart(t, .6, false, function Trig_Triple_Strike_Move_And_Attack_Actions)
        endif
        if wait == 4 then
            g = CreateGroup()
            GroupEnumUnitsInRange(g, LoadReal(udg_hash, h, 8), LoadReal(udg_hash, h, 9), 200., null)
            p = GetOwningPlayer(damager)
            loop
                Picked = FirstOfGroup(g)
                exitwhen Picked == null
                if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
                    UnitDamageTarget(damager, Picked, damage + 30 * lvl, false, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Other\\Stampede\\StampedeMissileDeath.mdl", Picked, "chest"))
                endif
                GroupRemoveUnit(g, Picked)
            endloop
            DestroyEffect(AddSpecialEffect("Abilities\\Weapons\\PhoenixMissile\\Phoenix_Missile.mdl", LoadReal(udg_hash, h, 8), LoadReal(udg_hash, h, 9)))
            DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Human\\Thunderclap\\ThunderClapCaster.mdl", LoadReal(udg_hash, h, 8), LoadReal(udg_hash, h, 9)))
            TimerStart(t, .0, false, function Trig_Triple_Strike_Move_And_Attack_Actions)
        endif
        if wait < 3 then
            if GetRandomInt(1, 2) == 1 then
                SetUnitAnimationByIndex(damager, 8)
            else
                SetUnitAnimationByIndex(damager, 2)
            endif
            SetUnitX(damager, x)
            SetUnitY(damager, y)
            SetUnitFacing(damager, angle + 180.)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\NightElf\\Blink\\BlinkCaster.mdl", damager, "chest"))
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Other\\Stampede\\StampedeMissileDeath.mdl", damaged, "chest"))
            UnitDamageTarget(damager, damaged, damage, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
        endif
    else
        SaveBoolean(udg_hash, GetHandleId(damager), 61, false)
        DestroyEffect(LoadEffectHandle(udg_hash, h, 6))
        DestroyEffect(LoadEffectHandle(udg_hash, h, 7))
        SetUnitInvulnerable(damager, false)
        SetUnitPathing(damager, true)
        SetUnitAnimation(damager, "Stand")
        SetUnitTimeScale(damager, 1.)
        SetUnitTurnSpeed(damager, GetUnitDefaultTurnSpeed(damager))
        IssueImmediateOrderById(damager, $D0004)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Damage_Unit_With_Wait_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit damaged = LoadUnitHandle(udg_hash, h, 1)
    unit damager = LoadUnitHandle(udg_hash, h, 2)
    real damage = LoadReal(udg_hash, h, 3)
    string str = LoadStr(udg_hash, h, 4)
    if str == "phys" then
        UnitDamageTarget(damager, damaged, damage, false, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endif
    if str == "magic" then
        UnitDamageTarget(damager, damaged, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
    endif
    if str == "clear" then
        UnitDamageTarget(damager, damaged, damage, false, false, ATTACK_TYPE_CHAOS, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
    endif
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Make_Unit_UnInvulnerable_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit damaged = LoadUnitHandle(udg_hash, h, 1)
    SetUnitInvulnerable(damaged, false)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Hil_Unit_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit damaged = LoadUnitHandle(udg_hash, h, 1)
    real hil = LoadReal(udg_hash, h, 2)
    SetUnitState(damaged, UNIT_STATE_LIFE, GetUnitState(damaged, UNIT_STATE_LIFE) + hil)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Trolls_Evasion_Salto_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit damaged = LoadUnitHandle(udg_hash, h, 1)
    integer i = LoadInteger(udg_hash, h, 2)
    if i == 0 then
        SaveInteger(udg_hash, h, 2, 1)
        TimerStart(t, .5, false, function Trig_Trolls_Evasion_Salto_Actions)
        SetUnitTimeScale(damaged, 1.75)
    else
        PauseUnit(damaged, false)
        SetUnitTimeScale(damaged, 1.)
        if GetUnitState(damaged, UNIT_STATE_LIFE) > .405 then
            SetUnitAnimation(damaged, "Stand")
        endif
        SetUnitInvulnerable(damaged, false)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_Dark_Crypt_Fiend_Attack_Unbuff_Dispel_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit damaged = LoadUnitHandle(udg_hash, h, 1)
    SetArmorAbilityLevel(damaged, 2)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Varmosar_Lightning_Destroy_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    lightning l = LoadLightningHandle(udg_hash, h, 1)
    DestroyLightning(l)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_AddDamage_Refresh_Creep_Assists_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    player pr = LoadPlayerHandle(udg_hash, h, 1)
    force players = LoadForceHandle(udg_hash, h, 2)
    integer hdd = LoadInteger(udg_hash, h, 3)
    ForceRemovePlayer(players, pr)
    SaveForceHandle(udg_hash, hdd, 72, players)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_AddDamage_Refresh_Handle_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    integer hdd = LoadInteger(udg_hash, h, 2)
    SaveInteger(udg_hash, hdd, $AA, 0)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_AddDamage_Actions
    unit damager = GetEventDamageSource()
    unit damaged = GetTriggerUnit()
    real damage = GetEventDamage()
    integer hdr = GetHandleId(damager)
    integer hdd = GetHandleId(damaged)
    real xr = GetUnitX(damager)
    real yr = GetUnitY(damager)
    real xd = GetUnitX(damaged)
    real yd = GetUnitY(damaged)
    player pr = GetOwningPlayer(damager)
    player pd = GetOwningPlayer(damaged)
    location locr
    location locd
    unit dammi
    unit Picked
    unit u
    lightning l
    timer t
    integer h
    timer t2
    integer h2
    timer t3
    integer h3
    texttag txt
    integer i
    integer lvl
    effect ef
    real angle
    real r1
    real r2
    real r3
    real r4
    string str
    group g
    group g2
    force players
    real dist
    boolean b
    player p
    group gdamagefromdamager
    group gdamagefromdamaged
    boolean physical = false
    if 1 == 2 then
        t = CreateTimer()
        h = GetHandleId(t)
        SaveInteger(udg_hash, h, 2, hdd)
        TimerStart(t, .0, false, function Trig_AddDamage_Refresh_Handle_Actions)
        t = null
    endif
    if GetUnitAbilityLevel(damaged, 'B00M') > 0 or GetUnitAbilityLevel(damaged, 'B00L') > 0 then
        physical = true
        UnitRemoveAbility(GetTriggerUnit(), 'B00M')
        UnitRemoveAbility(GetTriggerUnit(), 'B00L')
    endif
    gdamagefromdamager = CreateGroup()
    gdamagefromdamaged = CreateGroup()
    if damage >= .01 and physical then
        if GetUnitTypeId(damager) == 'N00W' then
            t = CreateTimer()
            h = GetHandleId(t)
            locr = GetUnitLoc(damager)
            locd = GetUnitLoc(damaged)
            l = AddLightningEx("CLPB", true, xr, yr, GetUnitFlyHeight(damager) + 125. + GetLocationZ(locr), xd, yd, GetUnitFlyHeight(damaged) + 30. + GetLocationZ(locd))
            SaveLightningHandle(udg_hash, h, 1, l)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\Bolt\\BoltImpact.mdl", damaged, "origin"))
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\ChimaeraLightningMissile\\ChimaeraLightningMissile.mdl", damaged, "chest"))
            DestroyEffect(AddSpecialEffectTarget("Effects\\OrbOfLightning.mdx", damaged, "origin"))
            TimerStart(t, .3, false, function Trig_Varmosar_Lightning_Destroy_Actions)
            l = null
            RemoveLocation(locr)
            RemoveLocation(locd)
            locr = null
            locd = null
            t = null
        endif
        if GetUnitAbilityLevel(damager, 'A051') > 0 and GetRandomInt(1, 4) == 1 then
            g = CreateGroup()
            GroupEnumUnitsInRange(g, xd, yd, 250., null)
            DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Other\\Doom\\DoomDeath.mdl", xd, yd))
            loop
                Picked = FirstOfGroup(g)
                exitwhen Picked == null
                if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitEnemy(Picked, pr) and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                    UnitDamageTarget(damager, Picked, 100. + 25 * CountPlayersInForceBJ(udg_IGRAET), false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                    StunUnitTimed(Picked, 1.)
                endif
                GroupRemoveUnit(g, Picked)
            endloop
            GroupClear(g)
            DestroyGroup(g)
            g = null
            Picked = null
        endif
        if GetUnitAbilityLevel(damager, 'A06Z') > 0 and GetRandomInt(1, 'd') <= 8 and LoadInteger(udg_hash, GetHandleId(damager), 64) < GetUnitAbilityLevel(damager, 'A06Z') + 2 then
            dammi = CreateUnit(pr, udg_spirits_of_water[GetUnitAbilityLevel(damager, 'A06Z')], xd, yd, GetRandomReal(0, 360))
            SaveUnitHandle(udg_hash, GetHandleId(dammi), 63, damager)
            SaveInteger(udg_hash, GetHandleId(damager), 64, LoadInteger(udg_hash, GetHandleId(damager), 64) + 1)
        endif
        if GetUnitAbilityLevel(damager, 'A07J') > 0 and GetRandomInt(1, 'd') <= $A and LoadInteger(udg_hash, hdr, 'z') <= $E then
            SetAttackAbilityLevel(damager, 2)
            SetUnitMaxState(damager, UNIT_STATE_MAX_LIFE, 20)
            SaveInteger(udg_hash, hdr, 'z', LoadInteger(udg_hash, hdr, 'z') + 1)
            if LoadInteger(udg_hash, hdr, 'z') == $F then
                ef = AddSpecialEffectTarget("war3mapImported\\s_WateryAura.mdx", damager, "origin")
                SaveEffectHandle(udg_hash, hdr, '{', ef)
                ef = null
            endif
        endif
        if GetUnitTypeId(damager) == 'u00D' and IsUnitType(damaged, UNIT_TYPE_MAGIC_IMMUNE) == false and IsUnitIllusion(damager) == false and GetRandomInt(1, $A) == 1 then
            dammi = CreateUnit(pr, 'h00U', xr, yr, .0)
            UnitApplyTimedLife(dammi, 'BTLF', 2.)
            UnitAddAbility(dammi, 'A08R')
            IssuePointOrderById(dammi, $D00FA, xd, yd)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\AvengerMissile\\AvengerMissile.mdl", damaged, "chest"))
            if GetUnitAbilityLevel(damaged, 'A087') <= 0 then
                UnitAddAbility(damaged, 'A087')
                UnitAddAbility(damaged, 'A0AH')
                UnitAddAbility(damaged, 'A0AG')
                UnitAddAbility(damaged, 'A0D8')
                UnitAddAbility(damaged, 'A0AT')
                UnitAddAbility(damaged, 'A0AS')
            endif
            SetArmorAbilityLevel(damaged, -2)
            t = CreateTimer()
            h = GetHandleId(t)
            SaveUnitHandle(udg_hash, h, 1, damaged)
            TimerStart(t, 10., false, function Trig_Dark_Crypt_Fiend_Attack_Unbuff_Dispel_Actions)
            t = null
            dammi = null
        endif
        if GetUnitAbilityLevel(damager, 'A0EO') > 0 then
            h = GetHandleId(damager)
            lvl = LoadInteger(udg_hash, h, 52)
            i = LoadInteger(udg_hash, h, 53)
            if lvl + i <= 30 * GetUnitAbilityLevel(damager, 'A0EN') - 5 then
                lvl = lvl + i
                SetHeroAgi(damager, GetHeroAgi(damager, false) + i, true)
                ProgressBarAddPercentComplete(LoadUnitHandle(udg_hash, GetHandleId(damager), 'u'), i * 100. / (30 * GetUnitAbilityLevel(damager, 'A0EN') - 5))
                SaveInteger(udg_hash, h, 52, lvl)
            else
                SetHeroAgi(damager, GetHeroAgi(damager, false) - lvl + 30 * GetUnitAbilityLevel(damager, 'A0EN') - 5, true)
                lvl = 30 * GetUnitAbilityLevel(damager, 'A0EN') - 5
                SaveInteger(udg_hash, h, 52, lvl)
            endif
        endif
        if GetUnitTypeId(damaged) == 'n00U' and IsUnitType(damager, UNIT_TYPE_MAGIC_IMMUNE) == false and GetRandomInt(1, 4) == 1 then
            dammi = CreateUnit(pd, 'h00U', xd, yd, .0)
            UnitApplyTimedLife(dammi, 'BTLF', 2.)
            UnitAddAbility(dammi, 'A0E0')
            IssueTargetOrderById(dammi, $D007F, damager)
        endif
        if GetUnitAbilityLevel(damager, 'A08V') > 0 and IsUnitType(damaged, UNIT_TYPE_MAGIC_IMMUNE) == false and GetRandomInt(1, 'd') <= 6 then
            dammi = CreateUnit(pr, 'h00U', xr, yr, .0)
            UnitApplyTimedLife(dammi, 'BTLF', 2.)
            UnitAddAbility(dammi, 'A08Z')
            IssueTargetOrderById(dammi, $D00CB, damaged)
            dammi = null
        endif
        if GetUnitAbilityLevel(damager, 'A0E4') > 0 and IsUnitType(damaged, UNIT_TYPE_MAGIC_IMMUNE) == false and GetRandomInt(1, 'd') <= $F then
            dammi = CreateUnit(pr, 'h00U', xr, yr, .0)
            UnitApplyTimedLife(dammi, 'BTLF', 2.)
            UnitAddAbility(dammi, 'A092')
            IssueTargetOrderById(dammi, $D006B, damaged)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\DeathCoil\\DeathCoilSpecialArt.mdl", damaged, "chest"))
        endif
        if GetUnitAbilityLevel(damaged, 'A0E5') > 0 and GetRandomInt(1, 5) == 1 and 1 == 2 then
            t = CreateTimer()
            h = GetHandleId(t)
            SaveUnitHandle(udg_hash, h, 1, damaged)
            SaveInteger(udg_hash, h, 2, 0)
            if IsTerrainPathable(xd + 50. * Cos((180. + bj_RADTODEG * Atan2(yr - yd, xr - xd)) * bj_DEGTORAD), yd + 50. * Sin((180. + bj_RADTODEG * Atan2(yr - yd, xr - xd)) * bj_DEGTORAD), PATHING_TYPE_WALKABILITY) == false then
                SetUnitX(damaged, xd + 50. * Cos((180. + bj_RADTODEG * Atan2(yr - yd, xr - xd)) * bj_DEGTORAD))
                SetUnitY(damaged, yd + 50. * Sin((180. + bj_RADTODEG * Atan2(yr - yd, xr - xd)) * bj_DEGTORAD))
            endif
            DestroyEffect(AddSpecialEffect("Objects\\Spawnmodels\\Undead\\ImpaleTargetDust\\ImpaleTargetDust.mdl", xd + 50. * Cos((180. + bj_RADTODEG * Atan2(yr - yd, xr - xd)) * bj_DEGTORAD), yd + 50. * Sin((180. + bj_RADTODEG * Atan2(yr - yd, xr - xd)) * bj_DEGTORAD)))
            DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Undead\\CarrionSwarm\\CarrionSwarmDamage.mdl", xd + 50. * Cos((180. + bj_RADTODEG * Atan2(yr - yd, xr - xd)) * bj_DEGTORAD), yd + 50. * Sin((180. + bj_RADTODEG * Atan2(yr - yd, xr - xd)) * bj_DEGTORAD)))
            SetUnitFacing(damaged, bj_RADTODEG * Atan2(yr - yd, xr - xd))
            PauseUnit(damaged, true)
            SetUnitTimeScale(damaged, 10.)
            SetUnitAnimationByIndex(damaged, 2)
            txt = CreateTextTag()
            SetTextTagText(txt, "|cFFFF0000miss!|r", .0275)
            SetTextTagPos(txt, xd, yd, .0)
            SetTextTagColor(txt, 0, 0, 0, $C8)
            SetTextTagVelocity(txt, .0221875 * Cos(45. + GetRandomReal(.0, 90.) * bj_DEGTORAD), .0221875 * Sin(45. + GetRandomReal(.0, 90.) * bj_DEGTORAD))
            SetTextTagLifespan(txt, 3.)
            SetTextTagFadepoint(txt, .0)
            SetTextTagPermanent(txt, false)
            TimerStart(t, .04, false, function Trig_Trolls_Evasion_Salto_Actions)
            t = CreateTimer()
            h = GetHandleId(t)
            SaveUnitHandle(udg_hash, h, 1, damaged)
            SaveReal(udg_hash, h, 2, damage)
            if GetUnitState(damaged, UNIT_STATE_LIFE) < damage then
                SetUnitInvulnerable(damaged, true)
            else
                TimerStart(t, .0, false, function Trig_Hil_Unit_Actions)
            endif
            t = null
        endif
        if GetUnitAbilityLevel(damager, 'A09E') > 0 and GetRandomInt(1, 2) == 1 then
            h = GetHandleId(damager)
            i = 0
            i = LoadInteger(udg_hash, h, 54)
            if i <= 0 then
                i = 1
                ef = AddSpecialEffectTarget("Abilities\\Spells\\Orc\\Bloodlust\\BloodlustTarget.mdl", damager, "hand, left")
                SaveEffectHandle(udg_hash, h, 55, ef)
                ef = AddSpecialEffectTarget("Abilities\\Spells\\Orc\\Bloodlust\\BloodlustTarget.mdl", damager, "hand, right")
                SaveEffectHandle(udg_hash, h, 56, ef)
                ef = null
            endif
            if i <= 8 and i > 0 then
                i = i + 1
                SaveInteger(udg_hash, h, 54, i)
                SetAttackAbilityLevel(damager, 6)
            endif
            if i == 8 then
                i = i + $A
                SaveInteger(udg_hash, h, 54, i)
                ef = AddSpecialEffectTarget("Abilities\\Spells\\Orc\\TrollBerserk\\HeadhunterWEAPONSLeft.mdl", damager, "overhead")
                SaveEffectHandle(udg_hash, h, 57, ef)
                IssueImmediateOrderById(damager, $D0084)
                ef = null
            endif
        endif
        if GetUnitAbilityLevel(damaged, 'A0ET') > 0 and LoadBoolean(udg_hash, GetHandleId(damaged), 1) then
            lvl = GetUnitAbilityLevel(damaged, 'A0EU')
            r1 = .03 * GetUnitAbilityLevel(damaged, 'A0ET') + .05
            r2 = GetUnitFacing(damaged)
            angle = Atan2(GetUnitY(damaged) - GetUnitY(damager), GetUnitX(damaged) - GetUnitX(damager)) * bj_RADTODEG + 360.
            if angle <= r2 + 240. and angle >= r2 + 120. then
                r1 = r1 * 2
                if lvl > 0 and GetRandomReal(0, 'd') <= $B + lvl * 4 then
                    r1 = 1.
                    r3 = damage + (.05 + .05 * lvl) * GetHeroStr(damaged, true)
                    CreateTexttag("" + SubString(R2S(r3), 0, StringLength(R2S(r3)) - 2), .023, 'x', xd, yd, .0, .0, .035, 3.5)
                    GroupAddUnit(gdamagefromdamaged, damager)
                    SaveReal(udg_hash, hdr, $A0, LoadReal(udg_hash, hdr, $A0) + r3)
                    dammi = CreateUnit(pd, 'h00U', xd, yd, .0)
                    UnitApplyTimedLife(dammi, 'BTLF', 2.)
                    UnitAddAbility(dammi, 'A0EV')
                    IssueTargetOrderById(dammi, $D007F, damager)
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Human\\Defend\\DefendCaster.mdl", damaged, "origin"))
                endif
            endif
            SetUnitState(damaged, UNIT_STATE_LIFE, GetUnitState(damaged, UNIT_STATE_LIFE) + damage * r1)
        endif
        if GetUnitAbilityLevel(damager, 'A0F3') > 0 then
            u = udg_herounit[GetPlayerId(pr) + 1]
            if LoadInteger(udg_hash, GetHandleId(u), 60) < GetUnitAbilityLevel(damager, 'A0F3') + 1 and GetUnitAbilityLevel(damager, 'Aloc') <= 0 and (GetRandomInt(1, 'd') < 3 + 2 * GetUnitAbilityLevel(damager, 'A0F3') and IsUnitIllusion(damager) == false) or (GetRandomInt(1, 'd') < 2 + GetUnitAbilityLevel(damager, 'A0F3') and IsUnitIllusion(damager)) then
                dammi = CreateUnit(pr, 'h00U', xr, yr, .0)
                UnitApplyTimedLife(dammi, 'BTLF', 1.)
                UnitAddAbility(dammi, 'A0AY')
                SetUnitAbilityLevel(dammi, 'A0AY', 1 + GetUnitAbilityLevel(u, 'A0F2'))
                IssueTargetOrderById(dammi, $D0132, damager)
                SaveBoolean(udg_hash, GetHandleId(dammi), 3, false)
            endif
        endif
        if GetUnitAbilityLevel(damager, 'B01P') >= 1 then
            UnitRemoveAbility(damager, 'B01P')
            UnitRemoveAbility(damager, 'A0GY')
        endif
        if GetUnitAbilityLevel(damaged, 'B01P') >= 1 and GetUnitAbilityLevel(damaged, 'A0GY') < 1 then
            UnitAddAbility(damaged, 'A0GY')
        endif
        if GetUnitAbilityLevel(damaged, 'A09Y') == 1 then
            PauseUnit(damaged, false)
            UnitRemoveAbility(damaged, 'A09Y')
            dammi = CreateUnit(GetOwningPlayer(damaged), 'h013', xr, yr, 0)
            UnitAddAbility(dammi, 'A0HF')
            SetUnitAbilityLevel(dammi, 'A0HF', GetUnitAbilityLevel(damaged, 'A0GZ'))
            IssueTargetOrderById(dammi, $D02B6, damager)
            UnitApplyTimedLife(dammi, 'BTLF', .5)
        endif
        if GetUnitAbilityLevel(damager, 'B03I') > 0 and GetRandomInt(1, 'd') <= 20 then
            dammi = CreateUnit(GetOwningPlayer(damager), 'h013', xr, yr, 0)
            UnitAddAbility(dammi, 'A0HK')
            IssueTargetOrderById(dammi, $D0062, damaged)
            UnitApplyTimedLife(dammi, 'BTLF', 1.5)
            UnitRemoveAbility(damager, 'B03I')
        endif
        if GetUnitAbilityLevel(damager, 'A0FF') > 0 and GetRandomInt(1, 'd') <= 8 + 2 * GetUnitAbilityLevel(damager, 'A0FF') and IsUnitIllusion(damager) == false and LoadBoolean(udg_hash, hdr, 61) == false and GetUnitState(damaged, UNIT_STATE_LIFE) > .405 then
            t = CreateTimer()
            h = GetHandleId(t)
            SaveUnitHandle(udg_hash, h, 1, damager)
            SaveUnitHandle(udg_hash, h, 2, damaged)
            SaveReal(udg_hash, h, 3, damage)
            SaveInteger(udg_hash, h, 4, 0)
            SaveReal(udg_hash, h, 5, bj_RADTODEG * Atan2(yr - yd, xr - xd))
            SaveBoolean(udg_hash, hdr, 61, true)
            SaveInteger(udg_hash, h, $A, GetUnitAbilityLevel(damager, 'A0FF'))
            UnitPeriodicPostionMove(damager, .02, 1.2)
            SetUnitInvulnerable(damager, true)
            SetUnitPathing(damager, false)
            SetUnitAnimationByIndex(damager, 2)
            SetUnitTimeScale(damager, 4.)
            SetUnitTurnSpeed(damager, 3.)
            if GetRandomInt(1, 2) == 1 then
                SetUnitAnimationByIndex(damager, 8)
            else
                SetUnitAnimationByIndex(damager, 2)
            endif
            ef = AddSpecialEffectTarget("Abilities\\Weapons\\PhoenixMissile\\Phoenix_Missile_mini.mdl", damager, "weapon")
            SaveEffectHandle(udg_hash, h, 6, ef)
            ef = AddSpecialEffectTarget("Abilities\\Weapons\\ZigguratMissile\\ZigguratMissile.mdl", damager, "weapon")
            SaveEffectHandle(udg_hash, h, 7, ef)
            ef = null
            TimerStart(t, .2, true, function Trig_Triple_Strike_Move_And_Attack_Actions)
            t = null
        endif
        if GetUnitAbilityLevel(damager, 'A0GH') > 0 and GetRandomInt(1, 'd') <= 40 and IsUnitIllusion(damager) == false then
            angle = bj_RADTODEG * Atan2(yd - yr, xd - xr)
            r1 = 200.
            r2 = 100.
            r3 = xr + 50. * Cos(angle * bj_DEGTORAD)
            r4 = yr + 50. * Sin(angle * bj_DEGTORAD)
            g = CreateGroup()
            dammi = CreateUnit(pr, 'h01P', r3, r4, angle)
            SetUnitVertexColor(dammi, $DC, $DC, $DC, 'd')
            SetUnitAnimation(dammi, "stand")
            SetUnitTimeScale(dammi, 1.5)
            SetUnitAnimationByIndex(dammi, 1)
            t = CreateTimer()
            h = GetHandleId(t)
            SaveUnitHandle(udg_hash, h, 1, damager)
            SaveReal(udg_hash, h, 2, r1)
            SaveReal(udg_hash, h, 3, r2)
            SaveInteger(udg_hash, h, 4, 66)
            SaveUnitHandle(udg_hash, h, 5, dammi)
            SaveGroupHandle(udg_hash, h, 6, g)
            ef = AddSpecialEffectTarget("Abilities\\Spells\\Human\\Feedback\\ArcaneTowerAttack.mdl", dammi, "chest")
            SaveEffectHandle(udg_hash, h, 7, ef)
            ef = null
            MoveUnit(dammi, 2., 400., .0, angle, .0, true)
            TimerStart(t, .03, true, function Trig_Spirit_of_Absorption_Actions)
            t = null
            dammi = null
        endif
        if GetUnitAbilityLevel(damager, 'A09O') > 0 and IsUnitType(damaged, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitState(damaged, UNIT_STATE_MAX_MANA) > .0 then
            GroupAddUnit(gdamagefromdamager, damaged)
            SaveReal(udg_hash, hdd, $9E, LoadReal(udg_hash, hdd, $9E) + 15.)
            SetUnitState(damaged, UNIT_STATE_MANA, GetUnitState(damaged, UNIT_STATE_MANA) - 15.)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Human\\Feedback\\ArcaneTowerAttack.mdl", damaged, "origin"))
        endif
        r1 = LoadReal(udg_hash, hdr, 68)
        if GetUnitAbilityLevel(damager, 'A0H2') > 0 and r1 > 0 then
            r2 = r1 - damage
            r3 = GetUnitState(damaged, UNIT_STATE_LIFE)
            SaveReal(udg_hash, hdr, 68, r2)
            if r2 < .0 then
                r2 = damage
                UnitRemoveAbility(damager, 'A0H2')
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\DevourMagic\\DevourMagicBirthMissile.mdl", damager, "hand,right"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\DevourMagic\\DevourMagicBirthMissile.mdl", damager, "hand,left"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\DevourMagic\\DevourMagicBirthMissile.mdl", damager, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\DevourMagic\\DevourMagicBirthMissile.mdl", damager, "weapon"))
            endif
            t = CreateTimer()
            h = GetHandleId(t)
            SaveUnitHandle(udg_hash, h, 1, damaged)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\DeathandDecay\\DeathandDecayDamage.mdl", damaged, "chest"))
            if damage >= r3 then
                SetUnitInvulnerable(damaged, true)
                TimerStart(t, .0, false, function Trig_Make_Unit_UnInvulnerable_Actions)
            else
                SaveReal(udg_hash, h, 2, damage)
                TimerStart(t, .0, false, function Trig_Hil_Unit_Actions)
            endif
            t = null
        endif
        if GetUnitAbilityLevel(damaged, 'A0HN') > 0 and GetRandomInt(1, 'd') <= 40 then
            r1 = damage / 2
            r2 = GetUnitState(damaged, UNIT_STATE_LIFE)
            r3 = SquareRoot((xr - xd) * (xr - xd) + (yr - yd) * (yr - yd))
            if damage >= r2 and r1 < r2 then
                t = CreateTimer()
                h = GetHandleId(t)
                SaveUnitHandle(udg_hash, h, 1, damaged)
                SetUnitInvulnerable(damaged, true)
                TimerStart(t, .0, false, function Trig_Make_Unit_UnInvulnerable_Actions)
                GroupAddUnit(gdamagefromdamager, damaged)
                SaveReal(udg_hash, hdd, $9E, LoadReal(udg_hash, hdd, $9E) + r1)
            endif
            if damage < r2 then
                t = CreateTimer()
                h = GetHandleId(t)
                SaveUnitHandle(udg_hash, h, 1, damaged)
                SaveReal(udg_hash, h, 2, r1)
                TimerStart(t, .0, false, function Trig_Hil_Unit_Actions)
            endif
            t = CreateTimer()
            h = GetHandleId(t)
            if r3 <= 225. then
                GroupAddUnit(gdamagefromdamaged, damager)
                SaveReal(udg_hash, hdr, $A0, LoadReal(udg_hash, hdr, $A0) + 50.)
                SaveUnitHandle(udg_hash, h, 1, damager)
                SetAttackAbilityLevel(damager, -$E)
                TimerStart(t, 10., false, function Trig_Pancir_Iachera_Actions)
                StunUnitTimed(damager, 1.45)
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\SearingArrow\\SearingArrowMissile.mdl", damager, "weapon"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\SearingArrow\\SearingArrowMissile.mdl", damager, "hand,right"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\SearingArrow\\SearingArrowMissile.mdl", damager, "hand,left"))
            else
                angle = bj_RADTODEG * Atan2(yr - yd, xr - xd)
                dammi = CreateUnit(pd, 'h00U', GetUnitX(damaged), GetUnitY(damaged), angle)
                SetUnitFlyHeight(dammi, 50., .0)
                SetUnitFacing(dammi, angle)
                ef = AddSpecialEffectTarget("Abilities\\Weapons\\RedDragonBreath\\RedDragonMissile.mdl", dammi, "chest")
                SaveUnitHandle(udg_hash, h, 1, damaged)
                SaveUnitHandle(udg_hash, h, 2, dammi)
                SaveInteger(udg_hash, h, 3, 50)
                SaveReal(udg_hash, h, 4, angle)
                SaveReal(udg_hash, h, 5, 250.)
                SaveReal(udg_hash, h, 6, 1.45)
                SaveEffectHandle(udg_hash, h, 7, ef)
                TimerStart(t, .03, true, function Trig_Pancir_Iachera_Periodic_Actions)
                ef = null
                dammi = null
            endif
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\FireBallMissile\\FireBallMissile.mdl", damager, "chest"))
            t = null
        endif
        if GetUnitAbilityLevel(damager, 'A00K') > 0 and IsUnitType(damaged, UNIT_TYPE_MAGIC_IMMUNE) == false then
            dammi = CreateUnit(pr, 'h00U', xr, yr, .0)
            UnitApplyTimedLife(dammi, 'BTLF', 2.)
            UnitAddAbility(dammi, 'A01T')
            IssueTargetOrderById(dammi, $D0102, damaged)
            dammi = null
        endif
        if GetUnitAbilityLevel(damager, 'A0AW') > 0 and IsUnitType(damaged, UNIT_TYPE_MAGIC_IMMUNE) == false and $B + 3 * GetUnitAbilityLevel(damager, 'A0AW') >= GetRandomInt(1, 'd') then
            GroupAddUnit(gdamagefromdamager, damaged)
            SaveReal(udg_hash, hdd, $9E, LoadReal(udg_hash, hdd, $9E) + (15. + $A * GetUnitAbilityLevel(damager, 'A0AW')))
            StunUnitTimed(damaged, .4 + .2 * GetUnitAbilityLevel(damager, 'A0AW'))
        endif
        if GetUnitAbilityLevel(damager, 'A0HV') > 0 and GetRandomInt(1, 'd') <= 18 then
            r1 = damage * .7 + 20.
            GroupAddUnit(gdamagefromdamager, damaged)
            SaveReal(udg_hash, hdd, $9E, LoadReal(udg_hash, hdd, $9E) + r1)
            CreateTexttag(udg_ColorString[1] + I2S(R2I(r1 + damage)) + "!|r", .025, $FF, xd - 18., yd + 15., .0, .0, .035, 3.5)
        endif
        if GetUnitAbilityLevel(damager, 'A0K0') > 0 and GetRandomInt(1, 'd') <= $F then
            r1 = damage * .7 + 10.
            UnitDamageTarget(damager, damaged, r1, false, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            CreateTexttag(udg_ColorString[1] + I2S(R2I(r1 + damage)) + "!|r", .025, $FF, xd - 18., yd + 15., .0, .0, .035, 3.5)
        endif
        r1 = GetUnitState(damaged, UNIT_STATE_LIFE)
        r2 = GetUnitState(damaged, UNIT_STATE_MAX_LIFE)
        if (GetUnitAbilityLevel(damager, 'A0I1') > 0 and r2 * .3 > r1) or (GetUnitAbilityLevel(damager, 'A0I3') > 0 and r2 * .4 > r1) or (GetUnitAbilityLevel(damager, 'A0I2') > 0 and r2 * .5 > r1) then
            if GetUnitAbilityLevel(damager, 'A0I1') > 0 then
                r3 = 18.
            endif
            if GetUnitAbilityLevel(damager, 'A0I3') > 0 then
                r3 = 27.
            endif
            if GetUnitAbilityLevel(damager, 'A0I2') > 0 then
                r3 = 36.
            endif
            DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Critters\\Albatross\\CritterBloodAlbatross.mdl", damaged, "chest"))
            GroupAddUnit(gdamagefromdamager, damaged)
            SaveReal(udg_hash, hdd, $9E, LoadReal(udg_hash, hdd, $9E) + r3)
        endif
        if (GetUnitAbilityLevel(damager, 'A0I5') > 0 and GetRandomInt(1, 'd') <= 20) or (GetUnitAbilityLevel(damager, 'A0I4') > 0 and GetRandomInt(1, 'd') <= 25) or (GetUnitAbilityLevel(damager, 'A0I6') > 0 and GetRandomInt(1, 'd') <= 30) then
            if GetUnitAbilityLevel(damager, 'A0I6') > 0 then
                lvl = 3
            endif
            if GetUnitAbilityLevel(damager, 'A0I4') > 0 then
                lvl = 2
            endif
            if GetUnitAbilityLevel(damager, 'A0I5') > 0 then
                lvl = 1
            endif
            dammi = CreateUnit(pr, 'h00U', xd, yd, .0)
            UnitApplyTimedLife(dammi, 'BTLF', 2.)
            UnitAddAbility(dammi, 'A0HX')
            SetUnitAbilityLevel(dammi, 'A0HX', lvl)
            IssueTargetOrderById(dammi, $D006B, damaged)
            dammi = null
            DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodKnight.mdl", damaged, "origin"))
            DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodPriest.mdl", damaged, "origin"))
        endif
        if GetUnitAbilityLevel(damager, 'A0IA') > 0 and GetRandomInt(1, 'd') <= 22 then
            GroupAddUnit(gdamagefromdamager, damaged)
            SaveReal(udg_hash, hdd, $9E, LoadReal(udg_hash, hdd, $9E) + (25. + .3 * GetHeroStr(damager, true)))
            StunUnitTimed(damaged, 1.25)
        endif
        if GetUnitAbilityLevel(damager, 'A0J2') >= 1 then
            GroupAddUnit(gdamagefromdamager, damaged)
            SaveReal(udg_hash, hdd, $9E, LoadReal(udg_hash, hdd, $9E) + .5 * GetHeroStr(damager, true))
            DestroyEffect(AddSpecialEffectTarget("Effects\\AxeEffect.mdl", damaged, "chest"))
            DestroyEffect(AddSpecialEffectTarget("Effects\\AxeEffect.mdl", damaged, "origin"))
            DestroyEffect(AddSpecialEffect("Effects\\AxeEffect.mdl", xd, yd))
        endif
        if GetUnitAbilityLevel(damager, 'A0JH') >= 1 then
            dammi = CreateUnit(pr, 'h00U', xr, yr, .0)
            UnitApplyTimedLife(dammi, 'BTLF', 1.)
            UnitAddAbility(dammi, 'A0J3')
            IssueTargetOrderById(dammi, $D006B, damaged)
            dammi = null
        endif
        if GetUnitAbilityLevel(damager, 'A0JI') >= 1 then
            t = LoadTimerHandle(udg_hash, hdr, 92)
            if t != null then
                i = LoadInteger(udg_hash, GetHandleId(t), 1)
                if i <= 58 then
                    i = i + 2
                    SetAttackSpeedAbilityLevel(damager, 2)
                    SaveInteger(udg_hash, GetHandleId(t), 1, i)
                else
                    ef = LoadEffectHandle(udg_hash, GetHandleId(t), 3)
                    if ef == null then
                        ef = AddSpecialEffectTarget("Abilities\\Spells\\Other\\Tornado\\Tornado_Target.mdl", damager, "weapon")
                        SaveEffectHandle(udg_hash, GetHandleId(t), 3, ef)
                        ef = AddSpecialEffectTarget("Abilities\\Spells\\Other\\Tornado\\Tornado_Target.mdl", damager, "chest")
                        SaveEffectHandle(udg_hash, GetHandleId(t), 4, ef)
                    endif
                    ef = null
                endif
            else
                t = CreateTimer()
                SaveTimerHandle(udg_hash, hdr, 92, t)
                SetAttackSpeedAbilityLevel(damager, 2)
                SaveInteger(udg_hash, GetHandleId(t), 1, 2)
                SaveUnitHandle(udg_hash, GetHandleId(t), 2, damager)
            endif
            TimerStart(t, 15., false, function Trig_Wind_Bow_Remove_Attack_Speed_Actions)
            t = null
        endif
        if GetUnitAbilityLevel(damager, 'A0LE') >= 1 then
            r1 = .15 * damage
            str = LoadStr(udg_hash, GetUnitTypeId(damager), 70)
            if str == "str" then
                r2 = GetHeroStr(damager, true) / 2
            endif
            if str == "agi" then
                r2 = GetHeroAgi(damager, true) / 2
            endif
            if str == "int" then
                r2 = GetHeroInt(damager, true) / 2
            endif
            r3 = 150. + r2
            g = CreateGroup()
            GroupEnumUnitsInRange(g, xd, yd, r3, null)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Other\\Cleave\\CleaveDamageTarget.mdl", damaged, "chest"))
            loop
                Picked = FirstOfGroup(g)
                exitwhen Picked == null
                if IsUnitEnemy(Picked, pr) and Picked != damaged and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                    GroupAddUnit(gdamagefromdamager, Picked)
                    SaveReal(udg_hash, GetHandleId(Picked), $9F, LoadReal(udg_hash, GetHandleId(Picked), $9F) + r1)
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Other\\Cleave\\CleaveDamageTarget.mdl", Picked, "chest"))
                endif
                GroupRemoveUnit(g, Picked)
            endloop
            GroupClear(g)
            DestroyGroup(g)
            g = null
        endif
        if GetUnitAbilityLevel(damager, 'A0LI') >= 1 then
            r1 = .25 * damage
            str = LoadStr(udg_hash, GetUnitTypeId(damager), 70)
            if str == "str" then
                r2 = GetHeroStr(damager, true) / 1.75
            endif
            if str == "agi" then
                r2 = GetHeroAgi(damager, true) / 1.75
            endif
            if str == "int" then
                r2 = GetHeroInt(damager, true) / 1.75
            endif
            r3 = 150. + r2
            g = CreateGroup()
            GroupEnumUnitsInRange(g, xd, yd, r3, null)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Other\\Cleave\\CleaveDamageTarget.mdl", damaged, "chest"))
            loop
                Picked = FirstOfGroup(g)
                exitwhen Picked == null
                if IsUnitEnemy(Picked, pr) and Picked != damaged and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                    GroupAddUnit(gdamagefromdamager, Picked)
                    SaveReal(udg_hash, GetHandleId(Picked), $9F, LoadReal(udg_hash, GetHandleId(Picked), $9F) + r1)
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Other\\Cleave\\CleaveDamageTarget.mdl", Picked, "chest"))
                endif
                GroupRemoveUnit(g, Picked)
            endloop
            GroupClear(g)
            DestroyGroup(g)
            g = null
        endif
        if GetUnitAbilityLevel(damager, 'A0LJ') >= 1 and GetRandomInt(1, 'd') <= 30 then
            r1 = .5 * GetHeroStr(damager, true)
            g = CreateGroup()
            GroupEnumUnitsInRange(g, xd, yd, 150., null)
            loop
                Picked = FirstOfGroup(g)
                if IsUnitEnemy(Picked, pr) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                    GroupAddUnit(gdamagefromdamager, Picked)
                    SaveReal(udg_hash, GetHandleId(Picked), $9E, LoadReal(udg_hash, GetHandleId(Picked), $9E) + r1)
                    DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Undead\\UndeadBlood\\UndeadBloodGhoul.mdl", Picked, "origin"))
                    StunUnitTimed(Picked, .75)
                endif
                GroupRemoveUnit(g, Picked)
            endloop
            GroupClear(g)
            DestroyGroup(g)
            g = null
        endif
        if GetUnitAbilityLevel(damager, 'A0LP') > 0 and GetRandomInt(1, 'd') <= 25 then
            if GetUnitState(damaged, UNIT_STATE_LIFE) < GetUnitState(damaged, UNIT_STATE_MAX_LIFE) * .5 then
                r1 = damage * 3.4 + 80.
                CreateTexttag(udg_ColorString[1] + I2S(R2I(r1 + damage)) + "!|r", .03, $FF, xd - 18., yd + 15., .0, .0, .035, 3.5)
            else
                r1 = damage * 1.2 + 40.
                CreateTexttag(udg_ColorString[1] + I2S(R2I(r1 + damage)) + "!|r", .025, $FF, xd - 18., yd + 15., .0, .0, .035, 3.5)
            endif
            GroupAddUnit(gdamagefromdamager, damaged)
            SaveReal(udg_hash, hdd, $9F, LoadReal(udg_hash, hdd, $9F) + r1)
            dammi = CreateUnit(pr, 'h00U', xd, yd, .0)
            UnitApplyTimedLife(dammi, 'BTLF', 2.)
            UnitAddAbility(dammi, 'A0LQ')
            IssueTargetOrderById(dammi, $D006B, damaged)
            dammi = null
            DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodSorceress.mdl", damaged, "origin"))
            DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Other\\HumanBloodCinematicEffect\\HumanBloodCinematicEffect.mdl", damaged, "origin"))
            DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodKnight.mdl", damaged, "origin"))
            DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodPeasant.mdl", damaged, "origin"))
        endif
        if LoadBoolean(udg_hash, hdr, 99) then
            r1 = (GetUnitState(damager, UNIT_STATE_LIFE) - GetUnitState(damaged, UNIT_STATE_LIFE)) / 10.
            if r1 < 0 then
                r1 = -r1
            endif
            r1 = r1 + R2I(GetHeroStr(damager, true) * .75)
            if r1 > 150. then
                r1 = 150.
            endif
            GroupAddUnit(gdamagefromdamager, damaged)
            SaveReal(udg_hash, hdd, $9E, LoadReal(udg_hash, hdd, $9E) + r1)
            DestroyEffectWithWait(AddSpecialEffectTarget("Effects\\BloodBreathDamage.mdx", damaged, "origin"), .35)
            DestroyEffectWithWait(AddSpecialEffectTarget("Effects\\BloodElementalMisile.mdx", damaged, "origin"), .35)
        endif
        if GetUnitAbilityLevel(damager, 'A0M8') > 0 then
            if LoadBoolean(udg_hash, hdr, 'q') == false then
                r1 = LoadReal(udg_hash, hdr, 'p')
                r2 = 360. + GetUnitAbilityLevel(damager, 'A0M8') * 40.
                r1 = r1 + damage
                ProgressBarAddPercentComplete(LoadUnitHandle(udg_hash, GetHandleId(damager), 'v'), damage * 100. / r2)
                if r1 >= r2 then
                    SaveBoolean(udg_hash, hdr, 'q', true)
                    SaveReal(udg_hash, hdr, 'p', .0)
                    ef = AddSpecialEffectTarget("Abilities\\Spells\\Human\\slow\\slowtarget.mdl", damager, "weapon")
                    SaveEffectHandle(udg_hash, hdr, 'r', ef)
                    ef = AddSpecialEffectTarget("Effects\\LifeHigh.mdx", damager, "weapon")
                    SaveEffectHandle(udg_hash, hdr, 's', ef)
                    ef = null
                else
                    SaveReal(udg_hash, hdr, 'p', r1)
                endif
            else
                RemoveUnit(LoadUnitHandle(udg_hash, GetHandleId(damager), 'v'))
                AddProgressBar(damager, 235. + 3. * GetUnitAbilityLevel(damager, 'A0M8'), .9 + .05 * GetUnitAbilityLevel(damager, 'A0M8'), 1., true, false, 'v', $F8, $9A, 0)
                g = CreateGroup()
                GroupEnumUnitsInRange(g, xd, yd, 250., null)
                lvl = GetUnitAbilityLevel(damager, 'A0M8')
                r3 = damage * (.25 + .25 * lvl)
                r1 = 25 + lvl * $A + GetHeroStr(damager, true) * (.3 + .2 * lvl)
                r2 = 25 + lvl * $A + GetHeroInt(damager, true) * (.3 + .2 * lvl)
                GroupAddUnit(gdamagefromdamager, damaged)
                SaveReal(udg_hash, hdd, $9E, LoadReal(udg_hash, hdd, $9E) + r3)
                dammi = CreateUnit(pr, 'h00U', xd, yd, .0)
                UnitApplyTimedLife(dammi, 'BTLF', 3.)
                SetUnitScale(dammi, .5, .5, .5)
                SetUnitPathing(dammi, false)
                SetUnitX(dammi, xd)
                SetUnitY(dammi, yd)
                DestroyEffect(AddSpecialEffectTarget("Effects\\LightNova.mdl", dammi, "origin"))
                dammi = null
                DestroyEffect(AddSpecialEffectTarget("Effects\\DivineRage.mdx", damager, "weapon"))
                ef = LoadEffectHandle(udg_hash, hdr, 'r')
                DestroyEffect(ef)
                ef = LoadEffectHandle(udg_hash, hdr, 's')
                DestroyEffect(ef)
                ef = null
                SaveBoolean(udg_hash, hdr, 'q', false)
                loop
                    Picked = FirstOfGroup(g)
                    exitwhen Picked == null
                    if IsUnitEnemy(Picked, pr) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
                        GroupAddUnit(gdamagefromdamager, Picked)
                        SaveReal(udg_hash, GetHandleId(Picked), $9E, LoadReal(udg_hash, GetHandleId(Picked), $9E) + r1)
                        DestroyEffect(AddSpecialEffectTarget("Effects\\DivineRage.mdx", Picked, "origin"))
                        dammi = CreateUnit(pr, 'h00U', xd, yd, .0)
                        UnitApplyTimedLife(dammi, 'BTLF', 1.)
                        UnitAddAbility(dammi, 'A0M9')
                        IssueTargetOrderById(dammi, $D006B, Picked)
                        dammi = null
                    endif
                    if IsUnitAlly(Picked, pr) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
                        SetUnitState(Picked, UNIT_STATE_LIFE, GetUnitState(Picked, UNIT_STATE_LIFE) + r2)
                        DestroyEffect(AddSpecialEffectTarget("Effects\\MegaHeal.mdx", Picked, "origin"))
                        DestroyEffectWithWait(AddSpecialEffectTarget("Abilities\\Spells\\Human\\Heal\\HealTarget.mdl", Picked, "origin"), 2.)
                    endif
                    GroupRemoveUnit(g, Picked)
                endloop
                Picked = null
            endif
            GroupClear(g)
            DestroyGroup(g)
            g = null
        endif
        if GetUnitAbilityLevel(damager, 'A0JA') >= 1 and GetRandomInt(1, 'd') <= 20 and GetUnitAbilityLevel(damaged, 'A0JC') < 1 then
            dammi = CreateUnit(pr, 'h013', xr, yr, .0)
            UnitApplyTimedLife(dammi, 'BTLF', 1.5)
            UnitAddAbility(dammi, 'A0JD')
            IssueTargetOrderById(dammi, $D006B, damaged)
            dammi = null
        endif
        if GetUnitAbilityLevel(damager, 'A0K3') > 0 and GetRandomInt(1, 'd') <= $F and IsUnitIllusion(damager) == false then
            r1 = .3 * GetHeroStr(damager, true)
            g = CreateGroup()
            GroupEnumUnitsInRange(g, xr, yr, 250., null)
            loop
                Picked = FirstOfGroup(g)
                exitwhen Picked == null
                if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitEnemy(Picked, pr) and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false then
                    GroupAddUnit(gdamagefromdamager, Picked)
                    SaveReal(udg_hash, GetHandleId(Picked), $9E, LoadReal(udg_hash, GetHandleId(Picked), $9E) + r1)
                endif
                GroupRemoveUnit(g, Picked)
            endloop
            GroupClear(g)
            DestroyGroup(g)
            g = null
        endif
        if GetUnitAbilityLevel(damager, 'A0K4') > 0 and GetRandomInt(1, 'd') <= 30 and IsUnitIllusion(damager) == false then
            r1 = .6 * GetHeroStr(damager, true)
            g = CreateGroup()
            GroupEnumUnitsInRange(g, xr, yr, 300., null)
            loop
                Picked = FirstOfGroup(g)
                exitwhen Picked == null
                if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitEnemy(Picked, pr) and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false then
                    GroupAddUnit(gdamagefromdamager, Picked)
                    SaveReal(udg_hash, GetHandleId(Picked), $9E, LoadReal(udg_hash, GetHandleId(Picked), $9E) + r1)
                endif
                GroupRemoveUnit(g, Picked)
            endloop
            GroupClear(g)
            DestroyGroup(g)
            g = null
            Picked = null
        endif
        if GetUnitAbilityLevel(damager, 'A0K4') > 0 and GetRandomInt(1, 'd') <= $F and IsUnitIllusion(damager) == false then
            g = CreateGroup()
            GroupEnumUnitsInRange(g, xr, yr, 270., null)
            loop
                Picked = FirstOfGroup(g)
                exitwhen Picked == null
                if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitEnemy(Picked, pr) and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false then
                    StunUnitTimed(Picked, 1.)
                endif
                GroupRemoveUnit(g, Picked)
            endloop
            GroupClear(g)
            DestroyGroup(g)
            g = null
            Picked = null
        endif
        if GetUnitAbilityLevel(damaged, 'A0MK') > 0 and IsUnitType(damager, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitState(damaged, UNIT_STATE_LIFE) > .405 and damage > .0 and GetRandomInt(1, 'd') <= $C + 3 * GetUnitAbilityLevel(damaged, 'A0MK') then
            lvl = GetUnitAbilityLevel(damaged, 'A0MK')
            r1 = SquareRoot((xr - xd) * (xr - xd) + (yr - yd) * (yr - yd))
            r2 = 5. + 5. * lvl + r1 / (34. - 4. * lvl)
            r3 = .1 + .15 * lvl
            t = CreateTimer()
            h = GetHandleId(t)
            SaveUnitHandle(udg_hash, h, 1, damaged)
            SaveReal(udg_hash, h, 2, r3 * damage)
            TimerStart(t, .0, false, function Trig_Hil_Unit_Actions)
            t = CreateTimer()
            h = GetHandleId(t)
            angle = bj_RADTODEG * Atan2(yr - yd, xr - xd)
            dammi = CreateUnit(pd, 'h00E', GetUnitX(damaged), GetUnitY(damaged), angle)
            SetUnitFlyHeight(dammi, 50., .0)
            SetUnitFlyHeight(dammi, 200., r1)
            SetUnitFacing(dammi, angle)
            SetUnitScale(dammi, 1.5, 1.5, 1.5)
            ef = AddSpecialEffectTarget("Effects\\StoneSmall.mdl", dammi, "chest")
            SaveUnitHandle(udg_hash, h, 1, damaged)
            SaveUnitHandle(udg_hash, h, 2, dammi)
            SaveInteger(udg_hash, h, 3, R2I(r1 / 40))
            SaveUnitHandle(udg_hash, h, 4, damager)
            SaveReal(udg_hash, h, 5, r2)
            SaveReal(udg_hash, h, 6, r1 / 3)
            SaveEffectHandle(udg_hash, h, 7, ef)
            TimerStart(t, .03, true, function Trig_Stone_Armor_Periodic_Actions)
            ef = null
            dammi = null
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\AncientProtectorMissile\\AncientProtectorMissile.mdl", damaged, "chest"))
            t = null
        endif
        if GetUnitAbilityLevel(damager, 'A0N7') > 0 and IsUnitIllusion(damager) == false and IsUnitType(damaged, UNIT_TYPE_MAGIC_IMMUNE) == false then
            r1 = GetUnitState(damager, UNIT_STATE_MAX_MANA) / 25.
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\SpiritOfVengeanceMissile\\SpiritOfVengeanceMissile.mdl", damaged, "chest"))
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Human\\ManaFlare\\ManaFlareMissile.mdl", damaged, "chest"))
            GroupAddUnit(gdamagefromdamager, damaged)
            SaveReal(udg_hash, hdd, $9E, LoadReal(udg_hash, hdd, $9E) + r1)
        endif
        if GetUnitAbilityLevel(damager, 'A0ND') > 0 and IsUnitIllusion(damager) == false then
            g = CreateGroup()
            g2 = CreateGroup()
            GroupEnumUnitsInRange(g, xd, yd, 150., null)
            GroupRemoveUnit(g, damaged)
            loop
                Picked = FirstOfGroup(g)
                exitwhen Picked == null
                if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitEnemy(Picked, pr) and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false then
                    GroupAddUnit(g2, Picked)
                endif
                GroupRemoveUnit(g, Picked)
            endloop
            Picked = null
            GroupClear(g)
            DestroyGroup(g)
            RandomUnitFromGroup(2, g2)
            g = CreateGroup()
            GroupAddGroup(udg_GroupRandomUnitFromGroup, g)
            r1 = GetUnitState(damager, UNIT_STATE_MAX_MANA) / 20.
            loop
                Picked = FirstOfGroup(g)
                exitwhen Picked == null
                GroupAddUnit(gdamagefromdamager, Picked)
                SaveReal(udg_hash, GetHandleId(Picked), $9E, LoadReal(udg_hash, GetHandleId(Picked), $9E) + r1)
                DestroyEffect(AddSpecialEffectTarget("Effects\\FlameBomb.mdx", Picked, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\RedDragonBreath\\RedDragonMissile.mdl", Picked, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIfb\\AIfbSpecialArt.mdl", Picked, "chest"))
                GroupRemoveUnit(g, Picked)
            endloop
            GroupClear(g)
            DestroyGroup(g)
            g = null
            GroupClear(g2)
            DestroyGroup(g2)
            g2 = null
            Picked = null
        endif
        if GetUnitAbilityLevel(damaged, 'A0NJ') > 0 or GetUnitAbilityLevel(damaged, 'A0NK') > 0 or GetUnitAbilityLevel(damaged, 'A0NL') > 0 and GetUnitAbilityLevel(damaged, 'A0IT') <= 0 and GetUnitAbilityLevel(damaged, 'A0J8') <= 0 and IsUnitType(damager, UNIT_TYPE_MAGIC_IMMUNE) == false then
            if GetUnitAbilityLevel(damaged, 'A0NJ') > 0 then
                r1 = damage * .1 + 10.
            endif
            if GetUnitAbilityLevel(damaged, 'A0NK') > 0 then
                r1 = damage * .15 + 12.
            endif
            if GetUnitAbilityLevel(damaged, 'A0NL') > 0 then
                r1 = damage * .2 + 14.
            endif
            GroupAddUnit(gdamagefromdamaged, damager)
            SaveReal(udg_hash, hdr, $A1, LoadReal(udg_hash, hdr, $A1) + r1)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\NightElf\\ThornsAura\\ThornsAuraDamage.mdl", damager, "overhead"))
        endif
        if GetUnitAbilityLevel(damager, 'A08G') > 0 and GetRandomInt(1, 'd') <= 20 then
            r1 = damage * .5
            GroupAddUnit(gdamagefromdamager, damaged)
            SaveReal(udg_hash, hdd, $9F, LoadReal(udg_hash, hdd, $9F) + r1 + 10.)
            CreateTexttag(udg_ColorString[1] + I2S(R2I(r1 + damage)) + "!|r", .022, $FF, xd - 18., yd + 15., .0, .0, .035, 3.5)
        endif
        if GetUnitAbilityLevel(damager, 'A0NI') > 0 and IsUnitIllusion(damager) == false and IsUnitType(damaged, UNIT_TYPE_MAGIC_IMMUNE) == false then
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIfb\\AIfbSpecialArt.mdl", damaged, "chest"))
        endif
        if GetUnitAbilityLevel(damager, 'A0NS') > 0 then
            lvl = GetUnitAbilityLevel(damager, 'A0NS')
            r1 = damage
            r2 = .0
            if lvl == 1 or lvl == 2 then
                i = 1
            endif
            if lvl == 3 or lvl == 4 then
                i = 2
            endif
            if lvl == 5 or lvl == 6 then
                i = 3
            endif
            if GetFloatGameState(GAME_STATE_TIME_OF_DAY) < 6. or GetFloatGameState(GAME_STATE_TIME_OF_DAY) > 18. then
                r2 = (GetHeroAgi(damager, true) + GetHeroInt(damager, true)) / 3
                str = "Effects\\BlueGlaivie.mdl"
                r4 = .6
                b = true
            else
                str = "Abilities\\Weapons\\SentinelMissile\\SentinelMissile.mdl"
                r4 = 1.
                b = false
            endif
            t = CreateTimer()
            h = GetHandleId(t)
            SaveReal(udg_hash, h, 21, .6)
            if LoadBoolean(udg_hash, hdr, $7F) then
                i = i * 2
            endif
            if LoadBoolean(udg_hash, hdr, $80) then
                SaveReal(udg_hash, h, 21, .8)
            endif
            SaveUnitHandle(udg_hash, h, 1, damager)
            SaveReal(udg_hash, h, 2, r1)
            SaveReal(udg_hash, h, 20, r2)
            SaveInteger(udg_hash, h, 3, i)
            SaveBoolean(udg_hash, h, 4, b)
            if b then
                DestroyEffect(AddSpecialEffectTarget("Effects\\SoundTrauma.mdl", damaged, "chest"))
                GroupAddUnit(gdamagefromdamager, damaged)
                SaveReal(udg_hash, hdd, $9E, LoadReal(udg_hash, hdd, $9E) + r2)
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\SentinelMissile\\SentinelMissile.mdl", damaged, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Effects\\BlueGlaivie.mdl", damaged, "chest"))
            endif
            g = CreateGroup()
            g2 = CreateGroup()
            GroupEnumUnitsInRange(g, xd, yd, 350., null)
            loop
                Picked = FirstOfGroup(g)
                exitwhen Picked == null
                if damaged != Picked and IsUnitEnemy(Picked, pr) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' and GetUnitTypeId(Picked) != 'uplg' then
                    GroupAddUnit(g2, Picked)
                endif
                GroupRemoveUnit(g, Picked)
            endloop
            Picked = null
            RandomUnitFromGroup(1, g2)
            u = FirstOfGroup(udg_GroupRandomUnitFromGroup)
            GroupClear(g)
            DestroyGroup(g)
            g = null
            if u != null then
                r1 = GetUnitX(u)
                r2 = GetUnitY(u)
                dist = SquareRoot((r1 - xd) * (r1 - xd) + (r2 - yd) * (r2 - yd))
                angle = bj_RADTODEG * Atan2(r2 - yd, r1 - xd)
                dammi = CreateUnit(pr, 'h00U', xd, yd, angle)
                SetUnitScale(dammi, r4, r4, r4)
                ef = AddSpecialEffectTarget(str, dammi, "origin")
                UnitAddAbility(dammi, 'Amrf')
                UnitRemoveAbility(dammi, 'Amrf')
                SetUnitFlyHeight(dammi, 45., .0)
                g = CreateGroup()
                GroupAddUnit(g, damaged)
                SaveGroupHandle(udg_hash, h, 9, g)
                SaveUnitHandle(udg_hash, h, $A, dammi)
                SaveEffectHandle(udg_hash, h, $B, ef)
                SaveUnitHandle(udg_hash, h, $C, u)
                TimerStart(t, .03, true, function Trig_Moon_Chackrum_Periodic_Actions)
                ef = null
                dammi = null
                t = null
                u = null
                g = null
            else
                DestroyTimer(t)
                FlushChildHashtable(udg_hash, h)
                t = null
            endif
        endif
        if GetUnitAbilityLevel(damager, 'A0O0') >= 1 then
            dammi = CreateUnit(pr, 'h00U', xr, yr, .0)
            UnitApplyTimedLife(dammi, 'BTLF', 1.)
            UnitAddAbility(dammi, 'A0O2')
            IssueTargetOrderById(dammi, $D006B, damaged)
            dammi = null
        endif
        if GetUnitAbilityLevel(damager, 'A0OE') >= 1 and GetRandomInt(1, 'd') <= 20 then
            StunUnitTimed(damaged, 1.)
            GroupAddUnit(gdamagefromdamager, damaged)
            SaveReal(udg_hash, hdd, $9E, LoadReal(udg_hash, hdd, $9E) + 15.)
        endif
        if GetUnitAbilityLevel(damager, 'A0O1') >= 1 then
            t = LoadTimerHandle(udg_hash, hdr, $81)
            if t != null then
                i = LoadInteger(udg_hash, GetHandleId(t), 1)
                if i <= 58 then
                    i = i + 2
                    SetAttackSpeedAbilityLevel(damager, 2)
                    SetAttackAbilityLevel(damager, 1)
                    SaveInteger(udg_hash, GetHandleId(t), 1, i)
                    SaveInteger(udg_hash, hdr, $82, i)
                else
                    ef = LoadEffectHandle(udg_hash, GetHandleId(t), 3)
                    if ef == null then
                        ef = AddSpecialEffectTarget("Abilities\\Spells\\Other\\Tornado\\Tornado_Target.mdl", damager, "weapon")
                        SaveEffectHandle(udg_hash, GetHandleId(t), 3, ef)
                        ef = AddSpecialEffectTarget("Effects\\Spellorb.mdl", damager, "origin")
                        SaveEffectHandle(udg_hash, GetHandleId(t), 4, ef)
                    endif
                    ef = null
                endif
            else
                t = CreateTimer()
                SaveTimerHandle(udg_hash, hdr, $81, t)
                SetAttackSpeedAbilityLevel(damager, 2)
                SetAttackAbilityLevel(damager, 1)
                SaveInteger(udg_hash, hdr, $82, 2)
                SaveInteger(udg_hash, GetHandleId(t), 1, 2)
                SaveUnitHandle(udg_hash, GetHandleId(t), 2, damager)
            endif
            TimerStart(t, 15., false, function Trig_Blood_Bow_Remove_Effects_Actions)
            t = null
        endif
        if LoadBoolean(udg_hash, hdd, $84) == false and GetUnitAbilityLevel(damaged, 'A0OB') >= 1 and GetUnitState(damaged, UNIT_STATE_LIFE) <= GetUnitState(damaged, UNIT_STATE_MAX_LIFE) * .5 then
            SaveBoolean(udg_hash, hdd, $84, true)
            SetAttackSpeedAbilityLevel(damaged, 50)
            SetAttackAbilityLevel(damaged, $A)
            t = CreateTimer()
            ef = AddSpecialEffectTarget("Abilities\\Spells\\Orc\\TrollBerserk\\HeadhunterWEAPONSLeft.mdl", damaged, "overhead")
            SaveEffectHandle(udg_hash, GetHandleId(t), 2, ef)
            ef = AddSpecialEffectTarget("Abilities\\Spells\\Orc\\Bloodlust\\BloodlustTarget.mdl", damaged, "hand,left")
            SaveEffectHandle(udg_hash, GetHandleId(t), 3, ef)
            ef = null
            SaveUnitHandle(udg_hash, GetHandleId(t), 1, damaged)
            TimerStart(t, 7., false, function Trig_Beorn_Rage_Remove_Effects_Actions)
            t = null
        endif
        if GetUnitAbilityLevel(damager, 'A0OJ') >= 1 then
            u = LoadUnitHandle(udg_hash, hdr, $85)
            if u == null then
                u = damaged
                ef = AddSpecialEffectTarget("Abilities\\Spells\\Orc\\Bloodlust\\BloodlustTarget.mdl", damaged, "overhead")
                SaveEffectHandle(udg_hash, hdr, $87, ef)
                ef = null
            endif
            i = 0
            i = LoadInteger(udg_hash, hdr, $86)
            if damaged == u then
                if i < $A then
                    i = i + 1
                endif
            else
                if i >= 4 then
                    if i == $A then
                        i = 9
                    endif
                    SetAttackSpeedAbilityLevel(damager, -20 * (i - 3))
                endif
                i = 0
                ef = LoadEffectHandle(udg_hash, hdr, $87)
                DestroyEffect(ef)
                ef = AddSpecialEffectTarget("Abilities\\Spells\\Orc\\Bloodlust\\BloodlustTarget.mdl", damaged, "overhead")
                SaveEffectHandle(udg_hash, hdr, $87, ef)
                ef = null
            endif
            if i > 3 and i < $A then
                SetAttackSpeedAbilityLevel(damager, 20)
            endif
            SaveUnitHandle(udg_hash, hdr, $85, damaged)
            SaveInteger(udg_hash, hdr, $86, i)
        endif
        if GetUnitAbilityLevel(damager, 'A0O1') >= 1 then
            r1 = LoadInteger(udg_hash, hdr, $82) * damage * .15 * .01
            SetUnitState(damager, UNIT_STATE_LIFE, GetUnitState(damager, UNIT_STATE_LIFE) + r1)
        endif
        if GetUnitAbilityLevel(damager, 'A0OZ') > 0 and IsUnitIllusion(damager) == false then
            i = LoadInteger(udg_hash, hdr, $8F)
            b = false
            i = i + 1
            if i == 3 then
                ef = AddSpecialEffectTarget("Abilities\\Weapons\\FarseerMissile\\FarseerMissile.mdl", damager, "weapon")
                SaveEffectHandle(udg_hash, hdr, $90, ef)
                ef = null
            endif
            if i == 4 then
                i = 0
                b = true
            endif
            SaveInteger(udg_hash, hdr, $8F, i)
            if b then
                DestroyEffect(LoadEffectHandle(udg_hash, hdr, $90))
                r1 = damage * 1. + GetHeroInt(damager, true)
                GroupAddUnit(gdamagefromdamager, damaged)
                SaveReal(udg_hash, hdd, $9E, LoadReal(udg_hash, hdd, $9E) + GetHeroInt(damager, true))
                SaveReal(udg_hash, hdd, $9F, LoadReal(udg_hash, hdd, $9F) + damage * 1.)
                CreateTexttag(udg_ColorString[2] + I2S(R2I(r1 + damage)) + "!|r", .025, $FF, xd - 18., yd + 15., .0, .0, .035, 3.5)
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\FarseerMissile\\FarseerMissile.mdl", damaged, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Orc\\LightningBolt\\LightningBoltMissile.mdl", damaged, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\Bolt\\BoltImpact.mdl", damaged, "origin"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Orc\\LightningShield\\LightningShieldBuff.mdl", damaged, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Orc\\Purge\\PurgeBuffTarget.mdl", damaged, "chest"))
                g = CreateGroup()
                g2 = CreateGroup()
                GroupEnumUnitsInRange(g, xd, yd, 300., null)
                GroupRemoveUnit(g, damaged)
                loop
                    Picked = FirstOfGroup(g)
                    exitwhen Picked == null
                    if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitEnemy(Picked, pr) and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false then
                        GroupAddUnit(g2, Picked)
                    endif
                    GroupRemoveUnit(g, Picked)
                endloop
                Picked = null
                GroupClear(g)
                DestroyGroup(g)
                RandomUnitFromGroup(3, g2)
                g = CreateGroup()
                GroupAddGroup(udg_GroupRandomUnitFromGroup, g)
                r1 = 100. + GetUnitState(damager, UNIT_STATE_MAX_MANA) / 15.
                loop
                    Picked = FirstOfGroup(g)
                    exitwhen Picked == null
                    t = CreateTimer()
                    h = GetHandleId(t)
                    SaveUnitHandle(udg_hash, h, 1, Picked)
                    SaveInteger(udg_hash, h, 2, $F)
                    SaveUnitHandle(udg_hash, h, 3, damaged)
                    locr = GetUnitLoc(damaged)
                    locd = GetUnitLoc(Picked)
                    l = AddLightningEx("CLPB", true, xd, yd, GetUnitFlyHeight(damaged) + 25. + GetLocationZ(locr), GetUnitX(Picked), GetUnitY(Picked), GetUnitFlyHeight(Picked) + 25. + GetLocationZ(locd))
                    SaveLightningHandle(udg_hash, h, 4, l)
                    l = null
                    RemoveLocation(locr)
                    locr = null
                    RemoveLocation(locd)
                    locd = null
                    TimerStart(t, .04, true, function Trig_Remove_Lightning_From_Staff_Of_Lightning_Actions)
                    GroupAddUnit(gdamagefromdamager, Picked)
                    SaveReal(udg_hash, GetHandleId(Picked), $9E, LoadReal(udg_hash, GetHandleId(Picked), $9E) + r1)
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\FarseerMissile\\FarseerMissile.mdl", Picked, "chest"))
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Orc\\LightningBolt\\LightningBoltMissile.mdl", Picked, "chest"))
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\Bolt\\BoltImpact.mdl", Picked, "origin"))
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Orc\\LightningShield\\LightningShieldBuff.mdl", Picked, "chest"))
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Orc\\Purge\\PurgeBuffTarget.mdl", Picked, "chest"))
                    GroupRemoveUnit(g, Picked)
                    t = null
                endloop
                GroupClear(g)
                DestroyGroup(g)
                g = null
                GroupClear(g2)
                DestroyGroup(g2)
                Picked = null
            endif
        endif
        if GetUnitAbilityLevel(damager, 'A0P3') > 0 and LoadTimerHandle(udg_hash, hdr, $92) != null and IsUnitIllusion(damager) == false then
            DestroyEffect(LoadEffectHandle(udg_hash, GetHandleId(LoadTimerHandle(udg_hash, hdr, $92)), 2))
            DestroyEffect(LoadEffectHandle(udg_hash, GetHandleId(LoadTimerHandle(udg_hash, hdr, $92)), 3))
            UnitRemoveAbility(damager, 'A0P4')
            r1 = damage * .5
            g = CreateGroup()
            GroupEnumUnitsInRange(g, xd, yd, 150., null)
            GroupRemoveUnit(g, damaged)
            loop
                Picked = FirstOfGroup(g)
                exitwhen Picked == null
                if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitEnemy(Picked, pr) and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false then
                    GroupAddUnit(gdamagefromdamager, Picked)
                    SaveReal(udg_hash, GetHandleId(Picked), $9F, LoadReal(udg_hash, GetHandleId(Picked), $9F) + r1)
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\SentinelMissile\\SentinelMissile.mdl", Picked, "chest"))
                    DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodPeasant.mdl", Picked, "origin"))
                    DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Critters\\Albatross\\CritterBloodAlbatross.mdl", Picked, "origin"))
                endif
                GroupRemoveUnit(g, Picked)
            endloop
            GroupClear(g)
            DestroyGroup(g)
            g = null
            Picked = null
            FlushChildHashtable(udg_hash, GetHandleId(LoadTimerHandle(udg_hash, hdr, $92)))
            DestroyTimer(LoadTimerHandle(udg_hash, hdr, $92))
        endif
        if GetUnitAbilityLevel(damager, 'A0P3') > 0 and GetRandomInt(1, 'd') <= $A + 5 * GetUnitAbilityLevel(damager, 'A0P3') and IsUnitIllusion(damager) == false then
            SaveInteger(udg_hash, hdr, $91, 1)
            t = LoadTimerHandle(udg_hash, hdr, $92)
            if t == null then
                t = CreateTimer()
                h = GetHandleId(t)
                SaveTimerHandle(udg_hash, hdr, $92, t)
                UnitAddAbility(damager, 'A0P4')
                SaveUnitHandle(udg_hash, h, 1, damager)
                SaveEffectHandle(udg_hash, h, 2, AddSpecialEffectTarget("Effects\\CosmicTouch.MDX", damager, "weapon"))
                SaveEffectHandle(udg_hash, h, 3, AddSpecialEffectTarget("Effects\\CosmicTouch.MDX", damager, "overhead"))
            endif
            TimerStart(t, 1., false, function Trig_Remove_ASBonus_Double_Attack_Actions)
            t = null
        endif
        if GetUnitAbilityLevel(damaged, 'A0P9') > 0 and IsUnitIllusion(damaged) == false then
            i = LoadInteger(udg_hash, hdd, $98)
            lvl = LoadInteger(udg_hash, hdd, $99)
            if lvl > 0 and IsUnitType(damager, UNIT_TYPE_MAGIC_IMMUNE) == false then
                GroupAddUnit(gdamagefromdamaged, damager)
                SaveReal(udg_hash, hdr, $A0, LoadReal(udg_hash, hdr, $A0) + I2R(lvl))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\SentinelMissile\\SentinelMissile.mdl", damager, "chest"))
            endif
            i = i + 1
            if i == 5 then
                i = 0
                if lvl < GetUnitAbilityLevel(damaged, 'A0P9') * 5 then
                    lvl = lvl + 1
                    SaveInteger(udg_hash, hdd, $99, lvl)
                    t = CreateTimer()
                    h = GetHandleId(t)
                    SaveUnitHandle(udg_hash, h, 1, damaged)
                    SetUnitLifeAndManaRegeneration(damaged, "life", 1)
                    SetArmorAbilityLevel(damaged, 1)
                    TimerStart(t, 5. * GetUnitAbilityLevel(damaged, 'A0P9'), false, function Trig_Remove_Bonus_Marshal_Armor_Actions)
                endif
            endif
            SaveInteger(udg_hash, hdd, $98, i)
            t = null
        endif
        if GetUnitAbilityLevel(damager, 'A09L') > 0 then
            i = LoadInteger(udg_hash, hdr, $A7)
            b = false
            i = i + 1
            if i == 2 then
                ef = AddSpecialEffectTarget("Abilities\\Spells\\Orc\\TrollBerserk\\HeadhunterWEAPONSLeft.mdl", damager, "hand,left")
                SaveEffectHandle(udg_hash, hdr, $A8, ef)
                ef = AddSpecialEffectTarget("Abilities\\Spells\\Orc\\TrollBerserk\\HeadhunterWEAPONSRight.mdl", damager, "weapon,right")
                SaveEffectHandle(udg_hash, hdr, $A9, ef)
                ef = null
            endif
            if i == 3 then
                i = 0
                b = true
            endif
            SaveInteger(udg_hash, hdr, $A7, i)
            if b then
                DestroyEffect(LoadEffectHandle(udg_hash, hdr, $A8))
                DestroyEffect(LoadEffectHandle(udg_hash, hdr, $A9))
                DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HeroBloodElfBlood.mdl", damaged, "origin"))
                DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodKnight.mdl", damaged, "origin"))
                r1 = damage * 2.
                GroupAddUnit(gdamagefromdamager, damaged)
                SaveReal(udg_hash, hdd, $9F, LoadReal(udg_hash, hdd, $9F) + r1)
                CreateTexttag(udg_ColorString[1] + I2S(R2I(r1 + damage)) + "!|r", .031, $FF, xd - 18., yd + 15., .0, .0, .035, 3.5)
                dammi = CreateUnit(pr, 'h00U', xd, yd, .0)
                UnitApplyTimedLife(dammi, 'BTLF', 2.)
                UnitAddAbility(dammi, 'A0F8')
                IssueTargetOrderById(dammi, $D006B, damaged)
                dammi = null
            endif
        endif
        if GetUnitAbilityLevel(damager, 'A0GS') > 0 then
            r1 = GetUnitFacing(damaged)
            r2 = Atan2(yr - yd, xr - xd) * bj_RADTODEG
            r3 = r2 + 360.
            dist = SquareRoot((xd - xr) * (xd - xr) + (yd - yr) * (yd - yr))
            if (r1 < r2 + 60. and r1 > r2 - 60.) or (r1 < r3 + 60. and r1 > r3 - 60.) and dist <= 175. then
                UnitDamageTarget(damager, damaged, GetHeroAgi(damager, true) * .6, false, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
                DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Critters\\Albatross\\CritterBloodAlbatross.mdl", damaged, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\GargoyleMissile\\GargoyleMissile.mdl", damaged, "chest"))
            endif
        endif
        if GetUnitAbilityLevel(damager, 'A0QT') >= 1 and GetRandomInt(0, 'd') <= 7 + GetUnitAbilityLevel(damager, 'A0QT') * 3 then
            r1 = (GetUnitAbilityLevel(damager, 'A0QT') * .05 + .15) * damage
            StunUnitTimed(damaged, 1.5)
            g = CreateGroup()
            if LoadBoolean(udg_hash, hdr, $B3) == false then
                GroupEnumUnitsInRange(g, xd, yd, 150., null)
            else
                GroupEnumUnitsInRange(g, xd, yd, 225., null)
                r1 = (GetUnitAbilityLevel(damager, 'A0QT') * .05 + .15) * damage + GetHeroAgi(damager, true) * .75
            endif
            GroupRemoveUnit(g, damaged)
            DestroyEffect(AddSpecialEffect("Abilities\\Weapons\\SteamTank\\SteamTankImpact.mdl", xd, yd))
            loop
                Picked = FirstOfGroup(g)
                exitwhen Picked == null
                if IsUnitEnemy(Picked, pr) and Picked != damaged and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\GyroCopter\\GyroCopterMissile.mdl", Picked, "origin"))
                    StunUnitTimed(Picked, .25)
                    GroupAddUnit(gdamagefromdamager, Picked)
                    SaveReal(udg_hash, GetHandleId(Picked), $9F, LoadReal(udg_hash, GetHandleId(Picked), $9F) + r1)
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\GyroCopter\\GyroCopterImpact.mdl", Picked, "chest"))
                endif
                GroupRemoveUnit(g, Picked)
            endloop
            GroupClear(g)
            DestroyGroup(g)
            g = null
        endif
        if GetUnitAbilityLevel(damaged, 'A0OW') > 0 then
            if damage > 7 then
                r1 = 7
            endif
            if damage <= 7 then
                r1 = damage
            endif
            t = CreateTimer()
            h = GetHandleId(t)
            SaveUnitHandle(udg_hash, h, 1, damaged)
            SaveReal(udg_hash, h, 2, r1)
            TimerStart(t, .0, false, function Trig_Hil_Unit_Actions)
            t = null
        endif
        if GetUnitAbilityLevel(damaged, 'A0K7') > 0 and GetRandomInt(1, 'd') <= 20 and GetUnitAbilityLevel(damaged, 'A0K9') < 1 then
            dammi = CreateUnit(pd, 'h013', xr, yr, .0)
            UnitApplyTimedLife(dammi, 'BTLF', 1.)
            UnitAddAbility(dammi, 'A0K8')
            IssueTargetOrderById(dammi, $D006B, damaged)
            dammi = null
        endif
        if GetUnitAbilityLevel(damaged, 'B03P') > 0 then
            UnitDamageTarget(damaged, damager, GetRandomReal(20., 50.), false, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\NightElf\\Immolation\\ImmolationDamage.mdl", damager, "chest"))
        endif
    endif
    if damage >= .01 then
        if LoadReal(udg_hash, hdd, 65) > .0 and LoadEffectHandle(udg_hash, hdd, 66) != null then
            r1 = LoadReal(udg_hash, hdd, 65)
            if r1 - damage > .0 then
                r2 = damage
            else
                r2 = r1
                ef = LoadEffectHandle(udg_hash, hdd, 66)
                DestroyEffect(ef)
                ef = null
            endif
            t = CreateTimer()
            h = GetHandleId(t)
            SaveUnitHandle(udg_hash, h, 1, damaged)
            SaveReal(udg_hash, h, 2, r2)
            TimerStart(t, .0, false, function Trig_Hil_Unit_Actions)
            SaveReal(udg_hash, hdd, 65, r1 - damage)
            t = null
        endif
        if GetUnitAbilityLevel(damaged, 'A07U') > 0 and GetRandomInt(1, 'd') <= 30 then
            t = CreateTimer()
            h = GetHandleId(t)
            SaveUnitHandle(udg_hash, h, 1, damaged)
            r2 = damage * .2
            if GetUnitState(damaged, UNIT_STATE_LIFE) <= damage then
                SetUnitInvulnerable(damaged, true)
                TimerStart(t, .0, false, function Trig_Make_Unit_UnInvulnerable_Actions)
            else
                SaveReal(udg_hash, h, 2, damage)
                TimerStart(t, .0, false, function Trig_Hil_Unit_Actions)
            endif
            dammi = CreateUnit(Player($F), 'h00U', xd, yd, bj_RADTODEG * Atan2(yr - yd, xr - xd))
            UnitApplyTimedLife(dammi, 'BTLF', 2.)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\SpiritOfVengeanceMissile\\SpiritOfVengeanceMissile.mdl", damager, "chest"))
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\SpellShieldAmulet\\SpellShieldCaster.mdl", dammi, "origin"))
            dammi = null
            if IsUnitType(damager, UNIT_TYPE_MAGIC_IMMUNE) == false then
                GroupAddUnit(gdamagefromdamaged, damager)
                SaveReal(udg_hash, hdr, $A0, LoadReal(udg_hash, hdr, $A0) + r2)
            endif
            t = null
        endif
        if damage > .0 and pd == Player(9) or pd == Player($A) or pd == Player($B) then
            players = LoadForceHandle(udg_hash, hdd, 72)
            if players == null then
                players = CreateForce()
            endif
            if IsPlayerInForce(pr, players) == false then
                ForceAddPlayer(players, pr)
            endif
            t = LoadTimerHandle(udg_hash, hdd, 73 + GetPlayerId(pr))
            if t == null then
                t = CreateTimer()
            endif
            SaveTimerHandle(udg_hash, hdd, 73 + GetPlayerId(pr), t)
            h = GetHandleId(t)
            SavePlayerHandle(udg_hash, h, 1, pr)
            SaveForceHandle(udg_hash, h, 2, players)
            SaveInteger(udg_hash, h, 3, hdd)
            TimerStart(t, 7., false, function Trig_AddDamage_Refresh_Creep_Assists_Actions)
            SaveForceHandle(udg_hash, hdd, 72, players)
            t = null
        endif
        if damage > 5. and GetUnitAbilityLevel(damaged, 'A09G') > 0 and GetRandomInt(1, 'd') <= 25 then
            SetUnitState(damaged, UNIT_STATE_LIFE, GetUnitState(damaged, UNIT_STATE_LIFE) + 25.)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\DeathandDecay\\DeathandDecayDamage.mdl", damaged, "chest"))
        endif
        if damage > 10. and GetUnitAbilityLevel(damaged, 'A09K') > 0 and GetRandomInt(1, 'd') <= 40 then
            SetUnitState(damaged, UNIT_STATE_LIFE, GetUnitState(damaged, UNIT_STATE_LIFE) + 25. + damage / 3)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Human\\SpellSteal\\SpellStealMissile.mdl", damaged, "chest"))
        endif
        if LoadReal(udg_hash, hdd, 86) > .0 and LoadEffectHandle(udg_hash, hdd, 87) != null then
            r1 = LoadReal(udg_hash, hdd, 86)
            r3 = GetUnitState(damaged, UNIT_STATE_LIFE)
            t = CreateTimer()
            h = GetHandleId(t)
            SaveUnitHandle(udg_hash, h, 1, damaged)
            if r1 - damage > .0 then
                r2 = damage
            else
                r2 = r1
                ef = LoadEffectHandle(udg_hash, hdd, 87)
                DestroyEffect(ef)
                ef = null
                SaveEffectHandle(udg_hash, hdd, 87, null)
            endif
            if r3 <= damage and r1 + r3 - damage > .0 then
                SetUnitInvulnerable(damaged, true)
                TimerStart(t, .0, false, function Trig_Make_Unit_UnInvulnerable_Actions)
                if r1 <= damage then
                    t2 = CreateTimer()
                    h2 = GetHandleId(t2)
                    SaveUnitHandle(udg_hash, h2, 1, damaged)
                    SaveUnitHandle(udg_hash, h2, 2, damager)
                    SaveReal(udg_hash, h2, 3, damage - r1)
                    SaveStr(udg_hash, h2, 4, "clear")
                    TimerStart(t2, .0, false, function Trig_Damage_Unit_With_Wait_Actions)
                    t2 = null
                endif
            endif
            if r3 > damage then
                SaveReal(udg_hash, h, 2, r2)
                TimerStart(t, .0, false, function Trig_Hil_Unit_Actions)
            endif
            SaveReal(udg_hash, hdd, 86, r1 - damage)
            t = null
        endif
        if GetUnitAbilityLevel(damaged, 'A0IT') > 0 or GetUnitAbilityLevel(damaged, 'A0J8') > 0 and IsUnitType(damager, UNIT_TYPE_MAGIC_IMMUNE) == false then
            if GetUnitAbilityLevel(damaged, 'A0IT') > 0 then
                r1 = damage * .2 + 20.
            endif
            if GetUnitAbilityLevel(damaged, 'A0J8') > 0 then
                r1 = damage * .3 + 30.
            endif
            GroupAddUnit(gdamagefromdamaged, damager)
            SaveReal(udg_hash, hdr, $A1, LoadReal(udg_hash, hdr, $A1) + r1)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\NightElf\\ThornsAura\\ThornsAuraDamage.mdl", damager, "overhead"))
        endif
        if LoadBoolean(udg_hash, hdd, 94) and LoadBoolean(udg_hash, hdd, $A2) == false and LoadEffectHandle(udg_hash, hdd, 95) != null and GetUnitState(damaged, UNIT_STATE_LIFE) <= damage or GetUnitState(damaged, UNIT_STATE_LIFE) <= GetUnitState(damaged, UNIT_STATE_MAX_LIFE) * .02 then
            ef = LoadEffectHandle(udg_hash, hdd, 95)
            DestroyEffect(ef)
            t = CreateTimer()
            h = GetHandleId(t)
            SaveUnitHandle(udg_hash, h, 1, damaged)
            SetUnitInvulnerable(damaged, true)
            TimerStart(t, .0, false, function Trig_Make_Unit_UnInvulnerable_Actions)
            SetUnitState(damaged, UNIT_STATE_LIFE, GetUnitState(damaged, UNIT_STATE_MAX_LIFE) * .5)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\AnimateDead\\AnimateDeadTarget.mdl", damaged, "origin"))
            SaveEffectHandle(udg_hash, hdd, 95, null)
            SaveReal(udg_hash, hdd, 96, 60.)
            SaveBoolean(udg_hash, hdd, $A2, true)
            t2 = CreateTimer()
            h2 = GetHandleId(t2)
            SaveUnitHandle(udg_hash, h2, 1, damaged)
            TimerStart(t2, 60., false, function Trig_Cuirass_of_Invulnerable_Timer_Death_Denial_Actions)
            ef = null
            t = null
            t2 = null
        endif
        if LoadReal(udg_hash, hdd, 'i') > .0 and LoadBoolean(udg_hash, hdd, 'f') then
            r1 = LoadReal(udg_hash, hdd, 'i')
            r3 = GetUnitState(damaged, UNIT_STATE_LIFE)
            t = CreateTimer()
            h = GetHandleId(t)
            SaveUnitHandle(udg_hash, h, 1, damaged)
            SaveBoolean(udg_hash, hdd, 'j', true)
            if r1 - damage > .0 then
                r2 = damage
            else
                r2 = r1
                ef = LoadEffectHandle(udg_hash, hdd, 'g')
                DestroyEffect(ef)
                ef = null
                SaveEffectHandle(udg_hash, hdd, 'g', null)
                t3 = CreateTimer()
                h3 = GetHandleId(t3)
                SaveUnitHandle(udg_hash, h3, 1, damaged)
                SaveReal(udg_hash, hdd, 'h', 45.)
                TimerStart(t3, 45., false, function Trig_Archimagus_Armor_Timer_Death_Denial_Actions)
                g = CreateGroup()
                GroupEnumUnitsInRange(g, xd, yd, 500., null)
                SetUnitState(damaged, UNIT_STATE_MANA, GetUnitState(damaged, UNIT_STATE_MANA) + (50 + GetHeroInt(damaged, true) * .5))
                loop
                    Picked = FirstOfGroup(g)
                    exitwhen Picked == null
                    if IsUnitAlly(Picked, pd) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
                        SetUnitState(Picked, UNIT_STATE_MANA, GetUnitState(Picked, UNIT_STATE_MANA) + (50 + GetHeroInt(damaged, true) * .5))
                        DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIma\\AImaTarget.mdl", Picked, "origin"))
                    endif
                    GroupRemoveUnit(g, Picked)
                endloop
                GroupClear(g)
                DestroyGroup(g)
                g = null
                Picked = null
            endif
            if r3 <= damage and r1 + r3 - damage > .0 then
                SetUnitInvulnerable(damaged, true)
                TimerStart(t, .0, false, function Trig_Make_Unit_UnInvulnerable_Actions)
                if r1 <= damage then
                    t2 = CreateTimer()
                    h2 = GetHandleId(t2)
                    SaveUnitHandle(udg_hash, h2, 1, damaged)
                    SaveUnitHandle(udg_hash, h2, 2, damager)
                    SaveReal(udg_hash, h2, 3, damage - r1)
                    SaveStr(udg_hash, h2, 4, "clear")
                    TimerStart(t2, .0, false, function Trig_Damage_Unit_With_Wait_Actions)
                    t2 = null
                endif
            endif
            if r3 > damage then
                SaveReal(udg_hash, h, 2, r2)
                TimerStart(t, .0, false, function Trig_Hil_Unit_Actions)
            endif
            SaveReal(udg_hash, hdd, 'i', r1 - damage)
            t = null
        endif
        if LoadReal(udg_hash, hdd, 'n') > .0 and LoadUnitHandle(udg_hash, hdd, 'o') != null then
            r2 = damage * LoadReal(udg_hash, hdd, 'n')
            r3 = GetUnitState(damaged, UNIT_STATE_LIFE)
            t = CreateTimer()
            h = GetHandleId(t)
            SaveUnitHandle(udg_hash, h, 1, damaged)
            GroupAddUnit(gdamagefromdamager, LoadUnitHandle(udg_hash, hdd, 'o'))
            SaveReal(udg_hash, GetHandleId(LoadUnitHandle(udg_hash, hdd, 'o')), $9E, LoadReal(udg_hash, GetHandleId(LoadUnitHandle(udg_hash, hdd, 'o')), $9E) + r2 / 2)
            if r3 <= damage and r2 + r3 - damage > .0 then
                SetUnitInvulnerable(damaged, true)
                TimerStart(t, .0, false, function Trig_Make_Unit_UnInvulnerable_Actions)
            endif
            if r3 > damage then
                SaveReal(udg_hash, h, 2, r2)
                TimerStart(t, .0, false, function Trig_Hil_Unit_Actions)
            endif
            t = null
        endif
        if LoadReal(udg_hash, hdd, $93) > .0 and LoadTimerHandle(udg_hash, hdd, $95) != null then
            r1 = LoadReal(udg_hash, hdd, $93)
            if r1 - damage > .0 then
                r2 = damage
            else
                r2 = r1
                g = CreateGroup()
                u = LoadUnitHandle(udg_hash, hdd, $97)
                p = GetOwningPlayer(u)
                r3 = LoadReal(udg_hash, hdd, $96)
                DestroyEffect(AddSpecialEffect("Effects\\LightNova.mdl", GetUnitX(damaged), GetUnitY(damaged)))
                udg_Temp_Integer[$A] = 0
                udg_Temp_Integer[$B] = 0
                DestroyEffect(AddSpecialEffectTarget("Effects\\DivineRage.mdx", damaged, "origin"))
                GroupEnumUnitsInRange(g, GetUnitX(damaged), GetUnitY(damaged), 500., null)
                loop
                    Picked = FirstOfGroup(g)
                    exitwhen Picked == null
                    if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                        DestroyEffect(AddSpecialEffectTarget("Effects\\DivineRage.mdx", Picked, "origin"))
                        UnitDamageTarget(u, Picked, r3, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                    endif
                    GroupRemoveUnit(g, Picked)
                endloop
                t2 = LoadTimerHandle(udg_hash, hdd, $95)
                h2 = GetHandleId(t2)
                ef = LoadEffectHandle(udg_hash, h2, 4)
                DestroyEffect(ef)
                ef = LoadEffectHandle(udg_hash, h2, 5)
                DestroyEffect(ef)
                ef = LoadEffectHandle(udg_hash, h2, 6)
                DestroyEffect(ef)
                SetAttackSpeedAbilityLevel(damaged, -LoadInteger(udg_hash, GetHandleId(damaged), $94))
                FlushChildHashtable(udg_hash, h2)
                DestroyTimer(t2)
                DestroyGroup(g)
            endif
            t = CreateTimer()
            h = GetHandleId(t)
            SaveUnitHandle(udg_hash, h, 1, damaged)
            SaveReal(udg_hash, h, 2, r2)
            TimerStart(t, .0, false, function Trig_Hil_Unit_Actions)
            SaveReal(udg_hash, hdd, $93, r1 - damage)
            t = null
        endif
        if LoadBoolean(udg_hash, hdd, $A5) and LoadTimerHandle(udg_hash, hdd, $A6) != null then
            t = CreateTimer()
            h = GetHandleId(t)
            SaveUnitHandle(udg_hash, h, 1, damaged)
            if GetUnitState(damaged, UNIT_STATE_LIFE) > damage then
                SaveReal(udg_hash, h, 2, damage)
                TimerStart(t, .0, false, function Trig_Hil_Unit_Actions)
            endif
            if GetUnitState(damaged, UNIT_STATE_LIFE) <= damage then
                SetUnitInvulnerable(damaged, true)
                TimerStart(t, .0, false, function Trig_Make_Unit_UnInvulnerable_Actions)
            endif
            t = null
        endif
        if udg_IsBeronsFightWin and GetUnitTypeId(damaged) == 'h01K' or GetUnitTypeId(damaged) == 'e002' or GetUnitTypeId(damaged) == 'n00Y' or GetUnitTypeId(damaged) == 'o003' then
            r2 = damage
            r3 = GetUnitState(damaged, UNIT_STATE_LIFE)
            t = CreateTimer()
            h = GetHandleId(t)
            SaveUnitHandle(udg_hash, h, 1, damaged)
            if r3 <= damage then
                SetUnitInvulnerable(damaged, true)
                TimerStart(t, .0, false, function Trig_Make_Unit_UnInvulnerable_Actions)
            endif
            if r3 > damage then
                SaveReal(udg_hash, h, 2, r2 * .3)
                TimerStart(t, .0, false, function Trig_Hil_Unit_Actions)
            endif
            t = null
        endif
        if IsUnitAlly(damaged, Player($B)) or IsUnitAlly(damager, Player($B)) then
            if IsUnitAlly(damaged, Player($B)) then
                dammi = damaged
            else
                dammi = damager
            endif
            if IsUnitIllusion(dammi) == false and GetUnitState(dammi, UNIT_STATE_LIFE) > .405 and GetUnitTypeId(dammi) != 'h00U' then
                SaveInteger(udg_hash, GetHandleId(dammi), 'k', 0)
            endif
        endif
        if pd == Player($F) and damage > .0 and IsUnitIllusion(damaged) == false and udg_IsMinimapPingGuardsAttacked == false and GetUnitTypeId(damaged) == 'h01K' or GetUnitTypeId(damaged) == 'e002' or GetUnitTypeId(damaged) == 'n00Y' or GetUnitTypeId(damaged) == 'o003' then
            if IsPlayerInForce(GetLocalPlayer(), udg_IGRAET) then
                DisplayTextToPlayer(GetLocalPlayer(), .0, .0, "|cff99ccffВНИМАНИЕ!!!|r")
                DisplayTextToPlayer(GetLocalPlayer(), .0, .0, "|cffff0000Стражи-Чародеи атакованы!!!|r")
                PingMinimapEx(xd, yd, 3., $FE, 0, 0, true)
            endif
            udg_IsMinimapPingGuardsAttacked = true
            t = CreateTimer()
            TimerStart(t, 6., false, function Trig_IsMinimapPingGuardsAttacked_Refresh_Actions)
        endif
        if damage > .0 then
            i = GetPlayerId(pr)
            if GetPlayerId(pr) <= 8 then
                udg_Player_Taken_Damage_Current[i] = udg_Player_Taken_Damage_Current[i] + damage
                udg_Player_Taken_Damage_All[i] = udg_Player_Taken_Damage_All[i] + damage
            endif
            i = GetPlayerId(pd)
            if GetPlayerId(pd) <= 8 then
                udg_Player_Received_Damage_Current[i] = udg_Player_Received_Damage_Current[i] + damage
            endif
        endif
    endif
    loop
        Picked = FirstOfGroup(gdamagefromdamaged)
        exitwhen Picked == null
        if GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
            UnitDamageTarget(damaged, Picked, ConvertMagicAndChaosDamageInClear(Picked, LoadReal(udg_hash, GetHandleId(Picked), $A0), LoadReal(udg_hash, GetHandleId(Picked), $A1)), false, false, ATTACK_TYPE_CHAOS, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            SaveReal(udg_hash, GetHandleId(Picked), $A0, .0)
            SaveReal(udg_hash, GetHandleId(Picked), $A1, .0)
        endif
        GroupRemoveUnit(gdamagefromdamaged, Picked)
    endloop
    Picked = null
    GroupClear(gdamagefromdamaged)
    DestroyGroup(gdamagefromdamaged)
    loop
        Picked = FirstOfGroup(gdamagefromdamager)
        exitwhen Picked == null
        if GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
            UnitDamageTarget(damager, Picked, ConvertMagicAndChaosDamageInClear(Picked, LoadReal(udg_hash, GetHandleId(Picked), $9E), LoadReal(udg_hash, GetHandleId(Picked), $9F)), false, false, ATTACK_TYPE_CHAOS, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            SaveReal(udg_hash, GetHandleId(Picked), $9E, .0)
            SaveReal(udg_hash, GetHandleId(Picked), $9F, .0)
        endif
        GroupRemoveUnit(gdamagefromdamager, Picked)
    endloop
    GroupClear(gdamagefromdamager)
    DestroyGroup(gdamagefromdamager)
endfunction

function Trig_Del_Conditions returns boolean
    return GetEventDamage() > .0
endfunction

function InitTrig_AddDamage
    gg_trg_AddDamage = CreateTrigger()
    TriggerAddCondition(gg_trg_AddDamage, Condition(function Trig_Del_Conditions))
    TriggerAddAction(gg_trg_AddDamage, function Trig_AddDamage_Actions)
endfunction
