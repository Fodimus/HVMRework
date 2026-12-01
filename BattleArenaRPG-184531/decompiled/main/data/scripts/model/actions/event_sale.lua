local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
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
L4_1 = "model.chest_drop"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.unit_utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.relic_utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.rune_utils"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = require
L9_1 = "model.actions.timetable_base"
L8_1, L9_1 = L8_1(L9_1)
L7_1 = L7_1(L8_1, L9_1)
L7_1.name = "event_sale"

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "[event_sale] action not active at: "
    L7_2 = A3_2
    L6_2 = L6_2 .. L7_2
    L5_2(L6_2)
  end
  L5_2 = A2_2.args
  L5_2 = L5_2.product_id
  L7_2 = A0_2
  L6_2 = A0_2.get_def_by_product_id
  L8_2 = L5_2
  L9_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if not L6_2 then
    L7_2 = log
    L7_2 = L7_2.error
    L8_2 = "[event_sale] not found action def for product "
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L7_2(L8_2)
    return
  end
  L7_2 = A2_2.chests
  if not L7_2 then
    L7_2 = {}
  end
  A2_2.chests = L7_2
  L7_2 = {}
  L8_2 = L6_2.generate_type
  if L8_2 then
    L8_2 = L6_2.generate_type
    if L8_2 then
      L8_2 = L6_2.generate_type
      L9_2 = L2_1.generate_type
      L9_2 = L9_2.none
      if L8_2 ~= L9_2 then
        L8_2 = L6_2.collection
        L9_2 = "_"
        L10_2 = L6_2.pack_id
        L8_2 = L8_2 .. L9_2 .. L10_2
        L9_2 = A1_2.ds
        L9_2 = L9_2.event_sale_packs
        L10_2 = L9_2
        L9_2 = L9_2.dump
        L11_2 = L8_2
        L12_2 = L6_2
        L9_2 = L9_2(L10_2, L11_2, L12_2)
        L7_2 = L9_2
    end
  end
  else
    L8_2 = ipairs
    L9_2 = L6_2.rewards
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L7_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  L8_2 = ipairs
  L9_2 = L7_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.type
    L14_2 = L2_1.extra_reward_type
    L14_2 = L14_2.pair_chest
    if L13_2 == L14_2 then
      L13_2 = A1_2.ds
      L13_2 = L13_2.pair_chests
      L14_2 = L12_2.id
      L13_2 = L13_2[L14_2]
      L15_2 = L13_2
      L14_2 = L13_2.is_available_to_get_now
      L16_2 = A1_2.exec_time
      L14_2, L15_2 = L14_2(L15_2, L16_2)
      if not L14_2 then
        L16_2 = A2_2.throw
        L17_2 = "chest is not available: "
        L18_2 = L15_2
        L17_2 = L17_2 .. L18_2
        L16_2(L17_2)
      end
      L17_2 = L13_2
      L16_2 = L13_2.on_chest_got
      L18_2 = A1_2.exec_time
      L20_2 = L13_2
      L19_2 = L13_2.is_play_along
      L19_2, L20_2, L21_2 = L19_2(L20_2)
      L16_2(L17_2, L18_2, L19_2, L20_2, L21_2)
      A2_2.force_checker = "chest_select"
    else
      L13_2 = L12_2.type
      L14_2 = L2_1.extra_reward_type
      L14_2 = L14_2.hero
      if L13_2 == L14_2 then
        L13_2 = L1_1.units
        L13_2 = L13_2.by_id
        L14_2 = L12_2.id
        L13_2 = L13_2[L14_2]
        L14_2 = L13_2.soul_stone_id
        L15_2 = L1_1.evolve_levels
        L15_2 = L15_2.by_id
        L16_2 = L13_2.initial_stars
        if not L16_2 then
          L16_2 = 1
        end
        L15_2 = L15_2[L16_2]
        L15_2 = L15_2.summon_fragments
        L16_2 = A1_2.ds
        L16_2 = L16_2.heroes
        L17_2 = L13_2.id
        L16_2 = L16_2[L17_2]
        L17_2 = A1_2.ds
        L17_2 = L17_2.inventory
        L18_2 = L17_2
        L17_2 = L17_2.get_hero_drop
        L19_2 = L13_2.id
        L17_2 = L17_2(L18_2, L19_2)
        L19_2 = L16_2
        L18_2 = L16_2.is_unlocked
        L18_2 = L18_2(L19_2)
        if not L18_2 and L17_2 == 0 then
          L18_2 = A2_2.add_stat_resources
          L19_2 = A2_2.add_stat_resources
          L19_2 = L19_2.soul_stone
          if not L19_2 then
            L19_2 = 0
          end
          L19_2 = L19_2 + L15_2
          L18_2.soul_stone = L19_2
          L18_2 = table
          L18_2 = L18_2.insert
          L19_2 = A2_2.rewards
          L20_2 = L12_2
          L18_2(L19_2, L20_2)
        else
          L18_2 = table
          L18_2 = L18_2.insert
          L19_2 = A2_2.rewards
          L20_2 = {}
          L21_2 = L2_1.reward_type
          L21_2 = L21_2.item
          L20_2.type = L21_2
          L20_2.id = L14_2
          L20_2.amount = L15_2
          L18_2(L19_2, L20_2)
        end
      else
        L13_2 = L12_2.type
        L14_2 = L2_1.extra_reward_type
        L14_2 = L14_2.none
        if L13_2 == L14_2 then
          L13_2 = L12_2.tag
          if L13_2 ~= "" then
            L14_2 = A0_2
            L13_2 = A0_2.take_chest
            L15_2 = A1_2
            L16_2 = A2_2
            L17_2 = {}
            L18_2 = L12_2.amount
            L17_2.reward_amount = L18_2
            L18_2 = L12_2.tag
            L17_2.reward_tag = L18_2
            L13_2(L14_2, L15_2, L16_2, L17_2)
        end
        else
          L13_2 = L12_2.type
          L14_2 = L2_1.extra_reward_type
          L14_2 = L14_2.rune_rnd
          if L13_2 == L14_2 then
            L14_2 = A0_2
            L13_2 = A0_2.collect_random_runes
            L15_2 = A1_2
            L16_2 = L12_2
            L17_2 = A2_2
            L13_2(L14_2, L15_2, L16_2, L17_2)
          else
            L13_2 = table
            L13_2 = L13_2.insert
            L14_2 = A2_2.rewards
            L15_2 = L12_2
            L13_2(L14_2, L15_2)
          end
        end
      end
    end
  end
  L8_2 = L6_2.converter_stones
  if L8_2 then
    L8_2 = L6_2.converter_stones
    if 0 < L8_2 then
      L8_2 = A1_2.ds
      L8_2 = L8_2.actions
      L9_2 = L8_2
      L8_2 = L8_2.get
      L10_2 = "quantum_converter"
      L11_2 = A3_2
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      L9_2 = L8_2.active
      if L9_2 then
        L9_2 = {}
        L10_2 = L2_1.reward_type
        L10_2 = L10_2.converter_stone
        L9_2.type = L10_2
        L10_2 = L6_2.converter_stones
        L9_2.amount = L10_2
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = A2_2.rewards
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      end
    end
  end
  L8_2 = L4_2.active
  if L8_2 then
    L9_2 = A0_2
    L8_2 = A0_2.update_trophy_road
    L10_2 = A2_2
    L11_2 = L4_2
    L12_2 = L6_2
    L8_2(L9_2, L10_2, L11_2, L12_2)
    L8_2 = A1_2.ds
    L8_2 = L8_2.donate
    L8_2 = L8_2[L5_2]
    L10_2 = L8_2
    L9_2 = L8_2.get_purchases_from
    L11_2 = L4_2.def
    L11_2 = L11_2.start_at
    if not L11_2 then
      L11_2 = 0
    end
    L9_2 = L9_2(L10_2, L11_2)
    L9_2 = L9_2 + 1
    L8_2.purchase_count = L9_2
  end
