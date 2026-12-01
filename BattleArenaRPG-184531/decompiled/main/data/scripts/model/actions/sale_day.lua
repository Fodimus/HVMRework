local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = require
L5_1 = "model.actions.timetable_base"
L4_1, L5_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1)
L3_1.name = "sale_day"

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "[sale_day] action not active at: "
    L7_2 = A3_2
    L6_2 = L6_2 .. L7_2
    L5_2(L6_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_reward
  L7_2 = A2_2.args
  L7_2 = L7_2.product_id
  L8_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.type
    L12_2 = L2_1.extra_reward_type
    L12_2 = L12_2.pair_chest
    if L11_2 == L12_2 then
      L11_2 = A1_2.ds
      L11_2 = L11_2.pair_chests
      L12_2 = L10_2.id
      L11_2 = L11_2[L12_2]
      L13_2 = L11_2
      L12_2 = L11_2.is_available_to_get_now
      L14_2 = A1_2.exec_time
      L12_2, L13_2 = L12_2(L13_2, L14_2)
      if not L12_2 then
        L14_2 = A2_2.throw
        L15_2 = "chest is not available: "
        L16_2 = L13_2
        L15_2 = L15_2 .. L16_2
        L14_2(L15_2)
      end
      L15_2 = L11_2
      L14_2 = L11_2.on_chest_got
      L16_2 = A1_2.exec_time
      L18_2 = L11_2
      L17_2 = L11_2.is_play_along
      L17_2, L18_2 = L17_2(L18_2)
      L14_2(L15_2, L16_2, L17_2, L18_2)
      A2_2.force_checker = "chest_select"
    else
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A2_2.rewards
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
end

L3_1.do_purchase = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2.get_info
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.get_platform
  L3_2 = L3_2(L4_2)
  if L3_2 ~= "vk" then
    L2_2.active = false
  end
  return L2_2
end

L3_1.get_info = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.def
  L5_2 = L4_2 or L5_2
  if L4_2 then
    L5_2 = L4_2.packs
    if L5_2 then
      L5_2 = L4_2.packs
      L5_2 = L5_2.by_donate_id
      L5_2 = L5_2[A1_2]
    end
  end
  if L5_2 then
    L6_2 = L5_2.rewards
    if L6_2 then
      goto lbl_19
    end
  end
  L6_2 = {}
  ::lbl_19::
  return L6_2
end

L3_1.get_reward = L4_1
return L3_1
