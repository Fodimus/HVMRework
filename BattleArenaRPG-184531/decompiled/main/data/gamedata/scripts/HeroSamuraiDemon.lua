local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1
L0_1 = 5019
L1_1 = 18
L2_1 = require
L3_1 = "model.battle.buffs.defend"
L2_1 = L2_1(L3_1)
L3_1 = {}
L4_1 = {}
L4_1.tornado = "animation_HeroSamuraiDemon_Sp1_Tornado"
L3_1.HeroSamuraiDemon = L4_1
L4_1 = {}
L4_1.tornado = "animation_HeroSamuraiDemon_Sp1_Tornado"
L3_1.HeroSamuraiDemon_rare_1 = L4_1
L4_1 = {}
L4_1.tornado = "animation_HeroSamuraiDemon_Sp1_Tornado"
L3_1.HeroSamuraiDemon_epic_1 = L4_1
L4_1 = {}
L4_1.tornado = "animation_HeroSamuraiDemon_Sp1_Tornado"
L3_1.HeroSamuraiDemon_epic_2 = L4_1
L4_1 = {}
L4_1.tornado = "animation_HeroSamuraiDemon_Sp1_Tornado"
L3_1.HeroSamuraiDemon_epic_3 = L4_1
L4_1 = {}
L4_1.tornado = "animation_HeroSamuraiDemon_epic_4_Sp1_Tornado"
L3_1.HeroSamuraiDemon_epic_4 = L4_1
L4_1 = {}
L4_1.tornado = "animation_HeroSamuraiDemon_epic_4_Sp1_Tornado"
L3_1.HeroSamuraiDemon_epic_5 = L4_1
L4_1 = {}
L4_1.tornado = "animation_HeroSamuraiDemon_epic_4_Sp1_Tornado"
L3_1.HeroSamuraiDemon_epic_6 = L4_1
L4_1 = {}
L4_1.tornado = "animation_HeroSamuraiDemon_Sp1_Tornado"
L3_1.HeroSamuraiDemon_epic_7 = L4_1
L4_1 = {}
L4_1.tornado = "animation_HeroSamuraiDemon_epic_8_Sp1_Tornado"
L3_1.HeroSamuraiDemon_epic_8 = L4_1
L4_1 = {}
L4_1.tornado = "animation_HeroSamuraiDemon_epic_9_Sp1_Tornado"
L3_1.HeroSamuraiDemon_epic_9 = L4_1
L4_1 = {}
L4_1.tornado = "animation_HeroSamuraiDemon_epic_10_Sp1_Tornado"
L3_1.HeroSamuraiDemon_epic_10 = L4_1
L4_1 = {}
L4_1.tornado = "animation_HeroSamuraiDemon_Sp1_Tornado"
L3_1.HeroSamuraiDemon_epic_11 = L4_1
L4_1 = {}
L4_1.tornado = "animation_HeroSamuraiDemon_epic_12_Sp1_Tornado"
L3_1.HeroSamuraiDemon_epic_12 = L4_1
L4_1 = {}
L4_1.tornado = "animation_HeroSamuraiDemon_epic_13_Sp1_Tornado"
L3_1.HeroSamuraiDemon_epic_13 = L4_1
L4_1 = {}
L4_1.tornado = "animation_HeroSamuraiDemon_epic_10_Sp1_Tornado"
L3_1.HeroSamuraiDemon_epic_14 = L4_1
L4_1 = {}
L4_1.tornado = "animation_HeroSamuraiDemon_Sp1_Tornado"
L3_1.HeroSamuraiDemon_epic_15 = L4_1
L4_1 = {}
L4_1.tornado = "animation_HeroSamuraiDemon_Sp1_Tornado"
L3_1.HeroSamuraiDemon_epic_16 = L4_1
L4_1 = {}
L4_1.tornado = "animation_HeroSamuraiDemon_Sp1_Tornado"
L3_1.HeroSamuraiDemon_epic_17 = L4_1
L4_1 = {}
L4_1.tornado = "animation_HeroSamuraiDemon_Sp1_Tornado"
L3_1.HeroSamuraiDemon_epic_18 = L4_1
L4_1 = {}
L4_1.tornado = "animation_HeroSamuraiDemon_heroic_1_Sp1_Tornado"
L3_1.HeroSamuraiDemon_heroic_1 = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroSamuraiDemon_ult
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = L3_1[L2_2]
    L7_2 = L7_2.tornado
    L6_2.tile_art = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = 6
  return L2_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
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
  L6_2 = L2_1.create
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

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  A1_2.is_projectile = nil
  L2_2 = A1_2._origin_def
  if L2_2 then
    L2_2 = A1_2._origin_def
    A1_2.def = L2_2
    A1_2._origin_def = nil
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroSamuraiDemon_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L9_1(A0_2, A1_2, A2_2)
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

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroSamuraiDemon_pasv2
  L4_2 = L3_2.affected_debuff_list
  L5_2 = A1_2.unit
  L4_2 = L4_2[L5_2]
  if L4_2 and 0 < L4_2 then
    L5_2 = L3_2.affected_debuff_list
    L6_2 = A1_2.unit
    L7_2 = L4_2 - 1
    L5_2[L6_2] = L7_2
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2(L6_2)
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroSamuraiDemon_pasv2
  L4_2 = L3_2.affected_debuff_list
  L5_2 = A1_2.unit
  L4_2 = L4_2[L5_2]
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = L3_2.affected_debuff_list
  L6_2 = A1_2.unit
  L7_2 = L4_2 + 1
  L5_2[L6_2] = L7_2
  L5_2 = A0_2
  L6_2 = A1_2
  return L5_2(L6_2)
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroSamuraiDemon_pasv2
  if L3_2 then
    L4_2 = L3_2.affected_debuff_list
    L4_2 = L4_2[A1_2]
    if not L4_2 then
      L4_2 = 0
    end
    L5_2 = L3_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[3]
    if L4_2 < L5_2 then
      L6_2 = 390
      L7_2 = L3_2.def
      L7_2 = L7_2.script_args
      L7_2 = L7_2[2]
      L8_2 = common
      L8_2 = L8_2.wraptable
      L9_2 = Defs
      L9_2 = L9_2.buffs
      L9_2 = L9_2.by_id
      L9_2 = L9_2[L6_2]
      L10_2 = {}
      L10_2.PHYSICAL_ARMOR = L7_2
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = Buff
      L9_2 = L9_2.create
      L10_2 = L8_2
      L11_2 = A1_2
      L12_2 = L2_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L10_2 = override_method
      L11_2 = L9_2.on_removed
      L12_2 = L10_1
      L10_2 = L10_2(L11_2, L12_2)
      L9_2.on_removed = L10_2
      L10_2 = override_method
      L11_2 = L9_2.on_added
      L12_2 = L11_1
      L10_2 = L10_2(L11_2, L12_2)
      L9_2.on_added = L10_2
      L11_2 = A1_2
      L10_2 = A1_2.add_buff
      L12_2 = L9_2
      L13_2 = L2_2
      L10_2(L11_2, L12_2, L13_2)
    end
  end
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  if L5_2 then
    L6_2 = A1_2.attack_counter
    if L6_2 == 1 then
    else
      L6_2 = A1_2.attack_counter
      if L6_2 == 2 then
        L7_2 = L4_2
        L6_2 = L4_2.set_position_near_target
        L8_2 = L5_2
        L9_2 = 65
        L10_2 = 1
        L11_2 = 100
        L12_2 = 1
        L13_2 = L4_2.direction
        L13_2 = -L13_2
        L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
        L6_2 = L12_1
        L7_2 = A1_2
        L8_2 = L5_2
        L6_2(L7_2, L8_2)
        L6_2 = A1_2.is_projectile
        if not L6_2 then
          L6_2 = common
          L6_2 = L6_2.wraptable
          L7_2 = Defs
          L7_2 = L7_2.buffs
          L7_2 = L7_2.by_id
          L8_2 = L1_1
          L7_2 = L7_2[L8_2]
          L8_2 = {}
          L9_2 = A1_2.def
          L9_2 = L9_2.script_args
          L9_2 = L9_2[2]
          L8_2.time = L9_2
          L6_2 = L6_2(L7_2, L8_2)
          L7_2 = Buff
          L7_2 = L7_2.create
          L8_2 = L6_2
          L9_2 = L5_2
          L10_2 = L4_2
          L7_2 = L7_2(L8_2, L9_2, L10_2)
          L9_2 = L5_2
          L8_2 = L5_2.add_buff
          L10_2 = L7_2
          L11_2 = L4_2
          L8_2(L9_2, L10_2, L11_2)
        end
      else
        L6_2 = A0_2
        L7_2 = A1_2
        L8_2 = A1_2.target
        L8_2 = L8_2.position
        L9_2 = A3_2
        L6_2(L7_2, L8_2, L9_2)
      end
    end
  end
