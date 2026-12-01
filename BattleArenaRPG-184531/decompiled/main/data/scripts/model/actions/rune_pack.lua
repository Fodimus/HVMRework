local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.rune_utils"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = require
L6_1 = "model.actions.timetable_base"
L5_1, L6_1 = L5_1(L6_1)
L4_1 = L4_1(L5_1, L6_1)
L4_1.name = "rune_pack"

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L1_1.action_settings
  L2_2 = L2_2.rune_pack_global_time
  if L2_2 then
    L3_2 = 0
    if L3_2 then
      goto lbl_12
    end
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L3_2 = L3_2.tz
  ::lbl_12::
  L4_2 = A1_2 + L3_2
  L5_2 = L3_2
  return L4_2, L5_2
end

L4_1.get_local_time = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_free_pack
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2 or L4_2
  if L3_2 then
    L4_2 = A0_2.take_free
    L5_2 = L2_2.def
    L5_2 = L5_2.id
    L4_2 = L4_2 < L5_2
  end
  return L4_2
end

L4_1.have_free_pack = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if not L3_2 then
    return
  end
  L3_2 = ipairs
  L4_2 = L2_2.def
  L4_2 = L4_2.packs
  L4_2 = L4_2.by_num_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.donate
    if not L8_2 then
      return L7_2
    end
  end
end

L4_1.get_free_pack = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = ipairs
  L5_2 = A3_2.sale
  L5_2 = L5_2.variants
  L5_2 = L5_2.by_n_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.type
    L10_2 = L2_1.extra_reward_type
    L10_2 = L10_2.rune_rnd
    if L9_2 == L10_2 then
      L9_2 = tonumber
      L10_2 = L8_2.tag
      L9_2 = L9_2(L10_2)
      L10_2 = L3_1.get_rnd_runes
      L11_2 = A1_2
      L12_2 = L9_2
      L13_2 = L8_2.amount
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L11_2 = ipairs
      L12_2 = L10_2
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = A2_2.rewards
        L18_2 = {}
        L19_2 = L2_1.reward_type
        L19_2 = L19_2.rune
        L18_2.type = L19_2
        L19_2 = L15_2.id
        L18_2.id = L19_2
        L18_2.level = 1
        L19_2 = L15_2.amount
        L18_2.amount = L19_2
        L16_2(L17_2, L18_2)
      end
      L11_2 = L3_1.register_rnd_runes
      L12_2 = A2_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    else
      L9_2 = L8_2.type
      L10_2 = L2_1.reward_type
      L10_2 = L10_2.item
      if L9_2 == L10_2 then
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = A2_2.rewards
        L11_2 = L8_2
        L9_2(L10_2, L11_2)
      else
        L9_2 = L8_2.type
        L10_2 = L2_1.reward_type
        L10_2 = L10_2.gems
        if L9_2 == L10_2 then
          L9_2 = table
          L9_2 = L9_2.insert
          L10_2 = A2_2.rewards
          L11_2 = {}
          L12_2 = L2_1.reward_type
          L12_2 = L12_2.gems
          L11_2.type = L12_2
          L12_2 = A1_2.model
          L12_2 = L12_2.user
          L13_2 = L12_2
          L12_2 = L12_2.get_vip_bonus_gems
          L14_2 = L8_2.amount
          L12_2 = L12_2(L13_2, L14_2)
          L11_2.amount = L12_2
          L9_2(L10_2, L11_2)
        end
      end
    end
  end
end

L4_1.take_pack = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "[rune_pack] action not active at: "
    L7_2 = A3_2
    L6_2 = L6_2 .. L7_2
    L5_2(L6_2)
  end
  L5_2 = A2_2.args
  L5_2 = L5_2.product_id
  L7_2 = A0_2
  L6_2 = A0_2.get_pack_by_product_id
  L8_2 = L5_2
  L9_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if not L6_2 then
    L7_2 = log
    L7_2 = L7_2.error
    L8_2 = "[rune_pack] not found action def for product "
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L7_2(L8_2)
    return
  end
  L8_2 = A0_2
  L7_2 = A0_2.pack_is_available
  L9_2 = L5_2
  L10_2 = A3_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  if not L7_2 then
    L7_2 = A2_2.throw
    L8_2 = "[rune_pack] not available "
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L7_2(L8_2)
  end
  L8_2 = A0_2
  L7_2 = A0_2.take_pack
  L9_2 = A1_2
  L10_2 = A2_2
  L11_2 = L6_2
  L7_2(L8_2, L9_2, L10_2, L11_2)
end

L4_1.do_purchase = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    return
  end
  L4_2 = ipairs
  L5_2 = L3_2.def
  L5_2 = L5_2.packs
  L5_2 = L5_2.by_num_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.donate
    if L9_2 then
      L9_2 = L8_2.donate
      L9_2 = L9_2.id
      if L9_2 == A1_2 then
        return L8_2
      end
    end
  end
end

L4_1.get_pack_by_product_id = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = true
  return L3_2
end

L4_1.pack_is_available = L5_1

function L5_1(A0_2, A1_2)
  A0_2.take_free = A1_2
end

L4_1.on_take_free_pack = L5_1
return L4_1
