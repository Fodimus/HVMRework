local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands.base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L2_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = false
  L4_2 = "need implement"
  L2_2(L3_2, L4_2)
end

L4_1.get_battle_hero = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = false
  L4_2 = "need implement"
  L2_2(L3_2, L4_2)
end

L4_1.get_battle_enemy = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L1_1.units
  L3_2 = L3_2.by_id
  L4_2 = A2_2.id
  L3_2 = L3_2[L4_2]
  L4_2 = nil
  L5_2 = L3_2.unit_type
  L6_2 = L3_1.unit_type
  L6_2 = L6_2.hero
  if L5_2 == L6_2 then
    L5_2 = A1_2.ds
    L5_2 = L5_2.heroes
    L6_2 = L3_2.id
    L4_2 = L5_2[L6_2]
    L5_2 = A0_2.assert
    L7_2 = L4_2
    L6_2 = L4_2.is_unlocked
    L6_2 = L6_2(L7_2)
    L7_2 = "locked hero"
    L8_2 = {}
    L9_2 = L3_2.id
    L8_2.hero_id = L9_2
    L5_2(L6_2, L7_2, L8_2)
  else
    L5_2 = L3_2.unit_type
    L6_2 = L3_1.unit_type
    L6_2 = L6_2.pet
    if L5_2 == L6_2 then
      L5_2 = A1_2.ds
      L5_2 = L5_2.pets
      L6_2 = L3_2.id
      L4_2 = L5_2[L6_2]
      L5_2 = A0_2.assert
      L7_2 = L4_2
      L6_2 = L4_2.is_unlocked
      L6_2 = L6_2(L7_2)
      L7_2 = "locked pet"
      L8_2 = {}
      L9_2 = L3_2.id
      L8_2.hero_id = L9_2
      L5_2(L6_2, L7_2, L8_2)
    else
      L5_2 = L3_2.unit_type
      L6_2 = L3_1.unit_type
      L6_2 = L6_2.titan
      if L5_2 == L6_2 then
        L5_2 = A1_2.ds
        L5_2 = L5_2.titans
        L6_2 = L3_2.id
        L4_2 = L5_2[L6_2]
        L5_2 = A0_2.assert
        L7_2 = L4_2
        L6_2 = L4_2.is_unlocked
        L6_2 = L6_2(L7_2)
        L7_2 = "locked titan"
        L8_2 = {}
        L9_2 = L3_2.id
        L8_2.hero_id = L9_2
        L5_2(L6_2, L7_2, L8_2)
      end
    end
  end
  return L4_2
end

L4_1.get_hero_model = L5_1

function L5_1(A0_2, A1_2)
end

L4_1.verify_sp_fields = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A2_2
  L3_2 = A2_2.dump
  return L3_2(L4_2)
end

