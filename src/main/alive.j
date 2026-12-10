// A unit is dead by its flag, not its life (`GetUnitState(u, UNIT_STATE_LIFE)
// > .405` is a myth): common.ai's UnitAlive tells it, declared here to be
// the map's (a native before the first function).
native UnitAlive takes unit id returns boolean

// Whether no unit of `g` is alive (IsUnitGroupDeadBJ by UnitAlive); `g`
// destroyed (GetUnitsOfPlayerMatching's, made for it).
function UnitGroupDead takes group g returns boolean
    unit u
    boolean dead = true
    loop
        u = FirstOfGroup(g)
        exitwhen u == null
        GroupRemoveUnit(g, u)
        if UnitAlive(u) then
            dead = false
        endif
    endloop
    DestroyGroup(g)
    return dead
endfunction