end

L7_1.do_purchase = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = tonumber
  L5_2 = A2_2.tag
  L4_2 = L4_2(L5_2)
  L5_2 = L6_1.get_rnd_runes
  L6_2 = A1_2
  L7_2 = L4_2
  L8_2 = A2_2.amount
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A3_2.rewards
    L13_2 = {}
    L14_2 = L2_1.reward_type
    L14_2 = L14_2.rune
    L13_2.type = L14_2
    L14_2 = L10_2.id
    L13_2.id = L14_2
    L13_2.level = 1
    L14_2 = L10_2.amount
    L13_2.amount = L14_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = L6_1.register_rnd_runes
  L7_2 = A3_2
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
end

L7_1.collect_random_runes = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = A2_2.active
  if L4_2 then
    L4_2 = A2_2.def
    L4_2 = L4_2.start_at
    L5_2 = A0_2.last_start_at
    if L4_2 ~= L5_2 then
      L5_2 = A0_2
      L4_2 = A0_2.reset_rewards
      L6_2 = A2_2.def
      L6_2 = L6_2.start_at
      L4_2(L5_2, L6_2)
    end
    L4_2 = A3_2.silver_tickets
    if L4_2 then
      L4_2 = A3_2.silver_tickets
      if 0 < L4_2 then
        L4_2 = A0_2.silver_tickets
        L5_2 = A3_2.silver_tickets
        L4_2 = L4_2 + L5_2
        A0_2.silver_tickets = L4_2
        L4_2 = A3_2.silver_tickets
        A1_2.silver_tickets = L4_2
      end
    end
  end
