local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = {}
L1_1 = {}
L1_1.sp1_explosion = "HeroNightKnight_sp1_explosion"
L1_1.sp1_bullet = "animation_HeroNightKnight_sp1_bullet"
L1_1.sp3_goal = "HeroNightKnight_sp3_goal"
L0_1.HeroNightKnight = L1_1
L1_1 = {}
L1_1.sp1_explosion = "HeroNightKnight_epic_1_sp1_explosion"
L1_1.sp1_bullet = "animation_HeroNightKnight_epic_1_sp1_bullet"
L1_1.sp3_goal = "HeroNightKnight_sp3_goal"
L0_1.HeroNightKnight_epic_1 = L1_1
L1_1 = {}
L1_1.sp1_explosion = "HeroNightKnight_epic_2_sp1_explosion"
L1_1.sp1_bullet = "animation_HeroNightKnight_epic_2_sp1_bullet"
L1_1.sp3_goal = "HeroNightKnight_epic_2_sp3_goal"
L0_1.HeroNightKnight_epic_2 = L1_1
L1_1 = {}
L1_1.sp1_explosion = "HeroNightKnight_epic_3_sp1_explosion"
L1_1.sp1_bullet = "animation_HeroNightKnight_epic_3_sp1_bullet"
L1_1.sp3_goal = "HeroNightKnight_sp3_goal"
L0_1.HeroNightKnight_epic_3 = L1_1
L1_1 = {}
L1_1.sp1_explosion = "HeroNightKnight_epic_4_sp1_explosion"
L1_1.sp1_bullet = "animation_HeroNightKnight_epic_4_sp1_bullet"
L1_1.sp3_goal = "HeroNightKnight_epic_4_sp3_goal"
L0_1.HeroNightKnight_epic_4 = L1_1
L1_1 = {}
L1_1.sp1_explosion = "HeroNightKnight_epic_5_sp1_explosion"
L1_1.sp1_bullet = "animation_HeroNightKnight_epic_5_sp1_bullet"
L1_1.sp3_goal = "HeroNightKnight_epic_5_sp3_goal"
L0_1.HeroNightKnight_epic_5 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroNightKnight_ult
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroNightKnight_atk3
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp1_bullet
    L7_2.tile_art = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp1_explosion
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp1_explosion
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
    L7_2.impact_effect = L8_2
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp3_goal
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = nil
  L3_2 = A0_2
  L2_2 = A0_2.get_affected_camp
  L4_2 = A0_2.opp_camp
  L4_2 = -L4_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    if L7_2 == A0_2 then
      L8_2 = table
      L8_2 = L8_2.remove
      L9_2 = L2_2
      L10_2 = L6_2
      L8_2(L9_2, L10_2)
      break
    end
  end
  L3_2 = #L2_2
  if 0 < L3_2 then
    L3_2 = A0_2.battle
    L3_2 = L3_2.rand
    L5_2 = L3_2
    L4_2 = L3_2.random
    L6_2 = 1
    L7_2 = #L2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L1_2 = L2_2[L4_2]
  end
  return L1_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.target
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.add_projectile
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = nil
  return L3_2
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A1_2.unit
    L6_2 = L5_2.skills
    L6_2 = L6_2.HeroNightKnight_pasv2
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L7_2 = L7_2 * L4_2
    L7_2 = L7_2 / 100
    if L6_2 then
      L8_2 = L6_2.def
      L8_2 = L8_2.script_args
      L8_2 = L8_2[2]
      L7_2 = L7_2 + L8_2
    end
    L8_2 = L5_2.attribs
    L8_2 = L8_2.HP
    L9_2 = L5_2.hp
    if L8_2 == L9_2 then
      L8_2 = L2_1
      L9_2 = L5_2
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L10_2 = L8_2
        L9_2 = L8_2.take_heal
        L11_2 = L7_2
        L12_2 = "hp"
        L13_2 = L5_2
        L9_2(L10_2, L11_2, L12_2, L13_2)
      end
    else
      L9_2 = L5_2
      L8_2 = L5_2.take_heal
      L10_2 = L7_2
      L11_2 = "hp"
      L12_2 = L5_2
      L8_2(L9_2, L10_2, L11_2, L12_2)
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroNightKnight_pasv2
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

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L4_2 = L2_2
  L3_2 = L2_2.remove_buff_by_id
  L5_2 = 489
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.bound_target
  L4_2 = L2_2
  L3_2 = L2_2.remove_buff_by_id
  L5_2 = 488
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.target
  L3_2 = A1_2.unit
  L5_2 = L2_2
  L4_2 = L2_2.is_invulnerable
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L2_2
    L4_2 = L2_2.add_invulnerable_popup
    L4_2(L5_2)
    L4_2 = false
    return L4_2
  end
  L3_2.target = L2_2
  L4_2 = L2_2.current_skill
  if L4_2 then
    L4_2 = L2_2.current_skill
    L5_2 = L4_2
    L4_2 = L4_2.interrupt
    L4_2(L5_2)
  end
  L5_2 = L2_2
  L4_2 = L2_2.add_effect
  L6_2 = {}
  L7_2 = Defs
  L7_2 = L7_2.effects
  L7_2 = L7_2.by_name
  L8_2 = A1_2.unit
  L8_2 = L8_2.def
  L8_2 = L8_2.skelet
  L8_2 = L0_1[L8_2]
  L8_2 = L8_2.sp3_goal
  L7_2 = L7_2[L8_2]
  L6_2.def = L7_2
  L4_2(L5_2, L6_2)
  L4_2 = 488
  L5_2 = A1_2.def
  L5_2 = L5_2.base_value
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = Defs
  L7_2 = L7_2.buffs
  L7_2 = L7_2.by_id
  L7_2 = L7_2[L4_2]
  L8_2 = {}
  L9_2 = -L5_2
  L8_2.HEALTH_SUPPLY = L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = Buff
  L7_2 = L7_2.create
  L8_2 = L6_2
  L9_2 = L2_2
  L10_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = override_method
  L9_2 = L7_2.on_removed
  L10_2 = L6_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_removed = L8_2
  L9_2 = L2_2
  L8_2 = L2_2.add_buff
  L10_2 = L7_2
  L11_2 = L3_2
  L8_2(L9_2, L10_2, L11_2)
  L4_2 = 489
  L8_2 = common
  L8_2 = L8_2.wraptable
  L9_2 = Defs
  L9_2 = L9_2.buffs
  L9_2 = L9_2.by_id
  L9_2 = L9_2[L4_2]
  L10_2 = {}
  L11_2 = A1_2.def
  L11_2 = L11_2.script_args
  L11_2 = L11_2[1]
  L11_2 = L5_2 * L11_2
  L11_2 = L11_2 / 100
  L10_2.HEALTH_SUPPLY = L11_2
  L8_2 = L8_2(L9_2, L10_2)
  L6_2 = L8_2
  L8_2 = Buff
  L8_2 = L8_2.create
  L9_2 = L6_2
  L10_2 = L3_2
  L11_2 = L3_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L7_2 = L8_2
  L7_2.bound_target = L2_2
  L8_2 = override_method
  L9_2 = L7_2.on_removed
  L10_2 = L7_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_removed = L8_2
  L9_2 = L3_2
  L8_2 = L3_2.add_buff
  L10_2 = L7_2
  L11_2 = L3_2
  L8_2(L9_2, L10_2, L11_2)
