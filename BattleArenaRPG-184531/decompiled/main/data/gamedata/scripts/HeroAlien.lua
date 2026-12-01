local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1
L0_1 = 611
L1_1 = 612
L2_1 = {}
L3_1 = {}
L3_1.sp1_goal = "HeroRagnaros_Sp2_Explosion"
L3_1.sp1_aura = "HeroAlien_sp1_aura"
L3_1.sp2_goal = "HeroAlien_sp2_explosion"
L3_1.sp2_aura = "HeroAlien_sp2_aura"
L3_1.sp3_goal = "HeroAlien_sp3_explosion"
L3_1.pasv_goal = "HeroCyberSoldier_Sp3_Charge"
L2_1.HeroAlien = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroRagnaros_Sp2_Explosion"
L3_1.sp1_aura = "HeroAlien_sp1_aura"
L3_1.sp2_goal = "HeroAlien_sp2_explosion"
L3_1.sp2_aura = "HeroAlien_sp2_aura"
L3_1.sp3_goal = "HeroAlien_sp3_explosion"
L3_1.pasv_goal = "HeroCyberSoldier_Sp3_Charge"
L2_1.HeroAlien_epic_1 = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroRagnaros_epic_1_Sp2_Explosion"
L3_1.sp1_aura = "HeroAlien_epic_2_sp1_aura"
L3_1.sp2_goal = "HeroAlien_sp2_explosion"
L3_1.sp2_aura = "HeroAlien_sp2_aura"
L3_1.sp3_goal = "HeroAlien_epic_2_sp3_explosion"
L3_1.pasv_goal = "HeroCyberSoldier_Sp3_Charge"
L2_1.HeroAlien_epic_2 = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroRagnaros_Sp2_Explosion"
L3_1.sp1_aura = "HeroAlien_sp1_aura"
L3_1.sp2_goal = "HeroAlien_sp2_explosion"
L3_1.sp2_aura = "HeroAlien_sp2_aura"
L3_1.sp3_goal = "HeroAlien_sp3_explosion"
L3_1.pasv_goal = "HeroCyberSoldier_Sp3_Charge"
L2_1.HeroAlien_epic_3 = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroAlien_ult
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroAlien_atk2
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroAlien_atk3
  if L3_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L3_2.buff_def
    L8_2 = {}
    L9_2 = L2_1[L2_2]
    L9_2 = L9_2.sp1_aura
    L8_2.effect_name = L9_2
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L2_1[L2_2]
    L10_2 = L10_2.sp1_aura
    L9_2 = L9_2[L10_2]
    L8_2.effect = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.buff_def = L6_2
  end
  if L4_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L4_2.buff_def
    L8_2 = {}
    L9_2 = L2_1[L2_2]
    L9_2 = L9_2.sp2_aura
    L8_2.effect_name = L9_2
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L2_1[L2_2]
    L10_2 = L10_2.sp2_aura
    L9_2 = L9_2[L10_2]
    L8_2.effect = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.buff_def = L6_2
  end
  if L5_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L2_1[L2_2]
    L10_2 = L10_2.sp3_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L2_1[L2_2]
    L9_2 = L9_2.sp3_goal
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.def = L6_2
  end
end

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2.caster
  L2_2 = A0_2.skill
  L3_2 = L1_2.position
  L5_2 = L1_2
  L4_2 = L1_2.get_affected_camp
  L6_2 = L1_2.opp_camp
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = Engine
    L10_2 = L10_2.vec_sub
    L11_2 = L9_2.position
    L12_2 = L3_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L10_2[1]
    L12_2 = L1_2.direction
    L11_2 = L11_2 * L12_2
    L10_2[1] = L11_2
    L11_2 = L2_2.test_point_in_shape
    L12_2 = L10_2
    L11_2 = L11_2(L12_2)
    if L11_2 then
      L12_2 = L2_2
      L11_2 = L2_2.power
      L13_2 = L1_2
      L14_2 = L9_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L13_2 = L9_2
      L12_2 = L9_2.take_damage
      L14_2 = {}
      L14_2.amount = L11_2
      L15_2 = L2_2.def
      L15_2 = L15_2.manual
      L14_2.ult = L15_2
      L15_2 = Constants
      L15_2 = L15_2.damage_type
      L15_2 = L15_2.phisical
      L14_2.damage_type = L15_2
      L14_2.field = "hp"
      L14_2.source = L1_2
      L12_2 = L12_2(L13_2, L14_2)
      if L12_2 then
        L14_2 = L9_2
        L13_2 = L9_2.add_effect
        L15_2 = {}
        L16_2 = Defs
        L16_2 = L16_2.effects
        L16_2 = L16_2.by_name
        L17_2 = A0_2.effect
        L16_2 = L16_2[L17_2]
        L15_2.def = L16_2
        L13_2(L14_2, L15_2)
      end
    end
  end
