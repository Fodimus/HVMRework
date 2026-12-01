local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = 3001
L3_1 = require
L4_1 = "model.battle.buffs.retract"
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = {}
L5_1.sp1_goal = "HeroMeteorMan_sp1_goal"
L4_1.HeroMeteorMan = L5_1
L5_1 = {}
L5_1.sp1_goal = "HeroMeteorMan_epic_1_sp1_goal"
L4_1.HeroMeteorMan_epic_1 = L5_1
L5_1 = {}
L5_1.sp1_goal = "HeroMeteorMan_epic_2_sp1_goal"
L4_1.HeroMeteorMan_epic_2 = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroMeteorMan_ult
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L4_1[L2_2]
    L8_2 = L8_2.sp1_goal
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L7_2 = L4_1[L2_2]
    L7_2 = L7_2.sp1_goal
    L6_2.impact_effect_name = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = 5
  return L2_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L0_1
  L5_2 = L5_2[L6_2]
  L6_2 = L1_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 then
    if L5_2 then
      L8_2 = L4_2
      L7_2 = L4_2.set_position_near_target
      L9_2 = L5_2
      L10_2 = 65
      L11_2 = 1
      L12_2 = 100
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  else
    L8_2 = L4_2
    L7_2 = L4_2.get_affected_camp
    L10_2 = A1_2
    L9_2 = A1_2.affected_camp
    L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L9_2(L10_2)
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    L8_2 = L4_2.skills
    L8_2 = L8_2.HeroMeteorMan_pasv2
    L9_2 = ipairs
    L10_2 = L7_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L15_2 = A1_2
      L14_2 = A1_2.take_effect_on
      L16_2 = L13_2
      L14_2 = L14_2(L15_2, L16_2)
      if L14_2 then
        L15_2 = Engine
        L15_2 = L15_2.calc_distance_sq
        L16_2 = L13_2.position
        L17_2 = L4_2.position
        L15_2 = L15_2(L16_2, L17_2)
        L15_2 = L15_2 ^ 0.5
        L16_2 = A1_2.def
        L16_2 = L16_2.aoe_radius
        if L15_2 < L16_2 then
          L17_2 = L5_2
          L16_2 = L5_2.take_damage
          L18_2 = {}
          L19_2 = A1_2.def
          L19_2 = L19_2.script_args
          L19_2 = L19_2[1]
          L18_2.amount = L19_2
          L19_2 = Constants
          L19_2 = L19_2.damage_type
          L19_2 = L19_2.holy
          L18_2.damage_type = L19_2
          L18_2.field = "mp"
          L18_2.source = L4_2
          L16_2(L17_2, L18_2)
          if L8_2 then
            L17_2 = L8_2
            L16_2 = L8_2.take_effect_on
            L18_2 = L13_2
            L16_2(L17_2, L18_2)
          end
        end
      end
    end
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A2_2.def
  L3_2 = L3_2.no_retraction
  L3_2 = L3_2 == true
  L5_2 = A2_2
  L4_2 = A2_2.is_invulnerable
  L4_2 = L4_2(L5_2)
  if not L3_2 and not L4_2 then
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L6_2 = L2_1
    L5_2 = L5_2[L6_2]
    L6_2 = Buff
    L6_2 = L6_2.check_add_buff
    L7_2 = A1_2.battle
    L7_2 = L7_2.rand
    L8_2 = L5_2
    L9_2 = A0_2.level
    L10_2 = A2_2
    L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    if L6_2 then
      L8_2 = L3_1.create
      L9_2 = L5_2
      L10_2 = A2_2
      L11_2 = A1_2
      L12_2 = 70
      L13_2 = A1_2
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
      L9_2 = A0_2.target_list
      L9_2[A2_2] = L8_2
      L10_2 = A2_2
      L9_2 = A2_2.add_buff
      L11_2 = L8_2
      L12_2 = A1_2
      L9_2(L10_2, L11_2, L12_2)
    end
  end
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A1_2.attack_counter
  if L2_2 == 1 then
    L2_2 = A1_2.unit
    L4_2 = L2_2
    L3_2 = L2_2.get_affected_camp
    L5_2 = L2_2.opp_camp
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = common
    L4_2 = L4_2.filter
    L5_2 = L3_2
    
    function L6_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = L2_2
      L1_3 = A0_3 ~= L1_3
      return L1_3
    end
    
    L4_2(L5_2, L6_2)
    L4_2 = #L3_2
    if L4_2 < 1 then
      return
    end
    L5_2 = math
    L5_2 = L5_2.min
    L6_2 = 2
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L2_2.battle
    L6_2 = L6_2.rand
    L7_2 = 1
    L8_2 = L5_2
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L12_2 = L6_2
      L11_2 = L6_2.random
      L13_2 = 1
      L14_2 = #L3_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L12_2 = L3_2[L11_2]
      L13_2 = L10_1
      L14_2 = A1_2
      L15_2 = L2_2
      L16_2 = L12_2
      L13_2(L14_2, L15_2, L16_2)
      L13_2 = table
      L13_2 = L13_2.remove
      L14_2 = L3_2
      L15_2 = L11_2
      L13_2(L14_2, L15_2)
    end
  else
    L2_2 = A1_2.attack_counter
    if L2_2 == 2 then
      L2_2 = A1_2.unit
      L3_2 = pairs
      L4_2 = A1_2.target_list
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L9_2 = L6_2
        L8_2 = L6_2.is_alive
        L8_2 = L8_2(L9_2)
        if L8_2 then
          L9_2 = L6_2
          L8_2 = L6_2.remove_buff
          L10_2 = L7_2
          L8_2(L9_2, L10_2)
          L9_2 = A1_2
          L8_2 = A1_2.take_effect_on
          L10_2 = L6_2
          L11_2 = L2_2
          L8_2(L9_2, L10_2, L11_2)
        end
      end
    end
  end
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = {}
  A1_2.target_list = L2_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroMeteorMan_pasv2
  L4_2 = L3_2.affected_unit
  L4_2[L2_2] = nil
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroMeteorMan_pasv2
  L4_2 = L3_2.affected_unit
  L4_2[L2_2] = A1_2
  L4_2 = A0_2
  L5_2 = A1_2
  return L4_2(L5_2)
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.affected_unit
  L3_2 = L3_2[A2_2]
  if L3_2 then
    L4_2 = A2_2
    L3_2 = A2_2.remove_buff
    L5_2 = A1_2.affected_unit
    L5_2 = L5_2[A2_2]
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L13_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_added
  L6_2 = L14_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_added = L4_2
  return L3_2
