local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "model.hero"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.unit"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = L1_1.class
L5_1 = L0_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.is_dead
  if not L1_2 then
    L1_2 = 0
  end
  if L1_2 == 0 then
    L2_2 = A0_2.hp_percent
    if L2_2 ~= 0 then
      L2_2 = A0_2.hp_percent
      return L2_2
    else
      L2_2 = 100
      return L2_2
    end
  else
    L2_2 = 0
    return L2_2
  end
end

L4_1.get_hp_percent = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L1_2 = L1_2.dungeon
  L2_2 = A0_2.level
  if L2_2 ~= 0 then
    L3_2 = L1_2
    L2_2 = L1_2.get_last_oppponent
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_12
    end
  end
  L2_2 = nil
  do return L2_2 end
  ::lbl_12::
  L2_2 = L0_1.dump
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.need_reset
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L2_2.hp_percent = 100
    L2_2.mp_percent = 0
    L2_2.is_dead = false
  else
    L4_2 = A0_2.hp_percent
    L2_2.hp_percent = L4_2
    L4_2 = A0_2.mp_percent
    L2_2.mp_percent = L4_2
    L4_2 = A0_2.is_dead
    if L4_2 then
      L4_2 = A0_2.is_dead
      L4_2 = L4_2 == 1
    end
    L2_2.is_dead = L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_max_hp
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.max_hp = L4_2
  return L2_2
end

L4_1.dump = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.clear
  L2_2(L3_2)
  L2_2 = A1_2.level
  A0_2.level = L2_2
  L2_2 = A1_2.rank
  A0_2.rank = L2_2
  L2_2 = A1_2.stars
  A0_2.stars = L2_2
  L2_2 = A1_2.hp_percent
  A0_2.hp_percent = L2_2
  L2_2 = A1_2.mp_percent
  A0_2.mp_percent = L2_2
  L2_2 = A1_2.hp_percent
  if L2_2 ~= 0 then
    L2_2 = A1_2.is_dead
    if not L2_2 then
      goto lbl_20
    end
  end
  A0_2.is_dead = 1
  ::lbl_20::
  L2_2 = ipairs
  L3_2 = A1_2.equip
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = "equip"
    L8_2 = L5_2
    L9_2 = "_id"
    L7_2 = L7_2 .. L8_2 .. L9_2
    L8_2 = "equip"
    L9_2 = L5_2
    L10_2 = "_level"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L9_2 = L6_2.id
    A0_2[L7_2] = L9_2
    L9_2 = L6_2.level
    A0_2[L8_2] = L9_2
  end
end

L4_1.save = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = A1_2.level
  L2_2.level = L3_2
  L3_2 = A1_2.rank
  L2_2.rank = L3_2
  L3_2 = A1_2.stars
  L2_2.stars = L3_2
  L3_2 = A1_2.id
  L2_2.id = L3_2
  L3_2 = A1_2.equip
  L2_2.equip = L3_2
  L3_2 = A0_2.root
  L3_2 = L3_2.dungeon
  L5_2 = L3_2
  L4_2 = L3_2.get_last_oppponent
  L4_2 = L4_2(L5_2)
  L5_2 = false
  L6_2 = pairs
  L7_2 = L4_2.mobs
  L7_2 = L7_2.by_id
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.id
    L12_2 = A0_2.def
    L12_2 = L12_2.id
    if L11_2 == L12_2 then
      L11_2 = L10_2.is_boss
      L5_2 = L11_2 or L5_2
      if L11_2 then
        L12_2 = L3_2
        L11_2 = L3_2.is_boss_battle
        L11_2 = L11_2(L12_2)
        L5_2 = L11_2
      end
      break
    end
  end
  L6_2 = nil
  if L5_2 then
    L8_2 = L3_2
    L7_2 = L3_2.get_boss_config
    L7_2 = L7_2(L8_2)
    L6_2 = L7_2
  else
    L8_2 = L3_2
    L7_2 = L3_2.get_bot_config
    L7_2 = L7_2(L8_2)
    L6_2 = L7_2
  end
  L7_2 = L2_1
  L8_2 = L2_2
  L9_2 = {}
  L10_2 = L6_2.hp_mod
  L9_2.hp_mod = L10_2
  L10_2 = L6_2.pd_mod
  L9_2.pd_mod = L10_2
  L9_2.is_monster = true
  L9_2.estimate_rank = false
  L9_2.estimate_skill = true
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2.attribs
  L8_2 = L8_2.HP
  return L8_2
end

L4_1.get_max_hp = L5_1

function L5_1(A0_2)
  local L1_2
  A0_2.is_dead = 0
  A0_2.hp_percent = 100
  A0_2.mp_percent = 0
end

L4_1.revival = L5_1
return L4_1
