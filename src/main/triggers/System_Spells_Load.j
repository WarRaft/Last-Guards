trigger gg_trg_System_Spells_Load = null

function Trig_System_Spells_Load_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    integer i = LoadInteger(udg_hash, h, 0)
    if LoadInteger(udg_hash, h, i) != 0 then
        AbilityPreload(LoadInteger(udg_hash, h, i), LoadInteger(udg_hash, h, i + 1))
        i = i + 2
        SaveInteger(udg_hash, h, 0, i)
    else
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_System_Spells_Load_Actions
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    integer i = 1
    SaveInteger(udg_hash, h, 0, i)
    SaveInteger(udg_hash, h, 1, 'A07F')
    SaveInteger(udg_hash, h, 2, $A)
    SaveInteger(udg_hash, h, 3, 'A07G')
    SaveInteger(udg_hash, h, 4, $A)
    SaveInteger(udg_hash, h, 5, 'A07I')
    SaveInteger(udg_hash, h, 6, $A)
    SaveInteger(udg_hash, h, 7, 'A09D')
    SaveInteger(udg_hash, h, 8, $A)
    SaveInteger(udg_hash, h, 9, 'A0E6')
    SaveInteger(udg_hash, h, $A, $A)
    SaveInteger(udg_hash, h, $B, 'A0E7')
    SaveInteger(udg_hash, h, $C, $A)
    SaveInteger(udg_hash, h, $D, 'A0B3')
    SaveInteger(udg_hash, h, $E, $A)
    SaveInteger(udg_hash, h, $F, 'A0B4')
    SaveInteger(udg_hash, h, 16, $A)
    SaveInteger(udg_hash, h, 17, 'A0B5')
    SaveInteger(udg_hash, h, 18, $A)
    SaveInteger(udg_hash, h, 19, 'A0E9')
    SaveInteger(udg_hash, h, 20, $A)
    SaveInteger(udg_hash, h, 21, 'A0EA')
    SaveInteger(udg_hash, h, 22, $A)
    SaveInteger(udg_hash, h, 23, 'A0EB')
    SaveInteger(udg_hash, h, 24, $A)
    SaveInteger(udg_hash, h, 25, 'A0AG')
    SaveInteger(udg_hash, h, 26, $A)
    SaveInteger(udg_hash, h, 27, 'A0AH')
    SaveInteger(udg_hash, h, 28, $A)
    SaveInteger(udg_hash, h, 29, 'A087')
    SaveInteger(udg_hash, h, 30, $A)
    SaveInteger(udg_hash, h, 31, 'A0AS')
    SaveInteger(udg_hash, h, 32, $A)
    SaveInteger(udg_hash, h, 33, 'A0AT')
    SaveInteger(udg_hash, h, 34, $A)
    SaveInteger(udg_hash, h, 35, 'A0D8')
    SaveInteger(udg_hash, h, 36, $A)
    SaveInteger(udg_hash, h, 37, 'A07A')
    SaveInteger(udg_hash, h, 38, 7)
    SaveInteger(udg_hash, h, 39, 'A07E')
    SaveInteger(udg_hash, h, 40, 7)
    SaveInteger(udg_hash, h, 41, 'A0H6')
    SaveInteger(udg_hash, h, 42, $A)
    SaveInteger(udg_hash, h, 43, 'A0H5')
    SaveInteger(udg_hash, h, 44, $A)
    SaveInteger(udg_hash, h, 45, 'A0H4')
    SaveInteger(udg_hash, h, 46, $A)
    TimerStart(t, .2, true, function Trig_System_Spells_Load_Periodic_Actions)
endfunction

function InitTrig_System_Spells_Load
    gg_trg_System_Spells_Load = CreateTrigger()
    TriggerRegisterTimerEvent(gg_trg_System_Spells_Load, 2., false)
    TriggerAddAction(gg_trg_System_Spells_Load, function Trig_System_Spells_Load_Actions)
endfunction
