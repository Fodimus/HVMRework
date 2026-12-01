local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = "HeroBumblebee_sp3_explosion"

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_HeroBumblebee_rare1_sp3_laser"
  L3_2(L4_2, L5_2)
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.HeroBumblebee_atk3
  L3_2 = L2_2.def
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = L3_2
  L6_2 = {}
  L6_2.tile_art = "animation_HeroBumblebee_rare1_sp3_laser"
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.def = L4_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.attack_counter
  L2_2 = L2_2 + 1
  A1_2.attack_counter = L2_2
  L3_2 = A1_2
  L2_2 = A1_2.reset_unit_manually_casting
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroBumblebee_pasv2
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L6_2 = A1_2
  L5_2 = A1_2.affected_camp
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L5_2(L6_2)
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = Engine
    L7_2 = L7_2.vec_sub
    L8_2 = L6_2.position
    L9_2 = A1_2.unit
    L9_2 = L9_2.position
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L7_2[1]
    L9_2 = A1_2.unit
    L9_2 = L9_2.direction
    L8_2 = L8_2 * L9_2
    L7_2[1] = L8_2
    L8_2 = A1_2.test_point_in_shape
    L9_2 = L7_2
    L8_2 = L8_2(L9_2)
    if L8_2 then
      A1_2.target = L6_2
      L8_2 = A1_2.unit
      if L8_2 == L6_2 then
        L9_2 = A1_2
        L8_2 = A1_2.take_effect_on
        L10_2 = L6_2
        L11_2 = A1_2.unit
        L8_2(L9_2, L10_2, L11_2)
        if L2_2 then
          L9_2 = L2_2
          L8_2 = L2_2.take_effect_on
          L10_2 = A1_2.unit
          L11_2 = A1_2.unit
          L8_2(L9_2, L10_2, L11_2)
        end
      else
        L9_2 = A1_2
        L8_2 = A1_2.do_attack
        L8_2(L9_2)
        L8_2 = {}
        L9_2 = Defs
        L9_2 = L9_2.effects
        L9_2 = L9_2.by_name
        L9_2 = L9_2.heal_plus
        L8_2.def = L9_2
        L8_2.external = true
        L9_2 = A1_2.target
        L10_2 = L9_2
        L9_2 = L9_2.add_effect
        L11_2 = L8_2
        L9_2(L10_2, L11_2)
        if L2_2 then
          L10_2 = L2_2
          L9_2 = L2_2.take_effect_on
          L11_2 = L6_2
          L12_2 = A1_2.unit
          L9_2(L10_2, L11_2, L12_2)
        end
      end
    end
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L7_2 = A1_2.unit
  L7_2 = L7_2.hp
  L8_2 = A1_2.unit
  L8_2 = L8_2.attribs
  L8_2 = L8_2.HP
  L7_2 = L7_2 / L8_2
  L7_2 = 1 - L7_2
  L8_2 = L4_2 * L6_2
  L8_2 = L8_2 * 0.01
  L7_2 = L7_2 * L8_2
  L4_2 = L4_2 + L7_2
  L8_2 = L4_2
  L9_2 = L5_2
  return L8_2, L9_2
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.unit
  if A2_2 == L3_2 then
  else
    L3_2 = A2_2.self_camp
    L4_2 = A1_2.unit
    L4_2 = L4_2.self_camp
    if L3_2 ~= L4_2 then
      L3_2 = A2_2.buff_effects
      L3_2 = L3_2.untargetable
      if L3_2 then
      else
        L3_2 = 335
        L4_2 = Defs
        L4_2 = L4_2.buffs
        L4_2 = L4_2.by_id
        L4_2 = L4_2[L3_2]
        L6_2 = A2_2
        L5_2 = A2_2.add_buff
        L7_2 = L4_2
        L8_2 = A1_2.unit
        L5_2(L6_2, L7_2, L8_2)
      end
    else
      L3_2 = A0_2
      L4_2 = A1_2
      L5_2 = A2_2
      L3_2(L4_2, L5_2)
      L3_2 = {}
      L4_2 = Defs
      L4_2 = L4_2.effects
      L4_2 = L4_2.by_name
      L4_2 = L4_2.heal_plus
      L3_2.def = L4_2
      L3_2.external = true
      L5_2 = A2_2
      L4_2 = A2_2.add_effect
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
    end
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = 0
  L3_2 = 1
  L4_2 = #A0_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2[L6_2]
    if L7_2 == A1_2 then
      L2_2 = L2_2 + 1
    end
  end
  return L2_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.attack_counter
  L2_2 = L2_2 + 1
  A1_2.attack_counter = L2_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.battle
  L2_2 = L2_2.rand
  L3_2 = {}
  L4_2 = {}
  A1_2.affected_list = L4_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L7_2 = A1_2
  L6_2 = A1_2.affected_camp
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L6_2(L7_2)
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L3_2
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L4_2 = #L3_2
  if L4_2 == 0 then
    return
  end
  L4_2 = 1
  L5_2 = 3
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = L2_2
    L8_2 = L2_2.random
    L10_2 = 1
    L11_2 = #L3_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = L3_2[L8_2]
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A1_2.affected_list
    L12_2 = L9_2.def
    L12_2 = L12_2.id
    L10_2(L11_2, L12_2)
    L10_2 = L3_2[L8_2]
    A1_2.target = L10_2
    L10_2 = A1_2.target
    L11_2 = A1_2.unit
    if L10_2 == L11_2 then
      L11_2 = A1_2
      L10_2 = A1_2.take_effect_on
      L12_2 = A1_2.unit
      L13_2 = A1_2.unit
      L10_2(L11_2, L12_2, L13_2)
    else
      L11_2 = A1_2
      L10_2 = A1_2.do_attack
      L10_2(L11_2)
    end
    L10_2 = L6_1
    L11_2 = A1_2.affected_list
    L12_2 = A1_2.target
    L12_2 = L12_2.def
    L12_2 = L12_2.id
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 == 1 then
      L10_2 = {}
      L11_2 = Defs
      L11_2 = L11_2.effects
      L11_2 = L11_2.by_name
      L12_2 = L0_1
      L11_2 = L11_2[L12_2]
      L10_2.def = L11_2
      L10_2.external = true
      L11_2 = A1_2.target
      L12_2 = L11_2
      L11_2 = L11_2.add_effect
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.affected_list
  if L6_2 then
    L6_2 = L6_1
    L7_2 = A1_2.affected_list
    L8_2 = A3_2.def
    L8_2 = L8_2.id
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 == 2 then
      L6_2 = A1_2.unit
      L6_2 = L6_2.skills
      L6_2 = L6_2.HeroBumblebee_atk3
      L6_2 = L6_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      L4_2 = L4_2 + L6_2
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  if A2_2 ~= A1_2 then
    L4_2 = A2_2.self_camp
    L5_2 = A1_2.self_camp
    if L4_2 == L5_2 then
      L4_2 = A2_2.config
      L4_2 = L4_2.is_summoned
      if not L4_2 then
        L4_2 = A1_2.skills
        L4_2 = L4_2.HeroBumblebee_pasv
        L5_2 = A1_2.battle
        L6_2 = L5_2
        L5_2 = L5_2.foreach_alive_unit
        L7_2 = A1_2.self_camp
        L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
        for L8_2 in L5_2, L6_2, L7_2 do
          L10_2 = L4_2
          L9_2 = L4_2.take_effect_on
          L11_2 = L8_2
          L12_2 = A1_2
          L9_2(L10_2, L11_2, L12_2)
        end
      end
    end
  end
