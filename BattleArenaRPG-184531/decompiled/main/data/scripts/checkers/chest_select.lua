local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "checkers.base"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = L1_1.class
L7_1 = L0_1
L6_1 = L6_1(L7_1)
L6_1.name = "chest_select"

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = {}
  A0_2.dropped = L1_2
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = L6_1.baseclass
  L3_2 = L3_2.process
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = pairs
  L4_2 = A1_2.ds
  L4_2 = L4_2.pair_chests
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.state
    L9_2 = L3_1.pair_chest_state
    L9_2 = L9_2.available
    if L8_2 == L9_2 then
      L8_2 = L7_2.id
      A0_2.chest_id = L8_2
      L8_2 = A1_2.exec_time
      if not L8_2 then
        L9_2 = A1_2
        L8_2 = A1_2.server_time
        L8_2 = L8_2(L9_2)
      end
      L10_2 = L7_2
      L9_2 = L7_2.get_pairs
      L11_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2)
      A0_2.pairs = L9_2
      L10_2 = L7_2
      L9_2 = L7_2.get_pair_quantums
      L9_2 = L9_2(L10_2)
      A0_2.quantum_amount = L9_2
      L9_2 = L7_2.def
      L9_2 = L9_2.type
      A0_2.type = L9_2
      L9_2 = L7_2.arena_level
      A0_2.level = L9_2
      L9_2 = log
      L9_2 = L9_2.debug
      L10_2 = "[chest_select]"
      L11_2 = "schedule"
      L12_2 = "id"
      L13_2 = A0_2.chest_id
      L14_2 = "pairs"
      L15_2 = A0_2.pairs
      L15_2 = #L15_2
      L16_2 = "amount"
      L17_2 = A0_2.quantum_amount
      L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
      A0_2.triggered = true
      return
    end
  end
end

L6_1.process = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "[chest_select]"
  L3_2 = "present window"
  L1_2(L2_2, L3_2)
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.pair_chests
  L2_2 = A0_2.chest_id
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2.state
  L3_2 = L3_1.pair_chest_state
  L3_2 = L3_2.available
  if L2_2 ~= L3_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "[chest_select]"
    L4_2 = "cancel scheduled open for "
    L5_2 = A0_2.chest_id
    L2_2(L3_2, L4_2, L5_2)
    L2_2 = L6_1.baseclass
    L2_2 = L2_2.present
    L3_2 = A0_2
    L2_2(L3_2)
    return
  end
  L2_2 = require
  L3_2 = "window.chest.pairs_chest_opening_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L4_2 = A0_2.type
  L5_2 = A0_2.chest_id
  L6_2 = A0_2.pairs
  L7_2 = A0_2.quantum_amount
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.wait_close
  L4_2(L5_2)
  L4_2 = L6_1.baseclass
  L4_2 = L4_2.present
  L5_2 = A0_2
  L4_2(L5_2)
end

L6_1.present = L7_1
return L6_1
