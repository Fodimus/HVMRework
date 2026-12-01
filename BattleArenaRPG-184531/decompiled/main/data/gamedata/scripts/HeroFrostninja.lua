local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.proto
  L3_2 = L3_2.active_skin
  L4_2 = L3_2 or L4_2
  L4_2 = L3_2 and L3_2 == 305
  if L4_2 then
    L6_2 = A2_2
    L5_2 = A2_2.load_art
    L7_2 = "animation_HeroFrostninja_rare1_atk_bullet"
    L5_2(L6_2, L7_2)
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.HeroFrostninja_atk
  L3_2 = A1_2.proto
  L3_2 = L3_2.active_skin
  L4_2 = L3_2 or L4_2
  L4_2 = L3_2 and L3_2 == 305
  if L4_2 and L2_2 then
    L5_2 = L2_2.def
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2
    L8_2 = {}
    L8_2.tile_art = "animation_HeroFrostninja_rare1_atk_bullet"
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L9_2 = L9_2.HeroFrostninja_rare1_atk_explosion
    L8_2.impact_effect = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L2_2.def = L6_2
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A1_2.def
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L3_2 = L3_2.rand
  L4_2 = A1_2.attack_counter
  if L4_2 == 1 then
    A1_2.originfo = L2_2
    L4_2 = {}
    L5_2 = {}
    A1_2.affected_list = L5_2
    L5_2 = {}
    A1_2.clone_positions = L5_2
    L5_2 = A1_2.unit
    L5_2 = L5_2.battle
    L6_2 = L5_2
    L5_2 = L5_2.foreach_alive_unit
    L8_2 = A1_2
    L7_2 = A1_2.affected_camp
    L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L7_2(L8_2)
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    for L8_2 in L5_2, L6_2, L7_2 do
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L4_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
    L5_2 = #L4_2
    if L5_2 == 0 then
      return
    end
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L2_2
    L7_2 = {}
    L8_2 = Constants
    L8_2 = L8_2.damage_type
    L8_2 = L8_2.unknown
    L7_2.damage_type = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L8_2 = L8_2.HeroFrostninja_Sp1_Clone
    L7_2.impact_effect = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    A1_2.def = L5_2
    L5_2 = A1_2.unit
    L5_2 = L5_2.proto
    L5_2 = L5_2.active_skin
    L6_2 = L5_2 or L6_2
    L6_2 = L5_2 and L5_2 == 305
    if L6_2 then
      L7_2 = common
      L7_2 = L7_2.wraptable
      L8_2 = A1_2.def
      L9_2 = {}
      L10_2 = Defs
      L10_2 = L10_2.effects
      L10_2 = L10_2.by_name
      L10_2 = L10_2.HeroFrostninja_rare1_Sp1_Clone
      L9_2.impact_effect = L10_2
      L7_2 = L7_2(L8_2, L9_2)
      A1_2.def = L7_2
    end
    L7_2 = 1
    L8_2 = 3
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L12_2 = L3_2
      L11_2 = L3_2.random
      L13_2 = 1
      L14_2 = #L4_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L12_2 = L4_2[L11_2]
      if L12_2 then
        L13_2 = {}
        L14_2 = L12_2.position
        L14_2 = L14_2[1]
        L14_2 = L14_2 - 60
        L15_2 = L12_2.position
        L15_2 = L15_2[2]
        L13_2[1] = L14_2
        L13_2[2] = L15_2
        A1_2.need_effect_reflection = true
        L14_2 = common
        L14_2 = L14_2.is_element_in_table
        L15_2 = A1_2.affected_list
        L16_2 = L12_2
        L14_2 = L14_2(L15_2, L16_2)
        if L14_2 then
          A1_2.need_effect_reflection = false
          L14_2 = L12_2.position
          L14_2 = L14_2[1]
          L14_2 = L14_2 + 60
          L13_2[1] = L14_2
        end
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = A1_2.affected_list
        L16_2 = L12_2
        L14_2(L15_2, L16_2)
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = A1_2.clone_positions
        L16_2 = L13_2
        L14_2(L15_2, L16_2)
        L15_2 = A1_2
        L14_2 = A1_2.take_effect_on
        L16_2 = L12_2
        L17_2 = A1_2.unit
        L14_2(L15_2, L16_2, L17_2)
      end
    end
    L7_2 = A1_2.originfo
    A1_2.def = L7_2
  else
    L4_2 = A1_2.attack_counter
    if L4_2 == 2 then
      L4_2 = A1_2.unit
      L4_2 = L4_2.skills
      L4_2 = L4_2.HeroFrostninja_atk4
      L5_2 = ipairs
      L6_2 = A1_2.affected_list
      if not L6_2 then
        L6_2 = {}
      end
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L11_2 = A1_2
        L10_2 = A1_2.take_effect_on
        L12_2 = L9_2
        L13_2 = A1_2.unit
        L10_2, L11_2 = L10_2(L11_2, L12_2, L13_2)
        if L4_2 and L10_2 then
          L12_2 = L4_2.def
          L12_2 = L12_2.script_args
          L12_2 = L12_2[1]
          L14_2 = L4_2
          L13_2 = L4_2.check_level
          L15_2 = L9_2
          L16_2 = L12_2
          L13_2 = L13_2(L14_2, L15_2, L16_2)
          L15_2 = A1_2
          L14_2 = A1_2.select_force_target
          L14_2 = L14_2(L15_2)
          L9_2 = L14_2 or L9_2
          if not L14_2 then
          end
          if L13_2 then
            L16_2 = L4_2
            L15_2 = L4_2.take_effect_on
            L17_2 = L9_2
            L18_2 = A1_2.unit
            L15_2(L16_2, L17_2, L18_2)
          end
        end
      end
    else
      A1_2.originfo = L2_2
      L4_2 = common
      L4_2 = L4_2.wraptable
      L5_2 = L2_2
      L6_2 = {}
      L6_2.aoe_origin = "target"
      L6_2.aoe_form = "circle"
      L7_2 = A1_2.def
      L7_2 = L7_2.script_args
      L7_2 = L7_2[1]
      L6_2.aoe_radius = L7_2
      L4_2 = L4_2(L5_2, L6_2)
      A1_2.def = L4_2
      L5_2 = A1_2
      L4_2 = A1_2.set_aoe_shape_function
      L4_2(L5_2)
      L4_2 = pairs
      L5_2 = A1_2.affected_list
      if not L5_2 then
        L5_2 = {}
      end
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L10_2 = A1_2
        L9_2 = A1_2.take_effect_at
        L11_2 = A1_2.clone_positions
        L11_2 = L11_2[L7_2]
        L12_2 = A1_2.unit
        L9_2(L10_2, L11_2, L12_2)
      end
      L4_2 = A1_2.originfo
      A1_2.def = L4_2
    end
  end
  A1_2.mp_dmg = nil
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  L6_2 = A1_2.def
  if L5_2 == 1 then
    A1_2.originfo = L6_2
    L7_2 = A1_2.buff_def
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = L6_2
    L10_2 = {}
    L11_2 = Constants
    L11_2 = L11_2.damage_type
    L11_2 = L11_2.unknown
    L10_2.damage_type = L11_2
    L11_2 = Defs
    L11_2 = L11_2.effects
    L11_2 = L11_2.by_name
    L11_2 = L11_2.HeroFrostninja_Sp3_fx
    L10_2.impact_effect = L11_2
    L10_2.buff_id = 3
    L8_2 = L8_2(L9_2, L10_2)
    A1_2.def = L8_2
    L8_2 = A1_2.unit
    L8_2 = L8_2.proto
    L8_2 = L8_2.active_skin
    L9_2 = L8_2 or L9_2
    L9_2 = L8_2 and L8_2 == 305
    if L9_2 then
      L10_2 = common
      L10_2 = L10_2.wraptable
      L11_2 = A1_2.def
      L12_2 = {}
      L13_2 = Defs
      L13_2 = L13_2.effects
      L13_2 = L13_2.by_name
      L13_2 = L13_2.HeroFrostninja_rare1_Sp3_fx
      L12_2.impact_effect = L13_2
      L10_2 = L10_2(L11_2, L12_2)
      A1_2.def = L10_2
    end
    L10_2 = Defs
    L10_2 = L10_2.buffs
    L10_2 = L10_2.by_id
    L10_2 = L10_2[3]
    A1_2.buff_def = L10_2
    L10_2 = A0_2
    L11_2 = A1_2
    L12_2 = A2_2
    L13_2 = A3_2
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = A1_2.originfo
    A1_2.def = L10_2
    A1_2.buff_def = L7_2
  else
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = A2_2
    L10_2 = A3_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.skills
  L1_2 = L1_2.HeroFrostninja_atk5
  L2_2 = L1_2.count
  if L2_2 then
    L2_2 = L1_2.count
    if not L2_2 then
      goto lbl_22
    end
    L2_2 = L1_2.count
    if not (L2_2 < 3) then
      goto lbl_22
    end
  end
  L3_2 = L1_2
  L2_2 = L1_2.take_effect_on
  L4_2 = A0_2
  L5_2 = A0_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L1_2.count
  if not L2_2 then
    L2_2 = 0
  end
  L2_2 = L2_2 + 1
  L1_2.count = L2_2
  ::lbl_22::
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = A2_2.control_effects
    if not L4_2 then
      L4_2 = A2_2.def
      L4_2 = L4_2.control_effects
    end
    L5_2 = ipairs
    L6_2 = L4_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      if L9_2 == "stun" or L9_2 == "silence" then
        L10_2 = L4_1
        L11_2 = A1_2
        L10_2(L11_2)
      end
    end
    L5_2 = true
    return L5_2
  end
