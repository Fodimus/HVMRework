local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.def
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L4_2 = A1_2.attack_counter
  L6_2 = A1_2
  L5_2 = A1_2.on_attack_frame_select_target
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    return
  end
  L5_2 = A1_2.manual_target
  if not L5_2 then
    L5_2 = A1_2.target
  end
  if 1 <= L4_2 then
    L6_2 = L3_2 - 1
    if L4_2 <= L6_2 then
      L6_2 = A1_2.unit
      L6_2 = L6_2.target1
      if L6_2 == L5_2 then
        L6_2 = A0_2
        L7_2 = A1_2
        L6_2(L7_2)
    end
  end
  elseif L4_2 == 0 then
    L6_2 = A0_2
    L7_2 = A1_2
    L6_2(L7_2)
    L6_2 = A1_2.unit
    L6_2.target1 = L5_2
  else
    if L3_2 <= L4_2 then
      L6_2 = common
      L6_2 = L6_2.wraptable
      L7_2 = L2_2
      L8_2 = {}
      L9_2 = Constants
      L9_2 = L9_2.skill_target_type
      L9_2 = L9_2.random
      L8_2.target_type = L9_2
      L6_2 = L6_2(L7_2, L8_2)
      A1_2.def = L6_2
      A1_2.manual_target = nil
      A1_2.manual_position = nil
      L7_2 = A1_2
      L6_2 = A1_2.select_target
      L8_2 = nil
      L6_2(L7_2, L8_2)
      L6_2 = A1_2.target
      if not L6_2 then
        L6_2 = A1_2.unit
        L6_2 = L6_2.target1
        A1_2.target = L6_2
      end
      L6_2 = A0_2
      L7_2 = A1_2
      L6_2(L7_2)
      A1_2.def = L2_2
    else
    end
  end
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.unit
  L4_2 = false
  if A2_2 then
    L5_2 = L3_2.direction
    L6_2 = A2_2.direction
    if L5_2 ~= L6_2 then
      L5_2 = A1_2.def
      L5_2 = L5_2.impact_effect
      if L5_2 then
        L4_2 = false
    end
  end
  else
    L4_2 = true
  end
  if A2_2 then
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L6_2 = L6_2.HeroZeus_sp2
    L5_2.def = L6_2
    L5_2.external = true
    L5_2.reflection = L4_2
    L7_2 = A2_2
    L6_2 = A2_2.add_effect
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.unit
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L5_2 = L5_2[289]
  L6_2 = A1_2.buff_def
  L6_2 = L6_2.MAGIC_STRENGTH
  L6_2 = -L6_2
  L7_2 = common
  L7_2 = L7_2.wraptable
  L8_2 = L5_2
  L9_2 = {}
  L9_2.MAGIC_STRENGTH = L6_2
  L9_2.effect_name = "Lightning_sp2"
  L10_2 = Defs
  L10_2 = L10_2.effects
  L10_2 = L10_2.by_name
  L10_2 = L10_2.Lightning_sp2
  L9_2.effect = L10_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = Buff
  L8_2 = L8_2.create
  L9_2 = L7_2
  L10_2 = L3_2
  L11_2 = L3_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L10_2 = L3_2
  L9_2 = L3_2.add_buff
  L11_2 = L8_2
  L12_2 = L3_2
  L9_2(L10_2, L11_2, L12_2)
  return L4_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  if A2_2 then
    L4_2 = A2_2
    L3_2 = A2_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = A1_2.def
      L3_2 = L3_2.script_args
      L3_2 = L3_2[1]
      L4_2 = A2_2.battle
      L5_2 = 0.2
      L6_2 = A1_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[2]
      L7_2 = {}
      L8_2 = 1
      L9_2 = 0
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      L9_2 = L4_2
      L8_2 = L4_2.foreach_alive_unit
      L10_2 = A2_2.self_camp
      L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
      for L11_2 in L8_2, L9_2, L10_2 do
        L12_2 = Engine
        L12_2 = L12_2.calc_distance_linear
        L13_2 = L11_2.position
        L14_2 = A2_2.position
        L12_2 = L12_2(L13_2, L14_2)
        if L11_2 ~= A2_2 and L3_2 >= L12_2 then
          L13_2 = L11_2.position
          L13_2 = L13_2[1]
          L14_2 = A2_2.position
          L14_2 = L14_2[1]
          if L13_2 == L14_2 then
            L13_2 = Engine
            L13_2 = L13_2.vec_normalize
            L14_2 = {}
            L15_2 = A2_2.direction
            L16_2 = 0
            L14_2[1] = L15_2
            L14_2[2] = L16_2
            L13_2 = L13_2(L14_2)
            L7_2 = L13_2
          else
            L13_2 = L11_2.position
            L13_2 = L13_2[1]
            L14_2 = A2_2.position
            L14_2 = L14_2[1]
            L13_2 = L13_2 - L14_2
            L14_2 = A2_2.direction
            L13_2 = L13_2 * L14_2
            if 0 < L13_2 then
              L13_2 = Engine
              L13_2 = L13_2.vec_normalize
              L14_2 = Engine
              L14_2 = L14_2.vec_comp_mult
              L15_2 = {}
              L16_2 = -1
              L17_2 = 0
              L15_2[1] = L16_2
              L15_2[2] = L17_2
              L16_2 = Engine
              L16_2 = L16_2.vec_sub
              L17_2 = L11_2.position
              L18_2 = A2_2.position
              L16_2, L17_2, L18_2 = L16_2(L17_2, L18_2)
              L14_2, L15_2, L16_2, L17_2, L18_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
              L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
              L7_2 = L13_2
            else
              L13_2 = Engine
              L13_2 = L13_2.vec_normalize
              L14_2 = Engine
              L14_2 = L14_2.vec_comp_mult
              L15_2 = {}
              L16_2 = 1
              L17_2 = 0
              L15_2[1] = L16_2
              L15_2[2] = L17_2
              L16_2 = Engine
              L16_2 = L16_2.vec_sub
              L17_2 = L11_2.position
              L18_2 = A2_2.position
              L16_2, L17_2, L18_2 = L16_2(L17_2, L18_2)
              L14_2, L15_2, L16_2, L17_2, L18_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
              L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
              L7_2 = L13_2
            end
          end
          L14_2 = L11_2
          L13_2 = L11_2.knock_up
          L15_2 = L5_2
          L16_2 = Engine
          L16_2 = L16_2.vec_mult
          L17_2 = L7_2
          L18_2 = L6_2
          L16_2, L17_2, L18_2 = L16_2(L17_2, L18_2)
          L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
        end
      end
    end
  end
