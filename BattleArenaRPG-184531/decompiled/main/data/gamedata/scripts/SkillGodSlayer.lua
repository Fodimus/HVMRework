local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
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

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A0_2.unit
  L5_2 = A2_2.position
  L5_2 = L5_2[2]
  L6_2 = A2_2.position
  L6_2 = L6_2[2]
  L5_2 = L5_2 + L6_2
  L5_2 = L5_2 * 0.5
  L6_2 = {}
  L7_2 = A2_2.position
  L7_2 = L7_2[1]
  L8_2 = L5_2 - 30
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = {}
  L8_2 = A1_2.position
  L8_2 = L8_2[1]
  L9_2 = L5_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L8_2 = {}
  L9_2 = L4_2.opp_camp
  L8_2.affected_camp = L9_2
  L8_2.position = L6_2
  L8_2.effect = "animation_HeroMooseRider_sp2_bullet"
  L8_2.interval = 0
  L8_2.time = 4
  L8_2.z = 5
  L9_2 = 300
  L10_2 = A2_2.position
  L10_2 = L10_2[1]
  L11_2 = A1_2.position
  L11_2 = L11_2[1]
  if L10_2 > L11_2 then
    L8_2.reflection = false
    L9_2 = -300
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
  L10_2.aoe = 30
  L10_2.caster = L4_2
  L10_2.dmg_data = A3_2
  L10_2.source_relic = A0_2
  L11_2 = L0_1.create
  L12_2 = L4_2
  L13_2 = L8_2
  L14_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = override_method
  L13_2 = L11_2.take_effect_at
  L14_2 = L1_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.take_effect_at = L12_2
  L11_2.triggered_unit = A1_2
  return L11_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = relic
  L2_2 = L2_2.active_in_battle
  if not L2_2 then
    L2_2 = relic
    L3_2 = L2_2
    L2_2 = L2_2.activate
    L2_2(L3_2)
    return
  end
end

