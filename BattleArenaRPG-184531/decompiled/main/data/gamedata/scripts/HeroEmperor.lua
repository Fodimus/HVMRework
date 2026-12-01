local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = 494
L3_1 = require
L4_1 = "model.battle.buffs.retract"
L3_1 = L3_1(L4_1)
L4_1 = 712
L5_1 = {}
L6_1 = {}
L6_1.atk3_goal = "HeroDragonRider_epic_5_atk_goal"
L5_1.HeroEmperor = L6_1
L6_1 = {}
L6_1.atk3_goal = "HeroDragonRider_atk_goal"
L5_1.HeroEmperor_epic_1 = L6_1
L6_1 = {}
L6_1.atk3_goal = "HeroDragonRider_atk_goal"
L5_1.HeroEmperor_epic_2 = L6_1
L6_1 = {}
L6_1.atk3_goal = "HeroDragonRider_epic_5_atk_goal"
L5_1.HeroEmperor_epic_3 = L6_1
L6_1 = {}
L6_1.atk3_goal = "HeroDragonRider_epic_5_atk_goal"
L5_1.HeroEmperor_epic_4 = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroEmperor_atk3
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L5_1[L2_2]
    L8_2 = L8_2.atk3_goal
    L7_2 = L7_2[L8_2]
    L6_2.point_effect = L7_2
    L7_2 = L5_1[L2_2]
    L7_2 = L7_2.atk3_goal
    L6_2.point_effect_name = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.attack_counter
  if L4_2 == 2 then
    L4_2 = A1_2.unit
    L6_2 = L4_2
    L5_2 = L4_2.get_affected_camp
    L7_2 = L4_2.opp_camp
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = ipairs
    L7_2 = L5_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = A1_2.target_list
      L11_2 = L11_2[L10_2]
      if not L11_2 then
        L12_2 = A1_2
        L11_2 = A1_2.take_effect_on
        L13_2 = L10_2
        L14_2 = L4_2
        L11_2(L12_2, L13_2, L14_2)
      end
    end
  end
end

function L9_1(A0_2, A1_2, A2_2)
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
      L10_2 = A2_2
      L9_2 = A2_2.add_buff
      L11_2 = L8_2
      L12_2 = A1_2
      L9_2(L10_2, L11_2, L12_2)
      L9_2 = A0_2.target_list
      L9_2[A2_2] = true
    end
  end
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroEmperor_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L4_2 = L4_2 + L7_2
  end
  L7_2 = A1_2.target_list
  L7_2 = L7_2[A3_2]
  if not L7_2 then
    L4_2 = L4_2 * 0.5
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.attack_counter
  if L3_2 == 1 then
    L3_2 = A1_2.unit
    L4_2 = L9_1
    L5_2 = A1_2
    L6_2 = L3_2
    L7_2 = A2_2
    L4_2(L5_2, L6_2, L7_2)
  else
    L3_2 = A1_2.attack_counter
    if L3_2 == 2 then
      L3_2 = A0_2
      L4_2 = A1_2
      L5_2 = A2_2
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = A1_2.unit
      L4_2 = L4_2.skills
      L4_2 = L4_2.HeroEmperor_pasv2
      if L3_2 and L4_2 then
        L6_2 = L4_2
        L5_2 = L4_2.take_effect_on
        L7_2 = A2_2
        L5_2(L6_2, L7_2)
      end
    end
  end
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = {}
  A1_2.target_list = L5_2
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L4_1
  L5_2 = L5_2[L6_2]
  L6_2 = Buff
  L6_2 = L6_2.create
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

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = {}
  A1_2.target_list = L2_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L4_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L14_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = {}
  A1_2.affected_units = L4_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.remove_buffs_conflict_with_uncontrolable
  L5_2(L6_2)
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

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  A1_2.attack_counter = 0
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_counter
  if L3_2 == 0 then
    L3_2 = A0_2
    L4_2 = A1_2
    L5_2 = A2_2
    return L3_2(L4_2, L5_2)
  end
  L3_2 = A1_2.attack_counter
  L3_2 = L3_2 % 2
  if L3_2 == 0 then
    L3_2 = A1_2.target
    return L3_2
  end
