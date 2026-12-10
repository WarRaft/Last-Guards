trigger gg_trg_Take_Archimagus_Staff = null

function Trig_Take_Archimagus_Staff_Conditions returns boolean
    return GetItemTypeId(GetManipulatedItem()) == 'I04V'
endfunction

function Trig_Take_Archimagus_Staff_Remove_Recipe_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    item it = LoadItemHandle(udg_hash, h, 1)
    item staff = LoadItemHandle(udg_hash, h, 2)
    if staff != null then
        UnitAddItem(LoadUnitHandle(udg_hash, h, 3), staff)
    endif
    RemoveItem(it)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Take_Archimagus_Staff_Actions
    item it = GetManipulatedItem()
    unit hero = GetManipulatingUnit()
    integer heroid = GetUnitTypeId(hero)
    item staff
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    if heroid == 'H00Q' then
        staff = CreateItem('I01Y', GetUnitX(hero), GetUnitY(hero))
        UnitAddItem(hero, staff)
        SetItemUserData(staff, GetPlayerId(GetOwningPlayer(hero)) + 1)
    endif
    if heroid == 'O001' then
        staff = CreateItem('I01Z', GetUnitX(hero), GetUnitY(hero))
        UnitAddItem(hero, staff)
        SetItemUserData(staff, GetPlayerId(GetOwningPlayer(hero)) + 1)
    endif
    if heroid == 'E003' then
        staff = CreateItem('I020', GetUnitX(hero), GetUnitY(hero))
        UnitAddItem(hero, staff)
        SetItemUserData(staff, GetPlayerId(GetOwningPlayer(hero)) + 1)
    endif
    if heroid == 'E001' then
        staff = CreateItem('I024', GetUnitX(hero), GetUnitY(hero))
        UnitAddItem(hero, staff)
        SetItemUserData(staff, GetPlayerId(GetOwningPlayer(hero)) + 1)
    endif
    if heroid == 'N00W' then
        staff = CreateItem('I025', GetUnitX(hero), GetUnitY(hero))
        UnitAddItem(hero, staff)
        SetItemUserData(staff, GetPlayerId(GetOwningPlayer(hero)) + 1)
    endif
    if heroid == 'H01I' then
        staff = CreateItem('I028', GetUnitX(hero), GetUnitY(hero))
        UnitAddItem(hero, staff)
        SetItemUserData(staff, GetPlayerId(GetOwningPlayer(hero)) + 1)
    endif
    SaveItemHandle(udg_hash, h, 1, it)
    if staff != null then
        SaveItemHandle(udg_hash, h, 2, staff)
        SaveUnitHandle(udg_hash, h, 3, hero)
    endif
    TimerStart(t, .01, false, function Trig_Take_Archimagus_Staff_Remove_Recipe_Actions)
endfunction

function InitTrig_Take_Archimagus_Staff
    integer index = 0
    gg_trg_Take_Archimagus_Staff = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Take_Archimagus_Staff, Player(index), EVENT_PLAYER_UNIT_PICKUP_ITEM, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Take_Archimagus_Staff, Condition(function Trig_Take_Archimagus_Staff_Conditions))
    TriggerAddAction(gg_trg_Take_Archimagus_Staff, function Trig_Take_Archimagus_Staff_Actions)
endfunction
