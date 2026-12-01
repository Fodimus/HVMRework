local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = {}
L1_1 = {}
L1_1.ult = "HeroMerlin_sp1_explosion"
L1_1.atk = "HeroMerlin_atk_explosion"
L1_1.atk_tile = "animation_HeroMerlin_atk_bullet"
L1_1.atk2 = "HeroMerlin_sp2_explosion"
L1_1.atk3 = "HeroMerlin_sp3_explosion"
L1_1.atk3_chain = "animation_HeroMerlin_sp3_laser"
L0_1.HeroMerlin = L1_1
L1_1 = {}
L1_1.ult = "HeroMerlin_sp1_explosion"
L1_1.atk = "HeroMerlin_atk_explosion"
L1_1.atk_tile = "animation_HeroMerlin_atk_bullet"
L1_1.atk2 = "HeroMerlin_sp2_explosion"
L1_1.atk3 = "HeroMerlin_sp3_explosion"
L1_1.atk3_chain = "animation_HeroMerlin_sp3_laser"
L0_1.HeroMerlin_rare_1 = L1_1
L1_1 = {}
L1_1.ult = "HeroMerlin_sp1_explosion"
L1_1.atk = "HeroMerlin_atk_explosion"
L1_1.atk_tile = "animation_HeroMerlin_atk_bullet"
L1_1.atk2 = "HeroMerlin_sp2_explosion"
L1_1.atk3 = "HeroMerlin_sp3_explosion"
L1_1.atk3_chain = "animation_HeroMerlin_sp3_laser"
L0_1.HeroPatric = L1_1
L1_1 = {}
L1_1.ult = "HeroMerlin_epic_1_sp1_explosion"
L1_1.atk = "HeroMerlin_epic_1_atk_explosion"
L1_1.atk_tile = "animation_HeroMerlin_epic_1_atk_bullet"
L1_1.atk2 = "HeroMerlin_epic_1_sp2_explosion"
L1_1.atk3 = "HeroMerlin_epic_1_sp3_explosion"
L1_1.atk3_chain = "animation_HeroMerlin_epic_1_sp3_laser"
L0_1.HeroMerlin_epic_1 = L1_1
L1_1 = 319

function L2_1(A0_2, A1_2, A2_2)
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
  L5_2 = L0_1[L5_2]
  L5_2 = L5_2.atk_tile
  L3_2(L4_2, L5_2)
end

