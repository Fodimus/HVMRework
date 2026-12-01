local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "checkers.base"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.equality_arena.league_change_modal"
L2_1 = L2_1(L3_1)
L3_1 = L1_1.class
L4_1 = L0_1
L3_1 = L3_1(L4_1)
L3_1.name = "eq_arena_league_change"

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.show_league = nil
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L3_1.baseclass
  L3_2 = L3_2.process
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  if not A2_2 then
    return
  end
  L3_2 = ipairs
  L4_2 = A2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.name
    if L8_2 == "eq_arena_win" then
      L8_2 = L7_2.old_league
      A0_2.old_league = L8_2
      L8_2 = L7_2.old_rank
      A0_2.old_rank = L8_2
      L8_2 = A1_2.model
      L8_2 = L8_2.equality_arena
      L9_2 = L8_2
      L8_2 = L8_2.get_current_league
      L8_2 = L8_2(L9_2)
      L9_2 = A1_2.model
      L9_2 = L9_2.equality_arena
      L10_2 = L9_2
      L9_2 = L9_2.get_step
      L9_2, L10_2 = L9_2(L10_2)
      L11_2 = A0_2.old_league
      if L11_2 == L8_2 then
        L11_2 = A0_2.old_rank
        L12_2 = L10_2.league_rank
        if L11_2 == L12_2 then
          goto lbl_38
        end
      end
      A0_2.show_league = L8_2
      A0_2.triggered = true
    end
    ::lbl_38::
  end
end

L3_1.process = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = MyGUI
  L1_2 = L1_2.InputManager
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.getTopModalWidget
  L1_2 = L1_2(L2_2)
  if L1_2 then
    return
  end
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.present
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.old_league
  if L1_2 then
    L1_2 = A0_2.old_rank
    if L1_2 then
      goto lbl_21
    end
  end
  do return end
  ::lbl_21::
  L1_2 = L2_1
  L2_2 = {}
  L3_2 = A0_2.old_league
  L2_2.old_league = L3_2
  L3_2 = A0_2.old_rank
  L2_2.old_rank = L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
  A0_2.old_league = nil
  A0_2.old_rank = nil
end

L3_1.present = L4_1
return L3_1
