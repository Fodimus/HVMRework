local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.random"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.unit_utils"
L3_1 = L3_1(L4_1)
L4_1 = {}

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_squad
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.clear
  L2_2(L3_2)
  L2_2 = #L1_2
  if L2_2 == 1 then
    L2_2 = A0_2.state
    L3_2 = tonumber
    L4_2 = L1_2[1]
    L3_2 = L3_2(L4_2)
    L2_2.old = L3_2
  else
    L2_2 = #L1_2
    if 1 < L2_2 then
      L2_2 = A0_2.state
      L3_2 = table
      L3_2 = L3_2.concat
      L4_2 = L1_2
      L5_2 = ";"
      L3_2 = L3_2(L4_2, L5_2)
      L2_2.old = L3_2
    end
  end
end

L4_1.do_reset = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = A0_2.state
  L2_2 = L2_2.old
  L3_2 = type
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if L3_2 == "number" then
    if L2_2 ~= 0 then
      L1_2[1] = L2_2
    end
  else
    L3_2 = string
    L3_2 = L3_2.gmatch
    L4_2 = tostring
    L5_2 = L2_2
    L4_2 = L4_2(L5_2)
    L5_2 = "([^;]+)"
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L1_2
      L9_2 = tonumber
      L10_2 = L6_2
      L9_2, L10_2 = L9_2(L10_2)
      L7_2(L8_2, L9_2, L10_2)
    end
  end
  return L1_2
end

L4_1.get_old_squad = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L1_2 = A0_2.get_squad
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = A0_2.root
  L3_2 = L3_2.hero_event_mercenary
  L4_2 = L3_2
  L3_2 = L3_2.dump_all
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.is_used
    if L10_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L4_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.is_used
    if L10_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L4_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  return L4_2
end

L4_1.get_used_squad = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.extra_fields
    L8_2 = L8_2[L6_2]
    if not L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.dump
      L8_2 = L8_2(L9_2)
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L1_2
      L11_2 = L8_2.id
      L9_2(L10_2, L11_2)
    end
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L1_2
  L3_2(L4_2)
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.id
    L3_3 = A1_3.id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = L1_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L4_1.get_squad = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = A2_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L1_1.units
    L11_2 = L11_2.by_id
    L12_2 = L10_2.id
    L11_2 = L11_2[L12_2]
    if not L11_2 then
      L12_2 = A3_2
      L13_2 = "invalid unit "
      L14_2 = L10_2.id
      L13_2 = L13_2 .. L14_2
      L12_2(L13_2)
    end
    L12_2 = L3_1.get_unit_model
    L13_2 = A1_2.ds
    L14_2 = L10_2.id
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = L12_2.level
    if L13_2 == 0 then
      L13_2 = A3_2
      L14_2 = "unit is locked "
      L15_2 = L10_2.id
      L14_2 = L14_2 .. L15_2
      L13_2(L14_2)
    end
    L13_2 = L10_2.id
    L13_2 = L5_2[L13_2]
    if L13_2 then
      L13_2 = A3_2
      L14_2 = "dublicated unit "
      L15_2 = L10_2.id
      L14_2 = L14_2 .. L15_2
      L13_2(L14_2)
    end
    L13_2 = L10_2.id
    L5_2[L13_2] = true
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = L4_2
    L15_2 = L10_2.id
    L13_2(L14_2, L15_2)
    L13_2 = L10_2.id
    L13_2 = A0_2[L13_2]
    L13_2.hp_percent = 100
    L15_2 = L13_2
    L14_2 = L13_2.set_used
    L14_2(L15_2)
  end
end

L4_1.set_squad = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = 0
  L2_2 = 0
  L4_2 = A0_2
  L3_2 = A0_2.get_squad
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.level
    L1_2 = L1_2 + L10_2
    L2_2 = L2_2 + 1
  end
  if 0 < L2_2 and 0 < L1_2 then
    L5_2 = math
    L5_2 = L5_2.ceil
    L6_2 = L1_2 / L2_2
    return L5_2(L6_2)
  else
    L5_2 = 1
    return L5_2
  end
end

L4_1.get_squad_level = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.hero_event_mercenary
  L4_2 = ipairs
  L5_2 = A2_2.heroes
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.type
    L10_2 = L0_1.unit_type
    L10_2 = L10_2.mercenary
    if L9_2 == L10_2 then
      L9_2 = L8_2.id
      L9_2 = L3_2[L9_2]
      L11_2 = L9_2
      L10_2 = L9_2.save_state
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
    else
      L9_2 = L8_2.id
      L9_2 = A0_2[L9_2]
      L11_2 = L9_2
      L10_2 = L9_2.save_state
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
    end
  end
end

