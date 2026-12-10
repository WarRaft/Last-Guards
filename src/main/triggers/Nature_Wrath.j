trigger gg_trg_Nature_Wrath = null

function Trig_Nature_Wrath_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    group gheal = LoadGroupHandle(udg_hash, h, 2)
    real damage = LoadReal(udg_hash, h, 3)
    integer addas = LoadInteger(udg_hash, h, 4)
    integer addarmor = LoadInteger(udg_hash, h, 5)
    integer addregen = LoadInteger(udg_hash, h, 6)
    integer addms = LoadInteger(udg_hash, h, 7)
    integer wait = LoadInteger(udg_hash, h, 9)
    integer wait2 = LoadInteger(udg_hash, h, $A)
    player p = GetOwningPlayer(caster)
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    group g = CreateGroup()
    group g2 = CreateGroup()
    group g3 = CreateGroup()
    unit Picked
    unit dammi
    effect ef
    unit dammief
    effect dammieffect
    integer lopa = 0
    integer lopb = 0
    integer count
    real angleef
    real dist
    integer dammicounter = $F
    integer order = GetUnitCurrentOrder(caster)
    integer orderId
    orderId = $D021D
    if orderId == 0 then
        orderId = UnitId("decouple")
    endif
    if wait > 0 and order == orderId then
        wait = wait - 1
        wait2 = wait2 + 1
        if wait2 == 26 then
            wait2 = 0
            GroupEnumUnitsInRange(g, x, y, 700., null)
            DestroyEffect(AddSpecialEffect("Effects\\EarthNova.mdl", x, y))
            loop
                Picked = FirstOfGroup(g)
                exitwhen Picked == null
                if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                    DestroyEffect(AddSpecialEffectTarget("Effects\\SoulshotC-gradeTarget.mdl", Picked, "chest"))
                    DestroyEffect(AddSpecialEffectTarget("Effects\\naturebeam.mdl", Picked, "chest"))
                    dammi = CreateUnit(p, 'h00U', x, y, .0)
                    UnitApplyTimedLife(dammi, 'BTLF', 1.)
                    UnitAddAbility(dammi, 'A0MO')
                    IssueTargetOrderById(dammi, $D00CB, Picked)
                    UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                    dammi = null
                endif
                GroupRemoveUnit(g, Picked)
            endloop
            Picked = null
            GroupClear(g)
            DestroyGroup(g)
            g = CreateGroup()
        endif
        loop
            exitwhen lopa >= 4
            count = 16 - lopa * 4
            angleef = 360. / count
            dist = 700. - 150. * lopa
            lopb = 0
            loop
                exitwhen lopb > count
                dammief = LoadUnitHandle(udg_hash, h, dammicounter)
                SetUnitPosition(dammief, x + dist * Cos(angleef * lopb * bj_DEGTORAD), y + dist * Sin(angleef * lopb * bj_DEGTORAD))
                SetUnitFacing(dammief, angleef + 90.)
                dammicounter = dammicounter + 1
                dammief = null
                lopb = lopb + 1
            endloop
            lopa = lopa + 1
        endloop
        SaveInteger(udg_hash, h, 9, wait)
        SaveInteger(udg_hash, h, $A, wait2)
        GroupEnumUnitsInRange(g, x, y, 700., null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitAlly(Picked, p) or GetOwningPlayer(Picked) == Player($D) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                GroupAddUnit(g2, Picked)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        Picked = null
        GroupClear(g)
        DestroyGroup(g)
        g = null
        GroupAddGroup(gheal, g3)
        loop
            Picked = FirstOfGroup(g3)
            exitwhen Picked == null
            if IsUnitInGroup(Picked, g2) == false then
                GroupRemoveUnit(gheal, Picked)
                SetUnitLifeAndManaRegeneration(Picked, "life", -addregen)
                SetArmorAbilityLevel(Picked, -addarmor)
                SetAttackSpeedAbilityLevel(Picked, -addas)
            else
                if wait2 / 5 * 5 == wait2 then
                    dammi = CreateUnit(p, 'h00U', x, y, .0)
                    UnitApplyTimedLife(dammi, 'BTLF', 1.)
                    UnitAddAbility(dammi, 'A0MT')
                    SetUnitAbilityLevel(dammi, 'A0MT', addms)
                    IssueTargetOrderById(dammi, $D0085, Picked)
                    dammi = null
                endif
            endif
            GroupRemoveUnit(g3, Picked)
        endloop
        Picked = null
        GroupClear(g3)
        DestroyGroup(g3)
        g3 = null
        loop
            Picked = FirstOfGroup(g2)
            exitwhen Picked == null
            if IsUnitInGroup(Picked, gheal) == false then
                DestroyEffect(AddSpecialEffectTarget("Effects\\Healing Touch.mdl", Picked, "origin"))
                SetUnitLifeAndManaRegeneration(Picked, "life", addregen)
                SetArmorAbilityLevel(Picked, addarmor)
                SetAttackSpeedAbilityLevel(Picked, addas)
                GroupAddUnit(gheal, Picked)
            endif
            if GetUnitAbilityLevel(Picked, 'B04M') <= 0 then
                dammi = CreateUnit(p, 'h00U', x, y, .0)
                UnitApplyTimedLife(dammi, 'BTLF', 1.)
                UnitAddAbility(dammi, 'A0MT')
                SetUnitAbilityLevel(dammi, 'A0MT', addms)
                IssueTargetOrderById(dammi, $D0085, Picked)
                dammi = null
            endif
            GroupRemoveUnit(g2, Picked)
        endloop
        GroupClear(g2)
        DestroyGroup(g2)
        g2 = null
        SaveGroupHandle(udg_hash, h, 2, gheal)
    else
        ef = LoadEffectHandle(udg_hash, h, $B)
        DestroyEffect(ef)
        loop
            Picked = FirstOfGroup(gheal)
            exitwhen Picked == null
            SetUnitLifeAndManaRegeneration(Picked, "life", -addregen)
            SetArmorAbilityLevel(Picked, -addarmor)
            SetAttackSpeedAbilityLevel(Picked, -addas)
            GroupRemoveUnit(gheal, Picked)
        endloop
        GroupClear(gheal)
        DestroyGroup(gheal)
        lopa = 0
        lopb = 0
        dammicounter = $F
        loop
            exitwhen lopa > 4
            count = 16 - lopa * 4
            lopb = 0
            loop
                exitwhen lopb > count
                dammief = LoadUnitHandle(udg_hash, h, dammicounter)
                dammieffect = LoadEffectHandle(udg_hash, h, dammicounter + 75)
                KillUnit(dammief)
                DestroyEffect(dammieffect)
                dammicounter = dammicounter + 1
                dammief = null
                dammieffect = null
                lopb = lopb + 1
            endloop
            lopa = lopa + 1
        endloop
        SetUnitTimeScale(caster, 1.)
        RemoveUnit(LoadUnitHandle(udg_hash, GetHandleId(caster), 'u'))
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    GroupClear(g)
    DestroyGroup(g)
    GroupClear(g2)
    DestroyGroup(g2)
    GroupClear(g3)
    DestroyGroup(g3)
endfunction

function Trig_Nature_Wrath_Actions
    unit caster = GetSpellAbilityUnit()
    player p = GetOwningPlayer(caster)
    integer lvl = GetUnitAbilityLevel(caster, 'A0MS')
    integer lvlup = GetUnitAbilityLevel(caster, 'A0Q2')
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    group gheal = CreateGroup()
    integer addas
    integer addarmor
    integer addregen
    integer addms
    real damage
    integer wait = 80
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    unit dammief
    effect dammieffect
    integer lopa = 0
    integer lopb = 0
    integer count
    real angleef
    real dist
    integer dammicounter = $F
    effect ef = AddSpecialEffectTarget("Abilities\\Spells\\NightElf\\Tranquility\\Tranquility.mdl", caster, "origin")
    if lvl > 0 then
        addas = $A + 35 * lvl
        addarmor = 5 + 5 * lvl
        addregen = $F + 30 * lvl
        addms = lvl
        damage = 20. + 50. * lvl
        AddProgressBar(caster, 195. + 15. * lvl, 1. + .15 * lvl, wait * .1, false, true, 'u', 0, $FF, 0)
    endif
    if lvlup > 0 then
        addas = $A + 35 * lvlup
        addarmor = 5 + 5 * lvlup
        addregen = 25 + 50 * lvlup
        addms = lvlup
        damage = 25. + 75. * lvlup
        AddProgressBar(caster, 195. + 15. * lvlup, 1. + .15 * lvlup, wait * .1, false, true, 'u', 0, $FF, 0)
    endif
    loop
        exitwhen lopa >= 4
        count = 16 - lopa * 4
        angleef = 360. / count
        dist = 700. - 150. * lopa
        lopb = 0
        loop
            exitwhen lopb > count
            dammief = CreateUnit(p, 'h00U', x + dist * Cos(angleef * lopb * bj_DEGTORAD), y + dist * Sin(angleef * lopb * bj_DEGTORAD), angleef * lopb + 90.)
            dammieffect = AddSpecialEffectTarget("Effects\\GreenHeal.mdl", dammief, "chest")
            SaveUnitHandle(udg_hash, h, dammicounter, dammief)
            SaveEffectHandle(udg_hash, h, dammicounter + 75, dammieffect)
            dammicounter = dammicounter + 1
            dammief = null
            dammieffect = null
            lopb = lopb + 1
        endloop
        lopa = lopa + 1
    endloop
    SetUnitTimeScale(caster, 1.05)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveGroupHandle(udg_hash, h, 2, gheal)
    SaveReal(udg_hash, h, 3, damage)
    SaveInteger(udg_hash, h, 4, addas)
    SaveInteger(udg_hash, h, 5, addarmor)
    SaveInteger(udg_hash, h, 6, addregen)
    SaveInteger(udg_hash, h, 7, addms)
    SaveInteger(udg_hash, h, 9, wait)
    SaveInteger(udg_hash, h, $A, 0)
    SaveEffectHandle(udg_hash, h, $B, ef)
    TimerStart(t, .1, true, function Trig_Nature_Wrath_Periodic_Actions)
endfunction

function Trig_Nature_Wrath_Conditions returns boolean
    return GetSpellAbilityId() == 'A0MS' or GetSpellAbilityId() == 'A0Q2'
endfunction

function InitTrig_Nature_Wrath
    integer index = 0
    gg_trg_Nature_Wrath = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Nature_Wrath, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Nature_Wrath, Condition(function Trig_Nature_Wrath_Conditions))
    TriggerAddAction(gg_trg_Nature_Wrath, function Trig_Nature_Wrath_Actions)
endfunction
