local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.sp1_goal = "HeroBloodyNose_sp1_goal"
L3_1.atk_goal = "HeroBloodyNose_atk_goal"
L2_1.HeroBloodyNose = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroBloodyNose_epic_1_sp1_goal"
L3_1.atk_goal = "HeroBloodyNose_atk_goal"
L2_1.HeroBloodyNose_epic_1 = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroBloodyNose_epic_2_sp1_goal"
L3_1.atk_goal = "HeroBloodyNose_atk_goal"
L2_1.HeroBloodyNose_epic_2 = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroBloodyNose_heroic_1_sp1_goal"
L3_1.atk_goal = "HeroBloodyNose_heroic_1_atk_goal"
L2_1.HeroBloodyNose_heroic_1 = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.HeroBloodyNose_ult
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroBloodyNose_pasv2
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroBloodyNose_atk
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L2_2.def
    L7_2 = {}
    L7_2.aoe_origin = "target"
    L7_2.aoe_form = "circle"
    L8_2 = L3_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[2]
    L7_2.aoe_radius = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L2_2.def = L5_2
    L6_2 = L2_2
    L5_2 = L2_2.set_aoe_shape_function
    L5_2(L6_2)
  end
  L5_2 = A1_2.def
  L5_2 = L5_2.skelet
  if L4_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L4_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L2_1[L5_2]
    L10_2 = L10_2.atk_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L2_1[L5_2]
    L9_2 = L9_2.atk_goal
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.def = L6_2
  end
  if L2_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L2_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L2_1[L5_2]
    L10_2 = L10_2.sp1_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L2_1[L5_2]
    L9_2 = L9_2.sp1_goal
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L2_2.def = L6_2
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L7_2 = A1_2
  L6_2 = A1_2.affected_camp
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L6_2(L7_2)
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = L7_2.buff_effects
    L8_2 = L8_2.untargetable
    if L8_2 then
    else
      A1_2.target = L7_2
      L8_2 = A0_2
      L9_2 = A1_2
      L10_2 = A2_2
      L11_2 = A3_2
      L8_2(L9_2, L10_2, L11_2)
    end
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L6_2 = A2_2
      L5_2 = A2_2.have_negative_buff
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L5_2 = A1_2.def
        L5_2 = L5_2.script_args
        L5_2 = L5_2[1]
        L6_2 = A1_2.unit
        L6_2 = L6_2.skills
        L6_2 = L6_2.HeroBloodyNose_pasv2
        if L6_2 then
          L7_2 = L6_2.def
          L7_2 = L7_2.script_args
          L7_2 = L7_2[1]
          L5_2 = L5_2 + L7_2
        end
        L7_2 = common
        L7_2 = L7_2.wraptable
        L8_2 = Defs
        L8_2 = L8_2.buffs
        L8_2 = L8_2.by_id
        L9_2 = A1_2.def
        L9_2 = L9_2.script_args
        L9_2 = L9_2[2]
        L8_2 = L8_2[L9_2]
        L9_2 = {}
        L9_2.HEALTH_SUPPLY = L5_2
        L7_2 = L7_2(L8_2, L9_2)
        L8_2 = Buff
        L9_2 = L7_2
        L10_2 = A2_2
        L11_2 = A1_2.unit
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L10_2 = A2_2
        L9_2 = A2_2.add_buff
        L11_2 = L8_2
        L12_2 = A1_2.unit
        L9_2(L10_2, L11_2, L12_2)
      end
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.unit
  A1_2.attack_counter = 0
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L5_2 = L0_1
  L4_2 = L4_2[L5_2]
  L5_2 = L1_1.create
  L6_2 = L4_2
  L7_2 = L3_2
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L3_2
  L6_2 = L3_2.add_buff
  L8_2 = L5_2
  L9_2 = L3_2
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L3_2
  L6_2 = L3_2.add_hide_hp
  L6_2(L7_2)
  L6_2 = {}
  A1_2.affected_units = L6_2
  L3_2.step = 0
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L6_2(L7_2, L8_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_hide_hp
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = {}
  A1_2.affected_units = L2_2
  L2_2 = A1_2.unit
  L2_2.step = 0
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroBloodyNose_atk2
  L4_2 = A1_2.current_skill
  if L4_2 then
    L4_2 = A1_2.current_skill
    if L4_2 == L3_2 then
      L4_2 = A1_2.current_skill
      L5_2 = L4_2
      L4_2 = L4_2.finish
      L4_2(L5_2)
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.current_skill
  if L4_2 then
    L4_2 = A1_2.unit
    L4_2 = L4_2.current_skill
    if L4_2 == A1_2 then
      L4_2 = A1_2.attack_counter
      if L4_2 == 1 then
        L4_2 = A1_2.def
        L5_2 = A1_2.unit
        L5_2 = L5_2.direction
        L6_2 = A1_2.unit
        L6_2 = L6_2.position
        L7_2 = A1_2.unit
        L8_2 = A1_2.unit
        L8_2 = L8_2.step
        L8_2 = L8_2 + 50
        L7_2.step = L8_2
        L7_2 = {}
        L8_2 = L6_2[1]
        L9_2 = A1_2.unit
        L9_2 = L9_2.step
        L9_2 = L9_2 * L5_2
        L8_2 = L8_2 + L9_2
        L9_2 = L4_2.x_shift
        L9_2 = L9_2 * L5_2
        L8_2 = L8_2 + L9_2
        L9_2 = L6_2[2]
        L7_2[1] = L8_2
        L7_2[2] = L9_2
        L8_2 = A1_2.unit
        L8_2 = L8_2.battle
        L9_2 = L8_2
        L8_2 = L8_2.foreach_alive_unit
        L11_2 = A1_2
        L10_2 = A1_2.affected_camp
        L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L10_2(L11_2)
        L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
        for L11_2 in L8_2, L9_2, L10_2 do
          L12_2 = L11_2.buff_effects
          L12_2 = L12_2.untargetable
          if L12_2 then
          else
            L12_2 = A1_2.affected_units
            L12_2 = L12_2[L11_2]
            if not L12_2 then
              L12_2 = Engine
              L12_2 = L12_2.calc_distance_linear
              L13_2 = L11_2.position
              L14_2 = L7_2
              L12_2 = L12_2(L13_2, L14_2)
              L13_2 = A1_2.min_range
              if L12_2 >= L13_2 then
                L13_2 = A1_2.def
                L13_2 = L13_2.aoe_radius
                if L12_2 <= L13_2 then
                  L13_2 = A1_2.affected_units
                  L13_2[L11_2] = true
                  L14_2 = A1_2
                  L13_2 = A1_2.take_effect_on
                  L15_2 = L11_2
                  L16_2 = A1_2.unit
                  L13_2 = L13_2(L14_2, L15_2, L16_2)
                  if L13_2 then
                    L14_2 = L11_2
                    L13_2 = L11_2.hurt
                    L13_2(L14_2)
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.remove_positive_buffs
    L6_2(L7_2)
    L7_2 = A2_2
    L6_2 = A2_2.take_damage
    L8_2 = {}
    L9_2 = A1_2.def
    L9_2 = L9_2.script_args
    L9_2 = L9_2[1]
    L8_2.amount = L9_2
    L9_2 = Constants
    L9_2 = L9_2.damage_type
    L9_2 = L9_2.holy
    L8_2.damage_type = L9_2
    L8_2.field = "mp"
    L9_2 = A1_2.unit
    L8_2.source = L9_2
    L6_2(L7_2, L8_2)
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L12_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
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
  L7_2 = {}
  L8_2 = L4_2.position
  L8_2 = L8_2[1]
  L9_2 = L4_2.position
  L9_2 = L9_2[2]
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L4_2.orig_position = L7_2
  L7_2 = L4_2.direction
  A1_2.init_dir = L7_2
end

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 then
    if L5_2 then
      L8_2 = L4_2
      L7_2 = L4_2.set_position_near_target
      L9_2 = L5_2
      L10_2 = -65
      L11_2 = 1
      L12_2 = 100
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  elseif L6_2 == 3 then
    L7_2 = A1_2.init_dir
    if not L7_2 then
      L7_2 = L4_2.direction
    end
    L4_2.direction = L7_2
    L7_2 = L4_2.orig_position
    L4_2.position = L7_2
    A1_2.init_dir = nil
  else
    L7_2 = nil
    if L5_2 then
      L7_2 = L5_2.position
    end
    L8_2 = A0_2
    L9_2 = A1_2
    L10_2 = L7_2
    L11_2 = A3_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.unit
  L2_2.ult_cast = true
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.target = nil
  A1_2.attack_counter = 0
end

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_counter
  if 1 <= L3_2 then
    L3_2 = A1_2.target
    return L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

function L17_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2, A7_2)
  local L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L9_2 = A2_2
  L8_2 = A2_2.take_damage
  L10_2 = {}
  L10_2.amount = A3_2
  L10_2.damage_type = A4_2
  L10_2.field = A5_2
  L10_2.source = A6_2
  L10_2.coefficient = 0.25
  L10_2.crit_mod = A7_2
  L8_2, L9_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L11_2 = A6_2
    L10_2 = A6_2.notify_get_damage
    L12_2 = A2_2
    L13_2 = L8_2
    L10_2(L11_2, L12_2, L13_2)
    if L9_2 then
      L11_2 = A2_2
      L10_2 = A2_2.is_alive
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L10_2 = A0_2
        L11_2 = A1_2
        L12_2 = A2_2
        L13_2 = A3_2
        L14_2 = A4_2
        L15_2 = A5_2
        L16_2 = A6_2
        L17_2 = A7_2
        L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
        if L10_2 then
          L8_2 = L8_2 + L10_2
        end
      end
    end
  end
  return L8_2
