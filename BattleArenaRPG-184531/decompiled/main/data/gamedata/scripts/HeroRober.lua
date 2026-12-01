local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1
L0_1 = {}
L1_1 = {}
L1_1.sp1_goal = "HeroRober_sp1_goal"
L1_1.sp2_bullet = "animation_HeroRober_sp2_bullet"
L1_1.sp2_goal = "HeroRober_sp2_goal"
L1_1.sp3_goal = "HeroRober_sp3_goal"
L1_1.atk_goal = "HeroRober_atk_goal"
L0_1.HeroRober = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroRober_epic_1_sp1_goal"
L1_1.sp2_bullet = "animation_HeroRober_epic_1_sp2_bullet"
L1_1.sp2_goal = "HeroRober_epic_1_sp2_goal"
L1_1.sp3_goal = "HeroRober_epic_1_sp3_goal"
L1_1.atk_goal = "HeroRober_epic_1_atk_goal"
L0_1.HeroRober_epic_1 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroRober_epic_1_sp1_goal"
L1_1.sp2_bullet = "animation_HeroRober_epic_2_sp2_bullet"
L1_1.sp2_goal = "HeroRober_epic_2_sp2_goal"
L1_1.sp3_goal = "HeroRober_epic_1_sp3_goal"
L1_1.atk_goal = "HeroRober_epic_2_atk_goal"
L0_1.HeroRober_epic_2 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroRober_ult
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroRober_atk
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroRober_atk2
  L6_2 = A1_2.skills
  L6_2 = L6_2.HeroRober_atk3
  if L3_2 then
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L3_2.def
    L9_2 = {}
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp1_goal
    L9_2.impact_effect_name = L10_2
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L11_2 = L0_1[L2_2]
    L11_2 = L11_2.sp1_goal
    L10_2 = L10_2[L11_2]
    L9_2.impact_effect = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L3_2.def = L7_2
  end
  if L4_2 then
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L4_2.def
    L9_2 = {}
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.atk_goal
    L9_2.impact_effect_name = L10_2
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L11_2 = L0_1[L2_2]
    L11_2 = L11_2.atk_goal
    L10_2 = L10_2[L11_2]
    L9_2.impact_effect = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L4_2.def = L7_2
  end
  if L5_2 then
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L5_2.def
    L9_2 = {}
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp2_bullet
    L9_2.tile_art = L10_2
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L11_2 = L0_1[L2_2]
    L11_2 = L11_2.sp2_goal
    L10_2 = L10_2[L11_2]
    L9_2.point_effect = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L5_2.def = L7_2
  end
  if L6_2 then
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L6_2.def
    L9_2 = {}
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp3_goal
    L9_2.impact_effect_name = L10_2
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L11_2 = L0_1[L2_2]
    L11_2 = L11_2.sp3_goal
    L10_2 = L10_2[L11_2]
    L9_2.impact_effect = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.def = L7_2
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = nil
  L4_2 = A1_2.buff_def
  L5_2 = math
  L5_2 = L5_2.abs
  L6_2 = A2_2.orig_attribs
  L6_2 = L6_2.MAGIC_RESISTANCE
  L5_2 = L5_2(L6_2)
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L5_2 = L5_2 * L6_2
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = L4_2
  L8_2 = {}
  L9_2 = -L5_2
  L8_2.MAGIC_RESISTANCE = L9_2
  L6_2 = L6_2(L7_2, L8_2)
  A1_2.buff_def = L6_2
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2)
  L3_2 = L6_2
  A1_2.buff_def = L4_2
  return L3_2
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
  L4_2 = L2_2
  L3_2 = L2_2.enable_jumps
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L3_2(L4_2, L5_2)
  return L2_2
