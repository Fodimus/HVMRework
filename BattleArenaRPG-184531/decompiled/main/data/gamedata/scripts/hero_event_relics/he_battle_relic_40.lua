local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = 10
L1_1 = require
L2_1 = "model.battle.area"
L1_1 = L1_1(L2_1)

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.skill_atk_affected_units
    L4_2 = L4_2[A2_2]
    if not L4_2 then
      L4_2 = A1_2.skill_atk_affected_units
      L4_2[A2_2] = true
      L5_2 = A2_2
      L4_2 = A2_2.take_damage
      L6_2 = A1_2.damage
      L4_2(L5_2, L6_2)
      L5_2 = A2_2
      L4_2 = A2_2.add_effect
      L6_2 = {}
      L7_2 = Defs
      L7_2 = L7_2.effects
      L7_2 = L7_2.by_name
      L7_2 = L7_2.hit_snd_magic_dmg_3
      L6_2.def = L7_2
      L4_2(L5_2, L6_2)
      L4_2 = common
      L4_2 = L4_2.wraptable
      L5_2 = assert
      L6_2 = A1_2.buff
      L5_2 = L5_2(L6_2)
      L6_2 = {}
      L7_2 = math
      L7_2 = L7_2.abs
      L8_2 = A2_2.orig_attribs
      L8_2 = L8_2.PHYSICAL_ARMOR
      L7_2 = L7_2(L8_2)
      L7_2 = -L7_2
      L7_2 = L7_2 * 0.5
      L6_2.PHYSICAL_ARMOR = L7_2
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = Buff
      L5_2 = L5_2.create
      L6_2 = L4_2
      L7_2 = A2_2
      L8_2 = A1_2.caster
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L7_2 = A2_2
      L6_2 = A2_2.add_buff
      L8_2 = L5_2
      L9_2 = A1_2.caster
      L6_2(L7_2, L8_2, L9_2)
    end
  end
  return L3_2
end

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L1_2 = A0_2.get_affected_camp
  L3_2 = A0_2.self_camp
  L4_2 = {}
  L4_2.summoned_check = true
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_random_target
  L4_2 = L1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2.source
  if not L4_2 then
    L4_2 = L2_2
  end
  L5_2 = "BossSpider#animation_BossSpider_sp"
  L6_2 = {}
  if not L4_2 then
    return
  end
  L7_2 = L4_2.opp_camp
  L6_2.affected_camp = L7_2
  L6_2.effect = L5_2
  L6_2.interval = 0.1
  L6_2.time = 3
  L7_2 = {}
  L8_2 = 0
  L9_2 = -15
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.position = L7_2
  L6_2.effect_scale = 0.1
  L6_2.z = 5
  L7_2 = {}
  L8_2 = Constants
  L8_2 = L8_2.damage_type
  L8_2 = L8_2.holy
  L7_2.damage_type = L8_2
  L7_2.field = "hp"
  L7_2.source = L4_2
  L9_2 = A0_2
  L8_2 = A0_2.get_arg0
  L8_2 = L8_2(L9_2)
  L7_2.amount = L8_2
  L8_2 = {}
  L8_2.direction = 1
  L9_2 = {}
  L10_2 = 400
  L11_2 = 0
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.velocity = L9_2
  L9_2 = {}
  L10_2 = 800
  L11_2 = -15
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.end_position = L9_2
  L8_2.aoe = 100
  L8_2.damage = L7_2
  L8_2.step = 0
  L8_2.caster = L4_2
  L9_2 = A0_2.relic_def
  L9_2 = L9_2.skill
  L9_2 = L9_2.buff
  L8_2.buff = L9_2
  L9_2 = L1_1.create
  L10_2 = L4_2
  L11_2 = L6_2
  L12_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = {}
  L9_2.skill_atk_affected_units = L10_2
  L10_2 = override_method
  L11_2 = L9_2.take_effect_on
  L12_2 = L2_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.take_effect_on = L10_2
  L10_2 = L4_2.battle
  L11_2 = L10_2
  L10_2 = L10_2.add_area
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.tick_time = 0
  A1_2.update_all_time = true
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  L4_2 = L0_1
  if L3_2 > L4_2 then
    L3_2 = L3_1
    L4_2 = A1_2
    L3_2(L4_2)
    L4_2 = A1_2
    L3_2 = A1_2.activate
    L3_2(L4_2)
    L3_2 = A1_2.tick_time
    L4_2 = L0_1
    L3_2 = L3_2 - L4_2
    A1_2.tick_time = L3_2
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2
  L2_2 = A1_2.get_affected_camp
  L4_2 = A1_2.self_camp
  L5_2 = {}
  L5_2.summoned_check = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_random_target
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  if L5_2 then
    L7_2 = L5_2
    L6_2 = L5_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      goto lbl_17
    end
  end
  do return end
  ::lbl_17::
  L6_2 = L3_1
  L7_2 = A1_2
  L6_2(L7_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.BossSpider_sp
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroSeaWolf_shield
  L3_2(L4_2, L5_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2._limit = nil
end

L9_1 = he_relic
L10_1 = override_method
L11_1 = he_relic
L11_1 = L11_1.put_in_battle
L12_1 = L8_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.put_in_battle = L10_1
L9_1 = he_relic
L10_1 = override_method
L11_1 = he_relic
L11_1 = L11_1.preload_resources
L12_1 = L7_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.preload_resources = L10_1
L9_1 = he_relic
L10_1 = override_method
L11_1 = he_relic
L11_1 = L11_1.apply_start_changes
L12_1 = L4_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.apply_start_changes = L10_1
L9_1 = he_relic
L10_1 = override_method
L11_1 = he_relic
L11_1 = L11_1.update
L12_1 = L5_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.update = L10_1
L9_1 = he_relic
L10_1 = override_method
L11_1 = he_relic
L11_1 = L11_1.apply
L12_1 = L6_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.apply = L10_1
