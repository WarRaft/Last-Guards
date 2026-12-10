trigger gg_trg_Items_Preload = null

function ItemPreload takes integer id
    RemoveItem(CreateItem(id, .0, .0))
endfunction

function Trig_Items_Preload_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    integer i = LoadInteger(udg_hash, h, 0)
    if LoadInteger(udg_hash, h, i) != 0 then
        ItemPreload(LoadInteger(udg_hash, h, i))
        i = i + 1
        SaveInteger(udg_hash, h, 0, i)
    else
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_Items_Preload_Actions
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    integer i = 1
    SaveInteger(udg_hash, h, 0, i)
    SaveInteger(udg_hash, h, 1, 'I00I')
    SaveInteger(udg_hash, h, 2, 'I01G')
    SaveInteger(udg_hash, h, 3, 'I03W')
    SaveInteger(udg_hash, h, 4, 'I036')
    SaveInteger(udg_hash, h, 5, 'I05A')
    SaveInteger(udg_hash, h, 6, 'I04Z')
    SaveInteger(udg_hash, h, 7, 'I01U')
    SaveInteger(udg_hash, h, 8, 'I03U')
    SaveInteger(udg_hash, h, 9, 'I02J')
    SaveInteger(udg_hash, h, $A, 'I01B')
    SaveInteger(udg_hash, h, $B, 'I01X')
    SaveInteger(udg_hash, h, $C, 'I052')
    SaveInteger(udg_hash, h, $D, 'I053')
    SaveInteger(udg_hash, h, $E, 'I051')
    SaveInteger(udg_hash, h, $F, 'I03Q')
    SaveInteger(udg_hash, h, 16, 'I048')
    SaveInteger(udg_hash, h, 17, 'I01P')
    SaveInteger(udg_hash, h, 18, 'I00G')
    SaveInteger(udg_hash, h, 19, 'I01Q')
    SaveInteger(udg_hash, h, 20, 'I01V')
    SaveInteger(udg_hash, h, 21, 'I02N')
    SaveInteger(udg_hash, h, 22, 'I03N')
    SaveInteger(udg_hash, h, 23, 'I042')
    SaveInteger(udg_hash, h, 24, 'I03S')
    SaveInteger(udg_hash, h, 25, 'I02U')
    SaveInteger(udg_hash, h, 26, 'I00C')
    SaveInteger(udg_hash, h, 27, 'I00A')
    SaveInteger(udg_hash, h, 28, 'I04V')
    SaveInteger(udg_hash, h, 29, 'I044')
    SaveInteger(udg_hash, h, 30, 'I00J')
    SaveInteger(udg_hash, h, 31, 'I03G')
    SaveInteger(udg_hash, h, 32, 'I04L')
    SaveInteger(udg_hash, h, 33, 'I02I')
    SaveInteger(udg_hash, h, 34, 'I02T')
    SaveInteger(udg_hash, h, 35, 'I04U')
    SaveInteger(udg_hash, h, 36, 'I03K')
    SaveInteger(udg_hash, h, 37, 'I03L')
    SaveInteger(udg_hash, h, 38, 'I03M')
    SaveInteger(udg_hash, h, 39, 'I04X')
    SaveInteger(udg_hash, h, 40, 'I055')
    SaveInteger(udg_hash, h, 41, 'I056')
    SaveInteger(udg_hash, h, 42, 'I057')
    SaveInteger(udg_hash, h, 43, 'I058')
    SaveInteger(udg_hash, h, 44, 'I02E')
    SaveInteger(udg_hash, h, 45, 'I02F')
    SaveInteger(udg_hash, h, 46, 'I01S')
    SaveInteger(udg_hash, h, 47, 'I03Y')
    SaveInteger(udg_hash, h, 48, 'I02G')
    SaveInteger(udg_hash, h, 49, 'I00S')
    SaveInteger(udg_hash, h, 50, 'I00T')
    SaveInteger(udg_hash, h, 51, 'I00V')
    SaveInteger(udg_hash, h, 52, 'I00X')
    SaveInteger(udg_hash, h, 53, 'I012')
    SaveInteger(udg_hash, h, 54, 'I01W')
    TimerStart(t, .05, true, function Trig_Items_Preload_Periodic_Actions)
endfunction

function InitTrig_Items_Preload
    gg_trg_Items_Preload = CreateTrigger()
    TriggerRegisterTimerEvent(gg_trg_Items_Preload, 17., false)
    TriggerAddAction(gg_trg_Items_Preload, function Trig_Items_Preload_Actions)
endfunction
