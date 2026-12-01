local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.actions.timetable_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L2_1
L4_1 = L4_1(L5_1)
L4_1.name = "team_offer"

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L1_1.action_settings
  L2_2 = L2_2.team_offer_global_time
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
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  return L3_2
end

L4_1.is_active = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L4_1.baseclass
  L3_2 = L3_2.get_info
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = A0_2.started_at
    L5_2 = L3_2.def
    L5_2 = L5_2.start_at
    if L4_2 ~= L5_2 then
      L3_2.active = false
      L3_2.need_start = true
    end
  end
  return L3_2
end

L4_1.get_info = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "[team_offer] action not active at: "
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
    L8_2 = "[team_offer] not found pack def for product "
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L7_2(L8_2)
    return
  end
  L7_2 = {}
  L8_2 = ipairs
  L9_2 = L6_2.variants
  L9_2 = L9_2.by_n_sorted
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.type
    L14_2 = L3_1.reward_type
    L14_2 = L14_2.item
    if L13_2 == L14_2 then
      L13_2 = L1_1
      L14_2 = L13_2
      L13_2 = L13_2.get_hero_with_stone
      L15_2 = L12_2.id
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = L1_1.evolve_levels
      L14_2 = L14_2.by_id
      L15_2 = L13_2.initial_stars
      if not L15_2 then
        L15_2 = 1
      end
      L14_2 = L14_2[L15_2]
      L14_2 = L14_2.summon_fragments
      L15_2 = A1_2.ds
      L15_2 = L15_2.heroes
      L16_2 = L13_2.id
      L15_2 = L15_2[L16_2]
      L16_2 = A1_2.ds
      L16_2 = L16_2.inventory
      L17_2 = L16_2
      L16_2 = L16_2.get_hero_drop
      L18_2 = L13_2.id
      L16_2 = L16_2(L17_2, L18_2)
      L18_2 = L15_2
      L17_2 = L15_2.is_unlocked
      L17_2 = L17_2(L18_2)
      if not L17_2 and L16_2 == 0 then
        L17_2 = L12_2.amount
        if L14_2 <= L17_2 then
          L17_2 = A2_2.add_stat_resources
          L18_2 = A2_2.add_stat_resources
          L18_2 = L18_2.soul_stone
          if not L18_2 then
            L18_2 = 0
          end
          L18_2 = L18_2 + L14_2
          L17_2.soul_stone = L18_2
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = A2_2.rewards
          L19_2 = {}
          L20_2 = L3_1.reward_type
          L20_2 = L20_2.hero
          L19_2.type = L20_2
          L20_2 = L13_2.id
          L19_2.id = L20_2
          L19_2.amount = 1
          L17_2(L18_2, L19_2)
          L17_2 = L12_2.amount
          L17_2 = L17_2 - L14_2
          if 0 < L17_2 then
            L18_2 = table
            L18_2 = L18_2.insert
            L19_2 = A2_2.rewards
            L20_2 = {}
            L21_2 = L3_1.reward_type
            L21_2 = L21_2.item
            L20_2.type = L21_2
            L21_2 = L12_2.id
            L20_2.id = L21_2
            L20_2.amount = L17_2
            L18_2(L19_2, L20_2)
          end
      end
      else
        L17_2 = table
        L17_2 = L17_2.insert
        L18_2 = A2_2.rewards
        L19_2 = L12_2
        L17_2(L18_2, L19_2)
      end
    else
      L13_2 = L12_2.type
      L14_2 = L3_1.reward_type
      L14_2 = L14_2.skin
      if L13_2 == L14_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L7_2
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      end
    end
  end
  L8_2 = ipairs
  L9_2 = L7_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = A2_2.rewards
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
  end
  A0_2.pack_id = 0
end

L4_1.do_purchase = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = tonumber
  L2_2 = A0_2.start_level
  return L1_2(L2_2)
end

L4_1.get_level = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = nil
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.def
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.get_level
    L5_2 = L5_2(L6_2)
    L6_2 = nil
    L7_2 = ipairs
    L8_2 = L4_2.packs
    L8_2 = L8_2.by_num_sorted
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2.level
      if L5_2 >= L12_2 then
        L6_2 = L11_2
      else
        break
      end
    end
    L2_2 = L6_2 or L2_2
    if not L6_2 then
      L7_2 = L4_2.packs
      L7_2 = L7_2.by_num
      L2_2 = L7_2[1]
    end
  end
  return L2_2
end

L4_1.get_packs_data = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_packs_data
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L2_2 = L3_2.list
  end
  return L2_2
end

L4_1.get_packs_list = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A0_2
  L4_2 = A0_2.get_packs_list
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.is_element_in_table
  L6_2 = L4_2
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = A2_2.throw
    L6_2 = "action wrong pack id"
    L5_2(L6_2)
  end
  L5_2 = L1_1.team_offer_packs
  L5_2 = L5_2.by_id
  L5_2 = L5_2[A1_2]
  if not L5_2 then
    L6_2 = false
    return L6_2
  end
  L7_2 = A0_2
  L6_2 = A0_2.pack_is_buyed
  L8_2 = A1_2
  L9_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if L6_2 then
    L6_2 = A2_2.throw
    L7_2 = "action pack is buyed"
    L6_2(L7_2)
  end
  A0_2.pack_id = A1_2
  L6_2 = true
  return L6_2
end

L4_1.set_pack = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = tonumber
  L2_2 = A0_2.pack_id
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.team_offer_packs
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  return L2_2
end

L4_1.get_pack_for_donate = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L1_1.team_offer_packs
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A1_2]
  if not L3_2 then
    L4_2 = true
    return L4_2
  end
  L4_2 = L3_2.donate_id
  L6_2 = A0_2
  L5_2 = A0_2.get_info
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.active
  if not L6_2 then
    L6_2 = true
    return L6_2
  end
  L6_2 = A0_2.root
  L6_2 = L6_2.donate
  L6_2 = L6_2[L4_2]
  L6_2 = L6_2.last_purchased_at
  L7_2 = A0_2.started_at
  if L6_2 >= L7_2 then
    L6_2 = true
    return L6_2
  end
  L6_2 = false
  return L6_2
end

L4_1.pack_is_buyed = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.need_start
  return L4_2
end

L4_1.need_start = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.need_start
  L5_2 = A1_2
  L6_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if not L3_2 then
    L3_2 = A2_2.throw
    L4_2 = "not need start action"
    L3_2(L4_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.def
  L4_2 = L4_2.start_at
  A0_2.started_at = L4_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_team_level
  L4_2 = L4_2(L5_2)
  A0_2.start_level = L4_2
end

L4_1.accept = L5_1
return L4_1