end

L10_1 = hero
L10_1 = L10_1.proto
if L10_1 then
  L10_1 = hero
  L10_1 = L10_1.proto
  L10_1 = L10_1.active_skin
  if L10_1 then
    goto lbl_21
  end
end
L10_1 = nil
::lbl_21::
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroBumblebee_ult
if L11_1 then
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_effect
  L14_1 = Defs
  L14_1 = L14_1.effects
  L14_1 = L14_1.by_name
  L14_1 = L14_1.heal_plus
  L12_1(L13_1, L14_1)
  L12_1 = override_method
  L13_1 = L11_1.power
  L14_1 = L4_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.power = L12_1
  L12_1 = override_method
  L13_1 = L11_1.on_attack_frame
  L14_1 = L3_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.on_attack_frame = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroBumblebee_atk2
if L12_1 then
  L13_1 = override_method
  L14_1 = L12_1.take_effect_on
  L15_1 = L5_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.take_effect_on = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroBumblebee_atk3
if L13_1 then
  if L10_1 and L10_1 == 251 then
    L14_1 = hero
    L15_1 = override_method
    L16_1 = hero
    L16_1 = L16_1.reset
    L17_1 = L2_1
    L15_1 = L15_1(L16_1, L17_1)
    L14_1.reset = L15_1
    L14_1 = override_method
    L15_1 = L13_1.preload_resources
    L16_1 = L1_1
    L14_1 = L14_1(L15_1, L16_1)
    L13_1.preload_resources = L14_1
    L0_1 = "HeroBumblebee_rare1_sp3_explosion"
  end
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L16_1 = L16_1[L0_1]
  L14_1(L15_1, L16_1)
  L14_1 = override_method
  L15_1 = L13_1.power
  L16_1 = L8_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.power = L14_1
  L14_1 = override_method
  L15_1 = L13_1.on_attack_frame
  L16_1 = L7_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.on_attack_frame = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroBumblebee_pasv
if L14_1 then
  L15_1 = hero
  L16_1 = override_method
  L17_1 = hero
  L17_1 = L17_1.handle_unit_die_event
  L18_1 = L9_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.handle_unit_die_event = L16_1
end
