local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = {}
L1_1 = {}
L1_1.atk_goal = "HeroStarNoble_atk_goal"
L1_1.sp3_goal = "HeroStarNoble_sp3_goal"
L0_1.HeroStarNoble = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroStarNoble_epic_1_atk_goal"
L1_1.sp3_goal = "HeroStarNoble_epic_1_sp3_goal"
L0_1.HeroStarNoble_epic_1 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroStarNoble_epic_2_atk_goal"
L1_1.sp3_goal = "HeroStarNoble_epic_2_sp3_goal"
L0_1.HeroStarNoble_epic_2 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroStarNoble_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroStarNoble_atk3
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.atk_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.atk_goal
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp3_goal
    L8_2 = L8_2[L9_2]
    L7_2.point_effect = L8_2
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp3_goal
    L7_2.point_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.def
    L4_2 = L4_2.script_args
    L4_2 = L4_2[1]
    L5_2 = A1_2.unit
    L5_2 = L5_2.skills
    L5_2 = L5_2.HeroStarNoble_pasv2
    if L5_2 then
      L6_2 = L5_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      L4_2 = L4_2 + L6_2
    end
    L7_2 = A2_2
    L6_2 = A2_2.take_damage
    L8_2 = {}
    L8_2.amount = L4_2
    L9_2 = Constants
    L9_2 = L9_2.damage_type
    L9_2 = L9_2.holy
    L8_2.damage_type = L9_2
    L8_2.field = "hp"
    L9_2 = A1_2.unit
    L8_2.source = L9_2
    L6_2(L7_2, L8_2)
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.pasv_triggered = nil
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroStarNoble_pasv
  L4_2 = L3_2.need_cast
  if 0 < L4_2 then
    L4_2 = A1_2.battle
    L5_2 = L4_2
    L4_2 = L4_2.is_finished
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L5_2 = L3_2
      L4_2 = L3_2.do_attack
      L4_2(L5_2)
      L4_2 = L3_2.need_cast
      L4_2 = L4_2 - 1
      L3_2.need_cast = L4_2
    end
  end
  L4_2 = A1_2.pasv_triggered
  if not L4_2 then
    if L3_2 then
      L4_2 = A1_2.battle
      L5_2 = L4_2
      L4_2 = L4_2.foreach_alive_unit
      L6_2 = A1_2.self_camp
      L6_2 = -L6_2
      L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
      for L7_2 in L4_2, L5_2, L6_2 do
        L9_2 = L7_2
        L8_2 = L7_2.add_must_die
        L10_2 = {}
        L10_2.caster = A1_2
        L8_2(L9_2, L10_2)
      end
    end
    A1_2.pasv_triggered = true
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A2_2.self_camp
  L5_2 = A1_2.self_camp
  if L4_2 ~= L5_2 then
    L4_2 = A2_2.config
    L4_2 = L4_2.is_summoned
    if not L4_2 then
      L4_2 = A1_2.skills
      L4_2 = L4_2.HeroStarNoble_pasv
      if L4_2 then
        L5_2 = L4_2.need_cast
        L5_2 = L5_2 + 1
        L4_2.need_cast = L5_2
      end
      L5_2 = A1_2.skills
      L5_2 = L5_2.HeroStarNoble_pasv2
      if L5_2 then
        L6_2 = L5_2.dmg_mod
        L6_2 = L6_2 + 1
        L5_2.dmg_mod = L6_2
      end
    end
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroStarNoble_pasv2
  if L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.power
    L7_2 = L7_2(L8_2)
    L8_2 = L6_2.dmg_mod
    L9_2 = L6_2.def
    L9_2 = L9_2.script_args
    L9_2 = L9_2[2]
    L8_2 = L8_2 * L9_2
    L7_2 = L7_2 + L8_2
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L7_1 = hero
L8_1 = override_method
L9_1 = hero
L9_1 = L9_1.reset
L10_1 = L1_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.reset = L8_1
L7_1 = hero
L7_1 = L7_1.skills
L7_1 = L7_1.HeroStarNoble_atk
if L7_1 then
  L9_1 = L7_1
  L8_1 = L7_1.register_additional_effect
  L10_1 = Defs
  L10_1 = L10_1.effects
  L10_1 = L10_1.by_name
  L11_1 = hero
  L11_1 = L11_1.def
  L11_1 = L11_1.skelet
  L11_1 = L0_1[L11_1]
  L11_1 = L11_1.atk_goal
  L10_1 = L10_1[L11_1]
  L8_1(L9_1, L10_1)
end
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroStarNoble_ult
if L8_1 then
  L9_1 = override_method
  L10_1 = L8_1.take_effect_on
  L11_1 = L2_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.take_effect_on = L9_1
end
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroStarNoble_atk3
if L9_1 then
  L11_1 = L9_1
  L10_1 = L9_1.register_additional_effect
  L12_1 = Defs
  L12_1 = L12_1.effects
  L12_1 = L12_1.by_name
  L13_1 = hero
  L13_1 = L13_1.def
  L13_1 = L13_1.skelet
  L13_1 = L0_1[L13_1]
  L13_1 = L13_1.sp3_goal
  L12_1 = L12_1[L13_1]
  L10_1(L11_1, L12_1)
end
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroStarNoble_pasv
if L10_1 then
  L11_1 = hero
  L12_1 = L11_1
  L11_1 = L11_1.register_additional_effect
  L13_1 = Defs
  L13_1 = L13_1.effects
  L13_1 = L13_1.by_name
  L13_1 = L13_1.Mark_death
  L11_1(L12_1, L13_1)
  L10_1.need_cast = 0
  L11_1 = hero
  L12_1 = override_method
  L13_1 = hero
  L13_1 = L13_1.do_delay_damage
  L14_1 = L4_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.do_delay_damage = L12_1
  L11_1 = hero
  L12_1 = override_method
  L13_1 = hero
  L13_1 = L13_1.reset
  L14_1 = L3_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.reset = L12_1
end
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroStarNoble_pasv2
if L8_1 and L11_1 then
  L12_1 = override_method
  L13_1 = L8_1.power
  L14_1 = L6_1
  L12_1 = L12_1(L13_1, L14_1)
  L8_1.power = L12_1
  L11_1.dmg_mod = 0
end
if L10_1 or L11_1 then
  L12_1 = hero
  L13_1 = override_method
  L14_1 = hero
  L14_1 = L14_1.handle_unit_die_event
  L15_1 = L5_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.handle_unit_die_event = L13_1
end