end

L7_1.update_trophy_road = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.def
  L4_2 = L4_2.config
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = pairs
  L6_2 = L4_2.list
  if not L6_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.product_id
    if L10_2 then
      L10_2 = L9_2.product_id
      if L10_2 == A1_2 then
        return L9_2
      end
    end
  end
end

L7_1.get_def_by_product_id = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  if not A1_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.free_reward_is_taken
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L3_2 = not L3_2
  return L3_2
end

L7_1.avalible_free = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    return
  end
  L4_2 = A0_2.taken_free_reward
  if L4_2 ~= 0 then
    L4_2 = A0_2.last_take_free_at
    L5_2 = L3_2.start_at
    if not (L4_2 < L5_2) then
      goto lbl_17
    end
  end
  A0_2.taken_free_reward = A1_2
  goto lbl_35
  ::lbl_17::
  L4_2 = tostring
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = string
  L5_2 = L5_2.gmatch
  L6_2 = tostring
  L7_2 = A0_2.taken_free_reward
  L6_2 = L6_2(L7_2)
  L7_2 = "([^;]+)"
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L9_2 = L4_2
    L10_2 = ";"
    L11_2 = L8_2
    L4_2 = L9_2 .. L10_2 .. L11_2
  end
  A0_2.taken_free_reward = L4_2
  ::lbl_35::
  A0_2.last_take_free_at = A2_2
end

L7_1.set_free_reward = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = true
    return L4_2
  end
  L4_2 = A0_2.taken_free_reward
  if L4_2 ~= 0 then
    L4_2 = A0_2.last_take_free_at
    L5_2 = L3_2.start_at
    if not (L4_2 < L5_2) then
      goto lbl_18
    end
  end
  L4_2 = false
  do return L4_2 end
  ::lbl_18::
  L4_2 = string
  L4_2 = L4_2.gmatch
  L5_2 = tostring
  L6_2 = A0_2.taken_free_reward
  L5_2 = L5_2(L6_2)
  L6_2 = "([^;]+)"
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = tostring
    L9_2 = A1_2
    L8_2 = L8_2(L9_2)
    if L7_2 == L8_2 then
      L8_2 = true
      return L8_2
    end
  end
  L4_2 = false
  return L4_2
end

L7_1.free_reward_is_taken = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    return
  end
  L4_2 = A0_2.taken_free_reward
  if L4_2 == 0 then
    return
  end
  L4_2 = {}
  L5_2 = string
  L5_2 = L5_2.gmatch
  L6_2 = tostring
  L7_2 = A0_2.taken_free_reward
  L6_2 = L6_2(L7_2)
  L7_2 = "([^;]+)"
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L9_2 = tostring
    L10_2 = A1_2
    L9_2 = L9_2(L10_2)
    if L9_2 ~= L8_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L4_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  L5_2 = #L4_2
  if L5_2 == 1 then
    L5_2 = tonumber
    L6_2 = L4_2[1]
    L5_2 = L5_2(L6_2)
    A0_2.taken_free_reward = L5_2
  else
    L5_2 = #L4_2
    if 1 < L5_2 then
      L5_2 = table
      L5_2 = L5_2.concat
      L6_2 = L4_2
      L7_2 = ";"
      L5_2 = L5_2(L6_2, L7_2)
      A0_2.taken_free_reward = L5_2
    else
      A0_2.taken_free_reward = 0
    end
  end
