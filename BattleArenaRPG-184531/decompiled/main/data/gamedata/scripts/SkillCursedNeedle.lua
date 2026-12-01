local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = 5
L1_1 = require
L2_1 = "model.battle.area"
L1_1 = L1_1(L2_1)

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = relic
  L2_2 = L2_2.unit
  if L2_2 then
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
        L4_2 = A1_2.unit
        L3_2.triggered_unit = L4_2
        L3_2 = relic
        L3_2.trigger_counter = 0
      end
      return
    end
  end
  L3_2 = relic
  L3_2 = L3_2.trigger_counter
  L4_2 = L0_1
  if L3_2 >= L4_2 then
    return
  end
  L3_2 = {}
  L4_2 = Constants
  L4_2 = L4_2.damage_type
  L4_2 = L4_2.holy
  L3_2.damage_type = L4_2
  L3_2.field = "hp"
  L3_2.source = L2_2
  L4_2 = relic
  L5_2 = L4_2
  L4_2 = L4_2.get_arg0
  L4_2 = L4_2(L5_2)
  L3_2.amount = L4_2
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L2_2.relic141_reflection_damage
  L6_2 = {}
  L7_2 = relic
  L7_2 = L7_2.triggered_unit
  L6_2.target = L7_2
  L6_2.dmg_data = L3_2
  L7_2 = relic
  L6_2.source_relic = L7_2
  L4_2(L5_2, L6_2)
  L4_2 = relic
  L5_2 = relic
  L5_2 = L5_2.trigger_counter
  L5_2 = L5_2 + 1
  L4_2.trigger_counter = L5_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.self_camp
  L4_2 = A2_2.self_camp
  if L3_2 ~= L4_2 then
    L3_2 = relic
    L3_2 = L3_2.skill_overloaded
    if not L3_2 then
      L3_2 = A2_2.manual_skill
      if L3_2 then
        L3_2 = A2_2.manual_skill
        L4_2 = override_method
        L5_2 = A2_2.manual_skill
        L5_2 = L5_2.finish
        L6_2 = L2_1
        L4_2 = L4_2(L5_2, L6_2)
        L3_2.finish = L4_2
        L3_2 = relic
        L3_2.skill_overloaded = true
      end
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.relic141_reflection_damage
  L3_2 = L3_2[1]
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = ipairs
      L4_2 = A1_2.relic141_reflection_damage
      if not L4_2 then
        L4_2 = {}
      end
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = L7_2.source_relic
        if L8_2 then
          L8_2 = L7_2.target
          if L8_2 then
            L8_2 = L7_2.target
            if L8_2 ~= A1_2 then
              L8_2 = L7_2.target
              L9_2 = L8_2
              L8_2 = L8_2.is_alive
              L8_2 = L8_2(L9_2)
              if L8_2 then
                L8_2 = L7_2.source_relic
                L9_2 = L8_2
                L8_2 = L8_2.do_damage
                L10_2 = L7_2.target
                L11_2 = L7_2.dmg_data
                L8_2 = L8_2(L9_2, L10_2, L11_2)
                if L8_2 then
                  L8_2 = L7_2.target
                  L9_2 = L8_2
                  L8_2 = L8_2.add_effect
                  L10_2 = {}
                  L11_2 = Defs
                  L11_2 = L11_2.effects
                  L11_2 = L11_2.by_name
                  L11_2 = L11_2.HeroMaltael_Sp2_Ring
                  L10_2.def = L11_2
                  L10_2.external = true
                  L8_2(L9_2, L10_2)
                end
              end
            end
          end
        end
      end
    end
  end
  L3_2 = {}
  A1_2.relic141_reflection_damage = L3_2
end