end

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.attack_counter
  if L2_2 == 1 then
    L2_2 = A0_2
    L3_2 = A1_2
    L2_2(L3_2)
  else
    L3_2 = A1_2
    L2_2 = A1_2.take_effect_at
    L2_2(L3_2)
  end
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.skill
  L3_2 = L3_2.unit
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L1_1
  L5_2 = L5_2[L6_2]
  L6_2 = {}
  L7_2 = A1_2.skill
  L7_2 = L7_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[2]
  L6_2.time = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = Buff
  L5_2 = L5_2.create
  L6_2 = L4_2
  L7_2 = A2_2
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = A2_2
  L6_2 = A2_2.add_buff
  L8_2 = L5_2
  L9_2 = L3_2
  L6_2(L7_2, L8_2, L9_2)
end

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  A1_2.is_projectile = true
  L2_2 = A1_2.target
  if L2_2 then
    L2_2 = Engine
    L2_2 = L2_2.calc_distance_sq
    L3_2 = A1_2.unit
    L3_2 = L3_2.position
    L4_2 = A1_2.target
    L4_2 = L4_2.position
    L2_2 = L2_2(L3_2, L4_2)
    L2_2 = L2_2 ^ 0.5
    L3_2 = math
    L3_2 = L3_2.floor
    L4_2 = L2_2 * 4
    L3_2 = L3_2(L4_2)
    L4_2 = A1_2.def
    A1_2._origin_def = L4_2
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2
    L7_2 = {}
    L7_2.tile_speed_xy = L3_2
    L5_2 = L5_2(L6_2, L7_2)
    A1_2.def = L5_2
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  L3_2 = override_method
  L4_2 = L2_2.hit
  L5_2 = L15_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.hit = L3_2
  return L2_2
