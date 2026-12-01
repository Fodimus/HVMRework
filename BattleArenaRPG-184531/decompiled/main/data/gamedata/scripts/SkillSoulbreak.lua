local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "model.hero"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.check_alive_ally
  L2_2 = L2_2(L3_2)
  if L2_2 then
    A1_2.cast_after_death = true
    L4_2 = A1_2
    L3_2 = A1_2.activate
    L3_2(L4_2)
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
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

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L2_2 = A0_2.unit
  L3_2 = A0_2.unit
  L3_2 = L3_2.battle
  L4_2 = A1_2.config
  L4_2 = L4_2.hp_mod
  if not L4_2 then
    L4_2 = 1
  end
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L5_2 = L5_2 / L4_2
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2 / L5_2
  L8_2 = math
  L8_2 = L8_2.ceil
  L9_2 = L7_2 * 100
  L8_2 = L8_2(L9_2)
  L7_2 = L8_2 / 100
  L8_2 = log
  L8_2 = L8_2.info
  L9_2 = "SkillSoulbreak: battle hp_mod"
  L10_2 = L4_2
  L8_2(L9_2, L10_2)
  L8_2 = {}
  L9_2 = {}
  L9_2.is_monster = true
  L10_2 = L4_2 * L7_2
  L9_2.hp_mod = L10_2
  L10_2 = L2_2.config
  L10_2 = L10_2.dps_mod
  if not L10_2 then
    L10_2 = 1
  end
  L9_2.dps_mod = L10_2
  L10_2 = log
  L10_2 = L10_2.info
  L11_2 = "SkillSoulbreak: clon hp_mod"
  L12_2 = L9_2.hp_mod
  L10_2(L11_2, L12_2)
  L10_2 = A1_2.def
  L10_2 = L10_2.unit_type
  L11_2 = Constants
  L11_2 = L11_2.unit_type
  L11_2 = L11_2.hero
  if L10_2 == L11_2 then
    L10_2 = L0_1.get_ideal_bot
    L11_2 = A1_2.proto
    L11_2 = L11_2.id
    L12_2 = A1_2.level
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = {}
    L12_2 = A1_2.proto
    L12_2 = L12_2.id
    L11_2.id = L12_2
    L12_2 = A1_2.level
    L11_2.level = L12_2
    L12_2 = A1_2.stars
    L11_2.stars = L12_2
    L12_2 = A1_2.rank
    L11_2.rank = L12_2
    L12_2 = L10_2.equip
    L11_2.equip = L12_2
    L12_2 = L10_2.skills
    L11_2.skills = L12_2
    L12_2 = A1_2.proto
    L12_2 = L12_2.selected_at
    L11_2.selected_at = L12_2
    L12_2 = A1_2.active_skin
    L11_2.active_skin = L12_2
    L8_2 = L11_2
  else
    L9_2.estimate_rank = true
    L10_2 = {}
    L11_2 = A1_2.proto
    L11_2 = L11_2.id
    L10_2.id = L11_2
    L11_2 = A1_2.level
    if not L11_2 then
      L11_2 = 1
    end
    L10_2.level = L11_2
    L11_2 = A1_2.stars
    L10_2.stars = L11_2
    L11_2 = A1_2.rank
    L10_2.rank = L11_2
    L11_2 = A1_2.active_skin
    L10_2.active_skin = L11_2
    L8_2 = L10_2
  end
  L10_2 = {}
  L11_2 = L2_2
  L12_2 = A1_2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L11_2 = {}
  L12_2 = Defs
  L12_2 = L12_2.effects
  L12_2 = L12_2.by_name
  L12_2 = L12_2.shader_light_blue
  L11_2.def = L12_2
  L11_2.unremovable_effect = true
  L11_2.external = true
  L12_2 = ipairs
  L13_2 = L10_2
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = Unit
    L18_2 = L17_2
    L17_2 = L17_2.get_position_near_target
    L19_2 = L16_2.position
    L20_2 = L16_2.direction
    L21_2 = 0
    L22_2 = 0
    L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2)
    if L17_2 then
      L18_2 = Unit
      L18_2 = L18_2.create
      L19_2 = L8_2
      L20_2 = L16_2.self_camp
      L21_2 = L9_2
      L18_2 = L18_2(L19_2, L20_2, L21_2)
      L19_2 = log
      L19_2 = L19_2.info
      L20_2 = "SkillSoulbreak: clon HP"
      L21_2 = L18_2.hp
      L22_2 = L6_2
      L19_2(L20_2, L21_2, L22_2)
      L19_2 = override_method
      L20_2 = L18_2.on_end_battle
      L21_2 = L2_1
      L19_2 = L19_2(L20_2, L21_2)
      L18_2.on_end_battle = L19_2
      L19_2 = L16_2.self_camp
      L18_2.direction = L19_2
      L19_2 = override_method
      L20_2 = L18_2.handle_unit_die_event
      L21_2 = L3_1
      L19_2 = L19_2(L20_2, L21_2)
      L18_2.handle_unit_die_event = L19_2
      L20_2 = L3_2
      L19_2 = L3_2.summon_unit
      L21_2 = L18_2
      L22_2 = L17_2
      L23_2 = L16_2
      L24_2 = "Idle"
      L19_2(L20_2, L21_2, L22_2, L23_2, L24_2)
      L20_2 = L18_2
      L19_2 = L18_2.add_effect
      L21_2 = {}
      L22_2 = Defs
      L22_2 = L22_2.effects
      L22_2 = L22_2.by_name
      L22_2 = L22_2.HeroMadam_sp1_goal
      L21_2.def = L22_2
      L19_2(L20_2, L21_2)
      L20_2 = L18_2
      L19_2 = L18_2.add_effect
      L21_2 = L11_2
      L19_2(L20_2, L21_2)
      L18_2.manual_skill = nil
      L20_2 = L18_2
      L19_2 = L18_2.add_must_die
      L21_2 = {}
      L21_2.caster = A0_2
      L19_2(L20_2, L21_2)
    end
  end
