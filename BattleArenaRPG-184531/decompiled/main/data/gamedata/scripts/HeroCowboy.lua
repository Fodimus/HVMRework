local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = {}
L1_1 = {}
L1_1.sp2_bullet = "animation_HeroCowboy_sp2_bullet"
L1_1.sp2_goal = "HeroCowboy_sp2_exp"
L0_1.HeroCowboy = L1_1
L1_1 = {}
L1_1.sp2_bullet = "animation_HeroCowboy_sp2_bullet"
L1_1.sp2_goal = "HeroCowboy_sp2_exp"
L0_1.HeroCowboy_rare_1 = L1_1
L1_1 = {}
L1_1.sp2_bullet = "animation_HeroCowboy_epic_1_sp2_bullet"
L1_1.sp2_goal = "HeroCowboy_epic_1_sp2_exp"
L0_1.HeroCowboy_epic_1 = L1_1
L1_1 = {}
L1_1.sp2_bullet = "animation_HeroCowboy_epic_1_sp2_bullet"
L1_1.sp2_goal = "HeroCowboy_epic_1_sp2_exp"
L0_1.HeroCowboy_epic_2 = L1_1
L1_1 = {}
L1_1.sp2_bullet = "animation_HeroCowboy_sp2_bullet"
L1_1.sp2_goal = "HeroCowboy_sp2_exp"
L0_1.HeroCowboy_epic_3 = L1_1
L1_1 = {}
L1_1.sp2_bullet = "animation_HeroCowboy_epic_4_sp2_bullet"
L1_1.sp2_goal = "HeroCowboy_epic_4_sp2_exp"
L0_1.HeroCowboy_epic_4 = L1_1
L1_1 = {}
L1_1.sp2_bullet = "animation_HeroCowboy_heroic_1_sp2_bullet"
L1_1.sp2_goal = "HeroCowboy_heroic_1_sp2_exp"
L0_1.HeroCowboy_heroic_1 = L1_1
L1_1 = {}
L1_1.sp2_bullet = "animation_HeroCowboy_sp2_bullet"
L1_1.sp2_goal = "HeroCowboy_sp2_exp"
L0_1.HeroCowboy_epic_5 = L1_1
L1_1 = {}
L1_1.sp2_bullet = "animation_HeroCowboy_epic_6_sp2_bullet"
L1_1.sp2_goal = "HeroCowboy_epic_6_sp2_exp"
L0_1.HeroCowboy_epic_6 = L1_1
L1_1 = {}
L1_1.sp2_bullet = "animation_HeroCowboy_epic_4_sp2_bullet"
L1_1.sp2_goal = "HeroCowboy_epic_4_sp2_exp"
L0_1.HeroCowboy_epic_7 = L1_1
L1_1 = {}
L1_1.sp2_bullet = "animation_HeroCowboy_heroic_1_sp2_bullet"
L1_1.sp2_goal = "HeroCowboy_heroic_1_sp2_exp"
L0_1.HeroCowboy_epic_8 = L1_1
L1_1 = {}
L1_1.sp2_bullet = "animation_HeroCowboy_epic_1_sp2_bullet"
L1_1.sp2_goal = "HeroCowboy_epic_1_sp2_exp"
L0_1.HeroCowboy_epic_99 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroCowboy_atk2
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = L0_1[L2_2]
    L7_2 = L7_2.sp2_bullet
    L6_2.tile_art = L7_2
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp2_goal
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L7_2 = L0_1[L2_2]
    L7_2 = L7_2.sp2_goal
    L6_2.impact_effect_name = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2[A2_2]
  L4_2 = A0_2[A1_2]
  A0_2[A2_2] = L4_2
  A0_2[A1_2] = L3_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = #A0_2
  while 0 < L2_2 do
    L4_2 = A1_2
    L3_2 = A1_2.random
    L5_2 = 1
    L6_2 = #A0_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L4_2 = L2_1
    L5_2 = A0_2
    L6_2 = L3_2
    L7_2 = L2_2
    L4_2(L5_2, L6_2, L7_2)
    L2_2 = L2_2 - 1
  end
  return A0_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A1_2.dmg_counter = 0
  L2_2 = 4
  L3_2 = {}
  A1_2.holy_targets = L3_2
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.get_heroes_list
  L6_2 = A1_2
  L5_2 = A1_2.target_camp
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L4_2 = #L3_2
  if L4_2 <= 1 then
    L2_2 = 0
    L4_2 = A1_2.holy_targets
    L4_2[1] = true
  else
    L4_2 = math
    L4_2 = L4_2.min
    L5_2 = #L3_2
    L6_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = 1
    L6_2 = L4_2
    L7_2 = 1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = A1_2.holy_targets
      L10_2 = L8_2 <= 2
      L9_2[L8_2] = L10_2
    end
    L5_2 = L3_1
    L6_2 = A1_2.holy_targets
    L7_2 = A1_2.unit
    L7_2 = L7_2.battle
    L7_2 = L7_2.rand
    L5_2(L6_2, L7_2)
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L6_2 = L4_2
  L5_2 = L4_2.enable_track
  L7_2 = A1_2.target
  L5_2(L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.enable_jumps
  L7_2 = L2_2
  L5_2(L6_2, L7_2)
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L1_3 = A0_3.skill
    L1_3 = L1_3.unit
    L2_3 = L1_3
    L1_3 = L1_3.get_affected_camp
    L3_3 = A0_3.skill
    L4_3 = L3_3
    L3_3 = L3_3.target_camp
    L3_3 = L3_3(L4_3)
    L4_3 = nil
    L1_3 = L1_3(L2_3, L3_3, L4_3)
    L2_3 = L1_3[1]
    if not L2_3 then
      L2_3 = nil
      return L2_3
    end
    L2_3 = {}
    L3_3 = {}
    L4_3 = ipairs
    L5_3 = L1_3
    L4_3, L5_3, L6_3 = L4_3(L5_3)
    for L7_3, L8_3 in L4_3, L5_3, L6_3 do
      L9_3 = A0_3.affect_times
      L9_3 = L9_3[L8_3]
      if not L9_3 then
        L9_3 = 0
      end
      if 0 < L9_3 then
        L10_3 = A0_3.source
        if L8_3 ~= L10_3 then
          L10_3 = table
          L10_3 = L10_3.insert
          L11_3 = L3_3
          L12_3 = L8_3
          L10_3(L11_3, L12_3)
        end
      else
        L10_3 = table
        L10_3 = L10_3.insert
        L11_3 = L2_3
        L12_3 = L8_3
        L10_3(L11_3, L12_3)
      end
    end
    L4_3 = L2_3[1]
    if not L4_3 then
      L2_3 = L3_3
    end
    L4_3 = math
    L4_3 = L4_3.huge
    L5_3 = nil
    L6_3 = ipairs
    L7_3 = L2_3
    L6_3, L7_3, L8_3 = L6_3(L7_3)
    for L9_3, L10_3 in L6_3, L7_3, L8_3 do
      L11_3 = Engine
      L11_3 = L11_3.calc_distance_linear
      L12_3 = L10_3.position
      L13_3 = A0_3.source
      L13_3 = L13_3.position
      L11_3 = L11_3(L12_3, L13_3)
      L12_3 = A0_3.skill
      L12_3 = L12_3.min_range
      if L11_3 > L12_3 then
        L12_3 = A0_3.skill
        L12_3 = L12_3.max_range
        if L11_3 < L12_3 and L4_3 > L11_3 then
          L5_3 = L10_3
          L4_3 = L11_3
        end
      end
    end
    return L5_3
  end
  
  L4_2.find_next_target = L5_2
  return L4_2
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.dmg_counter
  if not L3_2 then
    L3_2 = 0
  end
  L3_2 = L3_2 + 1
  A1_2.dmg_counter = L3_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2.holy_targets
  if L5_2 then
    L5_2 = A1_2.holy_targets
    L6_2 = A1_2.dmg_counter
    L5_2 = L5_2[L6_2]
    if L5_2 and A2_2 then
      L6_2 = A2_2
      L5_2 = A2_2.is_alive
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L6_2 = A2_2
        L5_2 = A2_2.take_damage
        L7_2 = {}
        L8_2 = Constants
        L8_2 = L8_2.damage_type
        L8_2 = L8_2.holy
        L7_2.damage_type = L8_2
        L7_2.field = "hp"
        L8_2 = A1_2.def
        L8_2 = L8_2.script_args
        L8_2 = L8_2[1]
        L7_2.amount = L8_2
        L8_2 = A1_2.unit
        L7_2.source = L8_2
        L5_2(L6_2, L7_2)
      end
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = 4
  return L2_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.def
  L3_2 = A1_2.attack_counter
  if 1 < L3_2 then
    L3_2 = common
    L3_2 = L3_2.wraptable
    L4_2 = L2_2
    L5_2 = {}
    L5_2.crit = 10000
    L3_2 = L3_2(L4_2, L5_2)
    A1_2.def = L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
  A1_2.def = L2_2
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.unit
  L5_2 = L4_2.skills
  L5_2 = L5_2.HeroCowboy_pasv2
  L6_2 = L5_2.def
  L6_2 = L6_2.base_value
  L6_2 = L3_2 + L6_2
  return L6_2
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.HeroCowboy_pasv2
    if A2_2 then
      L8_2 = A2_2
      L7_2 = A2_2.is_alive
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L8_2 = A2_2
        L7_2 = A2_2.take_damage
        L9_2 = {}
        L10_2 = Constants
        L10_2 = L10_2.damage_type
        L10_2 = L10_2.holy
        L9_2.damage_type = L10_2
        L9_2.field = "hp"
        L10_2 = L6_2.def
        L10_2 = L10_2.script_args
        L10_2 = L10_2[1]
        L9_2.amount = L10_2
        L10_2 = A1_2.unit
        L9_2.source = L10_2
        L7_2(L8_2, L9_2)
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L10_1(A0_2, A1_2, A2_2)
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
  L6_2 = L6_2.sp2_bullet
  L4_2(L5_2, L6_2)
end

L11_1 = hero
L12_1 = override_method
L13_1 = hero
L13_1 = L13_1.reset
L14_1 = L1_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.reset = L12_1
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroCowboy_atk2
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
  L15_1 = L15_1.sp2_goal
  L14_1 = L14_1[L15_1]
  L12_1(L13_1, L14_1)
  L12_1 = override_method
  L13_1 = L11_1.preload_resources
  L14_1 = L10_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.preload_resources = L12_1
  L12_1 = override_method
  L13_1 = L11_1.create_projectile
  L14_1 = L4_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.create_projectile = L12_1
  L12_1 = override_method
  L13_1 = L11_1.calc_track_multiplier
  L14_1 = L6_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.calc_track_multiplier = L12_1
  L12_1 = override_method
  L13_1 = L11_1.take_effect_on
  L14_1 = L5_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_on = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroCowboy_atk3
if L12_1 then
  L13_1 = override_method
  L14_1 = L12_1.do_attack
  L15_1 = L7_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.do_attack = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroCowboy_ult
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroCowboy_pasv2
if L13_1 and L14_1 then
  L15_1 = override_method
  L16_1 = L13_1.power
  L17_1 = L8_1
  L15_1 = L15_1(L16_1, L17_1)
  L13_1.power = L15_1
  L15_1 = override_method
  L16_1 = L13_1.take_effect_on
  L17_1 = L9_1
  L15_1 = L15_1(L16_1, L17_1)
  L13_1.take_effect_on = L15_1
end