end

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = A1_2.unit
      L6_2 = L6_2.skills
      L6_2 = L6_2.HeroBloodyNose_pasv
      L8_2 = L6_2
      L7_2 = L6_2.take_effect_on
      L9_2 = A2_2
      L10_2 = A3_2
      L7_2(L8_2, L9_2, L10_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroBloodyNose_pasv2
  if L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.power
    L9_2 = A2_2
    L10_2 = A3_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L20_1 = hero
L21_1 = override_method
L22_1 = hero
L22_1 = L22_1.reset
L23_1 = L3_1
L21_1 = L21_1(L22_1, L23_1)
L20_1.reset = L21_1
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroBloodyNose_ult
if L20_1 then
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_buff
  L23_1 = L20_1.def
  L23_1 = L23_1.script_args
  L23_1 = L23_1[2]
  L21_1(L22_1, L23_1)
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_effect
  L23_1 = Defs
  L23_1 = L23_1.effects
  L23_1 = L23_1.by_name
  L24_1 = hero
  L24_1 = L24_1.def
  L24_1 = L24_1.skelet
  L24_1 = L2_1[L24_1]
  L24_1 = L24_1.sp1_goal
  L23_1 = L23_1[L24_1]
  L21_1(L22_1, L23_1)
  L21_1 = override_method
  L22_1 = L20_1.take_effect_on
  L23_1 = L5_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_on = L21_1
  L21_1 = override_method
  L22_1 = L20_1.take_effect_at
  L23_1 = L4_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_at = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroBloodyNose_atk2
if L21_1 then
  L22_1 = override_method
  L23_1 = L21_1.start
  L24_1 = L6_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.start = L22_1
  L22_1 = override_method
  L23_1 = L21_1.take_effect_on
  L24_1 = L11_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.take_effect_on = L22_1
  L22_1 = override_method
  L23_1 = L21_1.update
  L24_1 = L9_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.update = L22_1
  L22_1 = override_method
  L23_1 = L21_1.finish
  L24_1 = L7_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.finish = L22_1
  L22_1 = override_method
  L23_1 = L21_1.calc_events_multiplier
  L24_1 = L10_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.calc_events_multiplier = L22_1
  L22_1 = hero
  L23_1 = override_method
  L24_1 = hero
  L24_1 = L24_1.on_end_battle
  L25_1 = L8_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.on_end_battle = L23_1
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroBloodyNose_atk3
if L22_1 then
  L24_1 = L22_1
  L23_1 = L22_1.register_additional_buff
  L25_1 = L0_1
  L23_1(L24_1, L25_1)
  L23_1 = override_method
  L24_1 = L22_1.start
  L25_1 = L13_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.start = L23_1
  L23_1 = override_method
  L24_1 = L22_1.calc_events_multiplier
  L25_1 = L12_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.calc_events_multiplier = L23_1
  L23_1 = override_method
  L24_1 = L22_1.get_damage
  L25_1 = L17_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.get_damage = L23_1
  L23_1 = override_method
  L24_1 = L22_1.finish
  L25_1 = L15_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.finish = L23_1
  L23_1 = override_method
  L24_1 = L22_1.select_target
  L25_1 = L16_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.select_target = L23_1
  L23_1 = override_method
  L24_1 = L22_1.take_effect_at
  L25_1 = L14_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.take_effect_at = L23_1
end
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.HeroBloodyNose_atk
if L23_1 then
  L25_1 = L23_1
  L24_1 = L23_1.register_additional_effect
  L26_1 = Defs
  L26_1 = L26_1.effects
  L26_1 = L26_1.by_name
  L27_1 = hero
  L27_1 = L27_1.def
  L27_1 = L27_1.skelet
  L27_1 = L2_1[L27_1]
  L27_1 = L27_1.atk_goal
  L26_1 = L26_1[L27_1]
  L24_1(L25_1, L26_1)
end
L24_1 = hero
L24_1 = L24_1.skills
L24_1 = L24_1.HeroBloodyNose_pasv
if L23_1 and L24_1 then
  L25_1 = override_method
  L26_1 = L23_1.take_effect_on
  L27_1 = L18_1
  L25_1 = L25_1(L26_1, L27_1)
  L23_1.take_effect_on = L25_1
end
L25_1 = hero
L25_1 = L25_1.skills
L25_1 = L25_1.HeroBloodyNose_pasv2
if L20_1 and L25_1 then
  L26_1 = override_method
  L27_1 = L20_1.power
  L28_1 = L19_1
  L26_1 = L26_1(L27_1, L28_1)
  L20_1.power = L26_1
end
