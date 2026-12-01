local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2)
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

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = Buff
  L3_2 = L3_2.create
  L4_2 = A1_2.source_relic
  L4_2 = L4_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.buff
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A2_2
  L4_2 = A2_2.add_buff
  L6_2 = L3_2
  L7_2 = A1_2.caster
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A2_2
  L4_2 = A2_2.add_effect
  L6_2 = {}
  L7_2 = Defs
  L7_2 = L7_2.effects
  L7_2 = L7_2.by_name
  L7_2 = L7_2.HeroArthas_Sp1_Explosion
  L6_2.def = L7_2
  L4_2(L5_2, L6_2)
end

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = A0_2.unit
  L2_2 = L1_2.battle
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
  L5_2 = A0_2
  L4_2 = A0_2.search_all_targets
  L6_2 = L1_2.opp_camp
  L7_2 = {}
  L7_2.enchanted = true
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = nil
  L6_2 = nil
  L7_2 = 1
  L8_2 = 2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = #L3_2
    if 0 < L11_2 then
      L12_2 = A0_2
      L11_2 = A0_2.get_random_target
      L13_2 = L3_2
      L11_2, L12_2 = L11_2(L12_2, L13_2)
      L6_2 = L12_2
      L5_2 = L11_2
      L11_2 = table
      L11_2 = L11_2.remove
      L12_2 = L3_2
      L13_2 = L6_2
      L11_2(L12_2, L13_2)
    else
      L12_2 = A0_2
      L11_2 = A0_2.get_random_target
      L13_2 = L4_2
      L11_2, L12_2 = L11_2(L12_2, L13_2)
      L6_2 = L12_2
      L5_2 = L11_2
      L11_2 = table
      L11_2 = L11_2.remove
      L12_2 = L4_2
      L13_2 = L6_2
      L11_2(L12_2, L13_2)
    end
    if not L5_2 then
      return
    end
    if L5_2 then
      L11_2 = L1_2.position
      L11_2 = L11_2[2]
      L12_2 = L5_2.position
      L12_2 = L12_2[2]
      L11_2 = L11_2 + L12_2
      L11_2 = L11_2 * 0.5
      L12_2 = {}
      L13_2 = L1_2.position
      L13_2 = L13_2[1]
      L14_2 = L11_2 - 30
      L12_2[1] = L13_2
      L12_2[2] = L14_2
      L13_2 = {}
      L14_2 = L5_2.position
      L14_2 = L14_2[1]
      L15_2 = L11_2
      L13_2[1] = L14_2
      L13_2[2] = L15_2
      L14_2 = {}
      L15_2 = L1_2.opp_camp
      L14_2.affected_camp = L15_2
      L14_2.position = L12_2
      L14_2.effect = "animation_HeroArthas_Sp1_Fireball"
      L14_2.interval = 0
      L14_2.time = 4
      L14_2.z = 5
      L15_2 = 600
      L16_2 = L1_2.position
      L16_2 = L16_2[1]
      L17_2 = L5_2.position
      L17_2 = L17_2[1]
      if L16_2 > L17_2 then
        L14_2.reflection = false
        L15_2 = -600
      else
        L14_2.reflection = true
      end
      L16_2 = {}
      L17_2 = {}
      L18_2 = L15_2
      L19_2 = 0
      L17_2[1] = L18_2
      L17_2[2] = L19_2
      L16_2.velocity = L17_2
      L16_2.start_position = L12_2
      L16_2.end_position = L13_2
      L16_2.aoe = 50
      L16_2.caster = L1_2
      L16_2.source_relic = A0_2
      L17_2 = L0_1.create
      L18_2 = L1_2
      L19_2 = L14_2
      L20_2 = L16_2
      L17_2 = L17_2(L18_2, L19_2, L20_2)
      L18_2 = override_method
      L19_2 = L17_2.take_effect_at
      L20_2 = L1_1
      L18_2 = L18_2(L19_2, L20_2)
      L17_2.take_effect_at = L18_2
      L18_2 = override_method
      L19_2 = L17_2.take_effect_on
      L20_2 = L2_1
      L18_2 = L18_2(L19_2, L20_2)
      L17_2.take_effect_on = L18_2
      L17_2.triggered_unit = L5_2
      L19_2 = L2_2
      L18_2 = L2_2.add_area
      L20_2 = L17_2
      L18_2(L19_2, L20_2)
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = relic
  L3_2 = L3_2.active_in_battle
  if not L3_2 then
    L3_2 = relic
    L4_2 = L3_2
    L3_2 = L3_2.activate
    L3_2(L4_2)
    L3_2 = relic
    L3_2.trigger_counter = 1
    return
  end
  L3_2 = relic
  L3_2 = L3_2.trigger_counter
  L4_2 = relic
  L5_2 = L4_2
  L4_2 = L4_2.get_arg0
  L4_2 = L4_2(L5_2)
  if not (L3_2 >= L4_2) then
    L4_2 = L2_2
    L3_2 = L2_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_27
    end
  end
  do return end
  ::lbl_27::
  L3_2 = L3_1
  L4_2 = relic
  L3_2(L4_2)
  L3_2 = relic
  L4_2 = relic
  L4_2 = L4_2.trigger_counter
  L4_2 = L4_2 + 1
  L3_2.trigger_counter = L4_2
end

function L5_1(A0_2, A1_2)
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
    L6_2 = L4_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L3_1
  L4_2 = A0_2
  L3_2(L4_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_HeroArthas_Sp1_Fireball"
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroArthas_Sp1_Explosion
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Harpy_smoke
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
L11_1 = L5_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.apply_start_change = L9_1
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