function L5_1(A0_2, A1_2)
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
    L3_2 = {}
    L2_2.relic141_reflection_damage = L3_2
    L3_2 = override_method
    L4_2 = L2_2.do_delay_damage
    L5_2 = L4_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.do_delay_damage = L3_2
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.source_relic
    if L4_2 then
      L4_2 = A1_2.source_relic
      L5_2 = {}
      L6_2 = Constants
      L6_2 = L6_2.damage_type
      L6_2 = L6_2.holy
      L5_2.damage_type = L6_2
      L5_2.field = "hp"
      L6_2 = A1_2.unit
      L5_2.source = L6_2
      L7_2 = L4_2
      L6_2 = L4_2.get_arg0
      L6_2 = L6_2(L7_2)
      L5_2.amount = L6_2
      L7_2 = L4_2
      L6_2 = L4_2.do_damage
      L8_2 = A2_2
      L9_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      if L6_2 then
        L7_2 = A2_2
        L6_2 = A2_2.add_effect
        L8_2 = {}
        L9_2 = Defs
        L9_2 = L9_2.effects
        L9_2 = L9_2.by_name
        L9_2 = L9_2.HeroMaltael_Sp2_Ring
        L8_2.def = L9_2
        L8_2.external = true
        L6_2(L7_2, L8_2)
      end
      L6_2 = L4_2.trigger_counter
      L6_2 = L6_2 + 1
      L4_2.trigger_counter = L6_2
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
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
    L3_2 = A1_2.triggered_unit
    L4_2 = L3_2
    L3_2 = L3_2.add_effect
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L6_2 = L6_2.ShamanBear_hit
    L5_2.def = L6_2
    L5_2.external = true
    L3_2(L4_2, L5_2)
    L4_2 = A1_2
    L3_2 = A1_2.terminate
    L3_2(L4_2)
  end
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.unit
  L3_2 = A0_2.triggered_unit
  if L3_2 then
    L4_2 = L2_2.position
    L4_2 = L4_2[2]
    L5_2 = L3_2.position
    L5_2 = L5_2[2]
    L4_2 = L4_2 + L5_2
    L4_2 = L4_2 * 0.5
    L5_2 = {}
    L6_2 = L2_2.position
    L6_2 = L6_2[1]
    L7_2 = L4_2 - 30
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L6_2 = {}
    L7_2 = L3_2.position
    L7_2 = L7_2[1]
    L8_2 = L4_2
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L7_2 = {}
    L8_2 = L2_2.opp_camp
    L7_2.affected_camp = L8_2
    L7_2.position = L5_2
    L7_2.effect = "HeroDemonHunter#animation_HeroDemonHunter_arrow_sp1"
    L7_2.interval = 0
    L7_2.time = 4
    L7_2.z = 5
    L8_2 = 600
    L9_2 = L2_2.position
    L9_2 = L9_2[1]
    L10_2 = L3_2.position
    L10_2 = L10_2[1]
    if L9_2 > L10_2 then
      L7_2.reflection = false
      L8_2 = -600
    else
      L7_2.reflection = true
    end
    L9_2 = {}
    L10_2 = {}
    L11_2 = L8_2
    L12_2 = 0
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L9_2.velocity = L10_2
    L9_2.start_position = L5_2
    L9_2.end_position = L6_2
    L9_2.aoe = 50
    L9_2.start_damage = 0
    L9_2.damage = nil
    L9_2.source_relic = A0_2
    L10_2 = L1_1.create
    L11_2 = L2_2
    L12_2 = L7_2
    L13_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L11_2 = override_method
    L12_2 = L10_2.take_effect_at
    L13_2 = L7_1
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.take_effect_at = L11_2
    L11_2 = override_method
    L12_2 = L10_2.take_effect_on
    L13_2 = L6_1
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.take_effect_on = L11_2
    L10_2.triggered_unit = L3_2
    L11_2 = L2_2.battle
    L12_2 = L11_2
    L11_2 = L11_2.add_area
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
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
  L5_2 = L5_2.HeroMaltael_Sp2_Ring
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.ShamanBear_hit
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_HeroDemonHunter_arrow_sp1"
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
L13_1 = L5_1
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