end

L7_1.unset_free_reward = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.def
  L5_2 = L4_2.config
  if not L5_2 then
    L5_2 = {}
  end
  L6_2 = pairs
  L7_2 = L5_2.list
  if not L7_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.free_id
    if L11_2 then
      L11_2 = L10_2.free_id
      if L11_2 == A1_2 then
        return L10_2
      end
    end
  end
end

L7_1.get_free_item_def = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L3_2 = A1_2.exec_time
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = A2_2.throw
    L6_2 = "[event_sale] action not active at: "
    L7_2 = L3_2
    L6_2 = L6_2 .. L7_2
    L5_2(L6_2)
  end
  L5_2 = A2_2.args
  L5_2 = L5_2.id
  L7_2 = A0_2
  L6_2 = A0_2.avalible_free
  L8_2 = L5_2
  L9_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if not L6_2 then
    L6_2 = A2_2.throw
    L7_2 = "item is taken"
    L6_2(L7_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.get_free_item_def
  L8_2 = L5_2
  L9_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if not L6_2 then
    L7_2 = log
    L7_2 = L7_2.error
    L8_2 = "[event_sale] not found def for free item "
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L7_2(L8_2)
    L7_2 = A2_2.throw
    L8_2 = "item not found"
    L7_2(L8_2)
  end
  L7_2 = nil
  L8_2 = L6_2.pack_id
  if L8_2 then
    L8_2 = L6_2.collection
    L9_2 = "_"
    L10_2 = L6_2.pack_id
    L8_2 = L8_2 .. L9_2 .. L10_2
    L9_2 = A1_2.ds
    L9_2 = L9_2.event_sale_packs
    L10_2 = L9_2
    L9_2 = L9_2.get_free_price
    L11_2 = L8_2
    L12_2 = L6_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L7_2 = L9_2
  end
  L8_2 = L7_2 or L8_2
  if not L7_2 then
    L8_2 = L6_2.free_price
  end
  L9_2 = A1_2.ds
  L9_2 = L9_2.user
  L9_2 = L9_2.resources
  L9_2 = L9_2.gems
  if L8_2 > L9_2 then
    L10_2 = A2_2.throw
    L11_2 = "need more gems"
    L10_2(L11_2)
  end
  if 0 < L8_2 then
    L10_2 = A1_2.ds
    L10_2 = L10_2.user
    L11_2 = L10_2
    L10_2 = L10_2.spend_gems
    L12_2 = L8_2
    L13_2 = A2_2
    L10_2(L11_2, L12_2, L13_2)
    A2_2.spent_gems = L8_2
  end
  L10_2 = ipairs
  L11_2 = L6_2.rewards
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2.type
    L16_2 = L2_1.extra_reward_type
    L16_2 = L16_2.pair_chest
    if L15_2 == L16_2 then
      L15_2 = A1_2.ds
      L15_2 = L15_2.pair_chests
      L16_2 = L14_2.id
      L15_2 = L15_2[L16_2]
      L17_2 = L15_2
      L16_2 = L15_2.is_available_to_get_now
      L18_2 = L3_2
      L16_2, L17_2 = L16_2(L17_2, L18_2)
      if not L16_2 then
        L18_2 = A2_2.throw
        L19_2 = "chest is not available: "
        L20_2 = L17_2
        L19_2 = L19_2 .. L20_2
        L18_2(L19_2)
      end
      L19_2 = L15_2
      L18_2 = L15_2.on_chest_got
      L20_2 = L3_2
      L22_2 = L15_2
      L21_2 = L15_2.is_play_along
      L21_2, L22_2 = L21_2(L22_2)
      L18_2(L19_2, L20_2, L21_2, L22_2)
      A2_2.force_checker = "chest_select"
    else
      L15_2 = L14_2.type
      L16_2 = L2_1.extra_reward_type
      L16_2 = L16_2.none
      if L15_2 == L16_2 then
        L15_2 = L6_2.collection
        L16_2 = "_"
        L17_2 = L6_2.pack_id
        L15_2 = L15_2 .. L16_2 .. L17_2
        L16_2 = A1_2.ds
        L16_2 = L16_2.event_sale_packs
        L17_2 = L16_2
        L16_2 = L16_2.dump
        L18_2 = L15_2
        L19_2 = L6_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        L17_2 = table
        L17_2 = L17_2.insert
        L18_2 = A2_2.rewards
        L19_2 = L16_2[1]
        L17_2(L18_2, L19_2)
      else
        L15_2 = table
        L15_2 = L15_2.insert
        L16_2 = A2_2.rewards
        L17_2 = L14_2
        L15_2(L16_2, L17_2)
      end
    end
  end
  L11_2 = A0_2
  L10_2 = A0_2.update_trophy_road
  L12_2 = A2_2
  L13_2 = L4_2
  L14_2 = L6_2
  L10_2(L11_2, L12_2, L13_2, L14_2)
  L11_2 = A0_2
  L10_2 = A0_2.set_free_reward
  L12_2 = L5_2
  L13_2 = L3_2
  L10_2(L11_2, L12_2, L13_2)
end

L7_1.do_buy = L8_1

function L8_1(A0_2, A1_2)
  A0_2.last_start_at = A1_2
  A0_2.silver_tickets = 0
  A0_2.trophy_rewards = 0
end

L7_1.reset_rewards = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.exec_time
  L6_2 = A0_2
  L5_2 = A0_2.get_info
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.active
  if not L6_2 then
    L6_2 = A2_2.throw
    L7_2 = "event_sale action not active"
    L6_2(L7_2)
  end
  L6_2 = L5_2.def
  L6_2 = L6_2.road
  if not L6_2 then
    L7_2 = A2_2.throw
    L8_2 = "event_sale action no def for reward"
    L7_2(L8_2)
  end
  L7_2 = L6_2.list
  L7_2 = L7_2.by_id
  L7_2 = L7_2[A3_2]
  if not L7_2 then
    L8_2 = A2_2.throw
    L9_2 = "event_sale action no def for reward"
    L8_2(L9_2)
  end
  L8_2 = L5_2.def
  L8_2 = L8_2.start_at
  L9_2 = A0_2.last_start_at
  if L8_2 ~= L9_2 then
    L9_2 = A0_2
    L8_2 = A0_2.reset_rewards
    L10_2 = L5_2.def
    L10_2 = L10_2.start_at
    L8_2(L9_2, L10_2)
  end
  L8_2 = L7_2.progress_target
  L9_2 = A0_2.silver_tickets
  if L8_2 > L9_2 then
    L8_2 = A2_2.throw
    L9_2 = "not enough progress"
    L8_2(L9_2)
  end
  L9_2 = A0_2
  L8_2 = A0_2.has_trophy_reward
  L10_2 = A3_2
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L8_2 = A2_2.throw
    L9_2 = "trophy reward already taken"
    L8_2(L9_2)
  end
  L8_2 = {}
  A2_2.chests = L8_2
  L8_2 = {}
  A2_2.rewards = L8_2
  L8_2 = L7_2.reward_type
  L9_2 = L2_1.extra_reward_type
  L9_2 = L9_2.none
  if L8_2 == L9_2 then
    L8_2 = L7_2.reward_tag
    if L8_2 ~= "" then
      L9_2 = A0_2
      L8_2 = A0_2.take_chest
      L10_2 = A1_2
      L11_2 = A2_2
      L12_2 = L7_2
      L8_2(L9_2, L10_2, L11_2, L12_2)
  end
  else
    L8_2 = L7_2.reward_type
    L9_2 = L2_1.extra_reward_type
    L9_2 = L9_2.skin_rnd
    if L8_2 == L9_2 then
      L9_2 = A0_2
      L8_2 = A0_2.collect_random_skin
      L10_2 = A1_2
      L11_2 = L7_2
      L12_2 = A2_2
      L8_2(L9_2, L10_2, L11_2, L12_2)
    else
      L8_2 = L7_2.reward_type
      L9_2 = L2_1.extra_reward_type
      L9_2 = L9_2.relic_rnd
      if L8_2 == L9_2 then
        L8_2 = L5_1.get_rnd_relic
        L9_2 = A1_2
        L10_2 = L7_2.reward_id
        L8_2 = L8_2(L9_2, L10_2)
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = A2_2.rewards
        L11_2 = {}
        L12_2 = L2_1.reward_type
        L12_2 = L12_2.relic
        L11_2.type = L12_2
        L12_2 = L8_2.id
        L11_2.id = L12_2
        L12_2 = L7_2.reward_amount
        L11_2.amount = L12_2
        L12_2 = L8_2.tag
        L11_2.tag = L12_2
        L9_2(L10_2, L11_2)
      else
        L8_2 = L7_2.reward_type
        L9_2 = L2_1.extra_reward_type
        L9_2 = L9_2.rune_rnd
        if L8_2 == L9_2 then
          L9_2 = A0_2
          L8_2 = A0_2.collect_random_runes
          L10_2 = A1_2
          L11_2 = {}
          L12_2 = L7_2.reward_type
          L11_2.type = L12_2
          L12_2 = L7_2.reward_amount
          L11_2.amount = L12_2
          L12_2 = L7_2.reward_tag
          L11_2.tag = L12_2
          L12_2 = A2_2
          L8_2(L9_2, L10_2, L11_2, L12_2)
        else
          L8_2 = table
          L8_2 = L8_2.insert
          L9_2 = A2_2.rewards
          L10_2 = {}
          L11_2 = L7_2.reward_type
          L10_2.type = L11_2
          L11_2 = L7_2.reward_id
          L10_2.id = L11_2
          L11_2 = L7_2.reward_amount
          L10_2.amount = L11_2
          L11_2 = L7_2.reward_tag
          L10_2.tag = L11_2
          L8_2(L9_2, L10_2)
        end
      end
    end
  end
  L8_2 = ipairs
  L9_2 = A2_2.rewards
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L14_2 = A2_2
    L13_2 = A2_2.add_item
    L15_2 = A1_2
    L16_2 = L12_2
    L17_2 = {}
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L9_2 = A0_2
  L8_2 = A0_2.set_trophy_reward
  L10_2 = A3_2
  L8_2(L9_2, L10_2)
end

L7_1.take_trophy_reward = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 1
  L6_2 = L1_1.pvp_arena_leagues
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L4_2]
  if L6_2 then
    L7_2 = L6_2.chest_level
    L5_2 = L7_2 or L5_2
    if not L7_2 then
    end
  end
  L7_2 = 1
  L8_2 = A3_2.reward_amount
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L3_1.generate
    L12_2 = A1_2
    L13_2 = {}
    L14_2 = A3_2.reward_tag
    L13_2.type = L14_2
    L13_2.level = L5_2
    L13_2.mechanics = "event_sale"
    L14_2 = A2_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = {}
    L13_2 = A3_2.reward_tag
    L12_2.type = L13_2
    L12_2.level = L5_2
    L12_2.rewards = L11_2
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = A2_2.chests
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
    L13_2 = ipairs
    L14_2 = L11_2 or L14_2
    if not L11_2 then
      L14_2 = {}
    end
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = A2_2.rewards
      L20_2 = L17_2
      L18_2(L19_2, L20_2)
    end
  end
