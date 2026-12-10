function CreateTexttag takes string s, real size, integer alpha, real x, real y, real offset, real velx, real vely, real lifespain
    texttag txt = CreateTextTag()
    SetTextTagText(txt, s, size)
    SetTextTagColor(txt, $FF, $FF, $FF, alpha)
    SetTextTagPos(txt, x, y, offset)
    SetTextTagVelocity(txt, velx, vely)
    SetTextTagPermanent(txt, false)
    if lifespain > .0 then
        SetTextTagLifespan(txt, lifespain)
        SetTextTagFadepoint(txt, lifespain / 2)
    endif
endfunction
