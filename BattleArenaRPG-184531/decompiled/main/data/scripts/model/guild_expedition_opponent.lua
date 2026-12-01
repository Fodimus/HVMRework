local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.unit"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.pet_unit"
L3_1 = L3_1(L4_1)
L4_1 = {}

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = tonumber
  L2_2 = string
  L2_2 = L2_2.match
  L3_2 = A0_2.name
  L4_2 = "^.+_(%d+)$"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  return L1_2(L2_2, L3_2, L4_2)
end

L4_1.get_id = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L1_2 = L1_2.expedition
  L2_2 = L1_2
  L1_2 = L1_2.get_level_def
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.opponents
  L4_2 = A0_2
  L3_2 = A0_2.get_id
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2[L3_2]
  return L2_2
end

L4_1.get_def = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = L0_1.special_stages
  L4_2 = L4_2.by_exercise_id_sorted
  L4_2 = L4_2[A1_2]
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L4_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = A2_2.level_min
    if L9_2 >= L11_2 then
      L11_2 = A2_2.level_max
      if L9_2 <= L11_2 then
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L5_2
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
      end
    end
  end
  L6_2 = assert
  L8_2 = A3_2
  L7_2 = A3_2.random_element
  L9_2 = L5_2
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L7_2(L8_2, L9_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L7_2 = L0_1.special_battles
  L7_2 = L7_2.by_id
  L8_2 = L6_2.id
  L7_2 = L7_2[L8_2]
  L8_2 = L7_2.waves
  L9_2 = L7_2.waves
  L9_2 = #L9_2
  L8_2 = L8_2[L9_2]
  L9_2 = ipairs
  L10_2 = L8_2.monsters
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L13_2.id
    L14_2 = A0_2[L14_2]
    L15_2 = L13_2.level
    L14_2.level = L15_2
    L15_2 = L13_2.stars
    L14_2.stars = L15_2
    L15_2 = L8_2.boss_position
    if L15_2 == L12_2 then
      L15_2 = L8_2.boss_size_mod
      L14_2.size_mod = L15_2
      L15_2 = L8_2.boss_hp_mod
      L16_2 = A2_2.hp_mod
      L15_2 = L15_2 * L16_2
      L15_2 = L15_2 / 100
      L14_2.hp_mod = L15_2
      L15_2 = L8_2.boss_pd_mod
      L16_2 = A2_2.pd_mod
      L15_2 = L15_2 * L16_2
      L15_2 = L15_2 / 100
      L14_2.pd_mod = L15_2
    else
      L14_2.size_mod = 0
      L15_2 = L8_2.hp_mod
      L16_2 = A2_2.hp_mod
      L15_2 = L15_2 * L16_2
      L15_2 = L15_2 / 100
      L14_2.hp_mod = L15_2
      L15_2 = L8_2.pd_mod
      L16_2 = A2_2.pd_mod
      L15_2 = L15_2 * L16_2
      L15_2 = L15_2 / 100
      L14_2.pd_mod = L15_2
    end
  end
end

L4_1.create_island_guardian = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = L0_1.boss_battles
  L4_2 = L4_2.by_boss_id_sorted
  L4_2 = L4_2[A1_2]
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L4_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.level
    L12_2 = A2_2.level_min
    if L11_2 >= L12_2 then
      L11_2 = L10_2.level
      L12_2 = A2_2.level_max
      if L11_2 <= L12_2 then
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L5_2
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
      end
    end
  end
  L6_2 = assert
  L8_2 = A3_2
  L7_2 = A3_2.random_element
  L9_2 = L5_2
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L7_2(L8_2, L9_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L7_2 = L6_2.waves
  L8_2 = L6_2.waves
  L8_2 = #L8_2
  L7_2 = L7_2[L8_2]
  L8_2 = ipairs
  L9_2 = L7_2.monsters
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.id
    L13_2 = A0_2[L13_2]
    L14_2 = L12_2.level
    L13_2.level = L14_2
    L14_2 = L12_2.stars
    L13_2.stars = L14_2
    L14_2 = L12_2.size_mod
    L13_2.size_mod = L14_2
    L14_2 = L12_2.hp_mod
    if not L14_2 then
      L14_2 = 100
    end
    L15_2 = A2_2.hp_mod
    L14_2 = L14_2 * L15_2
    L14_2 = L14_2 / 100
    L13_2.hp_mod = L14_2
    L14_2 = L12_2.pd_mod
    if not L14_2 then
      L14_2 = 100
    end
    L15_2 = A2_2.pd_mod
    L14_2 = L14_2 * L15_2
    L14_2 = L14_2 / 100
    L13_2.pd_mod = L14_2
  end
end

L4_1.create_pve_boss = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L6_2 = A0_2.stat
  L7_2 = A0_2.stat
  L7_2 = L7_2[A1_2]
  L7_2 = L7_2 + A2_2
  L6_2[A1_2] = L7_2
  L6_2 = A0_2.root
  L6_2 = L6_2.expedition_stat
  L8_2 = A0_2
  L7_2 = A0_2.get_id
  L7_2 = L7_2(L8_2)
  L8_2 = "_"
  L9_2 = A1_2
  L7_2 = L7_2 .. L8_2 .. L9_2
  L6_2 = L6_2[L7_2]
  L7_2 = L6_2
  L6_2 = L6_2.update_stat
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2
  L11_2 = A5_2
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
end

L4_1.add_stat = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A0_2.info
  L5_2.defender = A1_2
  L5_2 = A0_2.root
  L5_2 = L5_2.expedition_defender
  L7_2 = A0_2
  L6_2 = A0_2.get_id
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2[L6_2]
  L6_2 = L5_2
  L5_2 = L5_2.write_defender
  L7_2 = A2_2
  L8_2 = A3_2
  L9_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L4_1.set_defender = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = ipairs
  L3_2 = L0_1.bosses
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.name
    L8_2 = A1_2.def
    L8_2 = L8_2.name
    if L7_2 == L8_2 then
      L7_2 = true
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end

L4_1.check_is_boss = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = {}
  L2_2 = A0_2.root
  L2_2 = L2_2.expedition
  L3_2 = L2_2
  L2_2 = L2_2.get_level_def
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_id
  L3_2 = L3_2(L4_2)
  L1_2.id = L3_2
  L3_2 = L2_2.opponents
  L4_2 = L1_2.id
  L3_2 = L3_2[L4_2]
  L1_2.def = L3_2
  L3_2 = L1_2.def
  L3_2 = L3_2.type
  L1_2.type = L3_2
  L3_2 = {}
  L1_2.units = L3_2
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = tonumber
    L9_2 = L6_2
    L8_2 = L8_2(L9_2)
    L10_2 = L7_2
    L9_2 = L7_2.dump
    L9_2 = L9_2(L10_2)
    L9_2.id = L8_2
    L10_2 = L7_2.hp_mod
    L9_2.hp_mod = L10_2
    L10_2 = L7_2.pd_mod
    L9_2.pd_mod = L10_2
    L10_2 = L7_2.size_mod
    L9_2.size_mod = L10_2
    L10_2 = L7_2.def
    L10_2 = L10_2.unit_type
    L11_2 = L1_1.unit_type
    L11_2 = L11_2.pet
    if L10_2 == L11_2 then
      L10_2 = L3_1
      if L10_2 then
        goto lbl_44
      end
    end
    L10_2 = L2_1
    ::lbl_44::
    L11_2 = L1_2.type
    L12_2 = L1_1.expedition_opponent_type
    L12_2 = L12_2.squad
    if L11_2 ~= L12_2 then
      L11_2 = L10_2
      L12_2 = L9_2
      L13_2 = {}
      L14_2 = L10_2.modify
      L15_2 = 1
      L16_2 = L9_2.hp_mod
      L14_2 = L14_2(L15_2, L16_2)
      L13_2.hp_mod = L14_2
      L14_2 = L10_2.modify
      L15_2 = 1
      L16_2 = L9_2.pd_mod
      L14_2 = L14_2(L15_2, L16_2)
      L13_2.pd_mod = L14_2
      L14_2 = L10_2.modify
      L15_2 = 1
      L16_2 = L9_2.size_mod
      L14_2 = L14_2(L15_2, L16_2)
      L13_2.size_mod = L14_2
      L13_2.is_monster = true
      L13_2.estimate_rank = true
      L13_2.estimate_skill = true
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L11_2.rank
      L9_2.rank = L12_2
      L12_2 = L11_2.gs
      L9_2.gs = L12_2
      L12_2 = L11_2.attribs
      L12_2 = L12_2.HP
      L9_2.max_hp = L12_2
      L12_2 = L1_2.type
      L13_2 = L1_1.expedition_opponent_type
      L13_2 = L13_2.pve_boss
      if L12_2 == L13_2 then
        L13_2 = A0_2
        L12_2 = A0_2.check_is_boss
        L14_2 = L11_2
        L12_2 = L12_2(L13_2, L14_2)
        L9_2.is_boss = L12_2
      end
    else
      L11_2 = L10_2
      L12_2 = L9_2
      L13_2 = {}
      L14_2 = L10_2.modify
      L15_2 = 1
      L16_2 = L9_2.hp_mod
      L14_2 = L14_2(L15_2, L16_2)
      L13_2.hp_mod = L14_2
      L14_2 = L10_2.modify
      L15_2 = 1
      L16_2 = L9_2.pd_mod
      L14_2 = L14_2(L15_2, L16_2)
      L13_2.pd_mod = L14_2
      L14_2 = L10_2.modify
      L15_2 = 1
      L16_2 = L9_2.size_mod
      L14_2 = L14_2(L15_2, L16_2)
      L13_2.size_mod = L14_2
      L13_2.estimate_rank = true
      L13_2.estimate_skill = true
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L11_2.rank
      L9_2.rank = L12_2
      L12_2 = L11_2.attribs
      L12_2 = L12_2.HP
      L9_2.max_hp = L12_2
    end
    L11_2 = L9_2.is_dead
    if not L11_2 then
      L11_2 = L9_2.hp_percent
      if L11_2 == 0 then
        L9_2.hp_percent = 100
      end
    end
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L1_2.units
    L13_2 = L9_2
    L11_2(L12_2, L13_2)
  end
  return L1_2
end

L4_1.dump = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.info
  L3_2 = A0_2.info
  L3_2 = L3_2.collected_coins
  L3_2 = L3_2 + A1_2
  L2_2.collected_coins = L3_2
end

L4_1.add_coins = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2 = L1_2.collected_coins
  return L1_2
end

L4_1.get_collected_coins = L5_1
return L4_1