end

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A3_2.def
  L6_2 = L6_2.role
  L7_2 = Constants
  L7_2 = L7_2.unit_role
  L7_2 = L7_2.tank
  if L6_2 == L7_2 then
    L6_2 = A1_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[2]
    L4_2 = L4_2 * L6_2
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L18_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = {}
  A1_2.affected_units = L4_2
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
  L6_2 = L2_1.create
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

function L20_1(A0_2, A1_2)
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

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A1_2.attack_counter
  L3_2 = L3_2 % 2
  if L3_2 == 0 then
    L3_2 = A1_2.target
    return L3_2
  end
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.get_affected_camp
  L6_2 = A1_2
  L5_2 = A1_2.affected_camp
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A1_2.unit
    if L8_2 ~= L9_2 then
      L9_2 = L8_2.buff_effects
      L9_2 = L9_2.untargetable
      if not L9_2 then
        L9_2 = Engine
        L9_2 = L9_2.calc_distance_linear
        L10_2 = L8_2.position
        L11_2 = A1_2.unit
        L11_2 = L11_2.position
        L9_2 = L9_2(L10_2, L11_2)
        L10_2 = A1_2.affected_units
        L10_2 = L10_2[L8_2]
        if not L10_2 then
          L10_2 = 0
        end
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = A1_2.target_list
        L13_2 = {}
        L13_2.time = L10_2
        L13_2.distance = L9_2
        L13_2.unit = L8_2
        L11_2(L12_2, L13_2)
      end
    end
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = A1_2.target_list
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.time
    L3_3 = A1_3.time
    if L2_3 == L3_3 then
      L2_3 = A0_3.distance
      L3_3 = A1_3.distance
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    L2_3 = A0_3.time
    L3_3 = A1_3.time
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.target_list
  L4_2 = L4_2[1]
  if L4_2 then
    L5_2 = A1_2.affected_units
    L6_2 = L4_2.unit
    L7_2 = A1_2.affected_units
    L8_2 = L4_2.unit
    L7_2 = L7_2[L8_2]
    if not L7_2 then
      L7_2 = 0
    end
    L7_2 = L7_2 + 1
    L5_2[L6_2] = L7_2
    L5_2 = L4_2.unit
    A1_2.target = L5_2
    L5_2 = A1_2.target
    return L5_2
  end
  L5_2 = A1_2.target
  return L5_2
end

function L22_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[2]
  L6_2 = A1_2.attack_counter
  L7_2 = L5_2 * 2
  if L6_2 <= L7_2 then
    L6_2 = A1_2.target
    if L6_2 then
      L6_2 = A1_2.attack_counter
      L6_2 = L6_2 % 2
      if L6_2 == 1 then
        L7_2 = L4_2
        L6_2 = L4_2.set_position_near_target
        L8_2 = A1_2.target
        L9_2 = 65
        L10_2 = 1
        L11_2 = 100
        L12_2 = 1
        L13_2 = L4_2.direction
        L13_2 = -L13_2
        L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
      else
        L6_2 = A0_2
        L7_2 = A1_2
        L8_2 = A1_2.target
        L8_2 = L8_2.position
        L9_2 = A3_2
        L6_2(L7_2, L8_2, L9_2)
        L6_2 = L4_2.skills
        L6_2 = L6_2.HeroSamuraiDemon_pasv
        if L6_2 then
          L8_2 = L4_2
          L7_2 = L4_2.take_heal
          L9_2 = L6_2.def
          L9_2 = L9_2.base_value
          L10_2 = "hp"
          L11_2 = L4_2
          L7_2(L8_2, L9_2, L10_2, L11_2)
        end
        A1_2.target = nil
        L7_2 = {}
        A1_2.target_list = L7_2
      end
    end
  else
    L7_2 = L4_2
    L6_2 = L4_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L7_2 = A1_2
      L6_2 = A1_2.interrupt
      L6_2(L7_2)
    end
  end