function L4_1(A0_2, A1_2)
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
    L6_2 = L3_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A2_2 or nil
  if not A2_2 then
    L3_2 = {}
  end
  L4_2 = {}
  L5_2 = A0_2.buff_effects
  L5_2 = L5_2.enchanted
  L6_2 = A0_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.foreach_alive_unit
  L8_2 = A1_2
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  for L9_2 in L6_2, L7_2, L8_2 do
    L10_2 = L9_2.config
    L10_2 = L10_2.relic_untargetable
    if L10_2 then
    else
      L11_2 = L9_2
      L10_2 = L9_2.is_out_of_view
      L10_2 = L10_2(L11_2)
      if L10_2 then
      elseif L5_2 and L9_2 == A0_2 then
      else
        L10_2 = L9_2.config
        L10_2 = L10_2.is_summoned
        if L10_2 then
          L10_2 = L3_2.is_summoned
          if L10_2 then
        end
        else
          L10_2 = L9_2.config
          L10_2 = L10_2.is_boss
          if L10_2 then
          else
            L10_2 = L3_2.unit_type
            if L10_2 then
              L10_2 = L9_2.def
              L10_2 = L10_2.unit_type
              L11_2 = L3_2.unit_type
              if L10_2 ~= L11_2 then
            end
            else
              L10_2 = L3_2.unit_type_not
              if L10_2 then
                L10_2 = L9_2.def
                L10_2 = L10_2.unit_type
                L11_2 = L3_2.unit_type_not
                if L10_2 == L11_2 then
              end
              else
                L10_2 = L3_2.exclude_target
                if L10_2 then
                  L10_2 = L3_2.exclude_target
                  if L9_2 == L10_2 then
                end
                else
                  L10_2 = table
                  L10_2 = L10_2.insert
                  L11_2 = L4_2
                  L12_2 = L9_2
                  L10_2(L11_2, L12_2)
                end
              end
            end
          end
        end
      end
    end
  end
  return L4_2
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
      L5_2 = L4_2
      L4_2 = L4_2.do_damage
      L6_2 = A2_2
      L7_2 = A1_2.dmg_data
      L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
      if L4_2 then
        L7_2 = A2_2
        L6_2 = A2_2.add_effect
        L8_2 = {}
        L9_2 = Defs
        L9_2 = L9_2.effects
        L9_2 = L9_2.by_name
        L9_2 = L9_2.HeroMooseRider_sp2_goal
        L8_2.def = L9_2
        L8_2.external = true
        L6_2(L7_2, L8_2)
      end
      L6_2 = L4_2
      L7_2 = L5_2
      return L6_2, L7_2
    end
  end
  return L3_2
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = L6_1
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A1_2.split_bullet
  if L5_2 and L4_2 and 0 < L4_2 then
    L5_2 = {}
    L6_2 = A1_2.caster
    L7_2 = L5_1
    L8_2 = L6_2
    L9_2 = L6_2.opp_camp
    L10_2 = {}
    L10_2.enchanted = true
    L10_2.is_summoned = true
    L10_2.is_boss = true
    L11_2 = Constants
    L11_2 = L11_2.unit_type
    L11_2 = L11_2.hero
    L10_2.unit_type = L11_2
    L10_2.exclude_target = A2_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = L5_1
    L9_2 = L6_2
    L10_2 = L6_2.opp_camp
    L11_2 = {}
    L11_2.is_boss = true
    L11_2.enchanted = true
    L12_2 = Constants
    L12_2 = L12_2.unit_type
    L12_2 = L12_2.hero
    L11_2.unit_type_not = L12_2
    L11_2.exclude_target = A2_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = nil
    L10_2 = nil
    L11_2 = {}
    L12_2 = Constants
    L12_2 = L12_2.damage_type
    L12_2 = L12_2.holy
    L11_2.damage_type = L12_2
    L11_2.field = "hp"
    L11_2.source = L6_2
    L12_2 = L4_2 * 0.5
    L11_2.amount = L12_2
    L12_2 = 1
    L13_2 = 2
    L14_2 = 1
    for L15_2 = L12_2, L13_2, L14_2 do
      L16_2 = #L7_2
      if 0 < L16_2 then
        L16_2 = A1_2.source_relic
        L17_2 = L16_2
        L16_2 = L16_2.get_random_target
        L18_2 = L7_2
        L16_2, L17_2 = L16_2(L17_2, L18_2)
        L10_2 = L17_2
        L9_2 = L16_2
        L16_2 = table
        L16_2 = L16_2.remove
        L17_2 = L7_2
        L18_2 = L10_2
        L16_2(L17_2, L18_2)
      else
        L16_2 = #L8_2
        if 0 < L16_2 then
          L16_2 = A1_2.source_relic
          L17_2 = L16_2
          L16_2 = L16_2.get_random_target
          L18_2 = L8_2
          L16_2, L17_2 = L16_2(L17_2, L18_2)
          L10_2 = L17_2
          L9_2 = L16_2
          L16_2 = table
          L16_2 = L16_2.remove
          L17_2 = L8_2
          L18_2 = L10_2
          L16_2(L17_2, L18_2)
        else
          L16_2 = L3_2
          L17_2 = L4_2
          return L16_2, L17_2
        end
      end
      if L9_2 then
        L16_2 = L2_1
        L17_2 = A1_2.source_relic
        L18_2 = L9_2
        L19_2 = A2_2
        L20_2 = L11_2
        L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
        L17_2 = override_method
        L18_2 = L16_2.take_effect_on
        L19_2 = L6_1
        L17_2 = L17_2(L18_2, L19_2)
        L16_2.take_effect_on = L17_2
        L16_2.triggered_unit = L9_2
        L17_2 = L6_2.battle
        L18_2 = L17_2
        L17_2 = L17_2.add_area
        L19_2 = L16_2
        L17_2(L18_2, L19_2)
      end
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.opp_camp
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
  L7_2.is_boss = true
  L7_2.enchanted = true
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = nil
  L6_2 = #L3_2
  if 0 < L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.get_random_target
    L8_2 = L3_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L6_2
  else
    L6_2 = #L4_2
    if 0 < L6_2 then
      L7_2 = A0_2
      L6_2 = A0_2.get_random_target
      L8_2 = L4_2
      L6_2 = L6_2(L7_2, L8_2)
      L5_2 = L6_2
    else
      return
    end
  end
  L6_2 = {}
  L7_2 = Constants
  L7_2 = L7_2.damage_type
  L7_2 = L7_2.holy
  L6_2.damage_type = L7_2
  L6_2.field = "hp"
  L6_2.source = L2_2
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L8_2 = L5_2.attribs
  L8_2 = L8_2.HP
  L7_2 = L7_2 * L8_2
  L7_2 = L7_2 / 100
  L6_2.amount = L7_2
  L7_2 = L2_1
  L8_2 = A0_2
  L9_2 = L5_2
  L10_2 = L2_2
  L11_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L8_2 = override_method
  L9_2 = L7_2.take_effect_on
  L10_2 = L7_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.take_effect_on = L8_2
  L7_2.split_bullet = true
  L7_2.triggered_unit = L5_2
  L8_2 = L2_2.battle
  L9_2 = L8_2
  L8_2 = L8_2.add_area
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_HeroMooseRider_sp2_bullet"
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroMooseRider_sp2_goal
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
L13_1 = L4_1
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
