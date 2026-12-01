local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "model.hero"
L0_1 = L0_1(L1_1)
L1_1 = 454

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = relic
  L5_2 = L5_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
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

function L4_1(A0_2, A1_2, A2_2, A3_2)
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
      L6_2 = A1_2
      L5_2 = A1_2.do_die
      L5_2(L6_2)
    end
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2.battle
  L4_2 = L0_1.get_ideal_bot
  L5_2 = A1_2.proto
  L5_2 = L5_2.id
  L6_2 = A1_2.level
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = A1_2.proto
  L6_2 = L6_2.id
  L5_2.id = L6_2
  L6_2 = A1_2.level
  L5_2.level = L6_2
  L6_2 = A1_2.stars
  L5_2.stars = L6_2
  L6_2 = A1_2.rank
  L5_2.rank = L6_2
  L6_2 = A1_2.active_skin
  L5_2.active_skin = L6_2
  L6_2 = L4_2.equip
  L5_2.equip = L6_2
  L6_2 = L4_2.skills
  L5_2.skills = L6_2
  L6_2 = A1_2.proto
  L6_2 = L6_2.selected_at
  L5_2.selected_at = L6_2
  L6_2 = {}
  L6_2.is_monster = true
  L7_2 = A1_2.config
  L7_2 = L7_2.hp_mod
  if not L7_2 then
    L7_2 = 1
  end
  L6_2.hp_mod = L7_2
  L7_2 = A1_2.config
  L7_2 = L7_2.dps_mod
  if not L7_2 then
    L7_2 = 1
  end
  L6_2.dps_mod = L7_2
  L7_2 = Unit
  L8_2 = L7_2
  L7_2 = L7_2.get_position_near_target
  L9_2 = A1_2.position
  L10_2 = A1_2.direction
  L11_2 = 70
  L12_2 = 0
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  if not L7_2 then
    L8_2 = nil
    return L8_2
  end
  L8_2 = {}
  L9_2 = Defs
  L9_2 = L9_2.effects
  L9_2 = L9_2.by_name
  L9_2 = L9_2.shader_green
  L8_2.def = L9_2
  L8_2.unremovable_effect = true
  L8_2.external = true
  L9_2 = Unit
  L9_2 = L9_2.create
  L10_2 = L5_2
  L11_2 = A0_2.self_camp
  L12_2 = L6_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = override_method
  L11_2 = L9_2.on_end_battle
  L12_2 = L5_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.on_end_battle = L10_2
  L10_2 = A0_2.self_camp
  L9_2.direction = L10_2
  L10_2 = override_method
  L11_2 = L9_2.handle_unit_die_event
  L12_2 = L4_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.handle_unit_die_event = L10_2
  L11_2 = A2_2
  L10_2 = A2_2.get_arg0
  L10_2 = L10_2(L11_2)
  L9_2.timer = L10_2
  L9_2.manual_skill = nil
  L11_2 = L3_2
  L10_2 = L3_2.summon_unit
  L12_2 = L9_2
  L13_2 = L7_2
  L14_2 = A0_2
  L15_2 = "Idle"
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  L11_2 = L9_2
  L10_2 = L9_2.add_effect
  L12_2 = {}
  L13_2 = Defs
  L13_2 = L13_2.effects
  L13_2 = L13_2.by_name
  L13_2 = L13_2.HeroBard_heroic_2_sp3_goal
  L12_2.def = L13_2
  L10_2(L11_2, L12_2)
  L11_2 = L9_2
  L10_2 = L9_2.add_effect
  L12_2 = L8_2
  L10_2(L11_2, L12_2)
  L10_2 = common
  L10_2 = L10_2.wraptable
  L11_2 = Defs
  L11_2 = L11_2.buffs
  L11_2 = L11_2.by_id
  L12_2 = L1_1
  L11_2 = L11_2[L12_2]
  L12_2 = {}
  L14_2 = A2_2
  L13_2 = A2_2.get_arg0
  L13_2 = L13_2(L14_2)
  L12_2.time = L13_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = Buff
  L11_2 = L11_2.create
  L12_2 = L10_2
  L13_2 = L9_2
  L14_2 = A0_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L13_2 = L9_2
  L12_2 = L9_2.add_buff
  L14_2 = L11_2
  L15_2 = A0_2
  L12_2(L13_2, L14_2, L15_2)
  L13_2 = L9_2
  L12_2 = L9_2.add_must_die
  L14_2 = {}
  L14_2.caster = A2_2
  L12_2(L13_2, L14_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.unit
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.self_camp
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = true
  L6_2.is_boss = true
  L7_2 = Constants
  L7_2 = L7_2.unit_type
  L7_2 = L7_2.hero
  L6_2.unit_type = L7_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_random_target
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = L6_1
    L7_2 = L2_2
    L8_2 = L4_2
    L9_2 = A0_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L8_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroBard_heroic_2_sp3_goal
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Shield_universal
  L3_2(L4_2, L5_2)
end

L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.preload_resources
L12_1 = L8_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.preload_resources = L10_1
L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.apply_start_change
L12_1 = L3_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.apply_start_change = L10_1
L9_1 = relic
L10_1 = {}
L11_1 = {}
L11_1.time = 0.5
L11_1.name = "wait"
L12_1 = {}
L12_1.time = 0
L12_1.name = "activate"
L12_1.on_start = L7_1
L10_1[1] = L11_1
L10_1[2] = L12_1
L9_1.stages = L10_1