end

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  return L2_2
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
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
      L5_2 = A2_2.remove_positive_buffs
      L5_2(L6_2)
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A2_2
    L4_2 = A2_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = A2_2
      L4_2 = A2_2.take_damage
      L6_2 = {}
      L7_2 = A1_2.def
      L7_2 = L7_2.script_args
      L7_2 = L7_2[1]
      L6_2.amount = L7_2
      L7_2 = Constants
      L7_2 = L7_2.damage_type
      L7_2 = L7_2.holy
      L6_2.damage_type = L7_2
      L6_2.field = "mp"
      L7_2 = A1_2.unit
      L6_2.source = L7_2
      L4_2(L5_2, L6_2)
      L5_2 = A2_2
      L4_2 = A2_2.hurt
      L4_2(L5_2)
    end
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = nil
  L5_2 = A2_2.field
  L6_2 = A1_2.HeroRober_pasv_active
  if L6_2 and L5_2 == "hp" then
    L6_2 = A1_2.skills
    L6_2 = L6_2.HeroRober_pasv
    L7_2 = L6_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L7_2 = L3_2 * L7_2
    if L3_2 <= L7_2 then
      L7_2 = L3_2
    end
    L8_2 = L6_2.reflected_damage
    L8_2 = L8_2 + L7_2
    L6_2.reflected_damage = L8_2
  end
  L6_2 = L3_2
  L7_2 = L4_2
  return L6_2, L7_2
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroRober_pasv
  if L3_2 then
    L4_2 = A1_2.HeroRober_pasv_active
    if L4_2 then
      L5_2 = A1_2
      L4_2 = A1_2.get_affected_camp
      L6_2 = A1_2.opp_camp
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = ipairs
      L6_2 = L4_2
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L11_2 = L9_2
        L10_2 = L9_2.is_alive
        L10_2 = L10_2(L11_2)
        if L10_2 then
          L11_2 = L9_2
          L10_2 = L9_2.take_damage
          L12_2 = {}
          L13_2 = L3_2.reflected_damage
          L12_2.amount = L13_2
          L13_2 = Constants
          L13_2 = L13_2.damage_type
          L13_2 = L13_2.holy
          L12_2.damage_type = L13_2
          L12_2.field = "hp"
          L12_2.source = A1_2
          L10_2(L11_2, L12_2)
        end
      end
      L3_2.reflected_damage = 0
    end
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.caster
  L3_2 = A1_2.caster
  L3_2 = L3_2.HeroRober_pasv_active
  if not L3_2 then
    L3_2 = 0
  end
  L3_2 = L3_2 - 1
  L2_2.HeroRober_pasv_active = L3_2
  L2_2 = A1_2.caster
  L2_2 = L2_2.HeroRober_pasv_active
  if L2_2 <= 0 then
    L2_2 = A1_2.caster
    L2_2.HeroRober_pasv_active = nil
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.caster
  L3_2 = A1_2.caster
  L3_2 = L3_2.HeroRober_pasv_active
  if not L3_2 then
    L3_2 = 0
  end
  L3_2 = L3_2 + 1
  L2_2.HeroRober_pasv_active = L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = L4_2.skills
  L5_2 = L5_2.HeroRober_pasv
  if L5_2 then
    L6_2 = Defs
    L6_2 = L6_2.buffs
    L6_2 = L6_2.by_id
    L7_2 = L5_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[2]
    L6_2 = L6_2[L7_2]
    L7_2 = Buff
    L7_2 = L7_2.create
    L8_2 = L6_2
    L9_2 = L4_2
    L10_2 = L4_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = override_method
    L9_2 = L7_2.on_removed
    L10_2 = L9_1
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.on_removed = L8_2
    L8_2 = override_method
    L9_2 = L7_2.on_added
    L10_2 = L10_1
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.on_added = L8_2
    L9_2 = L4_2
    L8_2 = L4_2.add_buff
    L10_2 = L7_2
    L11_2 = L4_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroRober_pasv
  L7_2 = L6_2.def
  L7_2 = L7_2.base_value
  L4_2 = L4_2 + L7_2
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroRober_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.plus_mul
    L8_2 = A1_2.unit
    L8_2 = L8_2.attribs
    L9_2 = L6_2.def
    L9_2 = L9_2.plus_attr
    L8_2 = L8_2[L9_2]
    if not L8_2 then
      L8_2 = 0
    end
    L9_2 = L7_2 * L8_2
    L10_2 = L6_2.def
    L10_2 = L10_2.script_args
    L10_2 = L10_2[1]
    L9_2 = L9_2 + L10_2
    L4_2 = L4_2 + L9_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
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
      L6_2 = A2_2.def
      L6_2 = L6_2.role
      L7_2 = Constants
      L7_2 = L7_2.unit_role
      L7_2 = L7_2.doctor
      if L6_2 == L7_2 then
        L6_2 = A1_2.unit
        L6_2 = L6_2.skills
        L6_2 = L6_2.HeroRober_pasv2
        if L6_2 then
          L8_2 = L6_2
          L7_2 = L6_2.take_effect_on
          L9_2 = A2_2
          L7_2(L8_2, L9_2)
        end
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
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
  L6_2 = L0_1[L3_2]
  L6_2 = L6_2.sp2_bullet
  L4_2(L5_2, L6_2)
