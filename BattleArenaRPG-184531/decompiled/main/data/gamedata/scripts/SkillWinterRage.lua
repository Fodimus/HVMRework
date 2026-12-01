local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = 200
L1_1 = require
L2_1 = "model.battle.area"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.buffs.fear"
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.self_camp
  L4_2 = A2_2.self_camp
  if L3_2 ~= L4_2 then
    L3_2 = relic
    if L3_2 then
      L3_2 = relic
      L3_2 = L3_2.active_in_battle
      if not L3_2 then
        L3_2 = relic
        L4_2 = L3_2
        L3_2 = L3_2.activate
        L3_2(L4_2)
        L3_2 = relic
        L3_2 = L3_2.active_in_battle
        if L3_2 then
          L3_2 = relic
          L3_2.triggered_unit = A2_2
        end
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

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A2_2
    L4_2 = A2_2.add_effect
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L7_2 = L7_2.SkillWinterRage_impact_explosion
    L6_2.def = L7_2
    L4_2(L5_2, L6_2)
    L4_2 = A1_2.dmg_data
    L4_2 = L4_2.source
    L6_2 = A2_2
    L5_2 = A2_2.get_affected_camp
    L7_2 = A2_2.self_camp
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = ipairs
    L7_2 = L5_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = Engine
      L11_2 = L11_2.calc_distance_linear
      L12_2 = A2_2.position
      L13_2 = L10_2.position
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L0_1
      if L11_2 <= L12_2 then
        L12_2 = false
        L13_2 = A1_2.dmg_data
        L14_2 = common
        L14_2 = L14_2.is_element_in_table
        L15_2 = L10_2.def
        L15_2 = L15_2.tags
        L16_2 = "hunter"
        L14_2 = L14_2(L15_2, L16_2)
        if L14_2 then
          L14_2 = common
          L14_2 = L14_2.wraptable
          L15_2 = L13_2
          L16_2 = {}
          L17_2 = L13_2.amount
          L17_2 = L17_2 * 2
          L16_2.amount = L17_2
          L14_2 = L14_2(L15_2, L16_2)
          L13_2 = L14_2
          L12_2 = true
        end
        L15_2 = L10_2
        L14_2 = L10_2.take_damage
        L16_2 = L13_2
        L14_2 = L14_2(L15_2, L16_2)
        if L14_2 and L12_2 then
          L15_2 = L4_2.battle
          L15_2 = L15_2.rand
          L16_2 = L15_2
          L15_2 = L15_2.random
          L17_2 = 1
          L18_2 = 100
          L15_2 = L15_2(L16_2, L17_2, L18_2)
          L15_2 = L15_2 % 2
          if L15_2 == 0 then
            L15_2 = 1
            if L15_2 then
              goto lbl_72
            end
          end
          L15_2 = -1
          ::lbl_72::
          L16_2 = L2_1.create
          L17_2 = A1_2.source_relic
          L17_2 = L17_2.def
          L17_2 = L17_2.skill
          L17_2 = L17_2.buff
          L18_2 = L10_2
          L19_2 = L4_2
          L20_2 = L15_2
          L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
          L18_2 = L10_2
          L17_2 = L10_2.add_buff
          L19_2 = L16_2
          L20_2 = L4_2
          L17_2(L18_2, L19_2, L20_2)
        end
      end
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L5_2 = L2_2
  L4_2 = L2_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = A0_2.triggered_unit
  L5_2 = L2_2.position
  L5_2 = L5_2[2]
  L6_2 = L4_2.position
  L6_2 = L6_2[2]
  L5_2 = L5_2 + L6_2
  L5_2 = L5_2 * 0.5
  L6_2 = {}
  L7_2 = L2_2.position
  L7_2 = L7_2[1]
  L8_2 = L5_2 - 30
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = {}
  L8_2 = L4_2.position
  L8_2 = L8_2[1]
  L9_2 = L5_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L8_2 = {}
  L9_2 = L2_2.opp_camp
  L8_2.affected_camp = L9_2
  L8_2.position = L6_2
  L8_2.effect = "HeroGerda#animation_HeroGerda_bullet"
  L8_2.interval = 0
  L8_2.time = 4
  L8_2.z = 5
  L9_2 = 600
  L10_2 = L2_2.position
  L10_2 = L10_2[1]
  L11_2 = L4_2.position
  L11_2 = L11_2[1]
  if L10_2 > L11_2 then
    L8_2.reflection = false
    L9_2 = -600
  else
    L8_2.reflection = true
  end
  L10_2 = {}
  L11_2 = {}
  L12_2 = L9_2
  L13_2 = 0
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.velocity = L11_2
  L10_2.start_position = L6_2
  L10_2.end_position = L7_2
  L10_2.aoe = 50
  L11_2 = {}
  L12_2 = Constants
  L12_2 = L12_2.damage_type
  L12_2 = L12_2.holy
  L11_2.damage_type = L12_2
  L11_2.field = "hp"
  L11_2.source = L2_2
  L13_2 = A0_2
  L12_2 = A0_2.get_arg0
  L12_2 = L12_2(L13_2)
  L11_2.amount = L12_2
  L10_2.dmg_data = L11_2
  L10_2.source_relic = A0_2
  L11_2 = L1_1.create
  L12_2 = L2_2
  L13_2 = L8_2
  L14_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = override_method
  L13_2 = L11_2.take_effect_at
  L14_2 = L5_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.take_effect_at = L12_2
  L12_2 = override_method
  L13_2 = L11_2.take_effect_on
  L14_2 = L6_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.take_effect_on = L12_2
  L11_2.triggered_unit = L4_2
  L13_2 = L3_2
  L12_2 = L3_2.add_area
  L14_2 = L11_2
  L12_2(L13_2, L14_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_HeroGerda_bullet"
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.SkillWinterRage_impact_explosion
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroJackVlad_sp3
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
L12_1 = L4_1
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