end

function L23_1(A0_2, A1_2, A2_2)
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
  L6_2 = L6_2.tornado
  L4_2(L5_2, L6_2)
end

L24_1 = hero
L25_1 = override_method
L26_1 = hero
L26_1 = L26_1.reset
L27_1 = L4_1
L25_1 = L25_1(L26_1, L27_1)
L24_1.reset = L25_1
L24_1 = hero
L24_1 = L24_1.skills
L24_1 = L24_1.HeroSamuraiDemon_ult
L25_1 = override_method
L26_1 = L24_1.preload_resources
L27_1 = L23_1
L25_1 = L25_1(L26_1, L27_1)
L24_1.preload_resources = L25_1
L26_1 = L24_1
L25_1 = L24_1.register_additional_buff
L27_1 = L0_1
L25_1(L26_1, L27_1)
L26_1 = L24_1
L25_1 = L24_1.register_additional_buff
L27_1 = L1_1
L25_1(L26_1, L27_1)
L25_1 = override_method
L26_1 = L24_1.start
L27_1 = L6_1
L25_1 = L25_1(L26_1, L27_1)
L24_1.start = L25_1
L25_1 = override_method
L26_1 = L24_1.take_effect_at
L27_1 = L13_1
L25_1 = L25_1(L26_1, L27_1)
L24_1.take_effect_at = L25_1
L25_1 = override_method
L26_1 = L24_1.calc_events_multiplier
L27_1 = L5_1
L25_1 = L25_1(L26_1, L27_1)
L24_1.calc_events_multiplier = L25_1
L25_1 = override_method
L26_1 = L24_1.finish
L27_1 = L7_1
L25_1 = L25_1(L26_1, L27_1)
L24_1.finish = L25_1
L25_1 = override_method
L26_1 = L24_1.select_target
L27_1 = L9_1
L25_1 = L25_1(L26_1, L27_1)
L24_1.select_target = L25_1
L25_1 = override_method
L26_1 = L24_1.create_projectile
L27_1 = L16_1
L25_1 = L25_1(L26_1, L27_1)
L24_1.create_projectile = L25_1
L25_1 = override_method
L26_1 = L24_1.do_attack
L27_1 = L14_1
L25_1 = L25_1(L26_1, L27_1)
L24_1.do_attack = L25_1
L25_1 = hero
L25_1 = L25_1.skills
L25_1 = L25_1.HeroSamuraiDemon_atk2
if L25_1 then
  L26_1 = override_method
  L27_1 = L25_1.power
  L28_1 = L17_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.power = L26_1
end
L26_1 = hero
L26_1 = L26_1.skills
L26_1 = L26_1.HeroSamuraiDemon_atk3
if L26_1 then
  L27_1 = {}
  L26_1.target_list = L27_1
  L27_1 = override_method
  L28_1 = L26_1.start
  L29_1 = L19_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.start = L27_1
  L27_1 = override_method
  L28_1 = L26_1.select_target
  L29_1 = L21_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.select_target = L27_1
  L27_1 = override_method
  L28_1 = L26_1.calc_events_multiplier
  L29_1 = L18_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.calc_events_multiplier = L27_1
  L27_1 = override_method
  L28_1 = L26_1.take_effect_at
  L29_1 = L22_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.take_effect_at = L27_1
  L27_1 = override_method
  L28_1 = L26_1.finish
  L29_1 = L20_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.finish = L27_1
end
L27_1 = hero
L27_1 = L27_1.skills
L27_1 = L27_1.HeroSamuraiDemon_pasv2
if L27_1 then
  L28_1 = {}
  L27_1.affected_debuff_list = L28_1
  L29_1 = L27_1
  L28_1 = L27_1.register_additional_buff
  L30_1 = 390
  L28_1(L29_1, L30_1)
  L28_1 = override_method
  L29_1 = L24_1.power
  L30_1 = L8_1
  L28_1 = L28_1(L29_1, L30_1)
  L24_1.power = L28_1
end