end

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.caster
  L2_2 = L1_2.position
  L3_2 = A0_2.skill
  L5_2 = L1_2
  L4_2 = L1_2.get_affected_camp
  L6_2 = L1_2.opp_camp
  L6_2 = -L6_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = Engine
    L10_2 = L10_2.vec_sub
    L11_2 = L9_2.position
    L12_2 = L2_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L10_2[1]
    L12_2 = L1_2.direction
    L11_2 = L11_2 * L12_2
    L10_2[1] = L11_2
    L11_2 = L3_2.test_point_in_shape
    L12_2 = L10_2
    L11_2 = L11_2(L12_2)
    if L11_2 then
      L11_2 = A0_2.affected_unit
      L11_2 = L11_2[L9_2]
      if not L11_2 then
        L12_2 = L3_2
        L11_2 = L3_2.create_buff
        L13_2 = L9_2
        L11_2 = L11_2(L12_2, L13_2)
        L12_2 = A0_2.affected_unit
        L12_2[L9_2] = L11_2
        L13_2 = L9_2
        L12_2 = L9_2.add_buff
        L14_2 = L11_2
        L15_2 = L1_2
        L12_2(L13_2, L14_2, L15_2)
      end
    end
  end
end

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 + A2_2
  A1_2.attack_timer = L3_2
  L3_2 = A1_2.attack_timer
  L4_2 = A1_2.interval
  if L3_2 >= L4_2 then
    L3_2 = L4_1
    L4_2 = A1_2
    L3_2(L4_2)
    L3_2 = A1_2.attack_timer
    L4_2 = A1_2.interval
    L3_2 = L3_2 - L4_2
    A1_2.attack_timer = L3_2
  end
  L3_2 = L5_1
  L4_2 = A1_2
  L3_2(L4_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 + A2_2
  A1_2.attack_timer = L3_2
  L3_2 = A1_2.attack_timer
  L4_2 = A1_2.interval
  if L3_2 >= L4_2 then
    L3_2 = L4_1
    L4_2 = A1_2
    L3_2(L4_2)
    L3_2 = A1_2.attack_timer
    L4_2 = A1_2.interval
    L3_2 = L3_2 - L4_2
    A1_2.attack_timer = L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroAlien_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A1_2.affected_unit
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L5_2
    L7_2 = L5_2.remove_buff
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = 0
  L4_2 = hero
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroAlien_pasv2
  if L4_2 then
    L5_2 = L4_2.def
    L5_2 = L5_2.script_args
    L3_2 = L5_2[1]
  end
  L5_2 = A1_2.buff_def
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = L5_2
  L8_2 = {}
  L8_2.PHYSICAL_DAMAGE = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  A1_2.buff_def = L6_2
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2)
  A1_2.buff_def = L5_2
  return L6_2
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L5_2 = L4_2.def
  L5_2 = L5_2.skelet
  L6_2 = Defs
  L6_2 = L6_2.buffs
  L6_2 = L6_2.by_id
  L7_2 = L0_1
  L6_2 = L6_2[L7_2]
  L7_2 = Buff
  L7_2 = L7_2.create
  L8_2 = L6_2
  L9_2 = L4_2
  L10_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L2_1[L5_2]
  L8_2 = L8_2.sp1_goal
  L7_2.effect = L8_2
  L7_2.skill = A1_2
  L7_2.attack_timer = 0
  L8_2 = A1_2.def
  L8_2 = L8_2.script_args
  L8_2 = L8_2[1]
  L7_2.interval = L8_2
  L8_2 = {}
  L7_2.affected_unit = L8_2
  L8_2 = override_method
  L9_2 = L7_2.is_conflict_invulnerable
  L10_2 = L6_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.is_conflict_invulnerable = L8_2
  L8_2 = override_method
  L9_2 = L7_2.is_conflict_invincible
  L10_2 = L6_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.is_conflict_invincible = L8_2
  L8_2 = override_method
  L9_2 = L7_2.update
  L10_2 = L7_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.update = L8_2
  L8_2 = override_method
  L9_2 = L7_2.on_removed
  L10_2 = L10_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_removed = L8_2
  L9_2 = L4_2
  L8_2 = L4_2.add_buff
  L10_2 = L7_2
  L11_2 = A1_2.unit
  L8_2(L9_2, L10_2, L11_2)
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L5_2 = L4_2.def
  L5_2 = L5_2.skelet
  L6_2 = Defs
  L6_2 = L6_2.buffs
  L6_2 = L6_2.by_id
  L7_2 = L1_1
  L6_2 = L6_2[L7_2]
  L7_2 = Buff
  L7_2 = L7_2.create
  L8_2 = L6_2
  L9_2 = L4_2
  L10_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L2_1[L5_2]
  L8_2 = L8_2.sp2_goal
  L7_2.effect = L8_2
  L7_2.skill = A1_2
  L7_2.attack_timer = 0
  L8_2 = A1_2.def
  L8_2 = L8_2.script_args
  L8_2 = L8_2[1]
  L7_2.interval = L8_2
  L8_2 = override_method
  L9_2 = L7_2.is_conflict_invulnerable
  L10_2 = L6_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.is_conflict_invulnerable = L8_2
  L8_2 = override_method
  L9_2 = L7_2.is_conflict_invincible
  L10_2 = L6_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.is_conflict_invincible = L8_2
  L8_2 = override_method
  L9_2 = L7_2.update
  L10_2 = L8_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.update = L8_2
  L9_2 = L4_2
  L8_2 = L4_2.add_buff
  L10_2 = L7_2
  L11_2 = L4_2
  L8_2(L9_2, L10_2, L11_2)
