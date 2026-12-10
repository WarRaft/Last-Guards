trigger gg_trg_Orc_Banner = null

function Trig_Orc_Banner_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit hero = LoadUnitHandle(udg_hash, h, 1)
    group gmain = LoadGroupHandle(udg_hash, h, 2)
    integer bonushp = LoadInteger(udg_hash, h, 3)
    integer bonusa = LoadInteger(udg_hash, h, 4)
    integer bonusstat = LoadInteger(udg_hash, h, 5)
    integer lvl = LoadInteger(udg_hash, h, 6)
    item it = LoadItemHandle(udg_hash, h, 7)
    group g = CreateGroup()
    group g2 = CreateGroup()
    player p = GetOwningPlayer(hero)
    unit Picked
    string s
    real x = GetUnitX(hero)
    real y = GetUnitY(hero)
    boolean dest = false
    if UnitHasItem(hero, it) then
        if GetItemTypeId(it) == 'I052' and LoadInteger(udg_hash, GetHandleId(hero), 'e') == 2 then
            dest = true
        endif
        if dest == false then
            GroupEnumUnitsInRange(g, GetUnitX(hero), GetUnitY(hero), 800., null)
            loop
                Picked = FirstOfGroup(g)
                exitwhen Picked == null
                if IsUnitAlly(Picked, p) and IsUnitInGroup(Picked, gmain) == false and LoadInteger(udg_hash, GetHandleId(Picked), 'e') == 0 or (LoadInteger(udg_hash, GetHandleId(Picked), 'e') == 1 and lvl == 2) and IsUnitType(Picked, UNIT_TYPE_HERO) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
                    SetAttackAbilityLevel(Picked, bonusa)
                    SetUnitMaxState(Picked, UNIT_STATE_MAX_LIFE, bonushp)
                    s = LoadStr(udg_hash, GetUnitTypeId(Picked), 70)
                    if s == "str" then
                        SetHeroStr(Picked, GetHeroStr(Picked, false) + bonusstat, true)
                    endif
                    if s == "agi" then
                        SetHeroAgi(Picked, GetHeroAgi(Picked, false) + bonusstat, true)
                    endif
                    if s == "int" then
                        SetHeroInt(Picked, GetHeroInt(Picked, false) + bonusstat, true)
                    endif
                    SaveInteger(udg_hash, GetHandleId(Picked), 'e', lvl)
                    GroupAddUnit(gmain, Picked)
                endif
                GroupRemoveUnit(g, Picked)
            endloop
            Picked = null
            GroupAddGroup(gmain, g2)
            loop
                Picked = FirstOfGroup(g2)
                exitwhen Picked == null
                if SquareRoot((x - GetUnitX(Picked)) * (x - GetUnitX(Picked)) + (y - GetUnitY(Picked)) * (y - GetUnitY(Picked))) > 800. then
                    SetAttackAbilityLevel(Picked, -bonusa)
                    SetUnitMaxState(Picked, UNIT_STATE_MAX_LIFE, -bonushp)
                    s = LoadStr(udg_hash, GetUnitTypeId(Picked), 70)
                    if s == "str" then
                        SetHeroStr(Picked, GetHeroStr(Picked, false) - bonusstat, true)
                    endif
                    if s == "agi" then
                        SetHeroAgi(Picked, GetHeroAgi(Picked, false) - bonusstat, true)
                    endif
                    if s == "int" then
                        SetHeroInt(Picked, GetHeroInt(Picked, false) - bonusstat, true)
                    endif
                    if LoadInteger(udg_hash, GetHandleId(Picked), 'e') == lvl then
                        SaveInteger(udg_hash, GetHandleId(Picked), 'e', 0)
                    endif
                    GroupRemoveUnit(gmain, Picked)
                endif
                GroupRemoveUnit(g2, Picked)
            endloop
            Picked = null
        endif
        SaveGroupHandle(udg_hash, h, 2, gmain)
    else
        dest = true
    endif
    if dest then
        loop
            Picked = FirstOfGroup(gmain)
            exitwhen Picked == null
            SetAttackAbilityLevel(Picked, -bonusa)
            SetUnitMaxState(Picked, UNIT_STATE_MAX_LIFE, -bonushp)
            s = LoadStr(udg_hash, GetUnitTypeId(Picked), 70)
            if s == "str" then
                SetHeroStr(Picked, GetHeroStr(Picked, false) - bonusstat, true)
            endif
            if s == "agi" then
                SetHeroAgi(Picked, GetHeroAgi(Picked, false) - bonusstat, true)
            endif
            if s == "int" then
                SetHeroInt(Picked, GetHeroInt(Picked, false) - bonusstat, true)
            endif
            if LoadInteger(udg_hash, GetHandleId(Picked), 'e') == lvl then
                SaveInteger(udg_hash, GetHandleId(Picked), 'e', 0)
            endif
            GroupRemoveUnit(gmain, Picked)
        endloop
    endif
    if UnitHasItem(hero, it) == false then
        GroupClear(gmain)
        DestroyGroup(gmain)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    else
        SaveGroupHandle(udg_hash, h, 2, gmain)
    endif
    GroupClear(g)
    DestroyGroup(g)
    GroupClear(g2)
    DestroyGroup(g2)
