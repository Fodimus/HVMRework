local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = 0.75
L1_1 = 10
L2_1 = 5
L3_1 = 200

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.unit
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = {}
  L5_2 = Constants
  L5_2 = L5_2.damage_type
  L5_2 = L5_2.holy
  L4_2.damage_type = L5_2
  L4_2.field = "hp"
  L4_2.source = L2_2
  L4_2.amount = A1_2
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = Engine
    L10_2 = L10_2.calc_distance_linear
    L11_2 = L9_2.position
    L12_2 = L2_2.position
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L3_1
    if L10_2 <= L11_2 then
      L12_2 = A0_2
      L11_2 = A0_2.do_damage
      L13_2 = L9_2
      L14_2 = L4_2
      L11_2(L12_2, L13_2, L14_2)
    end
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = L0_1
  if L4_2 <= L5_2 then
    L5_2 = relic
    L5_2 = L5_2.active_in_battle
    if not L5_2 then
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
  end
  return L3_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L5_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.think_time
  L3_2 = L3_2 + A2_2
  A1_2.think_time = L3_2
  L3_2 = A1_2.think_time
  if 1 <= L3_2 then
    L3_2 = A1_2.damage_list
    L4_2 = A1_2.counter
    L5_2 = A1_2.damage
    L3_2[L4_2] = L5_2
    L3_2 = math
    L3_2 = L3_2.fmod
    L4_2 = A1_2.counter
    L4_2 = L4_2 + 1
    L5_2 = L2_1
    L3_2 = L3_2(L4_2, L5_2)
    A1_2.counter = L3_2
    A1_2.damage = 0
    L3_2 = A1_2.think_time
    L3_2 = L3_2 - 1
    A1_2.think_time = L3_2
  end
  L3_2 = A1_2.active_in_battle
  if L3_2 then
    L3_2 = A1_2.triggered_tick_time
    L3_2 = L3_2 + A2_2
    A1_2.triggered_tick_time = L3_2
    L3_2 = A1_2.triggered_tick_time
    L4_2 = L1_1
    if L3_2 >= L4_2 then
      L3_2 = A1_2.damage
      L4_2 = pairs
      L5_2 = A1_2.damage_list
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L3_2 = L3_2 + L8_2
      end
      if 0 < L3_2 then
        L4_2 = L4_1
        L5_2 = A1_2
        L6_2 = L3_2
        L4_2(L5_2, L6_2)
        L4_2 = A1_2.unit
        L5_2 = L4_2
        L4_2 = L4_2.add_effect
        L6_2 = {}
        L7_2 = Defs
        L7_2 = L7_2.effects
        L7_2 = L7_2.by_name
        L7_2 = L7_2.HeroDemonRobot_Sp3_Explosion
        L6_2.def = L7_2
        L6_2.external = true
        L4_2(L5_2, L6_2)
      end
      A1_2.damage = 0
      L4_2 = A1_2.triggered_tick_time
      L5_2 = L1_1
      L4_2 = L4_2 - L5_2
      A1_2.triggered_tick_time = L4_2
    end
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2.damage
  L4_2 = L4_2 + A2_2
  A1_2.damage = L4_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A0_2.damage
  L4_2 = pairs
  L5_2 = A0_2.damage_list
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L3_2 = L3_2 + L8_2
  end
  L4_2 = L4_1
  L5_2 = A0_2
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = L2_2
  L4_2 = L2_2.add_effect
  L6_2 = {}
  L7_2 = Defs
  L7_2 = L7_2.effects
  L7_2 = L7_2.by_name
  L7_2 = L7_2.HeroDemonRobot_Sp3_Explosion
  L6_2.def = L7_2
  L6_2.external = true
  L4_2(L5_2, L6_2)
  A0_2.damage = 0
  L4_2 = {}
  A0_2.damage_list = L4_2
end

function L10_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroDemonRobot_Sp3_Explosion
  L3_2(L4_2, L5_2)
end

L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.preload_resources
L14_1 = L10_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.preload_resources = L12_1
L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.apply_start_change
L14_1 = L6_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.apply_start_change = L12_1
L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.update
L14_1 = L7_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.update = L12_1
L11_1 = relic
L11_1.think_time = 0
L11_1 = relic
L11_1.triggered_tick_time = 0
L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.on_hp_damaged
L14_1 = L8_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.on_hp_damaged = L12_1
L11_1 = relic
L11_1.update_all_time = true
L11_1 = relic
L11_1.damage = 0
L11_1 = relic
L12_1 = {}
L11_1.damage_list = L12_1
L11_1 = relic
L11_1.counter = 0
L11_1 = relic
L12_1 = {}
L13_1 = {}
L13_1.time = 0.5
L13_1.name = "wait"
L14_1 = {}
L14_1.time = 0
L14_1.name = "apply"
L14_1.on_start = L9_1
L12_1[1] = L13_1
L12_1[2] = L14_1
L11_1.stages = L12_1