L4_1.save_units_state = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = {}
  L5_2 = nil
  L7_2 = A0_2
  L6_2 = A0_2.get_squad
  L6_2, L7_2 = L6_2(L7_2)
  L8_2 = ipairs
  L9_2 = L7_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L1_1.units
    L13_2 = L13_2.by_id
    L14_2 = L12_2.id
    L13_2 = L13_2[L14_2]
    L14_2 = L13_2.unit_type
    L15_2 = L0_1.unit_type
    L15_2 = L15_2.pet
    if L14_2 == L15_2 then
      L5_2 = L12_2
    else
      L14_2 = L12_2.is_dead
      if L14_2 then
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L4_2
        L16_2 = L12_2.id
        L16_2 = A0_2[L16_2]
        L14_2(L15_2, L16_2)
      end
    end
  end
  L8_2 = L4_2[1]
  if not L8_2 then
    L8_2 = A1_2.ds
    L8_2 = L8_2.hero_event_mercenary
    L9_2 = A1_2.ds
    L9_2 = L9_2.hero_event_mercenary
    L10_2 = L9_2
    L9_2 = L9_2.dump_all
    L9_2 = L9_2(L10_2)
    L10_2 = ipairs
    L11_2 = L9_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L14_2.is_dead
      if L15_2 then
        L15_2 = table
        L15_2 = L15_2.insert
        L16_2 = L4_2
        L17_2 = L14_2.id
        L17_2 = L8_2[L17_2]
        L15_2(L16_2, L17_2)
      end
    end
  end
  L8_2 = L4_2[1]
  if L8_2 then
    L8_2 = A1_2.ds
    L8_2 = L8_2.hero_event_enemy_map
    L8_2 = L8_2.state
    L8_2 = L8_2.generate_seed
    L9_2 = #L4_2
    L9_2 = L9_2 * 100500
    L8_2 = L8_2 + L9_2
    L9_2 = L2_1
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    L11_2 = L9_2
    L10_2 = L9_2.random_element
    L12_2 = L4_2
    L10_2 = L10_2(L11_2, L12_2)
    L12_2 = L10_2
    L11_2 = L10_2.do_reborn
    L11_2(L12_2)
    if L5_2 then
      L11_2 = L5_2.is_dead
      if L11_2 then
        L11_2 = L5_2.id
        L10_2 = A0_2[L11_2]
        L12_2 = L10_2
        L11_2 = L10_2.do_reborn
        L11_2(L12_2)
      end
    end
  end
end

L4_1.apply_recover_buff_reborn = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = pairs
  L5_2 = A0_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.extra_fields
    L9_2 = L9_2[L7_2]
    if not L9_2 then
      L10_2 = L8_2
      L9_2 = L8_2.do_energy
      L11_2 = A2_2.arg
      L9_2(L10_2, L11_2)
    end
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.hero_event_mercenary
  L5_2 = pairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L9_2
    L10_2 = L9_2.do_energy
    L12_2 = A2_2.arg
    L10_2(L11_2, L12_2)
  end
end

L4_1.apply_recover_buff_energy = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = pairs
  L5_2 = A0_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.extra_fields
    L9_2 = L9_2[L7_2]
    if not L9_2 then
      L10_2 = L8_2
      L9_2 = L8_2.do_health
      L11_2 = A2_2.arg
      L9_2(L10_2, L11_2)
    end
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.hero_event_mercenary
  L5_2 = pairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L9_2
    L10_2 = L9_2.do_health
    L12_2 = A2_2.arg
    L10_2(L11_2, L12_2)
  end
end

L4_1.apply_recover_buff_health = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.hero_event_enemy_map
  L5_2 = L4_2
  L4_2 = L4_2.get_protect
  L4_2 = L4_2(L5_2)
  if 0 < L4_2 then
    L5_2 = A3_2.throw
    L6_2 = "cant have more protect"
    L5_2(L6_2)
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.hero_event_enemy_map
  L6_2 = L5_2
  L5_2 = L5_2.add_protect
  L5_2(L6_2)
end

L4_1.apply_recover_buff_protect = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.actions
  L4_2 = L4_2.hero_event
  L5_2 = L4_2
  L4_2 = L4_2.get_modifier
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = 1
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.add_he_coins
  L7_2 = A2_2.arg
  L7_2 = L7_2 * L4_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = {}
  L6_2 = L0_1.reward_type
  L6_2 = L6_2.he_coins
  L5_2.type = L6_2
  L6_2 = A2_2.arg
  L6_2 = L6_2 * L4_2
  L5_2.amount = L6_2
  A3_2.add_he_coins = L5_2
end

L4_1.apply_recover_buff_he_coins = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L1_2 = A0_2.get_squad
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = A0_2.root
  L3_2 = L3_2.hero_event_mercenary
  L4_2 = L3_2
  L3_2 = L3_2.dump_all
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.is_used
    if not L10_2 then
      L10_2 = L9_2.is_dead
      if not L10_2 then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L4_2
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      end
    end
  end
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.is_used
    if not L10_2 then
      L10_2 = L9_2.is_dead
      if not L10_2 then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L4_2
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      end
    end
  end
  return L4_2
end

L4_1.get_unused_ally = L5_1
return L4_1
