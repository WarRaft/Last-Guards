trigger gg_trg_Imboweling = null

function Trig_Imboweling_Periodic_Damage_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    real xt = LoadReal(udg_hash, h, 2)
    real yt = LoadReal(udg_hash, h, 3)
    real angle = LoadReal(udg_hash, h, 4) + GetRandomReal(75., 285.)
    real damage = LoadReal(udg_hash, h, 5)
    group gdamage = LoadGroupHandle(udg_hash, h, 6)
    real anglejump = LoadReal(udg_hash, h, 7)
    real damagejump = LoadReal(udg_hash, h, 8)
    integer jumps = LoadInteger(udg_hash, h, 9)
    real xc = GetUnitX(caster)
    real yc = GetUnitY(caster)
    real x = xt + GetRandomReal(150., 250.) * Cos(angle * bj_DEGTORAD)
    real y = yt + GetRandomReal(150., 250.) * Sin(angle * bj_DEGTORAD)
    group g = CreateGroup()
    real dist = SquareRoot((xt - xc) * (xt - xc) + (yt - yc) * (yt - yc))
    integer lop = R2I(dist / 100.) + 1
    unit Picked
    unit dammi
    player p = GetOwningPlayer(caster)
    SaveReal(udg_hash, h, 4, angle)
    jumps = jumps - 1
    SaveInteger(udg_hash, h, 9, jumps)
    if jumps > 0 then
        if jumps != 1 and jumps != $B and jumps != 21 and jumps != 2 and jumps != $C and jumps != 22 then
            SetUnitFacing(caster, angle)
            SetUnitTimeScale(caster, 7.5)
            if GetRandomInt(1, 2) == 1 then
                SetUnitAnimationByIndex(caster, 8)
            else
                SetUnitAnimationByIndex(caster, 2)
            endif
            if IsTerrainPathable(x, y, PATHING_TYPE_FLYABILITY) == false then
                SetUnitX(caster, x)
                SetUnitY(caster, y)
            endif
            SetUnitFacing(caster, angle)
            loop
                exitwhen lop < 0
                GroupEnumUnitsInRange(g, x + 100. * lop * Cos(angle * bj_DEGTORAD), y + 100. * lop * Sin(angle * bj_DEGTORAD), 175., null)
                lop = lop - 1
            endloop
            loop
                Picked = FirstOfGroup(g)
                exitwhen Picked == null
                if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitInGroup(Picked, gdamage) == false and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
                    UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Other\\Stampede\\StampedeMissileDeath.mdl", Picked, "chest"))
                    dammi = CreateUnit(p, 'h00U', GetUnitX(Picked), GetUnitY(Picked), .0)
                    UnitApplyTimedLife(dammi, 'BTLF', 1.)
                    UnitAddAbility(dammi, 'A0G3')
                    IssueTargetOrderById(dammi, $D006B, Picked)
                    dammi = null
                endif
                GroupRemoveUnit(g, Picked)
            endloop
            Picked = null
            TimerStart(t, .1, false, function Trig_Imboweling_Periodic_Damage_Actions)
        endif
        SaveGroupHandle(udg_hash, h, 6, gdamage)
        if jumps == 2 or jumps == $C or jumps == 22 then
            anglejump = anglejump + 120.
            SaveReal(udg_hash, h, 7, anglejump)
            x = xt + 200. * Cos(anglejump * bj_DEGTORAD)
            y = yt + 200. * Sin(anglejump * bj_DEGTORAD)
            if IsTerrainPathable(x, y, PATHING_TYPE_FLYABILITY) == false then
                SetUnitX(caster, x)
                SetUnitY(caster, y)
            endif
            SetUnitFacing(caster, anglejump)
            SetUnitTimeScale(caster, 1.4)
            SetUnitAnimationByIndex(caster, 3)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\NightElf\\Blink\\BlinkCaster.mdl", caster, "chest"))
            TimerStart(t, .6, false, function Trig_Imboweling_Periodic_Damage_Actions)
        endif
        if jumps == 1 or jumps == $B or jumps == 21 then
            GroupEnumUnitsInRange(g, xc + 100. * Cos(anglejump * bj_DEGTORAD), yc + 100. * Sin(anglejump * bj_DEGTORAD), 225., null)
            p = GetOwningPlayer(caster)
            loop
                Picked = FirstOfGroup(g)
                exitwhen Picked == null
                if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
                    UnitDamageTarget(caster, Picked, damagejump, false, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Other\\Stampede\\StampedeMissileDeath.mdl", Picked, "chest"))
                    DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\BloodElfSpellThiefBlood.mdl", Picked, "chest"))
                    dammi = CreateUnit(p, 'h00U', GetUnitX(Picked), GetUnitY(Picked), .0)
                    UnitApplyTimedLife(dammi, 'BTLF', 1.)
                    UnitAddAbility(dammi, 'A0G4')
                    IssueTargetOrderById(dammi, $D007F, Picked)
                    dammi = null
                endif
                GroupRemoveUnit(g, Picked)
            endloop
            DestroyEffect(AddSpecialEffect("Abilities\\Weapons\\PhoenixMissile\\Phoenix_Missile.mdl", xc + 100. * Cos(anglejump * bj_DEGTORAD), yc + 100. * Sin(anglejump * bj_DEGTORAD)))
            DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Human\\Thunderclap\\ThunderClapCaster.mdl", xc + 100. * Cos(anglejump * bj_DEGTORAD), yc + 100. * Sin(anglejump * bj_DEGTORAD)))
            TimerStart(t, .1, false, function Trig_Imboweling_Periodic_Damage_Actions)
            GroupClear(gdamage)
            SaveGroupHandle(udg_hash, h, 6, gdamage)
        endif
    else
        DestroyEffect(LoadEffectHandle(udg_hash, h, $A))
        DestroyEffect(LoadEffectHandle(udg_hash, h, $B))
        SetUnitInvulnerable(caster, false)
        SetUnitPathing(caster, true)
        SetUnitAnimation(caster, "Stand")
        SetUnitTimeScale(caster, 1.)
        SetUnitTurnSpeed(caster, GetUnitDefaultTurnSpeed(caster))
        IssueImmediateOrderById(caster, $D0004)
        GroupClear(gdamage)
        DestroyGroup(gdamage)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Imboweling_Actions
    unit caster = GetSpellAbilityUnit()
    real xc = GetUnitX(caster)
    real yc = GetUnitY(caster)
    location loc = GetSpellTargetLoc()
    real xt = GetLocationX(loc)
    real yt = GetLocationY(loc)
    real angle = .0
    real anglejump = bj_RADTODEG * Atan2(yt - yc, xt - xc)
    integer lvl = GetUnitAbilityLevel(caster, 'A0G2')
    real damage = 5. + 25. * lvl + (.1 + .1 * lvl) * GetHeroAgi(caster, true)
    real damagejump = (50 + GetHeroAgi(caster, true)) * 1.5 * lvl
    group gdamage = CreateGroup()
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    effect ef
    integer jumps = $A * 3 + 1
    SetUnitInvulnerable(caster, true)
    SetUnitPathing(caster, false)
    SetUnitAnimationByIndex(caster, 2)
    SetUnitTimeScale(caster, 20.)
    SetUnitTurnSpeed(caster, 3.)
    if GetRandomInt(1, 2) == 1 then
        SetUnitAnimationByIndex(caster, 8)
    else
        SetUnitAnimationByIndex(caster, 2)
    endif
    ef = AddSpecialEffectTarget("Abilities\\Weapons\\PhoenixMissile\\Phoenix_Missile_mini.mdl", caster, "weapon")
    SaveEffectHandle(udg_hash, h, $A, ef)
    ef = AddSpecialEffectTarget("Abilities\\Weapons\\ZigguratMissile\\ZigguratMissile.mdl", caster, "weapon")
    SaveEffectHandle(udg_hash, h, $B, ef)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveReal(udg_hash, h, 2, xt)
    SaveReal(udg_hash, h, 3, yt)
    SaveReal(udg_hash, h, 4, angle)
    SaveReal(udg_hash, h, 5, damage)
    SaveGroupHandle(udg_hash, h, 6, gdamage)
    SaveReal(udg_hash, h, 7, anglejump)
    SaveReal(udg_hash, h, 8, damagejump)
    SaveInteger(udg_hash, h, 9, jumps)
    UnitPeriodicPostionMove(caster, .02, jumps * .1 + 1.5)
    TimerStart(t, .1, false, function Trig_Imboweling_Periodic_Damage_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Imboweling_Conditions returns boolean
    return GetSpellAbilityId() == 'A0G2'
endfunction

function InitTrig_Imboweling
    integer index = 0
    gg_trg_Imboweling = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Imboweling, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Imboweling, Condition(function Trig_Imboweling_Conditions))
    TriggerAddAction(gg_trg_Imboweling, function Trig_Imboweling_Actions)
endfunction
