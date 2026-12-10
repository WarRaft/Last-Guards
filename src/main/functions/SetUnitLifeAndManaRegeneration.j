function SetUnitLifeAndManaRegenerationActions
    timer t = GetExpiredTimer()
    integer ht = GetHandleId(t)
    unit target = LoadUnitHandle(udg_hash, ht, 1)
    integer life = LoadInteger(udg_hash, ht, 2)
    integer mana = LoadInteger(udg_hash, ht, 3)
    real uslife = GetUnitState(target, UNIT_STATE_LIFE)
    if uslife > .405 and life != 0 or mana != 0 then
        SetUnitState(target, UNIT_STATE_LIFE, uslife + I2R(life) / $A)
        SetUnitState(target, UNIT_STATE_MANA, GetUnitState(target, UNIT_STATE_MANA) + I2R(mana) / $A)
    elseif IsUnitType(target, UNIT_TYPE_HERO) == false then
        FlushChildHashtable(udg_hash, ht)
        DestroyTimer(t)
    endif
endfunction

function SetUnitLifeAndManaRegeneration takes unit target, string s, integer regen
    integer hunit = GetHandleId(target)
    timer t = LoadTimerHandle(udg_hash, hunit, 50)
    integer ht
    integer life = 0
    integer mana = 0
    if t == null then
        t = CreateTimer()
        ht = GetHandleId(t)
        life = 0
        mana = 0
        SaveTimerHandle(udg_hash, hunit, 50, t)
        SaveUnitHandle(udg_hash, ht, 1, target)
    endif
    ht = GetHandleId(t)
    life = LoadInteger(udg_hash, ht, 2)
    mana = LoadInteger(udg_hash, ht, 3)
    if s == "life" then
        life = life + regen
        SaveInteger(udg_hash, ht, 2, life)
    endif
    if s == "mana" then
        mana = mana + regen
        SaveInteger(udg_hash, ht, 3, mana)
    endif
    TimerStart(t, .1, true, function SetUnitLifeAndManaRegenerationActions)
endfunction