end

L7_1.take_chest = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = L4_1.get_rnd_skin
  L5_2 = A1_2
  L6_2 = A2_2.reward_id
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L1_1.skins
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L6_2 = L4_1.is_premium
  L7_2 = L5_2.hero
  L7_2 = L7_2.id
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L6_2 = L1_1.evolve_levels
    L6_2 = L6_2.by_id
    L7_2 = L5_2.hero
    L7_2 = L7_2.initial_stars
    if not L7_2 then
      L7_2 = 1
    end
    L6_2 = L6_2[L7_2]
    L6_2 = L6_2.summon_fragments
    L7_2 = A1_2.ds
    L7_2 = L7_2.heroes
    L8_2 = L5_2.hero
    L8_2 = L8_2.id
    L7_2 = L7_2[L8_2]
    L9_2 = L7_2
    L8_2 = L7_2.is_unlocked
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A3_2.rewards
      L10_2 = {}
      L11_2 = L2_1.reward_type
      L11_2 = L11_2.item
      L10_2.type = L11_2
      L11_2 = L5_2.hero
      L11_2 = L11_2.soul_stone_id
      L10_2.id = L11_2
      L10_2.amount = L6_2
      L8_2(L9_2, L10_2)
    end
  end
  L6_2 = table
  L6_2 = L6_2.insert
  L7_2 = A3_2.rewards
  L8_2 = {}
  L9_2 = L2_1.reward_type
  L9_2 = L9_2.skin
  L8_2.type = L9_2
  L8_2.id = L4_2
  L8_2.amount = 1
  L6_2(L7_2, L8_2)