L4_1.hero_dump = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = ipairs
  L3_2 = A0_2.args
  L3_2 = L3_2.log
  L3_2 = L3_2.heroes
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.assert
    L8_2 = L6_2.unit_id
    L9_2 = "unit id not defined"
    L7_2(L8_2, L9_2)
    L7_2 = A0_2.assert
    L8_2 = L1_1.units
    L8_2 = L8_2.by_id
    L9_2 = L6_2.id
    L8_2 = L8_2[L9_2]
    L9_2 = "unknown hero"
    L10_2 = {}
    L11_2 = L6_2.id
    L10_2.hero_id = L11_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L9_2 = A0_2
    L8_2 = A0_2.get_hero_model
    L10_2 = A1_2
    L11_2 = L6_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L10_2 = A0_2
    L9_2 = A0_2.hero_dump
    L11_2 = A1_2
    L12_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = L6_2.level
    if L10_2 then
      L10_2 = A0_2.assert
      L11_2 = L9_2.level
      if L11_2 then
        L11_2 = L9_2.level
        L11_2 = 0 < L11_2
      end
      L12_2 = "hero level invalid"
      L10_2(L11_2, L12_2)
    end
    L10_2 = L6_2.rank
    if L10_2 then
      L10_2 = A0_2.assert
      L11_2 = L9_2.rank
      if L11_2 then
        L11_2 = L9_2.rank
        L11_2 = 0 < L11_2
      end
      L12_2 = "hero rank invalid"
      L10_2(L11_2, L12_2)
    end
    L10_2 = L6_2.stars
    if L10_2 then
      L10_2 = A0_2.assert
      L11_2 = L9_2.stars
      if L11_2 then
        L11_2 = L9_2.stars
        L11_2 = 0 < L11_2
      end
      L12_2 = "hero stars invalid"
      L10_2(L11_2, L12_2)
    end
    L10_2 = L6_2.resonance_level
    if L10_2 then
      L10_2 = A0_2.assert
      L11_2 = L9_2.resonance_level
      if not L11_2 then
        L11_2 = 0
      end
      L12_2 = L6_2.resonance_level
      L11_2 = L11_2 == L12_2
      L12_2 = "hero resonance level invalid"
      L10_2(L11_2, L12_2)
    end
    L10_2 = L6_2.skills
    if L10_2 then
      L10_2 = ipairs
      L11_2 = L6_2.skills
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        L15_2 = A0_2.assert
        L16_2 = L9_2.skills
        L16_2 = L16_2[L13_2]
        L16_2 = L16_2 == L14_2
        L17_2 = "skill level invalid"
        L15_2(L16_2, L17_2)
      end
    end
    L10_2 = L6_2.equip
    if L10_2 then
      L10_2 = ipairs
      L11_2 = L6_2.equip
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        L15_2 = A0_2.assert
        L16_2 = L9_2.equip
        L16_2 = L16_2[L13_2]
        L16_2 = L16_2.id
        L17_2 = L14_2.id
        L16_2 = L16_2 == L17_2
        L17_2 = "equip id invalid"
        L15_2(L16_2, L17_2)
        L15_2 = A0_2.assert
        L16_2 = L9_2.equip
        L16_2 = L16_2[L13_2]
        L16_2 = L16_2.level
        L17_2 = L14_2.level
        L16_2 = L16_2 == L17_2
        L17_2 = "equip level invalid"
        L15_2(L16_2, L17_2)
      end
    end
    L11_2 = A0_2
    L10_2 = A0_2.verify_sp_fields
    L12_2 = L8_2
    L13_2 = L6_2
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = L6_2.gs
    if L10_2 then
      L11_2 = A0_2
      L10_2 = A0_2.get_battle_hero
      L12_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = math
      L11_2 = L11_2.ceil
      L12_2 = L10_2.gs
      L11_2 = L11_2(L12_2)
      L12_2 = math
      L12_2 = L12_2.abs
      L13_2 = L6_2.gs
      L13_2 = L11_2 - L13_2
      L12_2 = L12_2(L13_2)
      L13_2 = A0_2.assert
      L14_2 = L11_2 * 0.05
      L14_2 = L12_2 <= L14_2
      L15_2 = "player power invalid"
      L16_2 = {}
      L16_2.expected = L11_2
      L17_2 = L6_2.gs
      L16_2.log = L17_2
      L13_2(L14_2, L15_2, L16_2)
    end
  end
end

L4_1.verify_log_heroes = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = ipairs
  L3_2 = A0_2.args
  L3_2 = L3_2.log
  L3_2 = L3_2.enemies
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.assert
    L8_2 = L6_2.unit_id
    L9_2 = "unit id not defined"
    L7_2(L8_2, L9_2)
    L7_2 = A0_2.assert
    L8_2 = L1_1.units
    L8_2 = L8_2.by_id
    L9_2 = L6_2.id
    L8_2 = L8_2[L9_2]
    L9_2 = "unknown enemy"
    L10_2 = {}
    L11_2 = L6_2.id
    L10_2.hero_id = L11_2
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = L6_2.gs
    if L7_2 then
      L8_2 = A0_2
      L7_2 = A0_2.get_battle_enemy
      L9_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = math
      L8_2 = L8_2.ceil
      L9_2 = L7_2.gs
      L8_2 = L8_2(L9_2)
      L9_2 = math
      L9_2 = L9_2.abs
      L10_2 = L6_2.gs
      L10_2 = L8_2 - L10_2
      L9_2 = L9_2(L10_2)
      L10_2 = A0_2.assert
      L11_2 = L8_2 * 0.05
      L11_2 = L9_2 <= L11_2
      L12_2 = "enemy power invalid"
      L13_2 = {}
      L13_2.expected = L8_2
      L14_2 = L6_2.gs
      L13_2.log = L14_2
      L10_2(L11_2, L12_2, L13_2)
    end
  end
end

L4_1.verify_log_enemies = L5_1
return L4_1
