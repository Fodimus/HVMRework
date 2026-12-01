local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "model.hero"
L0_1 = L0_1(L1_1)
L1_1 = 0.5

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.is_alive
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A1_2.hp
    L5_2 = A1_2.attribs
    L5_2 = L5_2.HP
    L4_2 = L4_2 / L5_2
    L5_2 = L1_1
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
  end
  return L3_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L2_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A2_2.self_camp
  L5_2 = A1_2.self_camp
  if L4_2 == L5_2 then
    L5_2 = A1_2
    L4_2 = A1_2.check_alive_ally
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L5_2 = A1_2
      L4_2 = A1_2.do_die
      L4_2(L5_2)
    end
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.tick_time
  if L3_2 then
    L3_2 = A1_2.tick_time
    L3_2 = L3_2 + A2_2
    A1_2.tick_time = L3_2
    L3_2 = A1_2.tick_time
    L4_2 = A1_2.life_time
    if L3_2 >= L4_2 then
      A1_2.tick_time = nil
      L4_2 = A1_2
      L3_2 = A1_2.do_die
      L3_2(L4_2)
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A0_2.unit
  L5_2 = L4_2.battle
  L6_2 = L0_1.get_ideal_bot
  L7_2 = A1_2.proto
  L7_2 = L7_2.id
  L8_2 = L4_2.level
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = A1_2.proto
  L8_2 = L8_2.id
  L7_2.id = L8_2
  L8_2 = A1_2.level
  L7_2.level = L8_2
  L8_2 = A1_2.stars
  L7_2.stars = L8_2
  L8_2 = A1_2.rank
  L7_2.rank = L8_2
  L8_2 = L4_2.active_skin
  L7_2.active_skin = L8_2
  L8_2 = L6_2.equip
  L7_2.equip = L8_2
  L8_2 = L6_2.skills
  L7_2.skills = L8_2
  L8_2 = A1_2.proto
  L8_2 = L8_2.selected_at
  L7_2.selected_at = L8_2
  L8_2 = {}
  L8_2.is_monster = true
  L9_2 = A1_2.config
  L9_2 = L9_2.hp_mod
  if not L9_2 then
    L9_2 = 1
  end
  L8_2.hp_mod = L9_2
  L9_2 = A1_2.config
  L9_2 = L9_2.dps_mod
  if not L9_2 then
    L9_2 = 1
  end
  L8_2.dps_mod = L9_2
  L9_2 = Unit
  L10_2 = L9_2
  L9_2 = L9_2.get_position_near_target
  L11_2 = A1_2.position
  L12_2 = A1_2.direction
  L13_2 = A3_2
  L14_2 = 0
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  if not L9_2 then
    L10_2 = nil
    return L10_2
  end
  L10_2 = {}
  L11_2 = Defs
  L11_2 = L11_2.effects
  L11_2 = L11_2.by_name
  L11_2 = L11_2.shader_light_blue
  L10_2.def = L11_2
  L10_2.unremovable_effect = true
  L10_2.external = true
  L11_2 = Unit
  L11_2 = L11_2.create
  L12_2 = L7_2
  L13_2 = L4_2.self_camp
  L14_2 = L8_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = override_method
  L13_2 = L11_2.on_end_battle
  L14_2 = L4_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.on_end_battle = L12_2
  L12_2 = L4_2.self_camp
  L11_2.direction = L12_2
  L12_2 = override_method
  L13_2 = L11_2.handle_unit_die_event
  L14_2 = L5_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.handle_unit_die_event = L12_2
  L12_2 = override_method
  L13_2 = L11_2.update
  L14_2 = L6_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.update = L12_2
  L13_2 = L5_2
  L12_2 = L5_2.summon_unit
  L14_2 = L11_2
  L15_2 = L9_2
  L16_2 = L4_2
  L17_2 = "Idle"
  L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
  L13_2 = L11_2
  L12_2 = L11_2.add_effect
  L14_2 = L10_2
  L12_2(L13_2, L14_2)
  L11_2.life_time = A2_2
  L11_2.tick_time = 0
  L11_2.manual_skill = nil
  L13_2 = L11_2
  L12_2 = L11_2.add_must_die
  L14_2 = {}
  L14_2.caster = A0_2
  L12_2(L13_2, L14_2)
  return L11_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  A0_2.update_all_time = true
  A0_2.tick_time = 0
  L3_2 = {}
  A0_2.triggered_clones = L3_2
  L3_2 = L7_1
  L4_2 = A0_2
  L5_2 = L2_2
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L7_2 = 50
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = common
  L3_2 = L3_2.is_element_in_table
  L4_2 = L2_2.def
  L4_2 = L4_2.tags
  L5_2 = "ordu"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = L7_1
    L4_2 = A0_2
    L5_2 = L2_2
    L7_2 = A0_2
    L6_2 = A0_2.get_arg0
    L6_2 = L6_2(L7_2)
    L7_2 = -50
    L3_2(L4_2, L5_2, L6_2, L7_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.add_effect
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.HeroBabyDragon_transform_ult
  L5_2.def = L6_2
  L5_2.external = true
  L3_2(L4_2, L5_2)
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
  L5_2 = L5_2.HeroBabyDragon_transform_ult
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
L12_1 = L12_1.apply_start_change
L13_1 = L3_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.apply_start_change = L11_1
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
