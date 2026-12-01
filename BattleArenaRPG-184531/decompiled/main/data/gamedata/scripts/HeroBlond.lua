local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = 712
L3_1 = {}
L4_1 = {}
L4_1.atk_bullet = "animation_HeroBlond_atk_bullet"
L4_1.sp1_goal = "HeroBlond_sp1_goal"
L4_1.sp2_goal = "HeroBlond_sp2_goal"
L3_1.HeroBlond = L4_1
L4_1 = {}
L4_1.atk_bullet = "animation_HeroBlond_atk_bullet"
L4_1.sp1_goal = "HeroBlond_sp1_goal"
L4_1.sp2_goal = "HeroBlond_sp2_goal"
L3_1.HeroBlond_rare_1 = L4_1
L4_1 = {}
L4_1.atk_bullet = "animation_HeroBlond_atk_bullet"
L4_1.sp1_goal = "HeroBlond_epic_1_sp1_goal"
L4_1.sp2_goal = "HeroBlond_epic_1_sp2_goal"
L3_1.HeroBlond_epic_1 = L4_1
L4_1 = {}
L4_1.atk_bullet = "animation_HeroBlond_epic_2_atk_bullet"
L4_1.sp1_goal = "HeroBlond_epic_2_sp1_goal"
L4_1.sp2_goal = "HeroBlond_sp2_goal"
L3_1.HeroBlond_epic_2 = L4_1
L4_1 = {}
L4_1.atk_bullet = "animation_HeroBlond_epic_2_atk_bullet"
L4_1.sp1_goal = "HeroBlond_epic_1_sp1_goal"
L4_1.sp2_goal = "HeroBlond_epic_3_sp2_goal"
L3_1.HeroBlond_epic_3 = L4_1
L4_1 = {}
L4_1.atk_bullet = "animation_HeroBlond_atk_bullet"
L4_1.sp1_goal = "HeroBlond_sp1_goal"
L4_1.sp2_goal = "HeroBlond_sp2_goal"
L3_1.HeroBlond_epic_4 = L4_1
L4_1 = {}
L4_1.atk_bullet = "animation_HeroBlond_atk_bullet"
L4_1.sp1_goal = "HeroBlond_sp1_goal"
L4_1.sp2_goal = "HeroBlond_heroic_1_sp2_goal"
L3_1.HeroBlond_heroic_1 = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroBlond_ult
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroBlond_atk
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroBlond_atk2
  if L3_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L3_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L3_1[L2_2]
    L10_2 = L10_2.sp1_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L3_1[L2_2]
    L9_2 = L9_2.sp1_goal
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.def = L6_2
  end
  if L4_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L4_2.def
    L8_2 = {}
    L9_2 = L3_1[L2_2]
    L9_2 = L9_2.atk_bullet
    L8_2.tile_art = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.def = L6_2
  end
  if L5_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L3_1[L2_2]
    L10_2 = L10_2.sp2_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L3_1[L2_2]
    L9_2 = L9_2.sp2_goal
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.def = L6_2
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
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
  L6_2 = L2_1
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

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L2_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L7_1(A0_2, A1_2, A2_2)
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

function L8_1(A0_2, A1_2, A2_2, A3_2)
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