function L3_1(A0_2, A1_2, A2_2)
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
  L5_2 = L0_1[L5_2]
  L5_2 = L5_2.atk3_chain
  L3_2(L4_2, L5_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroMerlin_ult
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroMerlin_atk
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroMerlin_atk2
  L6_2 = A1_2.skills
  L6_2 = L6_2.HeroMerlin_atk3
  if L4_2 then
    L7_2 = L4_2.def
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = L7_2
    L10_2 = {}
    L11_2 = Defs
    L11_2 = L11_2.effects
    L11_2 = L11_2.by_name
    L12_2 = L0_1[L2_2]
    L12_2 = L12_2.atk
    L11_2 = L11_2[L12_2]
    L10_2.impact_effect = L11_2
    L11_2 = L0_1[L2_2]
    L11_2 = L11_2.atk_tile
    L10_2.tile_art = L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L4_2.def = L8_2
  end
  if L3_2 then
    L7_2 = L3_2.def
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = L7_2
    L10_2 = {}
    L11_2 = Defs
    L11_2 = L11_2.effects
    L11_2 = L11_2.by_name
    L12_2 = L0_1[L2_2]
    L12_2 = L12_2.ult
    L11_2 = L11_2[L12_2]
    L10_2.impact_effect = L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L3_2.def = L8_2
  end
  if L5_2 then
    L7_2 = L5_2.def
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = L7_2
    L10_2 = {}
    L11_2 = Defs
    L11_2 = L11_2.effects
    L11_2 = L11_2.by_name
    L12_2 = L0_1[L2_2]
    L12_2 = L12_2.atk2
    L11_2 = L11_2[L12_2]
    L10_2.impact_effect = L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L5_2.def = L8_2
  end
  if L6_2 then
    L7_2 = L6_2.def
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = L7_2
    L10_2 = {}
    L11_2 = Defs
    L11_2 = L11_2.effects
    L11_2 = L11_2.by_name
    L12_2 = L0_1[L2_2]
    L12_2 = L12_2.atk3
    L11_2 = L11_2[L12_2]
    L10_2.impact_effect = L11_2
    L11_2 = L0_1[L2_2]
    L11_2 = L11_2.atk3_chain
    L10_2.chain_effect = L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L6_2.def = L8_2
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.target
  A1_2.thrown_unit = L2_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A1_2.target
    if L5_2 == A2_2 then
      L5_2 = A1_2.target
      L5_2 = L5_2.current_skill
      if L5_2 then
        L5_2 = A1_2.target
        L5_2 = L5_2.current_skill
        L6_2 = L5_2
        L5_2 = L5_2.interrupt
        L5_2(L6_2)
      end
    end
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.thrown_unit
  if L4_2 then
    L4_2 = A1_2.thrown_unit
    L4_2 = L4_2.knock_up_time
    if L4_2 <= 0 then
      L4_2 = A1_2.thrown_unit
      A1_2.thrown_unit = nil
      L5_2 = A1_2.def
      L6_2 = A1_2.buff_def
      L7_2 = common
      L7_2 = L7_2.wraptable
      L8_2 = L5_2
      L9_2 = {}
      L10_2 = Constants
      L10_2 = L10_2.damage_type
      L10_2 = L10_2.magic
      L9_2.damage_type = L10_2
      L9_2.aoe_origin = "target"
      L9_2.aoe_form = "circle"
      L10_2 = L5_2.script_args
      L10_2 = L10_2[1]
      L9_2.aoe_radius = L10_2
      L10_2 = Defs
      L10_2 = L10_2.effects
      L10_2 = L10_2.by_name
      L10_2 = L10_2.hit
      L9_2.impact_effect = L10_2
      L9_2.knock_up = 0
      L9_2.knock_back = 0
      L10_2 = L1_1
      L9_2.buff_id = L10_2
      L10_2 = Defs
      L10_2 = L10_2.effects
      L10_2 = L10_2.by_name
      L10_2 = L10_2.GnomeBerserk_explosion2_ult
      L9_2.point_effect = L10_2
      L7_2 = L7_2(L8_2, L9_2)
      A1_2.def = L7_2
      L7_2 = Defs
      L7_2 = L7_2.buffs
      L7_2 = L7_2.by_id
      L8_2 = L1_1
      L7_2 = L7_2[L8_2]
      A1_2.buff_def = L7_2
      L9_2 = A1_2
      L8_2 = A1_2.set_aoe_shape_function
      L8_2(L9_2)
      L9_2 = A1_2
      L8_2 = A1_2.take_effect_at
      L10_2 = L4_2.position
      L8_2(L9_2, L10_2)
      A1_2.def = L5_2
      A1_2.buff_def = L6_2
      L9_2 = A1_2
      L8_2 = A1_2.set_aoe_shape_function
      L8_2(L9_2)
    end
  end
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.def
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = L3_2
  L6_2 = {}
  L7_2 = Constants
  L7_2 = L7_2.damage_type
  L7_2 = L7_2.magic
  L6_2.damage_type = L7_2
  L7_2 = L3_2.script_args
  L7_2 = L7_2[1]
  L6_2.base_value = L7_2
  L7_2 = L3_2.script_args
  L7_2 = L7_2[2]
  L6_2.plus_mul = L7_2
  L6_2.aoe_origin = "target"
  L6_2.knock_up = 0
  L6_2.knock_back = 0
  L7_2 = L1_1
  L6_2.buff_id = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  A1_2.def = L4_2
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L2_2 = L2_2 + L4_2
  A1_2.def = L3_2
  return L2_2
end

L9_1 = hero
L10_1 = override_method
L11_1 = hero
L11_1 = L11_1.reset
L12_1 = L4_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.reset = L10_1
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroMerlin_ult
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
  L13_1 = L13_1.ult
  L12_1 = L12_1[L13_1]
  L10_1(L11_1, L12_1)
end
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroMerlin_atk3
if L10_1 then
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_effect
  L13_1 = Defs
  L13_1 = L13_1.effects
  L13_1 = L13_1.by_name
  L14_1 = hero
  L14_1 = L14_1.def
  L14_1 = L14_1.skelet
  L14_1 = L0_1[L14_1]
  L14_1 = L14_1.atk3
  L13_1 = L13_1[L14_1]
  L11_1(L12_1, L13_1)
  L11_1 = override_method
  L12_1 = L10_1.preload_resources
  L13_1 = L3_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.preload_resources = L11_1
end
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroMerlin_atk2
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
  L15_1 = L15_1.atk2
  L14_1 = L14_1[L15_1]
  L12_1(L13_1, L14_1)
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_effect
  L14_1 = Defs
  L14_1 = L14_1.effects
  L14_1 = L14_1.by_name
  L14_1 = L14_1.hit
  L12_1(L13_1, L14_1)
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_effect
  L14_1 = Defs
  L14_1 = L14_1.effects
  L14_1 = L14_1.by_name
  L14_1 = L14_1.GnomeBerserk_explosion2_ult
  L12_1(L13_1, L14_1)
  L12_1 = override_method
  L13_1 = L11_1.on_attack_frame
  L14_1 = L5_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.on_attack_frame = L12_1
  L12_1 = override_method
  L13_1 = L11_1.update
  L14_1 = L7_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.update = L12_1
  L12_1 = override_method
  L13_1 = L11_1.take_effect_on
  L14_1 = L6_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_on = L12_1
  L12_1 = override_method
  L13_1 = L11_1.calc_gs
  L14_1 = L8_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.calc_gs = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroMerlin_atk
if L12_1 then
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L15_1 = L15_1.HeroMerlin_epic_1_atk_explosion
  L13_1(L14_1, L15_1)
  L13_1 = override_method
  L14_1 = L12_1.preload_resources
  L15_1 = L2_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.preload_resources = L13_1
end