end

L4_1 = hero
L4_1 = L4_1.skills
L4_1 = L4_1.HeroZeus_ult
if L4_1 then
  L5_1 = override_method
  L6_1 = L4_1.on_attack_frame
  L7_1 = L0_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.on_attack_frame = L5_1
end
L5_1 = hero
L5_1 = L5_1.skills
L5_1 = L5_1.HeroZeus_atk2
if L5_1 then
  L7_1 = L5_1
  L6_1 = L5_1.register_additional_effect
  L8_1 = Defs
  L8_1 = L8_1.effects
  L8_1 = L8_1.by_name
  L8_1 = L8_1.HeroZeus_sp2
  L6_1(L7_1, L8_1)
  L7_1 = L5_1
  L6_1 = L5_1.register_additional_effect
  L8_1 = Defs
  L8_1 = L8_1.effects
  L8_1 = L8_1.by_name
  L8_1 = L8_1.Lightning_sp2
  L6_1(L7_1, L8_1)
  L6_1 = override_method
  L7_1 = L5_1.take_effect_on
  L8_1 = L1_1
  L6_1 = L6_1(L7_1, L8_1)
  L5_1.take_effect_on = L6_1
  L6_1 = override_method
  L7_1 = L5_1.create_buff
  L8_1 = L2_1
  L6_1 = L6_1(L7_1, L8_1)
  L5_1.create_buff = L6_1
end
L6_1 = hero
L6_1 = L6_1.skills
L6_1 = L6_1.HeroZeus_atk3
if L6_1 then
  L7_1 = override_method
  L8_1 = L6_1.take_effect_on
  L9_1 = L3_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.take_effect_on = L7_1
end