end

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.unit
  L2_2 = nil
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L1_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = true
  L6_2.is_boss = true
  L7_2 = Constants
  L7_2 = L7_2.unit_type
  L7_2 = L7_2.hero
  L6_2.unit_type = L7_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2[1]
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.search_camp_targets
    L6_2 = L1_2.opp_camp
    L7_2 = {}
    L7_2.enchanted = true
    L7_2.is_summoned = true
    L7_2.is_boss = true
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L3_2 = L4_2
  end
  L4_2 = L3_2[1]
  if not L4_2 then
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_random_target
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L2_2 = L4_2
  L5_2 = L2_2
  L4_2 = L2_2.is_invulnerable
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L2_2
    L4_2 = L2_2.add_invulnerable_popup
    L4_2(L5_2)
    return
  end
  L5_2 = L2_2
  L4_2 = L2_2.do_die
  L4_2(L5_2)
  return L2_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.check_alive_ally
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = L5_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = A0_2.unit
    L5_2 = L4_2
    L4_2 = L4_2.add_miss_popup
    L4_2(L5_2)
    return
  end
  L4_2 = A0_2.unit
  L5_2 = L4_2
  L4_2 = L4_2.check_alive_ally
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.check_alive_ally
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_26
    end
  end
  do return end
  ::lbl_26::
  L4_2 = L4_1
  L5_2 = A0_2
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  if L3_2 then
    L3_2 = A1_2.unit
    L3_2 = L3_2.skill_list
    L3_2 = L3_2[1]
  end
  L4_2 = A1_2.unit
  L5_2 = L4_2
  L4_2 = L4_2.register_additional_effect
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.HeroMadam_sp1_goal
  L4_2(L5_2, L6_2)
end

L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.preload_resources
L11_1 = L7_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.preload_resources = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.on_die
L11_1 = L1_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.on_die = L9_1
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "activate"
L11_1.on_start = L6_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1