end

function L9_1(A0_2, A1_2, A2_2)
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
  L6_2 = L0_1[L3_2]
  L6_2 = L6_2.sp1_bullet
  L4_2(L5_2, L6_2)
end

L10_1 = hero
L11_1 = override_method
L12_1 = hero
L12_1 = L12_1.reset
L13_1 = L1_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.reset = L11_1
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroNightKnight_ult
L12_1 = L10_1
L11_1 = L10_1.register_additional_effect
L13_1 = Defs
L13_1 = L13_1.effects
L13_1 = L13_1.by_name
L14_1 = hero
L14_1 = L14_1.def
L14_1 = L14_1.skelet
L14_1 = L0_1[L14_1]
L14_1 = L14_1.sp1_explosion
L13_1 = L13_1[L14_1]
L11_1(L12_1, L13_1)
L11_1 = override_method
L12_1 = L10_1.take_effect_on
L13_1 = L4_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.take_effect_on = L11_1
L11_1 = override_method
L12_1 = L10_1.create_projectile
L13_1 = L3_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.create_projectile = L11_1
L11_1 = override_method
L12_1 = L10_1.preload_resources
L13_1 = L9_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.preload_resources = L11_1
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroNightKnight_atk3
if L11_1 then
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_effect
  L14_1 = Defs
  L14_1 = L14_1.effects
  L14_1 = L14_1.by_name
  L15_1 = hero
  L15_1 = L15_1.def
  L15_1 = L15_1.skelet
  L15_1 = L0_1[L15_1]
  L15_1 = L15_1.sp3_goal
  L14_1 = L14_1[L15_1]
  L12_1(L13_1, L14_1)
  L12_1 = override_method
  L13_1 = L11_1.take_effect_at
  L14_1 = L8_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_at = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroNightKnight_pasv2
if L12_1 then
  L13_1 = override_method
  L14_1 = L10_1.power
  L15_1 = L5_1
  L13_1 = L13_1(L14_1, L15_1)
  L10_1.power = L13_1
end
