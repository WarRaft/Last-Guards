trigger gg_trg_Check_Potion_Picked_Up = null

function Trig_Check_Potion_Picked_Up_Conditions returns boolean
    return (GetUnitState(GetEnteringUnit(), UNIT_STATE_LIFE) > .405 and IsUnitType(GetEnteringUnit(), UNIT_TYPE_HERO) and GetPlayerId(GetOwningPlayer(GetEnteringUnit())) <= 8) != null
endfunction

function Trig_Check_Potion_Picked_Up_Actions
    region reg = GetTriggeringRegion()
    unit hero = GetEnteringUnit()
    unit dammi = LoadUnitHandle(udg_hash, GetHandleId(reg), 1)
    rect rct = LoadRectHandle(udg_hash, GetHandleId(reg), 2)
    integer potionindex = LoadInteger(udg_hash, GetHandleId(dammi), 1)
    effect ef = LoadEffectHandle(udg_hash, GetHandleId(dammi), 2)
    string healtype = udg_Potion_Type[potionindex]
    integer heal = udg_Potion_Heal_Amount[potionindex]
    real x = GetUnitX(hero)
    real y = GetUnitY(hero)
    real xp = GetUnitState(hero, UNIT_STATE_LIFE)
    real xpmax = GetUnitState(hero, UNIT_STATE_MAX_LIFE)
    real mp = GetUnitState(hero, UNIT_STATE_MANA)
    real mpmax = GetUnitState(hero, UNIT_STATE_MAX_MANA)
    texttag txt
    real vel = .0221875
    real angle = 45. + GetRandomReal(.0, 90.)
    real xvel = vel * Cos(angle * bj_DEGTORAD)
    real yvel = vel * Sin(angle * bj_DEGTORAD)
    boolean hil = false
    if healtype == "life" and xp < xpmax then
        SetUnitState(hero, UNIT_STATE_LIFE, xp + heal)
        DestroyEffectWithWait(AddSpecialEffectTarget("Abilities\\Spells\\Human\\Heal\\HealTarget.mdl", hero, "origin"), 2.)
        txt = CreateTextTag()
        SetTextTagText(txt, "|cFF00DC00+" + I2S(heal) + "|r", .03)
        hil = true
    endif
    if healtype == "mana" and mp < mpmax then
        SetUnitState(hero, UNIT_STATE_MANA, mp + heal)
        DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIma\\AImaTarget.mdl", hero, "origin"))
        txt = CreateTextTag()
        SetTextTagText(txt, "|c000347FC+" + I2S(heal) + "|r", .03)
        hil = true
    endif
    if hil then
        KillUnit(dammi)
        DestroyEffect(ef)
        SetTextTagPos(txt, x, y, .0)
        SetTextTagColor(txt, 0, 0, 0, $C8)
        SetTextTagVelocity(txt, xvel, yvel)
        SetTextTagLifespan(txt, 3.)
        SetTextTagFadepoint(txt, .0)
        SetTextTagPermanent(txt, false)
        FlushChildHashtable(udg_hash, GetHandleId(reg))
        FlushChildHashtable(udg_hash, GetHandleId(dammi))
        RemoveRect(rct)
        RemoveRegion(reg)
    endif
endfunction

function InitTrig_Check_Potion_Picked_Up
    gg_trg_Check_Potion_Picked_Up = CreateTrigger()
    TriggerAddCondition(gg_trg_Check_Potion_Picked_Up, Condition(function Trig_Check_Potion_Picked_Up_Conditions))
    TriggerAddAction(gg_trg_Check_Potion_Picked_Up, function Trig_Check_Potion_Picked_Up_Actions)
endfunction