function L9_1(A0_2, A1_2, A2_2, A3_2)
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
  else
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = A1_2.position
    L10_2 = L4_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L10_1(A0_2, A1_2)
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

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroBlond_pasv
  L4_2 = L3_2.need_cast
  if 0 < L4_2 then
    L4_2 = A1_2.battle
    L5_2 = L4_2
    L4_2 = L4_2.is_finished
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L5_2 = L3_2
      L4_2 = L3_2.select_target
      L4_2(L5_2)
      L5_2 = L3_2
      L4_2 = L3_2.take_effect_at
      L4_2(L5_2)
      L4_2 = L3_2.need_cast
      L4_2 = L4_2 - 1
      L3_2.need_cast = L4_2
    end
  end
  A1_2.ult_cast = nil
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroBlond_pasv
  L5_2 = L4_2.triggers
  L6_2 = L4_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  if L5_2 < L6_2 and A2_2 ~= A1_2 then
    L5_2 = A2_2.config
    L5_2 = L5_2.is_summoned
    if not L5_2 then
      L5_2 = A2_2.def
      L5_2 = L5_2.unit_type
      L6_2 = Constants
      L6_2 = L6_2.unit_type
      L6_2 = L6_2.hero
      if L5_2 == L6_2 then
        L5_2 = L4_2.triggers
        L5_2 = L5_2 + 1
        L4_2.triggers = L5_2
        L5_2 = L4_2.need_cast
        L5_2 = L5_2 + 1
        L4_2.need_cast = L5_2
      end
    end
  end
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = A2_2.def
      L5_2 = L5_2.role
      L6_2 = Constants
      L6_2 = L6_2.unit_role
      L6_2 = L6_2.tank
      if L5_2 == L6_2 then
        L5_2 = A1_2.unit
        L5_2 = L5_2.skills
        L5_2 = L5_2.HeroBlond_pasv2
        if L5_2 then
          L7_2 = L5_2
          L6_2 = L5_2.take_effect_on
          L8_2 = A2_2
          L6_2(L7_2, L8_2)
        end
      end
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroBlond_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.def
  L3_2 = L3_2.skelet
  L5_2 = A2_2
  L4_2 = A2_2.load_art
  L6_2 = L3_1[L3_2]
  L6_2 = L6_2.atk_bullet
  L4_2(L5_2, L6_2)
end

L16_1 = hero
L17_1 = override_method
L18_1 = hero
L18_1 = L18_1.reset
L19_1 = L4_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.reset = L17_1
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroBlond_atk
if L16_1 then
  L17_1 = override_method
  L18_1 = L16_1.preload_resources
  L19_1 = L15_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.preload_resources = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroBlond_ult
if L17_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_buff
  L20_1 = L2_1
  L18_1(L19_1, L20_1)
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L21_1 = hero
  L21_1 = L21_1.def
  L21_1 = L21_1.skelet
  L21_1 = L3_1[L21_1]
  L21_1 = L21_1.sp1_goal
  L20_1 = L20_1[L21_1]
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L17_1.start
  L20_1 = L5_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.start = L18_1
  L18_1 = override_method
  L19_1 = L17_1.finish
  L20_1 = L6_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.finish = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroBlond_atk2
if L18_1 then
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_buff
  L21_1 = L0_1
  L19_1(L20_1, L21_1)
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_effect
  L21_1 = Defs
  L21_1 = L21_1.effects
  L21_1 = L21_1.by_name
  L22_1 = hero
  L22_1 = L22_1.def
  L22_1 = L22_1.skelet
  L22_1 = L3_1[L22_1]
  L22_1 = L22_1.sp2_goal
  L21_1 = L21_1[L22_1]
  L19_1(L20_1, L21_1)
  L19_1 = override_method
  L20_1 = L18_1.start
  L21_1 = L8_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.start = L19_1
  L19_1 = override_method
  L20_1 = L18_1.take_effect_at
  L21_1 = L9_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_at = L19_1
  L19_1 = override_method
  L20_1 = L18_1.finish
  L21_1 = L10_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.finish = L19_1
  L19_1 = override_method
  L20_1 = L18_1.select_target
  L21_1 = L7_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.select_target = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroBlond_pasv
if L19_1 then
  L19_1.triggers = 0
  L19_1.need_cast = 0
  L20_1 = hero
  L21_1 = override_method
  L22_1 = hero
  L22_1 = L22_1.do_delay_damage
  L23_1 = L11_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.do_delay_damage = L21_1
  L20_1 = hero
  L21_1 = override_method
  L22_1 = hero
  L22_1 = L22_1.handle_unit_die_event
  L23_1 = L12_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.handle_unit_die_event = L21_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroBlond_pasv2
if L20_1 then
  L21_1 = override_method
  L22_1 = L17_1.take_effect_on
  L23_1 = L13_1
  L21_1 = L21_1(L22_1, L23_1)
  L17_1.take_effect_on = L21_1
  L21_1 = override_method
  L22_1 = L17_1.power
  L23_1 = L14_1
  L21_1 = L21_1(L22_1, L23_1)
  L17_1.power = L21_1
end