end

L16_1 = hero
L17_1 = override_method
L18_1 = hero
L18_1 = L18_1.reset
L19_1 = L1_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.reset = L17_1
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroRober_atk
if L16_1 then
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L20_1 = hero
  L20_1 = L20_1.def
  L20_1 = L20_1.skelet
  L20_1 = L0_1[L20_1]
  L20_1 = L20_1.atk_goal
  L19_1 = L19_1[L20_1]
  L17_1(L18_1, L19_1)
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroRober_ult
if L17_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L21_1 = hero
  L21_1 = L21_1.def
  L21_1 = L21_1.skelet
  L21_1 = L0_1[L21_1]
  L21_1 = L21_1.sp1_goal
  L20_1 = L20_1[L21_1]
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L17_1.create_buff
  L20_1 = L2_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.create_buff = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroRober_atk2
if L18_1 then
  L20_1 = L17_1
  L19_1 = L17_1.register_additional_effect
  L21_1 = Defs
  L21_1 = L21_1.effects
  L21_1 = L21_1.by_name
  L22_1 = hero
  L22_1 = L22_1.def
  L22_1 = L22_1.skelet
  L22_1 = L0_1[L22_1]
  L22_1 = L22_1.sp2_goal
  L21_1 = L21_1[L22_1]
  L19_1(L20_1, L21_1)
  L19_1 = override_method
  L20_1 = L18_1.preload_resources
  L21_1 = L15_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.preload_resources = L19_1
  L19_1 = override_method
  L20_1 = L18_1.create_projectile
  L21_1 = L3_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.create_projectile = L19_1
  L19_1 = override_method
  L20_1 = L18_1.calc_track_multiplier
  L21_1 = L4_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.calc_track_multiplier = L19_1
  L19_1 = override_method
  L20_1 = L18_1.take_effect_on
  L21_1 = L5_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_on = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroRober_atk3
if L19_1 then
  L21_1 = L17_1
  L20_1 = L17_1.register_additional_effect
  L22_1 = Defs
  L22_1 = L22_1.effects
  L22_1 = L22_1.by_name
  L23_1 = hero
  L23_1 = L23_1.def
  L23_1 = L23_1.skelet
  L23_1 = L0_1[L23_1]
  L23_1 = L23_1.sp3_goal
  L22_1 = L22_1[L23_1]
  L20_1(L21_1, L22_1)
  L20_1 = override_method
  L21_1 = L19_1.take_effect_on
  L22_1 = L6_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.take_effect_on = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroRober_pasv
if L20_1 and L19_1 then
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_buff
  L23_1 = L20_1.def
  L23_1 = L23_1.script_args
  L23_1 = L23_1[2]
  L21_1(L22_1, L23_1)
  L21_1 = override_method
  L22_1 = L19_1.take_effect_at
  L23_1 = L11_1
  L21_1 = L21_1(L22_1, L23_1)
  L19_1.take_effect_at = L21_1
  L21_1 = override_method
  L22_1 = L19_1.power
  L23_1 = L12_1
  L21_1 = L21_1(L22_1, L23_1)
  L19_1.power = L21_1
  L20_1.reflected_damage = 0
  L21_1 = hero
  L22_1 = override_method
  L23_1 = hero
  L23_1 = L23_1.take_damage
  L24_1 = L7_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.take_damage = L22_1
  L21_1 = hero
  L22_1 = override_method
  L23_1 = hero
  L23_1 = L23_1.do_delay_damage
  L24_1 = L8_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.do_delay_damage = L22_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroRober_pasv2
if L21_1 then
  L22_1 = override_method
  L23_1 = L17_1.power
  L24_1 = L13_1
  L22_1 = L22_1(L23_1, L24_1)
  L17_1.power = L22_1
  L22_1 = override_method
  L23_1 = L17_1.take_effect_on
  L24_1 = L14_1
  L22_1 = L22_1(L23_1, L24_1)
  L17_1.take_effect_on = L22_1
end
