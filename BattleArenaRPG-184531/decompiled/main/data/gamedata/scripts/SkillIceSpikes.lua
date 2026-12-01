local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = 45
L2_1 = 1.3

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2.tick
  L5_2 = L3_2.tick_interval
  L4_2 = L4_2 * L5_2
  L5_2 = L1_1
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2.search_all_targets
  L3_2 = A0_2.unit
  L3_2 = L3_2.opp_camp
  L4_2 = {}
  L4_2.enchanted = true
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L2_2 = {}
  L3_2 = {}
  A0_2.units_to_stone_trap = L3_2
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = false
    L9_2 = L7_2.buff_effects
    L9_2 = L9_2.imprisonment
    if not L9_2 then
      L10_2 = L7_2
      L9_2 = L7_2.is_hexed
      L9_2 = L9_2(L10_2)
      if not L9_2 then
        goto lbl_24
      end
    end
    L8_2 = true
    ::lbl_24::
    if not L8_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = L7_2
      L9_2(L10_2, L11_2)
    end
  end
  L3_2 = 1
  L4_2 = 5
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L8_2 = A0_2
    L7_2 = A0_2.get_random_target
    L9_2 = L2_2
    L7_2, L8_2 = L7_2(L8_2, L9_2)
    if not L7_2 then
      return
    end
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A0_2.units_to_stone_trap
    L11_2 = L7_2
    L9_2(L10_2, L11_2)
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  A1_2.target = nil
  L2_2 = A1_2.targets
  while L2_2 do
    L3_2 = #L2_2
    if not (0 < L3_2) then
      break
    end
    L3_2 = L2_2[1]
    L5_2 = L3_2
    L4_2 = L3_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      A1_2.target = L3_2
      L4_2 = table
      L4_2 = L4_2.remove
      L5_2 = L2_2
      L6_2 = 1
      L4_2(L5_2, L6_2)
      return
    else
      L4_2 = table
      L4_2 = L4_2.remove
      L5_2 = L2_2
      L6_2 = 1
      L4_2(L5_2, L6_2)
    end
  end
  if L2_2 then
    L3_2 = #L2_2
    if L3_2 ~= 0 then
      goto lbl_34
    end
  end
  L4_2 = A1_2
  L3_2 = A1_2.terminate
  L3_2(L4_2)
  ::lbl_34::
end

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = ipairs
  L2_2 = A0_2.buff_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.def
    L6_2 = L6_2.id
    if L6_2 == 4022 then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A2_2
    L4_2 = A2_2.take_damage
    L6_2 = A1_2.damage
    L4_2(L5_2, L6_2)
    L4_2 = A1_2.buff_def
    if L4_2 then
      L4_2 = Buff
      L4_2 = L4_2.create
      L5_2 = A1_2.buff_def
      L6_2 = A2_2
      L7_2 = A1_2.unit
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L6_2 = A2_2
      L5_2 = A2_2.add_buff
      L7_2 = L4_2
      L8_2 = A1_2.unit
      L5_2(L6_2, L7_2, L8_2)
      L5_2 = L6_1
      L6_2 = A2_2
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L6_2 = L2_1
        A1_2.interval = L6_2
      end
    else
      L5_2 = A1_2
      L4_2 = A1_2.terminate
      L4_2(L5_2)
    end
  else
    L4_2 = L2_1
    A1_2.interval = L4_2
  end
  L5_2 = A1_2
  L4_2 = A1_2.select_target
  L4_2(L5_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = L4_1
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = A0_2.units_to_stone_trap
  L2_2 = #L2_2
  if 0 < L2_2 then
    L2_2 = {}
    L3_2 = A0_2.unit
    L3_2 = L3_2.opp_camp
    L2_2.affected_camp = L3_2
    L2_2.interval = 0
    L2_2.time = 7
    L3_2 = {}
    L4_2 = 0
    L5_2 = 0
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L2_2.position = L3_2
    L3_2 = {}
    L4_2 = Constants
    L4_2 = L4_2.damage_type
    L4_2 = L4_2.magic
    L3_2.damage_type = L4_2
    L3_2.field = "hp"
    L4_2 = A0_2.unit
    L3_2.source = L4_2
    L5_2 = A0_2
    L4_2 = A0_2.get_arg0
    L4_2 = L4_2(L5_2)
    L3_2.amount = L4_2
    L4_2 = {}
    L4_2.start_damage = 1
    L4_2.damage = L3_2
    L5_2 = A0_2.units_to_stone_trap
    L4_2.targets = L5_2
    L5_2 = A0_2.def
    L5_2 = L5_2.skill
    L5_2 = L5_2.buff
    L4_2.buff_def = L5_2
    L5_2 = L0_1.create
    L6_2 = A0_2.unit
    L7_2 = L2_2
    L8_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L6_2 = override_method
    L7_2 = L5_2.take_effect_on
    L8_2 = L7_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.take_effect_on = L6_2
    L6_2 = override_method
    L7_2 = L5_2.select_target
    L8_2 = L5_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.select_target = L6_2
    L7_2 = L5_2
    L6_2 = L5_2.select_target
    L6_2(L7_2)
    L6_2 = A0_2.unit
    L6_2 = L6_2.battle
    L7_2 = L6_2
    L6_2 = L6_2.add_area
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Ice_pin_stun
  L3_2(L4_2, L5_2)
end

L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.preload_resources
L13_1 = L9_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.preload_resources = L11_1
L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.update
L13_1 = L3_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.update = L11_1
L10_1 = relic
L10_1.update_all_time = true
L10_1 = relic
L11_1 = {}
L12_1 = {}
L12_1.time = 0.5
L12_1.name = "wait"
L13_1 = {}
L13_1.time = 0
L13_1.name = "activate"
L13_1.on_start = L8_1
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.stages = L11_1