end

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  if L5_2 then
    L5_2 = A1_2.attack_counter
    L5_2 = L5_2 % 2
    if L5_2 == 1 then
      L6_2 = L4_2
      L5_2 = L4_2.set_position_near_target
      L7_2 = A1_2.target
      L8_2 = 65
      L9_2 = 1
      L10_2 = 100
      L11_2 = 1
      L12_2 = L4_2.direction
      L12_2 = -L12_2
      L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    else
      L5_2 = A0_2
      L6_2 = A1_2
      L7_2 = A1_2.target
      L7_2 = L7_2.position
      L8_2 = A3_2
      L5_2(L6_2, L7_2, L8_2)
      A1_2.target = nil
      L5_2 = {}
      A1_2.target_list = L5_2
    end
  end
end

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2.unit
  L6_2 = L5_2
  L5_2 = L5_2.take_heal
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  L8_2 = "hp"
  L9_2 = A1_2.unit
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L20_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L7_2 = L4_2.opp_camp
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = #L5_2
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[2]
  if L6_2 < 1 then
    return
  end
  if L6_2 > L7_2 then
    L8_2 = L4_2.battle
    L8_2 = L8_2.rand
    L9_2 = 1
    L10_2 = L7_2
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L14_2 = L8_2
      L13_2 = L8_2.random
      L15_2 = 1
      L16_2 = #L5_2
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      L14_2 = L5_2[L13_2]
      A1_2.target = L14_2
      L14_2 = A0_2
      L15_2 = A1_2
      L14_2(L15_2)
      L14_2 = table
      L14_2 = L14_2.remove
      L15_2 = L5_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    end
  else
    L8_2 = ipairs
    L9_2 = L5_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      A1_2.target = L12_2
      L13_2 = A0_2
      L14_2 = A1_2
      L13_2(L14_2)
    end
    L8_2 = L7_2 - L6_2
    L9_2 = L4_2.battle
    L9_2 = L9_2.rand
    L10_2 = 1
    L11_2 = L8_2
    L12_2 = 1
    for L13_2 = L10_2, L11_2, L12_2 do
      L15_2 = L9_2
      L14_2 = L9_2.random
      L16_2 = 1
      L17_2 = #L5_2
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      L15_2 = L5_2[L14_2]
      A1_2.target = L15_2
      L15_2 = A0_2
      L16_2 = A1_2
      L15_2(L16_2)
    end
  end
end

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2
  L4_2 = A1_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = {}
    L4_2.cast = true
    A1_2.HeroEmperor_pasv_target = L4_2
    if A2_2 then
      L5_2 = A2_2
      L4_2 = A2_2.is_alive
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L4_2 = A2_2.def
        L4_2 = L4_2.unit_type
        L5_2 = Constants
        L5_2 = L5_2.unit_type
        L5_2 = L5_2.pet
        if L4_2 ~= L5_2 then
          L4_2 = A2_2.hp
          L5_2 = A2_2.attribs
          L5_2 = L5_2.HP
          L4_2 = L4_2 / L5_2
          L5_2 = A1_2.skills
          L5_2 = L5_2.HeroEmperor_pasv
          L6_2 = L5_2.def
          L6_2 = L6_2.script_args
          L6_2 = L6_2[1]
          if L4_2 <= L6_2 then
            L6_2 = A1_2.HeroEmperor_pasv_target
            L6_2.killer = A2_2
          end
        end
      end
    end
  end
end

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.HeroEmperor_pasv_target
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = A1_2.skills
      L3_2 = L3_2.HeroEmperor_pasv
      L5_2 = L3_2
      L4_2 = L3_2.take_effect_at
      L6_2 = A1_2.position
      L7_2 = A1_2
      L4_2(L5_2, L6_2, L7_2)
      L4_2 = A1_2.HeroEmperor_pasv_target
      L4_2 = L4_2.killer
      if L4_2 then
        L6_2 = L4_2
        L5_2 = L4_2.is_alive
        L5_2 = L5_2(L6_2)
        if L5_2 then
          L6_2 = L4_2
          L5_2 = L4_2.is_invulnerable
          L5_2 = L5_2(L6_2)
          if L5_2 then
          else
            A1_2.HeroEmperor_pasv_target = nil
            L5_2 = A1_2.battle
            L6_2 = L5_2
            L5_2 = L5_2.add_damage_statistics
            L7_2 = A1_2
            L8_2 = L4_2
            L9_2 = L4_2.hp
            L10_2 = 0
            L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
            L6_2 = L4_2
            L5_2 = L4_2.add_must_die
            L7_2 = {}
            L7_2.caster = A1_2
            L5_2(L6_2, L7_2)
            L6_2 = L4_2
            L5_2 = L4_2.do_die
            L7_2 = A1_2
            L8_2 = A1_2
            L5_2(L6_2, L7_2, L8_2)
          end
      end
      else
        A1_2.HeroEmperor_pasv_target = nil
      end
    end
  end
