local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = 0.75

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
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A2_2
    L4_2 = A2_2.take_damage
    L6_2 = A1_2.dmg_data
    L4_2(L5_2, L6_2)
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L5_2 = L2_2
  L4_2 = L2_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = nil
  L6_2 = A0_2
  L5_2 = A0_2.search_camp_targets
  L7_2 = L2_2.opp_camp
  L8_2 = {}
  L8_2.enchanted = true
  L8_2.is_summoned = true
  L8_2.is_boss = true
  L9_2 = Constants
  L9_2 = L9_2.unit_type
  L9_2 = L9_2.hero
  L8_2.unit_type = L9_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = -1
  L7_2 = ipairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.hp
    if L6_2 < L12_2 then
      L13_2 = L11_2
      L12_2 = L11_2.is_invulnerable
      L12_2 = L12_2(L13_2)
      if not L12_2 then
        L6_2 = L11_2.hp
        L4_2 = L11_2
      end
    end
  end
  if not L4_2 then
    L8_2 = L2_2
    L7_2 = L2_2.add_miss_popup
    L7_2(L8_2)
    return
  end
  L7_2 = L2_2.position
  L7_2 = L7_2[2]
  L8_2 = L4_2.position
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
  L10_2 = L4_2.position
  L10_2 = L10_2[1]
  L11_2 = L7_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L10_2 = {}
  L11_2 = L2_2.opp_camp
  L10_2.affected_camp = L11_2
  L10_2.position = L8_2
  L10_2.effect = "HeroArchangel#animation_HeroArchangel_atk_bullet"
  L10_2.interval = 0
  L10_2.time = 10
  L10_2.z = 5
  L11_2 = 600
  L12_2 = L2_2.position
  L12_2 = L12_2[1]
  L13_2 = L4_2.position
  L13_2 = L13_2[1]
  if L12_2 > L13_2 then
    L10_2.reflection = false
    L11_2 = -600
  else
    L10_2.reflection = true
  end
  L12_2 = {}
  L13_2 = {}
  L14_2 = L11_2
  L15_2 = 0
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L12_2.velocity = L13_2
  L12_2.start_position = L8_2
  L12_2.end_position = L9_2
  L12_2.aoe = 50
  L13_2 = {}
  L14_2 = Constants
  L14_2 = L14_2.damage_type
  L14_2 = L14_2.holy
  L13_2.damage_type = L14_2
  L13_2.field = "hp"
  L13_2.source = L2_2
  L14_2 = math
  L14_2 = L14_2.floor
  L15_2 = L4_2.attribs
  L15_2 = L15_2.HP
  L17_2 = A0_2
  L16_2 = A0_2.get_arg0
  L16_2 = L16_2(L17_2)
  L15_2 = L15_2 * L16_2
  L14_2 = L14_2(L15_2)
  L14_2 = L14_2 / 100
  L13_2.amount = L14_2
  L12_2.dmg_data = L13_2
  L13_2 = L0_1.create
  L14_2 = L2_2
  L15_2 = L10_2
  L16_2 = L12_2
  L13_2 = L13_2(L14_2, L15_2, L16_2)
  L14_2 = override_method
  L15_2 = L13_2.take_effect_at
  L16_2 = L4_1
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.take_effect_at = L14_2
  L14_2 = override_method
  L15_2 = L13_2.take_effect_on
  L16_2 = L5_1
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.take_effect_on = L14_2
  L13_2.triggered_unit = L4_2
  L15_2 = L3_2
  L14_2 = L3_2.add_area
  L16_2 = L13_2
  L14_2(L15_2, L16_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_HeroArchangel_atk_bullet"
  L3_2(L4_2, L5_2)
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
L10_1 = L10_1.apply_start_change
L11_1 = L3_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.apply_start_change = L9_1
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "apply"
L11_1.on_start = L6_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1
