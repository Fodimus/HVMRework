local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 3

function L1_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = relic
  if L2_2 then
    L2_2 = relic
    L2_2 = L2_2.active_in_battle
    if not L2_2 then
      L2_2 = relic
      L3_2 = L2_2
      L2_2 = L2_2.activate
      L2_2(L3_2)
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = L2_2.manual_skill
    L4_2 = override_method
    L5_2 = L2_2.manual_skill
    L5_2 = L5_2.finish
    L6_2 = L1_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L3_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = assert
  L6_2 = A0_2
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L6_2.time = A3_2
  L6_2.not_need_mod = true
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2.opp_camp
  L6_2 = A1_2.self_camp
  L5_2 = L5_2 == L6_2
  if L5_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L4_2
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L9_2 = L9_2.shader_light_blue
    L8_2.effect = L9_2
    L8_2.effect_name = "shader_light_blue"
    L9_2 = L4_2.MAGIC_SPEEDER
    L9_2 = L9_2 * -1
    L8_2.MAGIC_SPEEDER = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2 = L6_2
  end
  L6_2 = Buff
  L6_2 = L6_2.create
  L7_2 = L4_2
  L8_2 = A1_2
  L9_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L4_2.time
  L6_2.timer = L7_2
  if not L5_2 then
    L7_2 = override_method
    L8_2 = L6_2.is_conflict_invulnerable
    L9_2 = L3_1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.is_conflict_invulnerable = L7_2
    L7_2 = override_method
    L8_2 = L6_2.is_conflict_invincible
    L9_2 = L3_1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.is_conflict_invincible = L7_2
  end
  L8_2 = A1_2
  L7_2 = A1_2.add_buff
  L9_2 = L6_2
  L10_2 = A2_2
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = A1_2
  L7_2 = A1_2.add_effect
  L9_2 = {}
  L10_2 = Defs
  L10_2 = L10_2.effects
  L10_2 = L10_2.by_name
  L10_2 = L10_2.HeroCyberNinja_epic_1_sp2_explosion
  L9_2.def = L10_2
  L9_2.external = true
  L7_2(L8_2, L9_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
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
  L4_2 = A0_2.search_camp_targets
  L6_2 = L2_2.opp_camp
  L7_2 = {}
  L7_2.enchanted = true
  L7_2.is_summoned = true
  L7_2.is_boss = true
  L8_2 = Constants
  L8_2 = L8_2.unit_type
  L8_2 = L8_2.hero
  L7_2.unit_type = L8_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_1
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.buff
  L7_2 = L2_2
  L8_2 = L2_2
  L10_2 = A0_2
  L9_2 = A0_2.get_arg0
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L9_2(L10_2)
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L5_2 = common
  L5_2 = L5_2.remove
  L6_2 = L3_2
  L7_2 = L2_2
  L5_2(L6_2, L7_2)
  L5_2 = 1
  L6_2 = L0_1
  L6_2 = L6_2 - 1
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L3_2[L8_2]
    if L9_2 then
      L9_2 = L4_1
      L10_2 = A0_2.def
      L10_2 = L10_2.skill
      L10_2 = L10_2.buff
      L11_2 = L3_2[L8_2]
      L12_2 = L2_2
      L14_2 = A0_2
      L13_2 = A0_2.get_arg0
      L13_2, L14_2 = L13_2(L14_2)
      L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    end
  end
  L5_2 = 1
  L6_2 = L0_1
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L4_2[L8_2]
    if L9_2 then
      L9_2 = L4_1
      L10_2 = A0_2.def
      L10_2 = L10_2.skill
      L10_2 = L10_2.buff
      L11_2 = L4_2[L8_2]
      L12_2 = L2_2
      L14_2 = A0_2
      L13_2 = A0_2.get_arg0
      L13_2, L14_2 = L13_2(L14_2)
      L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    end
  end
end

function L6_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroCyberNinja_epic_1_sp2_explosion
  L3_2(L4_2, L5_2)
end

L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.preload_resources
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.preload_resources = L8_1
L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.apply_start_change
L10_1 = L2_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.apply_start_change = L8_1
L7_1 = relic
L8_1 = {}
L9_1 = {}
L9_1.time = 0.5
L9_1.name = "wait"
L10_1 = {}
L10_1.time = 0
L10_1.name = "activate"
L10_1.on_start = L5_1
L8_1[1] = L9_1
L8_1[2] = L10_1
L7_1.stages = L8_1