end

L23_1 = hero
L24_1 = override_method
L25_1 = hero
L25_1 = L25_1.reset
L26_1 = L6_1
L24_1 = L24_1(L25_1, L26_1)
L23_1.reset = L24_1
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.HeroEmperor_ult
if L23_1 then
  L24_1 = {}
  L23_1.target_list = L24_1
  L25_1 = L23_1
  L24_1 = L23_1.register_additional_buff
  L26_1 = L2_1
  L24_1(L25_1, L26_1)
  L24_1 = override_method
  L25_1 = L23_1.power
  L26_1 = L10_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.power = L24_1
  L24_1 = override_method
  L25_1 = L23_1.start
  L26_1 = L12_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.start = L24_1
  L24_1 = override_method
  L25_1 = L23_1.take_effect_at
  L26_1 = L8_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.take_effect_at = L24_1
  L24_1 = override_method
  L25_1 = L23_1.take_effect_on
  L26_1 = L11_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.take_effect_on = L24_1
  L24_1 = override_method
  L25_1 = L23_1.finish
  L26_1 = L13_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.finish = L24_1
  L24_1 = override_method
  L25_1 = L23_1.calc_events_multiplier
  L26_1 = L7_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.calc_events_multiplier = L24_1
end
L24_1 = hero
L24_1 = L24_1.skills
L24_1 = L24_1.HeroEmperor_atk2
if L24_1 then
  L26_1 = L24_1
  L25_1 = L24_1.register_additional_buff
  L27_1 = L0_1
  L25_1(L26_1, L27_1)
  L25_1 = {}
  L24_1.target_list = L25_1
  L25_1 = override_method
  L26_1 = L24_1.start
  L27_1 = L15_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.start = L25_1
  L25_1 = override_method
  L26_1 = L24_1.select_target
  L27_1 = L17_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.select_target = L25_1
  L25_1 = override_method
  L26_1 = L24_1.calc_events_multiplier
  L27_1 = L14_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.calc_events_multiplier = L25_1
  L25_1 = override_method
  L26_1 = L24_1.take_effect_at
  L27_1 = L18_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.take_effect_at = L25_1
  L25_1 = override_method
  L26_1 = L24_1.finish
  L27_1 = L16_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.finish = L25_1
end
L25_1 = hero
L25_1 = L25_1.skills
L25_1 = L25_1.HeroEmperor_atk3
if L25_1 then
  L27_1 = L25_1
  L26_1 = L25_1.register_additional_effect
  L28_1 = Defs
  L28_1 = L28_1.effects
  L28_1 = L28_1.by_name
  L29_1 = hero
  L29_1 = L29_1.def
  L29_1 = L29_1.skelet
  L29_1 = L5_1[L29_1]
  L29_1 = L29_1.atk3_goal
  L28_1 = L28_1[L29_1]
  L26_1(L27_1, L28_1)
  L26_1 = override_method
  L27_1 = L25_1.take_effect_at
  L28_1 = L20_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.take_effect_at = L26_1
  L26_1 = override_method
  L27_1 = L25_1.take_effect_on
  L28_1 = L19_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.take_effect_on = L26_1
end
L26_1 = hero
L26_1 = L26_1.skills
L26_1 = L26_1.HeroEmperor_pasv
if L26_1 then
  L27_1 = hero
  L28_1 = override_method
  L29_1 = hero
  L29_1 = L29_1.do_die
  L30_1 = L21_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.do_die = L28_1
  L27_1 = hero
  L28_1 = override_method
  L29_1 = hero
  L29_1 = L29_1.do_delay_damage
  L30_1 = L22_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.do_delay_damage = L28_1
end