endfunction

function Trig_Orc_Banner_Actions
    unit hero = GetTriggerUnit()
    group g = CreateGroup()
    group gmain = CreateGroup()
    player p = GetOwningPlayer(hero)
    unit Picked
    integer bonushp
    integer bonusa
    integer bonusstat
    integer lvl
    item it = GetManipulatedItem()
    string s
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    if GetItemTypeId(it) == 'I052' then
        bonushp = $AF
        bonusa = 20
        bonusstat = 7
        lvl = 1
    else
        bonushp = $FA
        bonusa = 30
        bonusstat = $A
        lvl = 2
    endif
    GroupEnumUnitsInRange(g, GetUnitX(hero), GetUnitY(hero), 800., null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if IsUnitAlly(Picked, p) and LoadInteger(udg_hash, GetHandleId(Picked), 'e') == 0 or (LoadInteger(udg_hash, GetHandleId(Picked), 'e') == 1 and lvl == 2) and IsUnitType(Picked, UNIT_TYPE_HERO) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
            SetAttackAbilityLevel(Picked, bonusa)
            SetUnitMaxState(Picked, UNIT_STATE_MAX_LIFE, bonushp)
            s = LoadStr(udg_hash, GetUnitTypeId(Picked), 70)
            if s == "str" then
                SetHeroStr(Picked, GetHeroStr(Picked, false) + bonusstat, true)
            endif
            if s == "agi" then
                SetHeroAgi(Picked, GetHeroAgi(Picked, false) + bonusstat, true)
            endif
            if s == "int" then
                SetHeroInt(Picked, GetHeroInt(Picked, false) + bonusstat, true)
            endif
            SaveInteger(udg_hash, GetHandleId(Picked), 'e', lvl)
            GroupAddUnit(gmain, Picked)
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    SaveUnitHandle(udg_hash, h, 1, hero)
    SaveGroupHandle(udg_hash, h, 2, gmain)
    SaveInteger(udg_hash, h, 3, bonushp)
    SaveInteger(udg_hash, h, 4, bonusa)
    SaveInteger(udg_hash, h, 5, bonusstat)
    SaveInteger(udg_hash, h, 6, lvl)
    SaveItemHandle(udg_hash, h, 7, it)
    TimerStart(t, .3, true, function Trig_Orc_Banner_Periodic_Actions)
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Orc_Banner_Conditions returns boolean
    return GetItemTypeId(GetManipulatedItem()) == 'I052' or GetItemTypeId(GetManipulatedItem()) == 'I053'
endfunction

function InitTrig_Orc_Banner
    integer index = 0
    gg_trg_Orc_Banner = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Orc_Banner, Player(index), EVENT_PLAYER_UNIT_PICKUP_ITEM, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Orc_Banner, Condition(function Trig_Orc_Banner_Conditions))
    TriggerAddAction(gg_trg_Orc_Banner, function Trig_Orc_Banner_Actions)
endfunction