end

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  if A2_2 ~= A1_2 then
    L4_2 = A2_2.self_camp
    L5_2 = A1_2.self_camp
    if L4_2 ~= L5_2 then
      L4_2 = A2_2.config
      L4_2 = L4_2.is_summoned
      if not L4_2 then
        L4_2 = A1_2.skills
        L4_2 = L4_2.HeroAlien_atk3
        L5_2 = L4_2.mul
        L5_2 = L5_2 + 1
        L4_2.mul = L5_2
      end
    end
  end
end

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.mul
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  L6_2 = L6_2 * L7_2
  L6_2 = 1 + L6_2
  L7_2 = L6_2 * L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L7_2 = L4_2.opp_camp
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    if L10_2 == L4_2 then
      L11_2 = table
      L11_2 = L11_2.remove
      L12_2 = L5_2
      L13_2 = L9_2
      L11_2(L12_2, L13_2)
      break
    end
  end
  L6_2 = #L5_2
  if L6_2 < 1 then
    return
  end
  L7_2 = math
  L7_2 = L7_2.min
  L8_2 = 2
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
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
    L16_2 = A1_2
    L15_2 = A1_2.take_effect_on
    L17_2 = L14_2
    L18_2 = L4_2
    L15_2(L16_2, L17_2, L18_2)
    L15_2 = table
    L15_2 = L15_2.remove
    L16_2 = L5_2
    L17_2 = L13_2
    L15_2(L16_2, L17_2)
  end
end

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = nil
  L5_2 = A2_2.ult
  if L5_2 then
    L5_2 = A1_2.skills
    L5_2 = L5_2.HeroAlien_pasv
    L7_2 = L5_2
    L6_2 = L5_2.take_effect_at
    L8_2 = A1_2.position
    L6_2(L7_2, L8_2)
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.unit
  L4_2 = L3_2.def
  L4_2 = L4_2.skelet
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L7_2 = A1_2
  L6_2 = A1_2.check_level
  L8_2 = A2_2
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if L6_2 then
    L7_2 = A1_2
    L6_2 = A1_2.power
    L8_2 = L3_2
    L9_2 = A2_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L8_2 = A2_2
    L7_2 = A2_2.take_damage
    L9_2 = {}
    L9_2.amount = L6_2
    L10_2 = Constants
    L10_2 = L10_2.damage_type
    L10_2 = L10_2.phisical
    L9_2.damage_type = L10_2
    L9_2.field = "hp"
    L9_2.source = L3_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L9_2 = A2_2
      L8_2 = A2_2.add_effect
      L10_2 = {}
      L11_2 = Defs
      L11_2 = L11_2.effects
      L11_2 = L11_2.by_name
      L12_2 = L2_1[L4_2]
      L12_2 = L12_2.pasv_goal
      L11_2 = L11_2[L12_2]
      L10_2.def = L11_2
      L8_2(L9_2, L10_2)
    end
  end
end

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroAlien_pasv2
  L4_2 = L3_2.affected_unit
  L5_2 = A1_2.unit
  L4_2[L5_2] = nil
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L20_1(A0_2, A1_2, A2_2)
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
  L6_2 = L19_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L4_2 = A1_2.affected_unit
  L4_2[A2_2] = L3_2
  return L3_2
end

