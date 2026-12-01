local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = 1048
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.sp1_goal = "TitanCentaur_sp1_goal"
L3_1.atk_goal = "TitanCentaur_atk_goal"
L2_1.TitanCentaur = L3_1
L3_1 = {}
L3_1.sp1_goal = "TitanCentaur_epic_1_sp1_goal"
L3_1.atk_goal = "TitanCentaur_epic_1_atk_goal"
L2_1.TitanCentaur_epic_1 = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.TitanCentaur_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.TitanCentaur_ult
  L5_2 = L2_1[L2_2]
  if not L5_2 then
    return
  end
  if L3_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L3_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L5_2.atk_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L5_2.atk_goal
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.def = L6_2
  end
  if L4_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L4_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L5_2.sp1_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L5_2.sp1_goal
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.def = L6_2
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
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
  A1_2.ult_kills = 0
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.skills
  L2_2 = L2_2.TitanCentaur_ult_support
  if L2_2 then
    L3_2 = A1_2.ult_kills
    if 0 < L3_2 then
      L3_2 = A1_2.unit
      L4_2 = A1_2.ult_kills
      L5_2 = L2_2.def
      L5_2 = L5_2.script_args
      L5_2 = L5_2[1]
      L4_2 = L4_2 * L5_2
      L3_2.invuln_time = L4_2
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.invuln_time
  if L3_2 then
    L3_2 = Defs
    L3_2 = L3_2.buffs
    L3_2 = L3_2.by_id
    L4_2 = L0_1
    L3_2 = L3_2[L4_2]
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2
    L6_2 = {}
    L7_2 = A1_2.invuln_time
    L6_2.time = L7_2
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L7_2 = L7_2.HeroBladesKing_ult
    L6_2.effect = L7_2
    L6_2.effect_name = "HeroBladesKing_ult"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L1_1.create
    L6_2 = L4_2
    L7_2 = A1_2
    L8_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L7_2 = A1_2
    L6_2 = A1_2.add_buff
    L8_2 = L5_2
    L9_2 = A1_2
    L6_2(L7_2, L8_2, L9_2)
    A1_2.invuln_time = nil
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if not L6_2 then
      L6_2 = A1_2.ult_kills
      L6_2 = L6_2 + 1
      A1_2.ult_kills = L6_2
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2
  L5_2 = A4_2.field
  if not L5_2 then
    L5_2 = "hp"
  end
  if L5_2 == "hp" and 0 < A2_2 then
    L6_2 = A1_2.bonus_dmg
    L6_2 = 1 + L6_2
    A2_2 = A2_2 * L6_2
  end
  return A2_2
end

function L9_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L4_2 = L4_2 * 0.01
  L3_2.bonus_dmg = L4_2
  L4_2 = override_method
  L5_2 = L3_2.is_conflict_invulnerable
  L6_2 = L9_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.is_conflict_invulnerable = L4_2
  L4_2 = override_method
  L5_2 = L3_2.is_conflict_invincible
  L6_2 = L9_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.is_conflict_invincible = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_count_damaged
  L6_2 = L8_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_count_damaged = L4_2
  return L3_2
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.pasv_setup_complete
  if not L3_2 then
    L3_2 = A1_2.skills
    L3_2 = L3_2.TitanCentaur_pasv1
    if L3_2 then
      L4_2 = A1_2.battle
      L4_2 = L4_2.rand
      L6_2 = A1_2
      L5_2 = A1_2.get_affected_camp
      L7_2 = A1_2.opp_camp
      L5_2 = L5_2(L6_2, L7_2)
      L7_2 = L4_2
      L6_2 = L4_2.random
      L8_2 = 1
      L9_2 = #L5_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L7_2 = L5_2[L6_2]
      L3_2.target = L7_2
      L8_2 = L3_2
      L7_2 = L3_2.do_attack
      L7_2(L8_2)
    end
    A1_2.pasv_setup_complete = true
  end
end

L12_1 = titan
L13_1 = override_method
L14_1 = titan
L14_1 = L14_1.reset
L15_1 = L3_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.reset = L13_1
L12_1 = titan
L12_1 = L12_1.skills
L12_1 = L12_1.TitanCentaur_atk
if L12_1 then
  L13_1 = titan
  L13_1 = L13_1.def
  L13_1 = L13_1.skelet
  L13_1 = L2_1[L13_1]
  if L13_1 then
    L14_1 = L12_1
    L13_1 = L12_1.register_additional_effect
    L15_1 = Defs
    L15_1 = L15_1.effects
    L15_1 = L15_1.by_name
    L16_1 = titan
    L16_1 = L16_1.def
    L16_1 = L16_1.skelet
    L16_1 = L2_1[L16_1]
    L16_1 = L16_1.atk_goal
    L15_1 = L15_1[L16_1]
    L13_1(L14_1, L15_1)
  end
end
L13_1 = titan
L13_1 = L13_1.skills
L13_1 = L13_1.TitanCentaur_ult
if L13_1 then
  L14_1 = titan
  L14_1 = L14_1.def
  L14_1 = L14_1.skelet
  L14_1 = L2_1[L14_1]
  if L14_1 then
    L15_1 = L13_1
    L14_1 = L13_1.register_additional_effect
    L16_1 = Defs
    L16_1 = L16_1.effects
    L16_1 = L16_1.by_name
    L17_1 = titan
    L17_1 = L17_1.def
    L17_1 = L17_1.skelet
    L17_1 = L2_1[L17_1]
    L17_1 = L17_1.sp1_goal
    L16_1 = L16_1[L17_1]
    L14_1(L15_1, L16_1)
  end
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_buff
  L16_1 = L0_1
  L14_1(L15_1, L16_1)
  L14_1 = override_method
  L15_1 = L13_1.start
  L16_1 = L4_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.start = L14_1
  L14_1 = override_method
  L15_1 = L13_1.finish
  L16_1 = L5_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.finish = L14_1
end
L14_1 = titan
L14_1 = L14_1.skills
L14_1 = L14_1.TitanCentaur_pasv1
if L14_1 then
  L15_1 = override_method
  L16_1 = L14_1.create_buff
  L17_1 = L10_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.create_buff = L15_1
  L15_1 = titan
  L16_1 = override_method
  L17_1 = titan
  L17_1 = L17_1.do_delay_damage
  L18_1 = L11_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.do_delay_damage = L16_1
end
L15_1 = titan
L15_1 = L15_1.skills
L15_1 = L15_1.TitanCentaur_ult_support
if L15_1 then
  L17_1 = L13_1
  L16_1 = L13_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L18_1 = L18_1.HeroBladesKing_ult
  L16_1(L17_1, L18_1)
  L16_1 = override_method
  L17_1 = L13_1.take_effect_on
  L18_1 = L7_1
  L16_1 = L16_1(L17_1, L18_1)
  L13_1.take_effect_on = L16_1
  L16_1 = titan
  L17_1 = override_method
  L18_1 = titan
  L18_1 = L18_1.do_delay_damage
  L19_1 = L6_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.do_delay_damage = L17_1
end