end

L6_1 = hero
L7_1 = override_method
L8_1 = hero
L8_1 = L8_1.reset
L9_1 = L1_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.reset = L7_1
L6_1 = hero
L6_1 = L6_1.skills
L6_1 = L6_1.HeroFrostninja_ult
L8_1 = L6_1
L7_1 = L6_1.register_additional_effect
L9_1 = Defs
L9_1 = L9_1.effects
L9_1 = L9_1.by_name
L9_1 = L9_1.HeroFrostninja_Sp1_Clone
L7_1(L8_1, L9_1)
L8_1 = L6_1
L7_1 = L6_1.register_additional_effect
L9_1 = Defs
L9_1 = L9_1.effects
L9_1 = L9_1.by_name
L9_1 = L9_1.HeroFrostninja_rare1_Sp1_Clone
L7_1(L8_1, L9_1)
L7_1 = override_method
L8_1 = L6_1.do_attack
L9_1 = L2_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.do_attack = L7_1
L7_1 = hero
L7_1 = L7_1.skills
L7_1 = L7_1.HeroFrostninja_atk
if L7_1 then
  L9_1 = L7_1
  L8_1 = L7_1.register_additional_effect
  L10_1 = Defs
  L10_1 = L10_1.effects
  L10_1 = L10_1.by_name
  L10_1 = L10_1.HeroFrostninja_rare1_atk_explosion
  L8_1(L9_1, L10_1)
  L8_1 = override_method
  L9_1 = L7_1.preload_resources
  L10_1 = L0_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.preload_resources = L8_1
end
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroFrostninja_atk3
if L8_1 then
  L10_1 = L8_1
  L9_1 = L8_1.register_additional_buff
  L11_1 = 3
  L9_1(L10_1, L11_1)
  L10_1 = L8_1
  L9_1 = L8_1.register_additional_effect
  L11_1 = Defs
  L11_1 = L11_1.effects
  L11_1 = L11_1.by_name
  L11_1 = L11_1.HeroFrostninja_Sp3_fx
  L9_1(L10_1, L11_1)
  L10_1 = L8_1
  L9_1 = L8_1.register_additional_effect
  L11_1 = Defs
  L11_1 = L11_1.effects
  L11_1 = L11_1.by_name
  L11_1 = L11_1.HeroFrostninja_rare1_Sp3_fx
  L9_1(L10_1, L11_1)
  L9_1 = override_method
  L10_1 = L8_1.take_effect_at
  L11_1 = L3_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.take_effect_at = L9_1
end
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroFrostninja_atk5
if L9_1 then
  L10_1 = hero
  L11_1 = override_method
  L12_1 = hero
  L12_1 = L12_1.add_buff
  L13_1 = L5_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.add_buff = L11_1
end
