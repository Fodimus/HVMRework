local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = 1
L1_1 = require
L2_1 = "model.battle.area"
L1_1 = L1_1(L2_1)

function L2_1(A0_2, A1_2)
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

function L3_1(A0_2, A1_2)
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
    L6_2 = L2_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.tick_time
  L3_2 = L3_2 + A2_2
  A1_2.tick_time = L3_2
  L3_2 = A1_2.tick_time
  L4_2 = L0_1
  if L3_2 >= L4_2 then
    L3_2 = {}
    L4_2 = Constants
    L4_2 = L4_2.damage_type
    L4_2 = L4_2.holy
    L3_2.damage_type = L4_2
    L3_2.field = "hp"
    L4_2 = A1_2.caster
    L3_2.source = L4_2
    L4_2 = A1_2.triggered_damage
    L3_2.amount = L4_2
    L4_2 = A1_2.unit
    L5_2 = L4_2
    L4_2 = L4_2.take_damage
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    A1_2.tick_time = 0
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.add_effect
  L4_2 = {}
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.small_hit
  L4_2.def = L5_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.unit
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = assert
    L7_2 = A1_2.source_relic
    L7_2 = L7_2.def
    L7_2 = L7_2.skill
    L7_2 = L7_2.buff
    L6_2 = L6_2(L7_2)
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L8_2 = L8_2.shader_green
    L7_2.effect = L8_2
    L7_2.effect_name = "shader_green"
    L7_2.not_need_mod = true
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = Buff
    L6_2 = L6_2.create
    L7_2 = L5_2
    L8_2 = A2_2
    L9_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L7_2 = L5_2.time
    L6_2.timer = L7_2
    L6_2.tick_time = 0
    L7_2 = A1_2.source_relic
    L8_2 = L7_2
    L7_2 = L7_2.get_arg0
    L7_2 = L7_2(L8_2)
    L6_2.triggered_damage = L7_2
    L7_2 = override_method
    L8_2 = L6_2.update
    L9_2 = L4_1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.update = L7_2
    L7_2 = override_method
    L8_2 = L6_2.on_added
    L9_2 = L5_1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.on_added = L7_2
    L8_2 = A2_2
    L7_2 = A2_2.add_buff
    L9_2 = L6_2
    L10_2 = L4_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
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
    L3_2 = A1_2.source_relic
    L4_2 = L3_2
    L3_2 = L3_2.get_random_target
    L5_2 = A1_2.affected_list
    L3_2, L4_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L5_2 = {}
      L6_2 = 500
      L7_2 = 0
      L5_2[1] = L6_2
      L5_2[2] = L7_2
      A1_2.velocity = L5_2
      L5_2 = A1_2.triggered_unit
      L5_2 = L5_2.position
      L5_2 = L5_2[1]
      L6_2 = L3_2.position
      L6_2 = L6_2[1]
      if L5_2 > L6_2 then
        A1_2.reflection = false
        L5_2 = {}
        L6_2 = -500
        L7_2 = 0
        L5_2[1] = L6_2
        L5_2[2] = L7_2
        A1_2.velocity = L5_2
      else
        A1_2.reflection = true
      end
      L5_2 = ipairs
      L6_2 = A1_2.affected_list
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        if L9_2 == L3_2 then
          L10_2 = A1_2.affected_list
          L10_2[L8_2] = nil
          break
        end
      end
      A1_2.triggered_unit = L3_2
    else
      L6_2 = A1_2
      L5_2 = A1_2.terminate
      L5_2(L6_2)
    end
  end
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L5_2 = L2_2
  L4_2 = L2_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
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
  L6_2 = A0_2
  L5_2 = A0_2.get_random_target
  L7_2 = L4_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L7_2 = L2_2.position
    L7_2 = L7_2[2]
    L8_2 = L5_2.position
    L8_2 = L8_2[2]
    L7_2 = L7_2 + L8_2
    L7_2 = L7_2 * 0.5
    L8_2 = {}
    L9_2 = L2_2.position
    L9_2 = L9_2[1]
    L10_2 = L7_2 - 30
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L9_2 = {}
    L10_2 = L2_2.opp_camp
    L9_2.affected_camp = L10_2
    L9_2.position = L8_2
    L9_2.effect = "MonsSpider#animation_Spider_bullet"
    L9_2.interval = 0
    L9_2.time = 4
    L9_2.z = 5
    L10_2 = 500
    L11_2 = L2_2.position
    L11_2 = L11_2[1]
    L12_2 = L5_2.position
    L12_2 = L12_2[1]
    if L11_2 > L12_2 then
      L9_2.reflection = false
      L10_2 = -500
    else
      L9_2.reflection = true
    end
    L11_2 = {}
    L12_2 = {}
    L13_2 = L10_2
    L14_2 = 0
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L11_2.velocity = L12_2
    L12_2 = {}
    L11_2.affected_list = L12_2
    L11_2.aoe = 50
    L11_2.start_damage = 0
    L11_2.damage = nil
    L11_2.source_relic = A0_2
    L12_2 = ipairs
    L13_2 = L4_2
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      if L16_2 ~= L5_2 then
        L17_2 = table
        L17_2 = L17_2.insert
        L18_2 = L11_2.affected_list
        L19_2 = L16_2
        L17_2(L18_2, L19_2)
      end
    end
    L12_2 = L1_1.create
    L13_2 = L2_2
    L14_2 = L9_2
    L15_2 = L11_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = override_method
    L14_2 = L12_2.take_effect_at
    L15_2 = L7_1
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.take_effect_at = L13_2
    L13_2 = override_method
    L14_2 = L12_2.take_effect_on
    L15_2 = L6_1
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.take_effect_on = L13_2
    L12_2.triggered_unit = L5_2
    L14_2 = L3_2
    L13_2 = L3_2.add_area
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_Spider_bullet"
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.small_hit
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
