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
L3_1.name = "hero_deal"

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L1_1.action_settings
  L2_2 = L2_2.hero_deal_global_time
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

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.start_at
    L4_2 = ipairs
    L5_2 = L2_2.def
    L5_2 = L5_2.hero_pools
    if not L5_2 then
      L5_2 = {}
    end
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L1_1.hero_deal_pools
      L9_2 = L9_2.by_id
      L9_2 = L9_2[L8_2]
      L10_2 = L9_2.length
      L10_2 = L3_2 + L10_2
      if A1_2 >= L3_2 and A1_2 <= L10_2 then
        L11_2 = L9_2
        L12_2 = L3_2
        L13_2 = L10_2
        L14_2 = L7_2
        return L11_2, L12_2, L13_2, L14_2
      end
      L3_2 = L10_2
    end
  end
  L3_2 = nil
  return L3_2
end

L3_1.get_hero_pool = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = type
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 == "number" then
    L2_2 = {}
    L3_2 = A1_2
    L2_2[1] = L3_2
    return L2_2
  end
  L2_2 = {}
  L3_2 = string
  L3_2 = L3_2.gmatch
  L4_2 = tostring
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = "([^;]+)"
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L2_2
    L9_2 = tonumber
    L10_2 = L6_2
    L9_2, L10_2 = L9_2(L10_2)
    L7_2(L8_2, L9_2, L10_2)
  end
  return L2_2
end

L3_1.parse_data = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2
  A0_2.skins = A5_2
  L6_2 = true
  return L6_2
end

L3_1.set_pack = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "[hero_deal] action not active at: "
    L7_2 = A3_2
    L6_2 = L6_2 .. L7_2
    L5_2(L6_2)
  end
  L5_2 = A2_2.args
  L5_2 = L5_2.product_id
  L6_2 = L1_1.hero_deal_packs
  L6_2 = L6_2.by_donate_id
  L6_2 = L6_2[L5_2]
  if not L6_2 then
    L7_2 = log
    L7_2 = L7_2.error
    L8_2 = "[hero_deal] not found pack def for product "
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L7_2(L8_2)
    return
  end
  L8_2 = A0_2
  L7_2 = A0_2.collect_rewards
  L9_2 = A1_2
  L10_2 = A2_2
  L11_2 = A3_2
  L12_2 = L6_2
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
end

L3_1.do_purchase = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = ipairs
  L6_2 = A4_2.variants
  L6_2 = L6_2.by_n_sorted
  if not L6_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.type
    L11_2 = L2_1.extra_reward_type
    L11_2 = L11_2.gems
    if L10_2 == L11_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A2_2.rewards
      L12_2 = {}
      L13_2 = L9_2.type
      L12_2.type = L13_2
      L13_2 = A1_2.ds
      L13_2 = L13_2.user
      L14_2 = L13_2
      L13_2 = L13_2.get_vip_bonus_gems
      L15_2 = L9_2.amount
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.amount = L13_2
      L10_2(L11_2, L12_2)
    else
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A2_2.rewards
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  L6_2 = A0_2
  L5_2 = A0_2.parse_data
  L7_2 = A0_2.skins
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.skins = 0
  L6_2 = L1_1.skins
  L6_2 = L6_2.by_id
  L7_2 = L5_2[1]
  if not L7_2 then
    L7_2 = 0
  end
  L6_2 = L6_2[L7_2]
  if not L6_2 then
    L7_2 = log
    L7_2 = L7_2.error
    L8_2 = "[hero_deal] not found skin and hero for purchase"
    L7_2(L8_2)
    return
  end
  L7_2 = L6_2.hero_id
  L8_2 = A1_2.ds
  L8_2 = L8_2.heroes
  L8_2 = L8_2[L7_2]
  L10_2 = L8_2
  L9_2 = L8_2.get_stones_for_open
  L9_2 = L9_2(L10_2)
  L10_2 = 0
  L11_2 = L5_2[1]
  if L11_2 then
    L11_2 = L5_2[1]
    if 0 < L11_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A2_2.rewards
      L13_2 = {}
      L14_2 = L2_1.reward_type
      L14_2 = L14_2.skin
      L13_2.type = L14_2
      L14_2 = L5_2[1]
      L13_2.id = L14_2
      L13_2.amount = 1
      L11_2(L12_2, L13_2)
      L11_2 = L1_1.skins
      L11_2 = L11_2.by_id
      L12_2 = L5_2[1]
      L6_2 = L11_2[L12_2]
      L10_2 = L10_2 + L9_2
    end
  end
  L11_2 = L5_2[2]
  if L11_2 then
    L11_2 = L5_2[2]
    if 0 < L11_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A2_2.rewards
      L13_2 = {}
      L14_2 = L2_1.reward_type
      L14_2 = L14_2.skin
      L13_2.type = L14_2
      L14_2 = L5_2[2]
      L13_2.id = L14_2
      L13_2.amount = 1
      L11_2(L12_2, L13_2)
      L11_2 = L1_1.skins
      L11_2 = L11_2.by_id
      L12_2 = L5_2[2]
      L6_2 = L11_2[L12_2]
      L10_2 = L10_2 + L9_2
    end
  end
  L12_2 = L8_2
  L11_2 = L8_2.is_unlocked
  L11_2 = L11_2(L12_2)
  if not L11_2 then
    L11_2 = A1_2.ds
    L11_2 = L11_2.inventory
    L12_2 = L11_2
    L11_2 = L11_2.get_hero_drop
    L13_2 = L7_2
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 < 1 then
      L11_2 = A2_2.add_stat_resources
      L12_2 = A2_2.add_stat_resources
      L12_2 = L12_2.soul_stone
      if not L12_2 then
        L12_2 = 0
      end
      L12_2 = L12_2 + L9_2
      L11_2.soul_stone = L12_2
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A2_2.rewards
      L13_2 = {}
      L14_2 = L2_1.reward_type
      L14_2 = L14_2.hero
      L13_2.type = L14_2
      L13_2.id = L7_2
      L13_2.amount = 1
      L11_2(L12_2, L13_2)
      L10_2 = L10_2 - L9_2
    end
  end
  if 0 < L10_2 then
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A2_2.rewards
    L13_2 = {}
    L14_2 = L2_1.reward_type
    L14_2 = L14_2.item
    L13_2.type = L14_2
    L15_2 = L8_2
    L14_2 = L8_2.get_stone_item_def
    L14_2 = L14_2(L15_2)
    L14_2 = L14_2.id
    L13_2.id = L14_2
    L13_2.amount = L10_2
    L11_2(L12_2, L13_2)
  end
end

L3_1.collect_rewards = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L1_1.hero_deal_packs
  L2_2 = L2_2.by_id_sorted
  L3_2 = #L2_2
  L3_2 = L2_2[L3_2]
  L4_2 = L3_2.donate_id
  L4_2 = A1_2 == L4_2
  return L4_2
end

L3_1.id_double_donate = L4_1
return L3_1