end

L7_1.collect_random_skin = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.trophy_rewards
  if L2_2 == 0 then
    A0_2.trophy_rewards = A1_2
  else
    L2_2 = tostring
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    L3_2 = string
    L3_2 = L3_2.gmatch
    L4_2 = tostring
    L5_2 = A0_2.trophy_rewards
    L4_2 = L4_2(L5_2)
    L5_2 = "([^;]+)"
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L7_2 = L2_2
      L8_2 = ";"
      L9_2 = L6_2
      L2_2 = L7_2 .. L8_2 .. L9_2
    end
    A0_2.trophy_rewards = L2_2
  end
end

L7_1.set_trophy_reward = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.trophy_rewards
  if L2_2 == 0 then
    L2_2 = false
    return L2_2
  end
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.trophy_rewards
  L3_2 = L3_2(L4_2)
  L4_2 = "([^;]+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = tostring
    L7_2 = A1_2
    L6_2 = L6_2(L7_2)
    if L5_2 == L6_2 then
      L6_2 = true
      return L6_2
    end
  end
  L2_2 = false
  return L2_2
end

L7_1.has_trophy_reward = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.def
    L3_2 = L3_2.start_at
    L4_2 = A0_2.last_start_at
    if L3_2 == L4_2 then
      L3_2 = A0_2.silver_tickets
      return L3_2
    end
  end
  L3_2 = 0
  return L3_2