L21_1 = hero
L22_1 = override_method
L23_1 = hero
L23_1 = L23_1.reset
L24_1 = L3_1
L22_1 = L22_1(L23_1, L24_1)
L21_1.reset = L22_1
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroAlien_ult
L23_1 = L21_1
L22_1 = L21_1.register_additional_effect
L24_1 = Defs
L24_1 = L24_1.effects
L24_1 = L24_1.by_name
L25_1 = hero
L25_1 = L25_1.def
L25_1 = L25_1.skelet
L25_1 = L2_1[L25_1]
L25_1 = L25_1.sp1_goal
L24_1 = L24_1[L25_1]
L22_1(L23_1, L24_1)
L23_1 = L21_1
L22_1 = L21_1.register_additional_effect
L24_1 = Defs
L24_1 = L24_1.effects
L24_1 = L24_1.by_name
L25_1 = hero
L25_1 = L25_1.def
L25_1 = L25_1.skelet
L25_1 = L2_1[L25_1]
L25_1 = L25_1.sp1_aura
L24_1 = L24_1[L25_1]
L22_1(L23_1, L24_1)
L23_1 = L21_1
L22_1 = L21_1.register_additional_buff
L24_1 = L0_1
L22_1(L23_1, L24_1)
L22_1 = override_method
L23_1 = L21_1.take_effect_at
L24_1 = L12_1
L22_1 = L22_1(L23_1, L24_1)
L21_1.take_effect_at = L22_1
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroAlien_atk2
if L22_1 then
  L24_1 = L22_1
  L23_1 = L22_1.register_additional_buff
  L25_1 = L1_1
  L23_1(L24_1, L25_1)
  L24_1 = L22_1
  L23_1 = L22_1.register_additional_effect
  L25_1 = Defs
  L25_1 = L25_1.effects
  L25_1 = L25_1.by_name
  L26_1 = hero
  L26_1 = L26_1.def
  L26_1 = L26_1.skelet
  L26_1 = L2_1[L26_1]
  L26_1 = L26_1.sp2_goal
  L25_1 = L25_1[L26_1]
  L23_1(L24_1, L25_1)
  L23_1 = override_method
  L24_1 = L22_1.take_effect_at
  L25_1 = L13_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.take_effect_at = L23_1
end
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.HeroAlien_atk3
if L23_1 then
  L23_1.mul = 0
  L25_1 = L23_1
  L24_1 = L23_1.register_additional_effect
  L26_1 = Defs
  L26_1 = L26_1.effects
  L26_1 = L26_1.by_name
  L27_1 = hero
  L27_1 = L27_1.def
  L27_1 = L27_1.skelet
  L27_1 = L2_1[L27_1]
  L27_1 = L27_1.sp3_goal
  L26_1 = L26_1[L27_1]
  L24_1(L25_1, L26_1)
  L24_1 = hero
  L25_1 = override_method
  L26_1 = hero
  L26_1 = L26_1.handle_unit_die_event
  L27_1 = L14_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.handle_unit_die_event = L25_1
  L24_1 = override_method
  L25_1 = L21_1.power
  L26_1 = L15_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.power = L24_1
  L24_1 = override_method
  L25_1 = L23_1.take_effect_at
  L26_1 = L16_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.take_effect_at = L24_1
end
L24_1 = hero
L24_1 = L24_1.skills
L24_1 = L24_1.HeroAlien_pasv
if L24_1 then
  L25_1 = hero
  L26_1 = override_method
  L27_1 = hero
  L27_1 = L27_1.take_damage
  L28_1 = L17_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.take_damage = L26_1
  L26_1 = L24_1
  L25_1 = L24_1.register_additional_effect
  L27_1 = Defs
  L27_1 = L27_1.effects
  L27_1 = L27_1.by_name
  L28_1 = hero
  L28_1 = L28_1.def
  L28_1 = L28_1.skelet
  L28_1 = L2_1[L28_1]
  L28_1 = L28_1.pasv_goal
  L27_1 = L27_1[L28_1]
  L25_1(L26_1, L27_1)
  L25_1 = override_method
  L26_1 = L24_1.take_effect_on
  L27_1 = L18_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.take_effect_on = L25_1
end
L25_1 = hero
L25_1 = L25_1.skills
L25_1 = L25_1.HeroAlien_pasv2
if L25_1 then
  L26_1 = override_method
  L27_1 = L25_1.create_buff
  L28_1 = L20_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.create_buff = L26_1
  L26_1 = override_method
  L27_1 = L21_1.power
  L28_1 = L9_1
  L26_1 = L26_1(L27_1, L28_1)
  L21_1.power = L26_1
  L26_1 = override_method
  L27_1 = L21_1.create_buff
  L28_1 = L11_1
  L26_1 = L26_1(L27_1, L28_1)
  L21_1.create_buff = L26_1
end