end

L16_1 = hero
L17_1 = override_method
L18_1 = hero
L18_1 = L18_1.reset
L19_1 = L5_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.reset = L17_1
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroMeteorMan_ult
if L16_1 then
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_buff
  L19_1 = L0_1
  L17_1(L18_1, L19_1)
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L20_1 = hero
  L20_1 = L20_1.def
  L20_1 = L20_1.skelet
  L20_1 = L4_1[L20_1]
  L20_1 = L20_1.sp1_goal
  L19_1 = L19_1[L20_1]
  L17_1(L18_1, L19_1)
  L17_1 = override_method
  L18_1 = L16_1.start
  L19_1 = L7_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.start = L17_1
  L17_1 = override_method
  L18_1 = L16_1.calc_events_multiplier
  L19_1 = L6_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.calc_events_multiplier = L17_1
  L17_1 = override_method
  L18_1 = L16_1.finish
  L19_1 = L9_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.finish = L17_1
  L17_1 = override_method
  L18_1 = L16_1.take_effect_at
  L19_1 = L8_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_at = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroMeteorMan_atk3
if L17_1 then
  L18_1 = {}
  L17_1.target_list = L18_1
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_buff
  L20_1 = L2_1
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L16_1.take_effect_at
  L20_1 = L11_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_at = L18_1
  L18_1 = override_method
  L19_1 = L17_1.finish
  L20_1 = L12_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.finish = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroMeteorMan_pasv2
if L18_1 then
  L19_1 = {}
  L18_1.affected_unit = L19_1
  L19_1 = override_method
  L20_1 = L18_1.create_buff
  L21_1 = L15_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.create_buff = L19_1
end