end

L7_1.get_current_tickets = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.def
  L3_2 = L3_2.road
  if L3_2 then
    L4_2 = L3_2.list
    L4_2 = L4_2.by_id_sorted
    L5_2 = L3_2.list
    L5_2 = L5_2.by_id_sorted
    L5_2 = #L5_2
    L4_2 = L4_2[L5_2]
    if L4_2 then
      L5_2 = L4_2.progress_target
      return L5_2
    end
  end
  L4_2 = 0
  return L4_2
end

L7_1.get_max_tickets_progress = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L3_2.def
  L4_2 = L4_2.start_at
  L5_2 = A0_2.last_start_at
  if L4_2 ~= L5_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L3_2.def
  L4_2 = L4_2.road
  if L4_2 then
    L5_2 = L4_2.list
    L5_2 = L5_2.by_id
    L5_2 = L5_2[A1_2]
    L6_2 = L5_2.progress_target
    L7_2 = A0_2.silver_tickets
    if L6_2 <= L7_2 then
      L7_2 = A0_2
      L6_2 = A0_2.is_trophy_reward_taken
      L8_2 = A1_2
      L9_2 = A2_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L6_2 = not L6_2
      return L6_2
    else
      L6_2 = false
      return L6_2
    end
  end
  L5_2 = false
  return L5_2
end

L7_1.is_trophy_reward_available = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L3_2.def
  L4_2 = L4_2.start_at
  L5_2 = A0_2.last_start_at
  if L4_2 ~= L5_2 then
    L4_2 = false
    return L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.has_trophy_reward
  L6_2 = A1_2
  return L4_2(L5_2, L6_2)
end

