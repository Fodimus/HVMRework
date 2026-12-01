local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.unit"
L1_1 = L1_1(L2_1)
L2_1 = {}

function L3_1(A0_2)
  local L1_2
  L1_2 = 0
  return L1_2
end

L2_1.get_team_exp_reward = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.energy_cost
  return L1_2
end

L2_1.get_energy_cost = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.heroes_exp
  if not L1_2 then
    L1_2 = 0
  end
  return L1_2
end

L2_1.get_hero_exp_reward = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.def
  L2_2 = L1_2.waves
  L3_2 = L1_2.waves
  L3_2 = #L3_2
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.boss_position
  if not L3_2 or L3_2 == 0 then
    L4_2 = 100
    return L4_2
  end
  L4_2 = L2_2.monsters
  L4_2 = L4_2[L3_2]
  if not L4_2 then
    L5_2 = 100
    return L5_2
  end
  L5_2 = {}
  L5_2.is_monster = true
  L5_2.is_boss = true
  L6_2 = L1_1.modify
  L7_2 = 1
  L8_2 = L4_2.hp_mod
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.hp_mod = L6_2
  L6_2 = L1_1.modify
  L7_2 = 1
  L8_2 = L4_2.pd_mod
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.pd_mod = L6_2
  L6_2 = L1_1.modify
  L7_2 = 1
  L8_2 = L4_2.size_mod
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.size_mod = L6_2
  L5_2.estimate_rank = true
  L5_2.estimate_skill = true
  L6_2 = {}
  L7_2 = L4_2.id
  L6_2.id = L7_2
  L7_2 = L4_2.level
  L6_2.level = L7_2
  L7_2 = L4_2.stars
  L6_2.stars = L7_2
  L7_2 = L1_1
  L8_2 = L6_2
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = math
  L8_2 = L8_2.ceil
  L9_2 = L7_2.attribs
  L9_2 = L9_2.HP
  return L8_2(L9_2)
end

L2_1.get_boss_health = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_boss_health
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.def
  L2_2 = L2_2.boss_money
  if not L2_2 then
    L2_2 = 1
  end
  L1_2 = L1_2 * L2_2
  return L1_2
end

L2_1.get_boss_money = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A3_2.is_dead
  if L4_2 then
    L5_2 = "w"
    L6_2 = A1_2
    L7_2 = "m"
    L8_2 = A2_2
    L9_2 = "mp_percent"
    L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
    A0_2[L5_2] = 0
    L5_2 = "w"
    L6_2 = A1_2
    L7_2 = "m"
    L8_2 = A2_2
    L9_2 = "hp_percent"
    L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
    A0_2[L5_2] = 0
    L5_2 = "w"
    L6_2 = A1_2
    L7_2 = "m"
    L8_2 = A2_2
    L9_2 = "is_dead"
    L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
    A0_2[L5_2] = 1
  else
    L5_2 = "w"
    L6_2 = A1_2
    L7_2 = "m"
    L8_2 = A2_2
    L9_2 = "mp_percent"
    L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
    L6_2 = A3_2.mp_percent
    if not L6_2 then
      L6_2 = 0
    end
    A0_2[L5_2] = L6_2
    L5_2 = "w"
    L6_2 = A1_2
    L7_2 = "m"
    L8_2 = A2_2
    L9_2 = "hp_percent"
    L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
    L6_2 = A3_2.hp_percent
    if not L6_2 then
      L6_2 = 0
    end
    A0_2[L5_2] = L6_2
    L5_2 = "w"
    L6_2 = A1_2
    L7_2 = "m"
    L8_2 = A2_2
    L9_2 = "is_dead"
    L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
    A0_2[L5_2] = 0
  end
end

L2_1.set_monster_progress = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2.def
  L4_2 = L4_2.waves
  L4_2 = L4_2[A1_2]
  L4_2 = L4_2.monsters
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L2_2
    L10_2 = {}
    L10_2.def = L7_2
    L10_2.idx = L6_2
    L11_2 = "w"
    L12_2 = A1_2
    L13_2 = "m"
    L14_2 = L6_2
    L15_2 = "is_dead"
    L11_2 = L11_2 .. L12_2 .. L13_2 .. L14_2 .. L15_2
    L11_2 = A0_2[L11_2]
    L11_2 = L11_2 ~= 0
    L10_2.is_dead = L11_2
    L11_2 = "w"
    L12_2 = A1_2
    L13_2 = "m"
    L14_2 = L6_2
    L15_2 = "mp_percent"
    L11_2 = L11_2 .. L12_2 .. L13_2 .. L14_2 .. L15_2
    L11_2 = A0_2[L11_2]
    L10_2.mp_percent = L11_2
    L11_2 = "w"
    L12_2 = A1_2
    L13_2 = "m"
    L14_2 = L6_2
    L15_2 = "hp_percent"
    L11_2 = L11_2 .. L12_2 .. L13_2 .. L14_2 .. L15_2
    L11_2 = A0_2[L11_2]
    L10_2.hp_percent = L11_2
    L8_2(L9_2, L10_2)
  end
  return L2_2
end

L2_1.get_wave_monsters = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = A0_2.wave
  L2_2 = L0_1.boss_battles
  L2_2 = L2_2.by_id
  L3_2 = A0_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L2_2.waves
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    if L7_2 == L1_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L3_2
      L12_2 = A0_2
      L11_2 = A0_2.get_wave_monsters
      L13_2 = L1_2
      L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L11_2(L12_2, L13_2)
      L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    else
      L9_2 = {}
      L10_2 = ipairs
      L11_2 = L8_2.monsters
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        L15_2 = table
        L15_2 = L15_2.insert
        L16_2 = L9_2
        L17_2 = {}
        L17_2.def = L14_2
        L17_2.idx = L13_2
        L18_2 = L7_2 < L1_2
        L17_2.is_dead = L18_2
        L17_2.mp_percent = 0
        L17_2.hp_percent = 100
        L15_2(L16_2, L17_2)
      end
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L3_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  return L3_2
end

L2_1.get_monsters = L3_1
return L2_1
