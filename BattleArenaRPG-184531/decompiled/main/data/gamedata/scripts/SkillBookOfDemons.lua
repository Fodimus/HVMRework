local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = 1
L1_1 = 130

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = relic
  L2_2 = L2_2.active_in_battle
  if not L2_2 then
    L2_2 = relic
    L3_2 = L2_2
    L2_2 = L2_2.activate
    L2_2(L3_2)
    L2_2 = relic
    L2_2 = L2_2.active_in_battle
    if L2_2 then
      L2_2 = relic
      L3_2 = A1_2.unit
      L2_2.triggered_unit = L3_2
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.self_camp
  L4_2 = A2_2.self_camp
  if L3_2 ~= L4_2 then
    L3_2 = relic
    L3_2 = L3_2.skill_overloaded
    if not L3_2 then
      L3_2 = A2_2
      L4_2 = L3_2.manual_skill
      if L4_2 then
        L4_2 = L3_2.manual_skill
        L5_2 = override_method
        L6_2 = L3_2.manual_skill
        L6_2 = L6_2.finish
        L7_2 = L2_1
        L5_2 = L5_2(L6_2, L7_2)
        L4_2.finish = L5_2
        L4_2 = relic
        L4_2.skill_overloaded = true
      end
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.handle_unit_ult_casting_event
    L5_2 = L3_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.handle_unit_ult_casting_event = L3_2
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A1_2.source_relic
  L3_2 = L3_2.affected_units
  L4_2 = A1_2.unit
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.add_effect
  L4_2 = {}
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Horn_lava
  L4_2.def = L5_2
  L4_2.external = true
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A1_2.source_relic
  L3_2 = L3_2.affected_units
  L4_2 = A1_2.unit
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.unit
  L4_2 = A1_2.tick_time
  L4_2 = L4_2 + A2_2
  A1_2.tick_time = L4_2
  L4_2 = A1_2.tick_time
  L5_2 = L0_1
  if L4_2 >= L5_2 then
    L4_2 = A1_2.source_relic
    if L4_2 then
      L4_2 = A1_2.source_relic
      L5_2 = L4_2
      L4_2 = L4_2.do_damage
      L6_2 = L3_2
      L7_2 = A1_2.damage_def
      L4_2(L5_2, L6_2, L7_2)
      L4_2 = A1_2.unit
      L5_2 = L4_2
      L4_2 = L4_2.add_effect
      L6_2 = {}
      L7_2 = Defs
      L7_2 = L7_2.effects
      L7_2 = L7_2.by_name
      L7_2 = L7_2.fire_explosion_small
      L6_2.def = L7_2
      L6_2.external = true
      L4_2(L5_2, L6_2)
      L4_2 = A1_2.tick_time
      L5_2 = L0_1
      L4_2 = L4_2 - L5_2
      A1_2.tick_time = L4_2
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = A1_2.source_relic
  L3_2 = L3_2.affected_units
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A1_2.unit
    if L6_2 ~= L7_2 then
      L8_2 = L6_2
      L7_2 = L6_2.remove_buff_by_id
      L9_2 = A1_2.def
      L9_2 = L9_2.id
      L7_2(L8_2, L9_2)
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L9_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2)
  local L7_2, L8_2, L9_2, L10_2, L11_2
  L7_2 = Buff
  L7_2 = L7_2.create
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A3_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = A1_2.time
  L7_2.timer = L8_2
  L7_2.tick_time = 0
  L8_2 = {}
  L9_2 = Constants
  L9_2 = L9_2.damage_type
  L9_2 = L9_2.holy
  L8_2.damage_type = L9_2
  L8_2.field = "hp"
  L8_2.source = A3_2
  L10_2 = A0_2
  L9_2 = A0_2.get_arg0
  L9_2 = L9_2(L10_2)
  L8_2.amount = L9_2
  L7_2.damage_def = L8_2
  L8_2 = override_method
  L9_2 = L7_2.on_added
  L10_2 = A5_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_added = L8_2
  L8_2 = override_method
  L9_2 = L7_2.update
  L10_2 = A4_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.update = L8_2
  L7_2.source_relic = A0_2
  if A6_2 then
    L8_2 = override_method
    L9_2 = L7_2.on_removed
    L10_2 = A6_2
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.on_removed = L8_2
  end
  L9_2 = A2_2
  L8_2 = A2_2.add_buff
  L10_2 = L7_2
  L11_2 = A3_2
  L8_2(L9_2, L10_2, L11_2)
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = A1_2.caster
  L4_2 = A1_2.unit
  L5_2 = A1_2.tick_time
  L5_2 = L5_2 + A2_2
  A1_2.tick_time = L5_2
  L6_2 = L3_2
  L5_2 = L3_2.get_affected_camp
  L7_2 = L4_2.self_camp
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = Engine
    L11_2 = L11_2.calc_distance_linear
    L12_2 = L4_2.position
    L13_2 = L10_2.position
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L1_1
    if L11_2 <= L12_2 then
      L12_2 = common
      L12_2 = L12_2.is_element_in_table
      L13_2 = A1_2.source_relic
      L13_2 = L13_2.affected_units
      L14_2 = L10_2
      L12_2 = L12_2(L13_2, L14_2)
      if not L12_2 then
        L12_2 = common
        L12_2 = L12_2.wraptable
        L13_2 = assert
        L14_2 = A1_2.source_relic
        L14_2 = L14_2.def
        L14_2 = L14_2.skill
        L14_2 = L14_2.buff
        L13_2 = L13_2(L14_2)
        L14_2 = {}
        L15_2 = A1_2.timer
        L14_2.time = L15_2
        L14_2.not_need_mod = true
        L12_2 = L12_2(L13_2, L14_2)
        L13_2 = L9_1
        L14_2 = A1_2.source_relic
        L15_2 = L12_2
        L16_2 = L10_2
        L17_2 = L3_2
        L18_2 = L7_1
        L19_2 = L6_1
        L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
      end
    end
  end
  L6_2 = A1_2.tick_time
  L7_2 = L0_1
  if L6_2 >= L7_2 then
    L6_2 = A1_2.source_relic
    L7_2 = L6_2
    L6_2 = L6_2.do_damage
    L8_2 = A1_2.unit
    L9_2 = A1_2.damage_def
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = A1_2.unit
    L7_2 = L6_2
    L6_2 = L6_2.add_effect
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L9_2 = L9_2.Horn_lava
    L8_2.def = L9_2
    L8_2.external = true
    L6_2(L7_2, L8_2)
    L6_2 = A1_2.tick_time
    L7_2 = L0_1
    L6_2 = L6_2 - L7_2
    A1_2.tick_time = L6_2
  end
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L6_2(L7_2, L8_2)
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.unit
  L3_2 = A0_2.triggered_unit
  L4_2 = {}
  A0_2.affected_units = L4_2
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = assert
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.buff
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L6_2.not_need_mod = true
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L9_1
  L6_2 = A0_2
  L7_2 = L4_2
  L8_2 = L3_2
  L9_2 = L2_2
  L10_2 = L10_1
  L11_2 = L5_1
  L12_2 = L8_1
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
end

function L12_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.Horn_lava
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.fire_explosion_small
  L3_2(L4_2, L5_2)
end

L13_1 = relic
L14_1 = override_method
L15_1 = relic
L15_1 = L15_1.preload_resources
L16_1 = L12_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.preload_resources = L14_1
L13_1 = relic
L14_1 = override_method
L15_1 = relic
L15_1 = L15_1.apply_start_change
L16_1 = L4_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.apply_start_change = L14_1
L13_1 = relic
L14_1 = {}
L15_1 = {}
L15_1.time = 0.5
L15_1.name = "wait"
L16_1 = {}
L16_1.time = 0
L16_1.name = "activate"
L16_1.on_start = L11_1
L14_1[1] = L15_1
L14_1[2] = L16_1
L13_1.stages = L14_1