L7_1.is_trophy_reward_taken = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.def
  L3_2 = L3_2.config
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = pairs
  L5_2 = L3_2.list
  if not L5_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.generate_type
    if L9_2 then
      L9_2 = L8_2.generate_type
      L10_2 = L2_1.generate_type
      L10_2 = L10_2.none
      if L9_2 ~= L10_2 then
        L9_2 = A0_2.root
        L9_2 = L9_2.event_sale_packs
        L10_2 = L8_2.collection
        L11_2 = "_"
        L12_2 = L8_2.pack_id
        L10_2 = L10_2 .. L11_2 .. L12_2
        L12_2 = L9_2
        L11_2 = L9_2.need_generate
        L13_2 = L10_2
        L14_2 = L2_2.def
        L14_2 = L14_2.start_at
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        if L11_2 then
          L11_2 = true
          return L11_2
        end
      end
    end
  end
  L4_2 = false
  return L4_2
end

L7_1.need_generate_items = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.event_sale_packs
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.def
  L5_2 = L5_2.config
  if not L5_2 then
    L5_2 = {}
  end
  L6_2 = pairs
  L7_2 = L5_2.list
  if not L7_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.generate_type
    if L11_2 then
      L11_2 = L10_2.generate_type
      L12_2 = L2_1.generate_type
      L12_2 = L12_2.none
      if L11_2 ~= L12_2 then
        L11_2 = L10_2.collection
        L12_2 = "_"
        L13_2 = L10_2.pack_id
        L11_2 = L11_2 .. L12_2 .. L13_2
        L13_2 = L3_2
        L12_2 = L3_2.generate
        L14_2 = L11_2
        L15_2 = A1_2
        L16_2 = L10_2
        L12_2(L13_2, L14_2, L15_2, L16_2)
      end
    end
  end
end

L7_1.generate_packs = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.event_sale_packs
  L6_2 = A0_2
  L5_2 = A0_2.get_info
  L7_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.def
  L6_2 = L6_2.config
  if not L6_2 then
    L6_2 = {}
  end
  L7_2 = pairs
  L8_2 = L6_2.list
  if not L8_2 then
    L8_2 = {}
  end
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.collection
    if L12_2 then
      L12_2 = L11_2.collection
      if L12_2 == A3_2 then
        L12_2 = A3_2
        L13_2 = "_"
        L14_2 = L11_2.pack_id
        L12_2 = L12_2 .. L13_2 .. L14_2
        L14_2 = L4_2
        L13_2 = L4_2.generate
        L15_2 = L12_2
        L16_2 = A1_2
        L17_2 = L11_2
        L13_2(L14_2, L15_2, L16_2, L17_2)
      end
    end
  end
end

L7_1.generate_pack = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.def
  L5_2 = L5_2.config
  if not L5_2 then
    L5_2 = {}
  end
  L6_2 = pairs
  L7_2 = L5_2.list
  if not L7_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.collection
    if L11_2 == A2_2 then
      L11_2 = L10_2.pack_id
      if L11_2 == A3_2 then
        return L10_2
      end
    end
  end
end

L7_1.get_pack_def = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = ipairs
  L3_2 = A1_2.road
  L3_2 = L3_2.list
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.reward_type
    L8_2 = L2_1.extra_reward_type
    L8_2 = L8_2.skin_rnd
    if L7_2 == L8_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2
      L9_2 = {}
      L10_2 = L6_2.reward_id
      L9_2.id = L10_2
      L10_2 = L2_1.extra_reward_type
      L10_2 = L10_2.skin_rnd
      L9_2.type = L10_2
      L7_2(L8_2, L9_2)
    end
  end
end

L7_1.find_skins = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = {}
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if A2_2 == 0 then
    L5_2 = L4_2.active
    if L5_2 then
      L5_2 = L7_1.find_skins
      L6_2 = L3_2
      L7_2 = L4_2.def
      L5_2(L6_2, L7_2)
    end
  end
  if 0 < A2_2 then
    L5_2 = L1_1.event_sale
    L5_2 = L5_2.by_id_sorted
    L5_2 = #L5_2
    L6_2 = 1
    L7_2 = -1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = L1_1.event_sale
      L9_2 = L9_2.by_id_sorted
      L9_2 = L9_2[L8_2]
      L10_2 = L9_2.start_at
      if A1_2 <= L10_2 then
        L10_2 = L9_2.start_at
        L11_2 = A1_2 + A2_2
        if L10_2 <= L11_2 then
          L10_2 = L7_1.find_skins
          L11_2 = L3_2
          L12_2 = L9_2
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

L7_1.get_skins_exeptions = L8_1
return L7_1
