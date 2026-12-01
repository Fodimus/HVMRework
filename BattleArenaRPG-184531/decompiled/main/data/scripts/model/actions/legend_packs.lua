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
L4_1.name = "legend_packs"

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = A0_2
  L4_2 = A0_2.get_donate_pack
  L6_2 = A2_2.args
  L6_2 = L6_2.product_id
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2.item_id
  if not L5_2 then
    L6_2 = A2_2.throw
    L7_2 = "item id not found: "
    L6_2(L7_2)
  end
  L6_2 = L1_1.items
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L5_2]
  if not L6_2 then
    L7_2 = A2_2.throw
    L8_2 = "item not available: "
    L7_2(L8_2)
  end
  L7_2 = L4_2.amount
  if L7_2 and 0 < L7_2 then
    L8_2 = L1_1
    L9_2 = L8_2
    L8_2 = L8_2.get_hero_with_stone
    L10_2 = L5_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L1_1.evolve_levels
    L9_2 = L9_2.by_id
    L10_2 = L8_2.initial_stars
    if not L10_2 then
      L10_2 = 1
    end
    L9_2 = L9_2[L10_2]
    L9_2 = L9_2.summon_fragments
    L10_2 = A1_2.ds
    L10_2 = L10_2.heroes
    L11_2 = L8_2.id
    L10_2 = L10_2[L11_2]
    L11_2 = A1_2.ds
    L11_2 = L11_2.inventory
    L12_2 = L11_2
    L11_2 = L11_2.get_hero_drop
    L13_2 = L8_2.id
    L11_2 = L11_2(L12_2, L13_2)
    L13_2 = L10_2
    L12_2 = L10_2.is_unlocked
    L12_2 = L12_2(L13_2)
    if not L12_2 and L11_2 == 0 and L7_2 >= L9_2 then
      L12_2 = A2_2.add_stat_resources
      L13_2 = A2_2.add_stat_resources
      L13_2 = L13_2.soul_stone
      if not L13_2 then
        L13_2 = 0
      end
      L13_2 = L13_2 + L9_2
      L12_2.soul_stone = L13_2
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A2_2.rewards
      L14_2 = {}
      L15_2 = L3_1.reward_type
      L15_2 = L15_2.hero
      L14_2.type = L15_2
      L15_2 = L8_2.id
      L14_2.id = L15_2
      L14_2.amount = 1
      L12_2(L13_2, L14_2)
    else
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A2_2.rewards
      L14_2 = {}
      L15_2 = L3_1.reward_type
      L15_2 = L15_2.item
      L14_2.type = L15_2
      L14_2.id = L5_2
      L14_2.amount = L7_2
      L12_2(L13_2, L14_2)
    end
  end
  L8_2 = L4_2.skin_id
  if L8_2 and 0 < L8_2 then
    L9_2 = L1_1.skins
    L9_2 = L9_2.by_id
    L9_2 = L9_2[L8_2]
    if L9_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A2_2.rewards
      L12_2 = {}
      L13_2 = L3_1.reward_type
      L13_2 = L13_2.skin
      L12_2.type = L13_2
      L12_2.id = L8_2
      L12_2.amount = 1
      L10_2(L11_2, L12_2)
    end
  end
  L9_2 = L4_2.gems
  if L9_2 then
    L9_2 = L4_2.gems
    if 0 < L9_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A2_2.rewards
      L11_2 = {}
      L12_2 = L3_1.reward_type
      L12_2 = L12_2.gems
      L11_2.type = L12_2
      L13_2 = A0_2
      L12_2 = A0_2.get_vip_bonus_gems
      L14_2 = L4_2.gems
      L12_2 = L12_2(L13_2, L14_2)
      L11_2.amount = L12_2
      L9_2(L10_2, L11_2)
    end
  end
end

L4_1.do_purchase = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L1_1.action_settings
  L2_2 = L2_2.legend_packs_is_global_time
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
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.get_info
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  return L2_2
end

L4_1.get_info = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  if not A2_2 then
    L3_2 = {}
    A2_2 = L3_2
    L3_2 = ipairs
    L4_2 = A1_2.pack
    L4_2 = L4_2.by_id_sorted
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = {}
      L9_2 = L7_2.soul_stone_id
      L8_2.item_id = L9_2
      L9_2 = L7_2.soul_stone_amount
      L8_2.amount = L9_2
      L9_2 = L7_2.donate_id
      L8_2.donate_id = L9_2
      L9_2 = L7_2.donate
      L8_2.donate = L9_2
      L9_2 = L7_2.skin_id
      L8_2.skin_id = L9_2
      L9_2 = L7_2.gems
      if not L9_2 then
        L9_2 = 0
      end
      L8_2.gems = L9_2
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A2_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  return A2_2
end

L4_1.patch_sale_def = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = pairs
  L5_2 = L3_2.sale_def
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.donate_id
    if A1_2 == L9_2 then
      return L8_2
    end
  end
  L4_2 = nil
  return L4_2
end

L4_1.get_donate_pack = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = ipairs
  L3_2 = A1_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.skin_id
    if L7_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2
      L9_2 = {}
      L10_2 = L6_2.skin_id
      L9_2.id = L10_2
      L10_2 = L3_1.extra_reward_type
      L10_2 = L10_2.skin
      L9_2.type = L10_2
      L7_2(L8_2, L9_2)
    end
  end
end

L4_1.find_skins = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = {}
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if A2_2 == 0 then
    L5_2 = L4_2.active
    if L5_2 then
      L5_2 = L4_1.find_skins
      L6_2 = L3_2
      L7_2 = L4_2.def
      L7_2 = L7_2.pack
      L5_2(L6_2, L7_2)
    end
  end
  if 0 < A2_2 then
    L5_2 = L1_1.legend_packs
    L5_2 = L5_2.by_id_sorted
    L5_2 = #L5_2
    L6_2 = 1
    L7_2 = -1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = L1_1.legend_packs
      L9_2 = L9_2.by_id_sorted
      L9_2 = L9_2[L8_2]
      L10_2 = L9_2.start_at
      if A1_2 <= L10_2 then
        L10_2 = L9_2.start_at
        L11_2 = A1_2 + A2_2
        if L10_2 <= L11_2 then
          L10_2 = L4_1.find_skins
          L11_2 = L3_2
          L12_2 = L9_2.pack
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

L4_1.get_skins_exeptions = L5_1

function L5_1(A0_2, A1_2)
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

L4_1.get_vip_bonus_gems = L5_1
return L4_1
