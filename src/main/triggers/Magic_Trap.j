trigger gg_trg_Magic_Trap = null

function Trig_Magic_Trap_periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    real x = LoadReal(udg_hash, h, 2)
    real y = LoadReal(udg_hash, h, 3)
    integer lvl = LoadInteger(udg_hash, h, 4)
    group gdamage = LoadGroupHandle(udg_hash, h, 6)
    real damage = LoadReal(udg_hash, h, 7)
    integer wait = LoadInteger(udg_hash, h, 8)
    integer order = GetUnitCurrentOrder(caster)
    unit dammi
    integer orderId
    group g = CreateGroup()
    player p = GetOwningPlayer(caster)
    unit Picked
    lightning l
    location locc
    location loc = GetUnitLoc(caster)
    real dist
    real angle
    real speed
    unit orb
    effect ef
    orderId = $D0278
    if orderId == 0 then
        orderId = UnitId("channel")
    endif
    if order == orderId and lvl > 0 then
        wait = wait + 1
        SaveInteger(udg_hash, h, 8, wait)
        GroupAddGroup(gdamage, g)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h000' then
                l = LoadLightningHandle(udg_hash, GetHandleId(Picked), $A3)
                locc = GetUnitLoc(Picked)
                MoveLightningEx(l, true, x, y, 250. + GetLocationZ(loc), GetUnitX(Picked), GetUnitY(Picked), 50. + GetLocationZ(locc))
                dist = SquareRoot((x - GetUnitX(Picked)) * (x - GetUnitX(Picked)) + (y - GetUnitY(Picked)) * (y - GetUnitY(Picked)))
                angle = bj_RADTODEG * Atan2(y - GetUnitY(Picked), x - GetUnitX(Picked))
                speed = (dist - 50) / 50
                if speed <= 0 then
                    speed = .01
                endif
                SetUnitPosition(Picked, GetUnitX(Picked) + speed * Cos(angle * bj_DEGTORAD), GetUnitY(Picked) + speed * Sin(angle * bj_DEGTORAD))
                l = null
                RemoveLocation(locc)
                locc = null
            else
                l = LoadLightningHandle(udg_hash, GetHandleId(Picked), $A3)
                DestroyLightning(l)
                l = null
                GroupRemoveUnit(gdamage, Picked)
                SaveGroupHandle(udg_hash, h, 6, gdamage)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
    else
        DestroyEffect(AddSpecialEffect("Effects\\MagicStomp.mdx", x, y))
        loop
            Picked = FirstOfGroup(gdamage)
            exitwhen Picked == null
            if LoadLightningHandle(udg_hash, GetHandleId(Picked), $A3) != null then
                l = LoadLightningHandle(udg_hash, GetHandleId(Picked), $A3)
                DestroyLightning(l)
                l = null
            endif
            SaveLightningHandle(udg_hash, GetHandleId(Picked), $A3, null)
            SetUnitPathing(Picked, true)
            if wait >= 66 and GetUnitState(Picked, UNIT_STATE_LIFE) > .405 then
                UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                DestroyEffect(AddSpecialEffectTarget("Effects\\SoundTrauma.mdx", Picked, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\DragonHawkMissile\\DragonHawkMissile.mdl", Picked, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Effects\\Fireworksblue.mdx", Picked, "chest"))
                dammi = CreateUnit(p, 'h00U', x, y, .0)
                UnitApplyTimedLife(dammi, 'BTLF', 1.)
                UnitAddAbility(dammi, 'A0PN')
                IssueTargetOrderById(dammi, $D006B, Picked)
                dammi = null
            endif
            GroupRemoveUnit(gdamage, Picked)
        endloop
        orb = LoadUnitHandle(udg_hash, h, 9)
        KillUnit(orb)
        ef = LoadEffectHandle(udg_hash, h, $A)
        DestroyEffect(ef)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
        RemoveUnit(LoadUnitHandle(udg_hash, GetHandleId(caster), 'u'))
    endif
    DestroyGroup(g)
    RemoveLocation(loc)
endfunction

function Trig_Magic_Trap_Actions
    unit caster = GetSpellAbilityUnit()
    integer lvl = GetUnitAbilityLevel(caster, 'A0PM')
    location loc = GetSpellTargetLoc()
    real tx = GetLocationX(loc)
    real ty = GetLocationY(loc)
    location locc
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    real damage = 10. + 30. * lvl
    real aoe = 175. + 75. * lvl
    lightning l
    group g = CreateGroup()
    player p = GetOwningPlayer(caster)
    unit Picked
    group gdamage = CreateGroup()
    integer wait = 0
    unit orb = CreateUnit(p, 'h00U', tx, ty, 270.)
    effect ef = AddSpecialEffectTarget("Effects\\Spirit Orb.mdl", orb, "origin")
    UnitAddAbility(orb, 'Amrf')
    UnitRemoveAbility(orb, 'Amrf')
    SetUnitFlyHeight(orb, 250., .0)
    SetUnitScale(orb, 2. + .5 * lvl, 2. + .5 * lvl, 2. + .5 * lvl)
    GroupEnumUnitsInRange(g, tx, ty, aoe, null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitEnemy(Picked, p) and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h000' then
            locc = GetUnitLoc(Picked)
            l = AddLightningEx("DRAM", true, tx, ty, 250. + GetLocationZ(loc), GetUnitX(Picked), GetUnitY(Picked), 50. + GetLocationZ(locc))
            SaveLightningHandle(udg_hash, GetHandleId(Picked), $A3, l)
            GroupAddUnit(gdamage, Picked)
            SetUnitPathing(Picked, false)
            l = null
            RemoveLocation(locc)
            locc = null
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveReal(udg_hash, h, 2, tx)
    SaveReal(udg_hash, h, 3, ty)
    SaveInteger(udg_hash, h, 4, lvl)
    SaveGroupHandle(udg_hash, h, 6, gdamage)
    SaveReal(udg_hash, h, 7, damage)
    SaveInteger(udg_hash, h, 8, wait)
    SaveUnitHandle(udg_hash, h, 9, orb)
    SaveEffectHandle(udg_hash, h, $A, ef)
    TimerStart(t, .03, true, function Trig_Magic_Trap_periodic_Actions)
    AddProgressBar(caster, 260. + 5. * lvl, .85 + .05 * lvl, 2., false, true, 'u', 50, 50, $FF)
    DestroyGroup(g)
    RemoveLocation(loc)
endfunction

function Trig_Magic_Trap_Conditions returns boolean
    return GetSpellAbilityId() == 'A0PM'
endfunction

function InitTrig_Magic_Trap
    integer index = 0
    gg_trg_Magic_Trap = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Magic_Trap, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Magic_Trap, Condition(function Trig_Magic_Trap_Conditions))
    TriggerAddAction(gg_trg_Magic_Trap, function Trig_Magic_Trap_Actions)
endfunction
