local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = L1_2
  L2_2 = L1_2.add_effect
  L4_2 = {}
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.DarknessShine
  L4_2.def = L5_2
  L4_2.external = true
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.search_all_targets
  L4_2 = L1_2.opp_camp
  L5_2 = {}
  L5_2.enchanted = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = Engine
    L8_2 = L8_2.calc_distance_sq
    L9_2 = L7_2.position
    L10_2 = L1_2.position
    L8_2 = L8_2(L9_2, L10_2)
    L8_2 = L8_2 ^ 0.5
    L9_2 = A0_2.def
    L9_2 = L9_2.skill
    L9_2 = L9_2.script_args
    L9_2 = L9_2[3]
    if L8_2 < L9_2 then
      L9_2 = {}
      L10_2 = Constants
      L10_2 = L10_2.damage_type
      L10_2 = L10_2.holy
      L9_2.damage_type = L10_2
      L9_2.field = "hp"
      L9_2.source = L1_2
      L11_2 = A0_2
      L10_2 = A0_2.get_arg0
      L10_2 = L10_2(L11_2)
      L9_2.amount = L10_2
      L11_2 = A0_2
      L10_2 = A0_2.do_damage
      L12_2 = L7_2
      L13_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      if L10_2 then
        L11_2 = {}
        L12_2 = Constants
        L12_2 = L12_2.damage_type
        L12_2 = L12_2.holy
        L11_2.damage_type = L12_2
        L11_2.field = "mp"
        L11_2.source = L1_2
        L12_2 = A0_2.def
        L12_2 = L12_2.skill
        L12_2 = L12_2.script_args
        L12_2 = L12_2[4]
        L11_2.amount = L12_2
        L9_2 = L11_2
        L12_2 = A0_2
        L11_2 = A0_2.do_damage
        L13_2 = L7_2
        L14_2 = L9_2
        L11_2(L12_2, L13_2, L14_2)
      end
    end
  end
end

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2.active_in_battle
  if not L4_2 then
    L4_2 = A1_2.activation_ready
    if L4_2 then
      L5_2 = A1_2
      L4_2 = A1_2.activate
      L4_2(L5_2)
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = A1_2.battle_initial_time
  if not L4_2 then
    L4_2 = L3_2.time
    L4_2 = L4_2 + A2_2
    A1_2.battle_initial_time = L4_2
  end
  L4_2 = A1_2.battle_initial_time
  L5_2 = L3_2.time
  L4_2 = L4_2 - L5_2
  L5_2 = A1_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L5_2 = L4_2 > L5_2
  A1_2.activation_ready = L5_2
  L5_2 = A1_2.active_in_battle
  if L5_2 then
    L5_2 = A1_2.tick_time
    if L5_2 then
      L5_2 = A1_2.tick_time
      L5_2 = L5_2 + A2_2
      A1_2.tick_time = L5_2
      L5_2 = A1_2.tick_time
      L6_2 = A1_2.def
      L6_2 = L6_2.skill
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      if L5_2 >= L6_2 then
        L5_2 = A1_2.triggered_counter
        if 3 <= L5_2 then
          A1_2.update_all_time = false
          return
        end
        L5_2 = L0_1
        L6_2 = A1_2
        L5_2(L6_2)
        L5_2 = A1_2.tick_time
        L6_2 = A1_2.def
        L6_2 = L6_2.skill
        L6_2 = L6_2.script_args
        L6_2 = L6_2[1]
        L5_2 = L5_2 - L6_2
        A1_2.tick_time = L5_2
        L5_2 = A1_2.triggered_counter
        L5_2 = L5_2 + 1
        A1_2.triggered_counter = L5_2
      end
    end
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L0_1
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.triggered_counter = 1
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.DarknessShine
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.preload_resources
L8_1 = L4_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.preload_resources = L6_1
L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.on_hp_damaged
L8_1 = L1_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.on_hp_damaged = L6_1
L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.update
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.update = L6_1
L5_1 = relic
L5_1.tick_time = 0
L5_1 = relic
L5_1.triggered_counter = 0
L5_1 = relic
L5_1.update_all_time = true
L5_1 = relic
L6_1 = {}
L7_1 = {}
L7_1.time = 0.5
L7_1.name = "wait"
L8_1 = {}
L8_1.time = 0
L8_1.name = "activate"
L8_1.on_start = L3_1
L6_1[1] = L7_1
L6_1[2] = L8_1
L5_1.stages = L6_1
