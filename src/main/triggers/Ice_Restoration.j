trigger gg_trg_Ice_Restoration = null

function Trig_Ice_Restoration_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, $D)
    integer wait = LoadInteger(udg_hash, h, $E)
    real xprestore = LoadReal(udg_hash, h, $F)
    texttag txtxp = LoadTextTagHandle(udg_hash, h, 16)
    texttag txt
    texttag txttime = LoadTextTagHandle(udg_hash, h, 17)
    integer lop = 0
    unit dammi
    lightning l
    integer schetchik = 0
    effect ef
    real angle
    unit Picked
    unit dammi2
    group gdamage
    real xt
    real yt
    player p = GetOwningPlayer(caster)
    wait = wait - 1
    SaveInteger(udg_hash, h, $E, wait)
    SetTextTagText(txttime, "|cFFAFE6FF " + I2S(R2I(wait / 5)) + "|r", .065)
    loop
        exitwhen lop > 3
        lop = lop + 1
        dammi = LoadUnitHandle(udg_hash, h, lop)
        if GetUnitState(dammi, UNIT_STATE_LIFE) > .405 and wait > 0 then
            schetchik = schetchik + 1
        else
            if dammi != null then
                xt = GetUnitX(dammi)
                yt = GetUnitY(dammi)
                dammi2 = CreateUnit(p, 'h00U', xt, yt, .0)
                UnitApplyTimedLife(dammi2, 'BTLF', 2.)
                SetUnitScale(dammi2, 2., 2., 2.)
                DestroyEffect(AddSpecialEffectTarget("war3mapImported\\Shiva'sWrath.mdl", dammi2, "origin"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\FrostNova\\FrostNovaTarget.mdl", dammi2, "origin"))
                dammi2 = null
                gdamage = CreateGroup()
                GroupEnumUnitsInRange(gdamage, GetUnitX(dammi), GetUnitY(dammi), 250., null)
                loop
                    Picked = FirstOfGroup(gdamage)
                    exitwhen Picked == null
                    if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitEnemy(Picked, p) and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                        UnitDamageTarget(caster, Picked, 100., false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                        dammi2 = CreateUnit(p, 'h00U', GetUnitX(Picked), GetUnitY(Picked), .0)
                        UnitApplyTimedLife(dammi2, 'BTLF', 2.)
                        UnitAddAbility(dammi2, 'A039')
                        SetUnitAbilityLevel(dammi2, 'A039', 2)
                        IssueTargetOrderById(dammi2, $D00CB, Picked)
                        dammi2 = null
                        DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\FrostNova\\FrostNovaTarget.mdl", Picked, "origin"))
                        DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIob\\AIobSpecialArt.mdl", Picked, "origin"))
                        DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\ZigguratFrostMissile\\ZigguratFrostMissile.mdl", Picked, "chest"))
                    endif
                    GroupRemoveUnit(gdamage, Picked)
                endloop
                Picked = null
                GroupClear(gdamage)
                DestroyGroup(gdamage)
                gdamage = null
                RemoveUnit(dammi)
                l = LoadLightningHandle(udg_hash, GetHandleId(dammi), 1)
                DestroyLightning(l)
                FlushChildHashtable(udg_hash, GetHandleId(dammi))
                l = null
            endif
        endif
        dammi = null
    endloop
    if schetchik <= 0 or wait <= 0 then
        if wait <= 0 then
            SetUnitState(caster, UNIT_STATE_LIFE, GetUnitState(caster, UNIT_STATE_LIFE) + $3A98)
        endif
        xprestore = xprestore + $3A98
        txt = CreateTextTag()
        SetTextTagText(txt, "|cFFAFE6FF +" + I2S(R2I(xprestore)) + "!|r", .045)
        xt = GetUnitX(caster) + 'd' * Cos(180. * bj_DEGTORAD)
        yt = GetUnitY(caster) + 'd' * Sin(180. * bj_DEGTORAD)
        SetTextTagPos(txt, xt + $96 * Cos(90. * bj_DEGTORAD), yt + $96 * Sin(90. * bj_DEGTORAD), .0)
        angle = GetRandomReal(45., 135.)
        SetTextTagVelocity(txt, .0101875 * Cos(angle * bj_DEGTORAD), .0301875 * Sin(angle * bj_DEGTORAD))
        SetTextTagPermanent(txt, false)
        SetTextTagColor(txt, $FF, $FF, $FF, $C8)
        SetTextTagLifespan(txt, 4.)
        SetTextTagFadepoint(txt, 2.)
        DestroyEffect(AddSpecialEffectTarget("war3mapImported\\Shiva'sWrath.mdl", caster, "origin"))
        DestroyTextTag(txtxp)
        DestroyTextTag(txttime)
        UnitRemoveAbility(caster, 'Avul')
        PauseUnit(caster, false)
        SetUnitAnimation(caster, "stand")
        ef = LoadEffectHandle(udg_hash, h, 18)
        DestroyEffect(ef)
        DestroyTimer(t)
        FlushChildHashtable(udg_hash, h)
        SaveBoolean(udg_hash, GetHandleId(caster), $A, false)
    else
        xprestore = xprestore + schetchik * 50
        SetTextTagText(txtxp, "|cFFAFE6FF +" + I2S(R2I(xprestore)) + "|r", .045)
        SaveReal(udg_hash, h, $F, xprestore)
        SetUnitState(caster, UNIT_STATE_LIFE, GetUnitState(caster, UNIT_STATE_LIFE) + schetchik * 50)
    endif
endfunction

function Trig_Ice_Restoration_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    real angle = 45.
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    integer wait = '}'
    integer lop = 0
    unit dammi
    effect ef
    player p = GetOwningPlayer(caster)
    real xc = GetRectCenterX(gg_rct_6)
    real yc = GetRectCenterY(gg_rct_6)
    lightning l
    real xprestore = .0
    texttag txtxp = CreateTextTag()
    texttag txttime = CreateTextTag()
    real xnew
    real ynew
    unit dammi2
    SetTextTagText(txtxp, "|cFFAFE6FF +" + I2S(R2I(.0)) + "|r", .045)
    xnew = x + 'd' * Cos(180. * bj_DEGTORAD)
    ynew = y + 'd' * Sin(180. * bj_DEGTORAD)
    SetTextTagPos(txtxp, xnew, ynew, .0)
    SetTextTagPos(txtxp, xnew + $96 * Cos(90. * bj_DEGTORAD), ynew + $96 * Sin(90. * bj_DEGTORAD), .0)
    SetTextTagPermanent(txtxp, false)
    SetTextTagColor(txtxp, $FF, $FF, $FF, $C8)
    SetTextTagText(txttime, "|cFFAFE6FF " + I2S(R2I(wait / 25)) + "|r", .065)
    xnew = x + 75 * Cos(180. * bj_DEGTORAD)
    ynew = y + 75 * Sin(180. * bj_DEGTORAD)
    SetTextTagPos(txttime, xnew, ynew, .0)
    SetTextTagPos(txttime, xnew + 50 * Cos(90. * bj_DEGTORAD), ynew + 50 * Sin(90. * bj_DEGTORAD), .0)
    SetTextTagPermanent(txttime, false)
    SetTextTagColor(txttime, $FF, $FF, $FF, $C8)
    UnitAddAbility(caster, 'Avul')
    ef = AddSpecialEffectTarget("Abilities\\Spells\\Undead\\FrostArmor\\FrostArmorTarget.mdl", caster, "chest")
    SaveEffectHandle(udg_hash, h, 18, ef)
    ef = null
    PauseUnit(caster, true)
    SetUnitAnimation(caster, "Stand Channel")
    SetUnitFacing(caster, 270.)
    loop
        exitwhen lop > 3
        lop = lop + 1
        dammi = CreateUnit(p, 'n007', xc + $41A * Cos(angle * bj_DEGTORAD), yc + $41A * Sin(angle * bj_DEGTORAD), angle + $87)
        dammi2 = CreateUnit(p, 'h00U', GetUnitX(dammi), GetUnitY(dammi), .0)
        UnitApplyTimedLife(dammi2, 'BTLF', 2.)
        SetUnitScale(dammi2, 2., 2., 2.)
        DestroyEffect(AddSpecialEffectTarget("war3mapImported\\Shiva'sWrath.mdl", dammi2, "origin"))
        DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\FrostNova\\FrostNovaTarget.mdl", dammi2, "origin"))
        dammi2 = null
        SetUnitAnimation(dammi, "Stand Work")
        SaveUnitHandle(udg_hash, h, lop, dammi)
        ef = AddSpecialEffectTarget("Abilities\\Weapons\\ZigguratFrostMissile\\ZigguratFrostMissile.mdl", dammi, "overhead")
        l = AddLightningEx("DRAM", true, x, y, 100., GetUnitX(dammi), GetUnitY(dammi), 260.)
        SaveEffectHandle(udg_hash, h, lop + 4, ef)
        SaveLightningHandle(udg_hash, GetHandleId(dammi), 1, l)
        angle = angle + 90.
        dammi = null
        ef = null
        l = null
    endloop
    SaveUnitHandle(udg_hash, h, $D, caster)
    SaveInteger(udg_hash, h, $E, wait)
    SaveReal(udg_hash, h, $F, xprestore)
    SaveTextTagHandle(udg_hash, h, 16, txtxp)
    SaveTextTagHandle(udg_hash, h, 17, txttime)
    TimerStart(t, .2, true, function Trig_Ice_Restoration_Periodic_Actions)
endfunction

function Trig_Ice_Restoration_Conditions returns boolean
    return GetSpellAbilityId() == 'A04D'
endfunction

function InitTrig_Ice_Restoration
    integer index = 0
    gg_trg_Ice_Restoration = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Ice_Restoration, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Ice_Restoration, Condition(function Trig_Ice_Restoration_Conditions))
    TriggerAddAction(gg_trg_Ice_Restoration, function Trig_Ice_Restoration_Actions)
endfunction
