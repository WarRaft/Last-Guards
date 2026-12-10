function FilterMostNearUnit takes group g, unit Unit
    unit ufil
    real xu
    real yu
    real duU
    real x1U
    real y1U
    real d1UUF
    real X = GetUnitX(Unit)
    real Y = GetUnitY(Unit)
    loop
        ufil = FirstOfGroup(g)
        exitwhen ufil == null
        if GetUnitState(ufil, UNIT_STATE_LIFE) > .405 and ufil != Unit and IsUnitType(ufil, UNIT_TYPE_STRUCTURE) == false and GetOwningPlayer(ufil) != GetOwningPlayer(Unit) then
            xu = GetUnitX(ufil)
            yu = GetUnitY(ufil)
            x1U = GetUnitX(udg_Unit_FilterMostNearUnit)
            y1U = GetUnitY(udg_Unit_FilterMostNearUnit)
            duU = SquareRoot((X - xu) * (X - xu) + (Y - yu) * (Y - yu))
            d1UUF = SquareRoot((X - x1U) * (X - x1U) + (Y - y1U) * (Y - y1U))
            if udg_Unit_FilterMostNearUnit == null then
                udg_Unit_FilterMostNearUnit = ufil
            else
                if duU < d1UUF then
                    udg_Unit_FilterMostNearUnit = ufil
                endif
            endif
        endif
        GroupRemoveUnit(g, ufil)
    endloop
    GroupClear(g)
    DestroyGroup(g)
endfunction
