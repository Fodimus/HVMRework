local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.buffs.fear"
L1_1 = L1_1(L2_1)

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.he_relic
  L2_2.debuff_in_effect = true
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.he_relic
  L2_2.debuff_in_effect = nil
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = Engine
  L2_2 = L2_2.calc_distance_linear
  L3_2 = A1_2.triggered_unit
  L3_2 = L3_2.position
  L4_2 = A1_2.position
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2.aoe
  if L2_2 <= L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.take_effect_on
    L5_2 = A1_2.triggered_unit
    L3_2(L4_2, L5_2)
    L4_2 = A1_2
    L3_2 = A1_2.terminate
    L3_2(L4_2)
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.p_relic
    L5_2 = L4_2.battle
    L5_2 = L5_2.rand
    L6_2 = L5_2
    L5_2 = L5_2.random
    L7_2 = 1
    L8_2 = 100
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L5_2 = L5_2 % 2
    if L5_2 == 0 then
      L5_2 = 1
      if L5_2 then
        goto lbl_21
      end
    end
    L5_2 = -1
    ::lbl_21::
    L6_2 = math
    L6_2 = L6_2.abs
    L7_2 = A2_2.attribs
    L7_2 = L7_2.PHYSICAL_ARMOR
    L6_2 = L6_2(L7_2)
    L6_2 = L6_2 * 0.5
    L7_2 = math
    L7_2 = L7_2.abs
    L8_2 = A2_2.attribs
    L8_2 = L8_2.MAGIC_RESISTANCE
    L7_2 = L7_2(L8_2)
    L7_2 = L7_2 * 0.5
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = L4_2.relic_def
    L9_2 = L9_2.skill
    L9_2 = L9_2.buff
    L10_2 = {}
    L12_2 = L4_2
    L11_2 = L4_2.get_arg0
    L11_2 = L11_2(L12_2)
    L10_2.time = L11_2
    L11_2 = -L6_2
    L10_2.PHYSICAL_ARMOR = L11_2
    L11_2 = -L7_2
    L10_2.MAGIC_RESISTANCE = L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L1_1.create
    L10_2 = L8_2
    L11_2 = A2_2
    L12_2 = L4_2.source
    L13_2 = L5_2
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
    L10_2 = override_method
    L11_2 = L9_2.on_added
    L12_2 = L2_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.on_added = L10_2
    L10_2 = override_method
    L11_2 = L9_2.on_removed
    L12_2 = L3_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.on_removed = L10_2
    L9_2.he_relic = L4_2
    L11_2 = A2_2
    L10_2 = A2_2.add_buff
    L12_2 = L9_2
    L13_2 = L4_2.source
    L10_2(L11_2, L12_2, L13_2)
    L11_2 = A2_2
    L10_2 = A2_2.add_effect
    L12_2 = {}
    L13_2 = Defs
    L13_2 = L13_2.effects
    L13_2 = L13_2.by_name
    L13_2 = L13_2.Dawn_shot_explosion
    L12_2.def = L13_2
    L10_2(L11_2, L12_2)
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.battle
  L4_2 = A1_2
  L3_2 = A1_2.get_affected_camp
  L5_2 = A1_2.opp_camp
  L6_2 = {}
  L6_2.summoned_check = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = nil
  L5_2 = nil
  L6_2 = L3_2[1]
  if L6_2 then
    L7_2 = A1_2
    L6_2 = A1_2.get_random_target
    L8_2 = L3_2
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    L5_2 = L7_2
    L4_2 = L6_2
  end
  if not L4_2 then
    return
  end
  L6_2 = L4_2.position
  L6_2 = L6_2[2]
  L6_2 = 40 + L6_2
  L6_2 = L6_2 * 0.5
  L7_2 = {}
  L8_2 = 0
  L9_2 = L6_2 - 30
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L8_2 = {}
  L9_2 = L4_2.position
  L9_2 = L9_2[1]
  L10_2 = L6_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = {}
  L10_2 = A1_2.opp_camp
  L9_2.affected_camp = L10_2
  L9_2.position = L7_2
  L9_2.effect = "HeroRobot#animation_HeroRobot_sp2_bullet"
  L9_2.interval = 0
  L9_2.time = 4
  L9_2.z = 5
  L9_2.reflection = true
  L10_2 = {}
  L11_2 = {}
  L12_2 = 600
  L13_2 = 0
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.velocity = L11_2
  L10_2.start_position = L7_2
  L10_2.end_position = L8_2
  L10_2.aoe = 50
  L10_2.p_relic = A1_2
  L11_2 = L0_1.create
  L12_2 = A1_2.source
  L13_2 = L9_2
  L14_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = override_method
  L13_2 = L11_2.take_effect_at
  L14_2 = L4_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.take_effect_at = L12_2
  L12_2 = override_method
  L13_2 = L11_2.take_effect_on
  L14_2 = L5_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.take_effect_on = L12_2
  L11_2.triggered_unit = L4_2
  L13_2 = L2_2
  L12_2 = L2_2.add_area
  L14_2 = L11_2
  L12_2(L13_2, L14_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.debuff_in_effect
    if not L4_2 then
      L5_2 = A1_2
      L4_2 = A1_2.activate
      L4_2(L5_2)
    end
  end
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2._limit = 4
  L2_2 = {}
  A1_2.target_list = L2_2
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Dawn_shot_explosion
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroSeaWolf_shield
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_HeroRobot_sp2_bullet"
  L3_2(L4_2, L5_2)
end

L10_1 = he_relic
L11_1 = override_method
L12_1 = he_relic
L12_1 = L12_1.preload_resources
L13_1 = L9_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.preload_resources = L11_1
L10_1 = he_relic
L11_1 = override_method
L12_1 = he_relic
L12_1 = L12_1.on_unit_die
L13_1 = L7_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.on_unit_die = L11_1
L10_1 = he_relic
L11_1 = override_method
L12_1 = he_relic
L12_1 = L12_1.apply
L13_1 = L6_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.apply = L11_1
L10_1 = he_relic
L11_1 = override_method
L12_1 = he_relic
L12_1 = L12_1.put_in_battle
L13_1 = L8_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.put_in_battle = L11_1
