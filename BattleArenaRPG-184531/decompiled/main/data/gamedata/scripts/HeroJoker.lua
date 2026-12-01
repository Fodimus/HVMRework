local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.sp2_knife = "animation_HeroJoker_sp2_knife"
L2_1.HeroJoker = L3_1
L3_1 = {}
L3_1.sp2_knife = "animation_HeroJoker_epic_1_sp2_knife"
L2_1.HeroJoker_epic_1 = L3_1
L3_1 = {}
L3_1.sp2_knife = "animation_HeroJoker_epic_2_sp2_knife"
L2_1.HeroJoker_epic_2 = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroJoker_atk2
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = L2_1[L2_2]
    L7_2 = L7_2.sp2_knife
    L6_2.tile_art = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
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

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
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
  elseif L6_2 == 5 then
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

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.unit
  L3_2 = L3_2.skills
  L3_2 = L3_2.HeroJoker_pasv2
  if L3_2 then
    L5_2 = A2_2
    L4_2 = A2_2.take_damage
    L6_2 = {}
    L7_2 = L3_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L6_2.amount = L7_2
    L7_2 = Constants
    L7_2 = L7_2.damage_type
    L7_2 = L7_2.magic
    L6_2.damage_type = L7_2
    L6_2.field = "hp"
    L7_2 = A1_2.unit
    L6_2.source = L7_2
    L4_2(L5_2, L6_2)
  end
end

function L8_1(A0_2, A1_2)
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

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L7_2 = A3_2.def
  L7_2 = L7_2.role
  L8_2 = Constants
  L8_2 = L8_2.unit_role
  L8_2 = L8_2.tank
  if L7_2 == L8_2 then
    L4_2 = L4_2 * L6_2
  end
  L7_2 = A1_2.unit
  L7_2 = L7_2.skills
  L7_2 = L7_2.HeroJoker_pasv2
  if L7_2 then
    L8_2 = L7_2.def
    L8_2 = L8_2.base_value
    L4_2 = L4_2 + L8_2
  end
  L8_2 = L4_2
  L9_2 = L5_2
  return L8_2, L9_2
end

function L10_1(A0_2, A1_2, A2_2)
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

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroJoker_pasv
  if L4_2 and L6_2 then
    L7_2 = 480
    L8_2 = A1_2.unit
    L9_2 = L6_2.def
    L9_2 = L9_2.script_args
    L9_2 = L9_2[1]
    L10_2 = common
    L10_2 = L10_2.wraptable
    L11_2 = Defs
    L11_2 = L11_2.buffs
    L11_2 = L11_2.by_id
    L11_2 = L11_2[L7_2]
    L12_2 = {}
    L12_2.HEALTH_SUPPLY = L9_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = Buff
    L11_2 = L11_2.create
    L12_2 = L10_2
    L13_2 = L8_2
    L14_2 = L8_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L13_2 = L8_2
    L12_2 = L8_2.add_buff
    L14_2 = L11_2
    L15_2 = L8_2
    L12_2(L13_2, L14_2, L15_2)
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  A1_2.target = nil
  return L2_2
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroJoker_atk3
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

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroJoker_atk3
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

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.skills
  L2_2 = L2_2.HeroJoker_atk3
  if L2_2 then
    L3_2 = L2_2.affected_debuff_list
    L3_2 = L3_2[A1_2]
    if not L3_2 then
      L3_2 = 0
    end
    L4_2 = L2_2.def
    L4_2 = L4_2.script_args
    L4_2 = L4_2[3]
    if L3_2 < L4_2 then
      L5_2 = 390
      L6_2 = L2_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[2]
      L7_2 = common
      L7_2 = L7_2.wraptable
      L8_2 = Defs
      L8_2 = L8_2.buffs
      L8_2 = L8_2.by_id
      L8_2 = L8_2[L5_2]
      L9_2 = {}
      L9_2.PHYSICAL_ARMOR = L6_2
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = Buff
      L8_2 = L8_2.create
      L9_2 = L7_2
      L10_2 = A1_2
      L11_2 = A0_2
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      L9_2 = override_method
      L10_2 = L8_2.on_removed
      L11_2 = L13_1
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.on_removed = L9_2
      L9_2 = override_method
      L10_2 = L8_2.on_added
      L11_2 = L14_1
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.on_added = L9_2
      L10_2 = A1_2
      L9_2 = A1_2.add_buff
      L11_2 = L8_2
      L12_2 = A0_2
      L9_2(L10_2, L11_2, L12_2)
    end
  end
end

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L15_1
    L5_2 = A1_2.unit
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
  end
  return L3_2
end

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = A1_2.unit
  L5_2 = L5_2.def
  L5_2 = L5_2.skelet
  L5_2 = L2_1[L5_2]
  L5_2 = L5_2.sp2_knife
  L3_2(L4_2, L5_2)
end

L18_1 = hero
L19_1 = override_method
L20_1 = hero
L20_1 = L20_1.reset
L21_1 = L3_1
L19_1 = L19_1(L20_1, L21_1)
L18_1.reset = L19_1
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroJoker_ult
L20_1 = L18_1
L19_1 = L18_1.register_additional_buff
L21_1 = L0_1
L19_1(L20_1, L21_1)
L19_1 = override_method
L20_1 = L18_1.start
L21_1 = L5_1
L19_1 = L19_1(L20_1, L21_1)
L18_1.start = L19_1
L19_1 = override_method
L20_1 = L18_1.calc_events_multiplier
L21_1 = L4_1
L19_1 = L19_1(L20_1, L21_1)
L18_1.calc_events_multiplier = L19_1
L19_1 = override_method
L20_1 = L18_1.finish
L21_1 = L8_1
L19_1 = L19_1(L20_1, L21_1)
L18_1.finish = L19_1
L19_1 = override_method
L20_1 = L18_1.select_target
L21_1 = L10_1
L19_1 = L19_1(L20_1, L21_1)
L18_1.select_target = L19_1
L19_1 = override_method
L20_1 = L18_1.take_effect_at
L21_1 = L6_1
L19_1 = L19_1(L20_1, L21_1)
L18_1.take_effect_at = L19_1
L19_1 = override_method
L20_1 = L18_1.power
L21_1 = L9_1
L19_1 = L19_1(L20_1, L21_1)
L18_1.power = L19_1
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroJoker_atk2
if L19_1 then
  L20_1 = {}
  L19_1.target_list = L20_1
  L20_1 = override_method
  L21_1 = L19_1.create_projectile
  L22_1 = L12_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.create_projectile = L20_1
  L20_1 = override_method
  L21_1 = L19_1.preload_resources
  L22_1 = L17_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.preload_resources = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroJoker_atk3
if L20_1 then
  L21_1 = {}
  L20_1.affected_debuff_list = L21_1
  L21_1 = override_method
  L22_1 = L20_1.take_effect_on
  L23_1 = L16_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_on = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroJoker_pasv
if L21_1 then
  L22_1 = override_method
  L23_1 = L19_1.take_effect_on
  L24_1 = L11_1
  L22_1 = L22_1(L23_1, L24_1)
  L19_1.take_effect_on = L22_1
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroJoker_pasv2
if L22_1 then
  L24_1 = L22_1
  L23_1 = L22_1.register_additional_buff
  L25_1 = 480
  L23_1(L24_1, L25_1)
  L23_1 = override_method
  L24_1 = L18_1.on_missed_hit
  L25_1 = L7_1
  L23_1 = L23_1(L24_1, L25_1)
  L18_1.on_missed_hit = L23_1
end
