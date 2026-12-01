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
L3_1.name = "global_sale"

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L1_1.action_settings
  L2_2 = L2_2.global_sale_global_time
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

L3_1.get_local_time = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  return L3_2
end

L3_1.is_active = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "[global_sale] action not active at: "
    L7_2 = A3_2
    L6_2 = L6_2 .. L7_2
    L5_2(L6_2)
  end
  L5_2 = A2_2.args
  L5_2 = L5_2.product_id
  L7_2 = A0_2
  L6_2 = A0_2.get_pack_for_donate
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L7_2 = log
    L7_2 = L7_2.error
    L8_2 = "[global_sale] not found pack def for product "
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L7_2(L8_2)
    return
  end
  L7_2 = ipairs
  L8_2 = L6_2.variants
  L8_2 = L8_2.by_n_sorted
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.type
    L13_2 = L2_1.extra_reward_type
    L13_2 = L13_2.gems
    if L12_2 == L13_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A2_2.rewards
      L14_2 = {}
      L15_2 = L2_1.extra_reward_type
      L15_2 = L15_2.gems
      L14_2.type = L15_2
      L16_2 = A0_2
      L15_2 = A0_2.get_vip_bonus_gems
      L17_2 = L11_2.amount
      L15_2 = L15_2(L16_2, L17_2)
      L14_2.amount = L15_2
      L12_2(L13_2, L14_2)
    else
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A2_2.rewards
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  A0_2.pack_id = 0
end

L3_1.do_purchase = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L1_1.global_sale_packs
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  A0_2.pack_id = A1_2
  L3_2 = true
  return L3_2
end

L3_1.set_pack = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = tonumber
  L2_2 = A0_2.pack_id
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.global_sale_packs
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  return L2_2
end

L3_1.get_pack_for_donate = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.vip_level
  L3_2 = L1_1.vip_levels
  L3_2 = L3_2.by_level
  L3_2 = L3_2[L2_2]
  if L3_2 then
    L4_2 = math
    L4_2 = L4_2.floor
    L5_2 = L3_2.level_bonus
    L5_2 = 10 * L5_2
    L5_2 = L5_2 + 0.5
    L4_2 = L4_2(L5_2)
    L4_2 = 1000 + L4_2
    L5_2 = math
    L5_2 = L5_2.ceil
    L6_2 = A1_2 * L4_2
    L6_2 = L6_2 / 1000
    L5_2 = L5_2(L6_2)
    A1_2 = L5_2
  end
  return A1_2
end

L3_1.get_vip_bonus_gems = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = ipairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L1_1.global_sale_packs
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L6_2]
    if not L7_2 then
      L7_2 = {}
    end
    L8_2 = ipairs
    L9_2 = L7_2.variants
    if not L9_2 then
      L9_2 = {}
    end
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.type
      L14_2 = L2_1.extra_reward_type
      L14_2 = L14_2.skin
      if L13_2 == L14_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = A0_2
        L15_2 = {}
        L16_2 = L12_2.id
        L15_2.id = L16_2
        L16_2 = L2_1.extra_reward_type
        L16_2 = L16_2.skin
        L15_2.type = L16_2
        L13_2(L14_2, L15_2)
      end
    end
  end
end

L3_1.find_skins = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = {}
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if A2_2 == 0 then
    L5_2 = L4_2.active
    if L5_2 then
      L5_2 = L3_1.find_skins
      L6_2 = L3_2
      L7_2 = L4_2.def
      L7_2 = L7_2.packs_list
      L5_2(L6_2, L7_2)
    end
  end
  if 0 < A2_2 then
    L5_2 = L1_1.global_sale
    L5_2 = L5_2.by_id_sorted
    L5_2 = #L5_2
    L6_2 = 1
    L7_2 = -1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = L1_1.global_sale
      L9_2 = L9_2.by_id_sorted
      L9_2 = L9_2[L8_2]
      L10_2 = L9_2.start_at
      if A1_2 <= L10_2 then
        L10_2 = L9_2.start_at
        L11_2 = A1_2 + A2_2
        if L10_2 <= L11_2 then
          L10_2 = L3_1.find_skins
          L11_2 = L3_2
          L12_2 = L9_2.packs_list
          L10_2(L11_2, L12_2)
      end
      else
        L10_2 = L9_2.start_at
        if A1_2 > L10_2 then
          break
        end
      end
    end
  end
  return L3_2
end

L3_1.get_skins_exeptions = L4_1
return L3_1
