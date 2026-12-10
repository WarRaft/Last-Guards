function RemovePotionAfterMinute
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit dammi = LoadUnitHandle(udg_hash, h, 1)
    effect ef = LoadEffectHandle(udg_hash, h, 2)
    region reg = LoadRegionHandle(udg_hash, h, 3)
    rect rct = LoadRectHandle(udg_hash, h, 4)
    KillUnit(dammi)
    DestroyEffect(ef)
    FlushChildHashtable(udg_hash, GetHandleId(reg))
    FlushChildHashtable(udg_hash, GetHandleId(dammi))
    RemoveRect(rct)
    RemoveRegion(reg)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function CreatePotion takes real x, real y, integer potionmin, integer potionmax
    integer potionindex = GetRandomInt(potionmin, potionmax)
    unit dammi = CreateUnit(Player($F), 'h00U', x, y, GetRandomReal(.0, 360.))
    effect ef = AddSpecialEffectTarget(udg_Potion_Effect[potionindex], dammi, "origin")
    string healtype = udg_Potion_Type[potionindex]
    integer heal = udg_Potion_Heal_Amount[potionindex]
    real size = udg_Potion_Size[potionindex]
    group g = CreateGroup()
    unit Picked
    boolean destroy = false
    texttag txt
    real vel = .0221875
    real angle = 45. + GetRandomReal(.0, 90.)
    real xvel = vel * Cos(angle * bj_DEGTORAD)
    real yvel = vel * Sin(angle * bj_DEGTORAD)
    real state
    rect rct
    region reg
    timer t
    integer h
    SetUnitScale(dammi, size, size, size)
    GroupEnumUnitsInRange(g, x, y, 150., null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null or destroy
        if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and GetPlayerId(GetOwningPlayer(Picked)) <= 8 and IsUnitType(Picked, UNIT_TYPE_HERO) and GetUnitTypeId(Picked) != 'h00U' then
            state = GetUnitState(Picked, UNIT_STATE_LIFE)
            if healtype == "life" and state < GetUnitState(Picked, UNIT_STATE_MAX_LIFE) then
                SetUnitState(Picked, UNIT_STATE_LIFE, state + heal)
                DestroyEffectWithWait(AddSpecialEffectTarget("Abilities\\Spells\\Human\\Heal\\HealTarget.mdl", Picked, "origin"), 2.)
                txt = CreateTextTag()
                SetTextTagText(txt, "|cFF00DC00+" + I2S(heal) + "|r", .03)
                SetTextTagPos(txt, x, y, .0)
                SetTextTagColor(txt, 0, 0, 0, $C8)
                SetTextTagVelocity(txt, xvel, yvel)
                SetTextTagLifespan(txt, 3.)
                SetTextTagFadepoint(txt, .0)
                SetTextTagPermanent(txt, false)
                destroy = true
            endif
            state = GetUnitState(Picked, UNIT_STATE_MANA)
            if healtype == "mana" and state < GetUnitState(Picked, UNIT_STATE_MAX_MANA) then
                SetUnitState(Picked, UNIT_STATE_MANA, state + heal)
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIma\\AImaTarget.mdl", Picked, "origin"))
                txt = CreateTextTag()
                SetTextTagText(txt, "|c000347FC+" + I2S(heal) + "|r", .03)
                SetTextTagPos(txt, x, y, .0)
                SetTextTagColor(txt, 0, 0, 0, $C8)
                SetTextTagVelocity(txt, xvel, yvel)
                SetTextTagLifespan(txt, 3.)
                SetTextTagFadepoint(txt, .0)
                SetTextTagPermanent(txt, false)
                destroy = true
            endif
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    if destroy then
        KillUnit(dammi)
        DestroyEffect(ef)
    else
        reg = CreateRegion()
        rct = Rect(x - 100., y - 100., x + 100., y + 100.)
        RegionAddRect(reg, rct)
        SaveUnitHandle(udg_hash, GetHandleId(reg), 1, dammi)
        SaveRectHandle(udg_hash, GetHandleId(reg), 2, rct)
        SaveInteger(udg_hash, GetHandleId(dammi), 1, potionindex)
        SaveEffectHandle(udg_hash, GetHandleId(dammi), 2, ef)
        TriggerRegisterEnterRegion(gg_trg_Check_Potion_Picked_Up, reg, null)
        rct = null
        reg = null
        t = CreateTimer()
        h = GetHandleId(t)
        SaveUnitHandle(udg_hash, h, 1, dammi)
        SaveEffectHandle(udg_hash, h, 2, ef)
        SaveRegionHandle(udg_hash, h, 3, reg)
        SaveRectHandle(udg_hash, h, 4, rct)
        TimerStart(t, 60., false, function RemovePotionAfterMinute)
    endif
    GroupClear(g)
    DestroyGroup(g)
endfunction
