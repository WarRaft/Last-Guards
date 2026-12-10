// -wc: what holds the wave's end. Timer_Check waits till every unit of
// Player 9, 10 and 11 is dead (IsUnitGroupDeadBJ: life <= 0), 'h00U' aside,
// and for Player 11 'h009' too. Said to the one who asked: how many alive
// each, and the first of them (name, type, where, life).
library WaveCheck initializer Init

    globals
        private constant integer SHOWN = 8
    endglobals

    private function Holds takes unit u, integer owner returns boolean
        integer id = GetUnitTypeId(u)
        if GetUnitState(u, UNIT_STATE_LIFE) <= 0 or id == 'h00U' then
            return false
        endif
        return owner != 11 or id != 'h009'
    endfunction

    // A type's rawcode as its four characters ('h00U').
    private function Raw takes integer id returns string
        string chars
        string out = ""
        integer c
        integer i = 0
        chars = " !\"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~"
        loop
            exitwhen i > 3
            c = ModuloInteger(id, 256) - 32
            id = id / 256
            if c >= 0 and c < StringLength(chars) then
                out = SubString(chars, c, c + 1) + out
            else
                out = "?" + out
            endif
            i = i + 1
        endloop
        return out
    endfunction

    private function Say takes player to, string s
        DisplayTimedTextToPlayer(to, 0, 0, 30, s)
    endfunction

    private function Check
        player to = GetTriggerPlayer()
        group g = CreateGroup()
        unit u
        integer owner = 9
        integer alive
        integer total = 0
        integer shown = 0
        string state
        Say(to, "|cff99ccff-wc|r wave " + I2S(udg_Nomer_samoi_volni) + ", Timer_Check step " + I2S(udg_Integer_kreeps_system_check) + " (7: waiting for these to die)")
        loop
            exitwhen owner > 11
            alive = 0
            GroupEnumUnitsOfPlayer(g, Player(owner), null)
            loop
                u = FirstOfGroup(g)
                exitwhen u == null
                GroupRemoveUnit(g, u)
                if Holds(u, owner) then
                    alive = alive + 1
                    if shown < SHOWN then
                        shown = shown + 1
                        state = ""
                        if IsUnitHidden(u) then
                            state = state + " hidden"
                        endif
                        if IsUnitPaused(u) then
                            state = state + " paused"
                        endif
                        Say(to, "  P" + I2S(owner) + ": " + GetUnitName(u) + " '" + Raw(GetUnitTypeId(u)) + "' at " + I2S(R2I(GetUnitX(u))) + ", " + I2S(R2I(GetUnitY(u))) + " life " + R2S(GetUnitState(u, UNIT_STATE_LIFE)) + state)
                    endif
                endif
            endloop
            Say(to, "Player " + I2S(owner) + ": " + I2S(alive) + " alive")
            total = total + alive
            owner = owner + 1
        endloop
        Say(to, "In all: " + I2S(total) + " (the first " + I2S(SHOWN) + " shown)")
        DestroyGroup(g)
    endfunction

    private function Init
        trigger t = CreateTrigger()
        integer i = 0
        loop
            exitwhen i > 11
            TriggerRegisterPlayerChatEvent(t, Player(i), "-wc", true)
            i = i + 1
        endloop
        TriggerAddAction(t, function Check)
    endfunction

endlibrary
