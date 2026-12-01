local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "battle.pvp_battle"
L4_1 = L4_1(L5_1)
L5_1 = L4_1.center_background
L3_1.center_background = L5_1
L5_1 = L4_1.show_soul
L3_1.show_soul = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.bg = "bg_tournament"
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = false
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = assert
  L2_2 = A0_2.bg
  L1_2(L2_2)
  L1_2 = application
  L1_2 = L1_2.background_file
  L2_2 = "gamedata/art/backgrounds/"
  L3_2 = A0_2.bg
  L2_2 = L2_2 .. L3_2
  return L1_2(L2_2)
end

L3_1.get_background_file = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.load_background
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.center_background
  L1_2(L2_2)
end

L3_1.load_background = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.autoplay
  if L2_2 then
    L2_2 = A0_2.model
    L2_2 = L2_2.running
    if L2_2 then
      L2_2 = A0_2.active
      if L2_2 then
        L2_2 = A0_2._autoplay_tick
        if L2_2 then
          L2_2 = A0_2._autoplay_tick
          L3_2 = A0_2.model
          L3_2 = L3_2.tick
          if L2_2 == L3_2 then
            return
          end
        end
        L2_2 = A0_2.model
        L2_2 = L2_2.tick
        A0_2._autoplay_tick = L2_2
        L2_2 = A0_2.model
        L3_2 = L2_2
        L2_2 = L2_2.foreach_alive_unit
        L4_2 = L2_1.camp
        L4_2 = L4_2.both
        L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
        for L5_2 in L2_2, L3_2, L4_2 do
          L6_2 = L5_2.can_cast_manual
          if L6_2 then
            L6_2 = log
            L6_2 = L6_2.debug
            L7_2 = "[clanwar]"
            L8_2 = "[autoplay]"
            L9_2 = "unit cast manual skill"
            L10_2 = L5_2.unit_id
            L11_2 = "at"
            L12_2 = A0_2.model
            L12_2 = L12_2.tick
            L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
            L7_2 = L5_2
            L6_2 = L5_2.emmit_cast_manual_skill
            L6_2(L7_2)
          end
        end
    end
  end
  else
    L2_2 = A0_2.model
    L2_2 = L2_2.running
    if L2_2 then
      L2_2 = A0_2.active
      if L2_2 then
        L2_2 = A0_2._autoplay_tick
        if L2_2 then
          L2_2 = A0_2._autoplay_tick
          L3_2 = A0_2.model
          L3_2 = L3_2.tick
          if L2_2 == L3_2 then
            return
          end
        end
        L2_2 = A0_2.model
        L2_2 = L2_2.tick
        A0_2._autoplay_tick = L2_2
        L2_2 = A0_2.model
        L3_2 = L2_2
        L2_2 = L2_2.foreach_alive_unit
        L4_2 = L2_1.camp
        L4_2 = L4_2.right
        L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
        for L5_2 in L2_2, L3_2, L4_2 do
          L6_2 = L5_2.can_cast_manual
          if L6_2 then
            L6_2 = log
            L6_2 = L6_2.debug
            L7_2 = "[clanwar]"
            L8_2 = "[autoplay]"
            L9_2 = "unit cast manual skill"
            L10_2 = L5_2.unit_id
            L11_2 = "at"
            L12_2 = A0_2.model
            L12_2 = L12_2.tick
            L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
            L7_2 = L5_2
            L6_2 = L5_2.emmit_cast_manual_skill
            L6_2(L7_2)
          end
        end
      end
    end
  end
end

L3_1.process_autoplay = L5_1
return L3_1
