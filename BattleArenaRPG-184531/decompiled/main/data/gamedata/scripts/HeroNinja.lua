local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1

function L0_1(A0_2, A1_2, A2_2)
  if A1_2 == A2_2 then
    A0_2.need_aoe = true
  else
    A0_2.need_aoe = false
  end
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L3_2 = A1_2.skill
  L3_2 = L3_2.target
  L4_2 = A1_2.track_target
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.is_alive
    L5_2 = L5_2(L6_2)
    if not L5_2 then
      A1_2.track_target = nil
    end
    L5_2 = L4_2.buff_effects
    L5_2 = L5_2.untargetable
    if L5_2 then
      A1_2.track_target = nil
    end
  end
  L5_2 = {}
  L6_2 = A1_2.position
  L6_2 = L6_2[1]
  L7_2 = A1_2.position
  L7_2 = L7_2[2]
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  A1_2.prev_position = L5_2
  L5_2 = A1_2.baseclass
  L5_2 = L5_2.update
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
  L5_2 = A1_2.skill
  L5_2 = L5_2.def
  L6_2 = A1_2.height
  L7_2 = A1_2.z_speed
  L7_2 = L7_2 * A2_2
  L6_2 = L6_2 + L7_2
  L7_2 = A1_2.tile_gravity
  L7_2 = L7_2 * A2_2
  L7_2 = L7_2 * A2_2
  L7_2 = L7_2 / 2
  L6_2 = L6_2 + L7_2
  A1_2.height = L6_2
  L6_2 = A1_2.z_speed
  L7_2 = A1_2.tile_gravity
  L7_2 = L7_2 * A2_2
  L6_2 = L6_2 + L7_2
  A1_2.z_speed = L6_2
  L6_2 = A1_2.distance
  L7_2 = L5_2.tile_speed_xy
  L7_2 = L7_2 * A2_2
  L6_2 = L6_2 + L7_2
  A1_2.distance = L6_2
  L6_2 = A1_2.height
  L7_2 = L5_2.tile_height
  if L7_2 == 0 or L6_2 < L7_2 then
    L8_2 = 1.1
    L9_2 = nil
    L10_2 = L5_2.tile_piercing
    L11_2 = A1_2.skill
    L11_2 = L11_2.unit
    L12_2 = L11_2.buff_effects
    L12_2 = L12_2.enchanted
    L13_2 = A1_2.skill
    L13_2 = L13_2.unit
    L13_2 = L13_2.battle
    L14_2 = L13_2
    L13_2 = L13_2.foreach_alive_unit
    L15_2 = A1_2.affect_camp
    L13_2, L14_2, L15_2 = L13_2(L14_2, L15_2)
    for L16_2 in L13_2, L14_2, L15_2 do
      if L10_2 then
        L17_2 = A1_2.affect_times
        L17_2 = L17_2[L16_2]
        if L17_2 then
      end
      elseif L12_2 and L11_2 == L16_2 then
      else
        L18_2 = A1_2
        L17_2 = A1_2.collide_check
        L19_2 = L16_2
        L17_2 = L17_2(L18_2, L19_2)
        if not L17_2 then
        else
          if L10_2 then
            L18_2 = A1_2.skill
            L18_2 = L18_2.unit
            L18_2 = L18_2.direction
            L19_2 = A1_2.direction
            if L18_2 == L19_2 then
              L18_2 = L0_1
              L19_2 = A1_2.skill
              L20_2 = L16_2
              L21_2 = L3_2
              L18_2(L19_2, L20_2, L21_2)
              L19_2 = A1_2
              L18_2 = A1_2.hit
              L20_2 = L16_2
              L18_2(L19_2, L20_2)
          end
          elseif L8_2 > L17_2 then
            L8_2 = L17_2
            L9_2 = L16_2
          end
        end
      end
    end
    if L9_2 then
      L14_2 = A1_2
      L13_2 = A1_2.hit
      L15_2 = L9_2
      L13_2(L14_2, L15_2)
      L14_2 = A1_2
      L13_2 = A1_2.terminate
      L13_2(L14_2)
    end
  end
  L8_2 = A1_2.skill
  L8_2 = L8_2.def
  L8_2 = L8_2.aoe_origin
  L9_2 = A1_2.terminated
  if not L9_2 and L6_2 <= 0 and L8_2 and L8_2 ~= "" then
    L10_2 = A1_2
    L9_2 = A1_2.take_effect_at_position
    L9_2(L10_2)
    L10_2 = A1_2
    L9_2 = A1_2.terminate
    L9_2(L10_2)
  end
  L9_2 = A1_2.terminated
  if not L9_2 then
    L10_2 = A1_2
    L9_2 = A1_2.is_out_of_stage_dir
    L9_2 = L9_2(L10_2)
    if not L9_2 and not (L6_2 < 0) then
      L9_2 = A1_2.distance
      L10_2 = A1_2.max_distance
      if not (L9_2 > L10_2) then
        goto lbl_149
      end
    end
    L10_2 = A1_2
    L9_2 = A1_2.terminate
    L9_2(L10_2)
  end
  ::lbl_149::
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = nil
  L4_2 = A1_2.skill
  L4_2 = L4_2.need_aoe
  if L4_2 then
    L4_2 = A1_2.skill
    L4_2 = L4_2.def
    L3_2 = L4_2.aoe_origin
  else
    L3_2 = ""
  end
  if L3_2 ~= "" then
    L4_2 = A1_2.skill
    L5_2 = L4_2
    L4_2 = L4_2.take_effect_at
    L6_2 = A2_2.position
    L7_2 = A1_2
    L4_2(L5_2, L6_2, L7_2)
    L5_2 = A1_2
    L4_2 = A1_2.terminate
    L4_2(L5_2)
  else
    L4_2 = A1_2.skill
    L5_2 = L4_2
    L4_2 = L4_2.take_effect_on
    L6_2 = A2_2
    L7_2 = A1_2
    L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = A1_2.affect_times
  L5_2 = A1_2.affect_times
  L5_2 = L5_2[A2_2]
  if not L5_2 then
    L5_2 = 0
  end
  L5_2 = L5_2 + 1
  L4_2[A2_2] = L5_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.def
  L2_2.scale = 0.13
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = override_method
  L4_2 = L2_2.update
  L5_2 = L1_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.update = L3_2
  L3_2 = override_method
  L4_2 = L2_2.hit
  L5_2 = L2_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.hit = L3_2
  return L2_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  if L5_2 then
    L6_2 = L4_2.battle
    L6_2 = L6_2.delegate
    if L6_2 then
      L6_2 = {}
      L7_2 = L5_2.position
      L7_2 = L7_2[1]
      L8_2 = L5_2.position
      L8_2 = L8_2[2]
      L6_2[1] = L7_2
      L6_2[2] = L8_2
      L7_2 = {}
      L8_2 = Defs
      L8_2 = L8_2.effects
      L8_2 = L8_2.by_name
      L8_2 = L8_2.HeroNinja_SP1_explosion
      L7_2.def = L8_2
      L7_2.origin = L6_2
      L8_2 = L4_2.battle
      L8_2 = L8_2.delegate
      L9_2 = L8_2
      L8_2 = L8_2.add_effect
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L6_2(L7_2, L8_2, L9_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.skills
  L2_2 = L2_2.HeroNinja_atk5
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.take_effect_on
    L5_2 = A1_2
    L6_2 = A0_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L5_1
  L5_2 = A1_2.unit
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.need_aoe
  if L4_2 then
    L4_2 = A1_2.def
    L4_2 = L4_2.script_args
    L4_2 = L4_2[3]
    L3_2 = L3_2 * L4_2
  end
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroNinja_atk5
  if L4_2 then
    L5_2 = L4_2.def
    L5_2 = L5_2.base_value
    L3_2 = L3_2 + L5_2
  end
  L5_2 = L3_2
  L6_2 = 1
  return L5_2, L6_2
end

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = A0_2.target_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.def
    L6_2 = L6_2.role
    L7_2 = Constants
    L7_2 = L7_2.unit_role
    L7_2 = L7_2.doctor
    if L6_2 == L7_2 then
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = A0_2.doctor_list
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
  end
  L1_2 = A0_2.doctor_list
  L1_2 = #L1_2
  return L1_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = #A1_2
  L3_2 = A0_2.unit
  L3_2 = L3_2.battle
  L3_2 = L3_2.rand
  if 0 < L2_2 then
    L5_2 = L3_2
    L4_2 = L3_2.random
    L6_2 = 1
    L7_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = A1_2[L4_2]
    A0_2.target = L5_2
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.def
  L2_2 = L2_2.role
  L3_2 = Constants
  L3_2 = L3_2.unit_role
  L3_2 = L3_2.doctor
  if L2_2 == L3_2 then
    L2_2 = A1_2.delegate
    if L2_2 then
      L2_2 = A0_2.def
      L2_2 = L2_2.script_args
      L2_2 = L2_2[1]
      L4_2 = A1_2
      L3_2 = A1_2.take_damage
      L5_2 = {}
      L5_2.amount = L2_2
      L6_2 = Constants
      L6_2 = L6_2.damage_type
      L6_2 = L6_2.holy
      L5_2.damage_type = L6_2
      L5_2.field = "mp"
      L6_2 = A0_2.unit
      L5_2.source = L6_2
      L3_2(L4_2, L5_2)
    end
  end
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L10_1
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
  end
  return L3_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = A1_2
  L2_2 = A1_2.select_force_target
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = {}
    L4_2 = L2_2
    L3_2[1] = L4_2
    A1_2.target_list = L3_2
    return L2_2
  end
  L4_2 = A1_2
  L3_2 = A1_2.target_selector
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = nil
    L5_2 = A1_2.unit
    L6_2 = L5_2.position
    L7_2 = L5_2.buff_effects
    L7_2 = L7_2.enchanted
    L8_2 = L5_2.battle
    L9_2 = L8_2
    L8_2 = L8_2.foreach_alive_unit
    L11_2 = A1_2
    L10_2 = A1_2.target_camp
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L10_2(L11_2)
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    for L11_2 in L8_2, L9_2, L10_2 do
      L12_2 = L11_2.buff_effects
      L12_2 = L12_2.untargetable
      if L12_2 then
      elseif L7_2 and L11_2 == L5_2 then
      else
        L12_2 = Engine
        L12_2 = L12_2.calc_distance_linear
        L13_2 = L11_2.position
        L14_2 = L6_2
        L12_2 = L12_2(L13_2, L14_2)
        L13_2 = false
        L14_2 = A1_2.min_range
        if L12_2 >= L14_2 then
          L14_2 = A1_2.max_range
          if L12_2 <= L14_2 then
            L4_2 = L11_2
            L14_2 = ipairs
            L15_2 = A1_2.target_list
            L14_2, L15_2, L16_2 = L14_2(L15_2)
            for L17_2, L18_2 in L14_2, L15_2, L16_2 do
              if L18_2 == L11_2 then
                L13_2 = true
              end
            end
            if not L13_2 then
              L14_2 = table
              L14_2 = L14_2.insert
              L15_2 = A1_2.target_list
              L16_2 = L11_2
              L14_2(L15_2, L16_2)
            end
          end
        end
      end
    end
    A1_2.target = L4_2
  end
  L4_2 = A1_2.target
  return L4_2
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.target
  if not L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.can_cast_with_no_target
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L2_2 = false
      return L2_2
    end
  end
  L2_2 = L8_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 == 0 then
    L3_2 = L9_1
    L4_2 = A1_2
    L5_2 = A1_2.target_list
    L3_2(L4_2, L5_2)
  else
    L3_2 = L9_1
    L4_2 = A1_2
    L5_2 = A1_2.doctor_list
    L3_2(L4_2, L5_2)
  end
  L3_2 = true
  return L3_2
end

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.skill
  L3_2 = L3_2.target
  if not L3_2 then
    return
  end
  L5_2 = L2_2
  L4_2 = L2_2.enable_track
  L6_2 = A1_2.target
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.add_projectile
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L4_2 = nil
  return L4_2
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = {}
  A1_2.target_list = L2_2
  L2_2 = {}
  A1_2.doctor_list = L2_2
end

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.skill
  L3_2 = L3_2.target
  if not L3_2 then
    return
  end
  L5_2 = L2_2
  L4_2 = L2_2.enable_track
  L6_2 = A1_2.target
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.add_projectile
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L4_2 = nil
  return L4_2
end

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.target
  if not L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.can_cast_with_no_target
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L2_2 = false
      return L2_2
    end
  end
  L2_2 = A1_2.unit
  L2_2 = L2_2.battle
  L2_2 = L2_2.rand
  L3_2 = ipairs
  L4_2 = A1_2.target_list
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = false
    L9_2 = ipairs
    L10_2 = A1_2.projectile_target_list
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      if L7_2 == L13_2 then
        L8_2 = true
      end
    end
    if not L8_2 then
      A1_2.target = L7_2
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A1_2.projectile_target_list
      L11_2 = L7_2
      L9_2(L10_2, L11_2)
      L9_2 = true
      return L9_2
    else
      L10_2 = L2_2
      L9_2 = L2_2.random
      L11_2 = 1
      L12_2 = A1_2.target_list
      L12_2 = #L12_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L10_2 = A1_2.target_list
      L10_2 = L10_2[L9_2]
      A1_2.target = L10_2
    end
  end
  L3_2 = true
  return L3_2
end

function L18_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = {}
  A1_2.target_list = L2_2
  L2_2 = {}
  A1_2.projectile_target_list = L2_2
end

L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroNinja_ult
if L19_1 then
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_effect
  L22_1 = Defs
  L22_1 = L22_1.effects
  L22_1 = L22_1.by_name
  L22_1 = L22_1.HeroNinja_SP1_explosion
  L20_1(L21_1, L22_1)
  L20_1 = override_method
  L21_1 = L19_1.create_projectile
  L22_1 = L3_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.create_projectile = L20_1
  L20_1 = override_method
  L21_1 = L19_1.take_effect_at
  L22_1 = L4_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.take_effect_at = L20_1
  L20_1 = override_method
  L21_1 = L19_1.take_effect_on
  L22_1 = L6_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.take_effect_on = L20_1
  L20_1 = override_method
  L21_1 = L19_1.power
  L22_1 = L7_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.power = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroNinja_atk3
if L20_1 then
  L21_1 = {}
  L20_1.target_list = L21_1
  L21_1 = {}
  L20_1.doctor_list = L21_1
  L21_1 = override_method
  L22_1 = L20_1.select_target
  L23_1 = L12_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.select_target = L21_1
  L21_1 = override_method
  L22_1 = L20_1.on_attack_frame_select_target
  L23_1 = L13_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.on_attack_frame_select_target = L21_1
  L21_1 = override_method
  L22_1 = L20_1.create_projectile
  L23_1 = L14_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.create_projectile = L21_1
  L21_1 = override_method
  L22_1 = L20_1.take_effect_on
  L23_1 = L11_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_on = L21_1
  L21_1 = override_method
  L22_1 = L20_1.finish
  L23_1 = L15_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.finish = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroNinja_atk2
if L21_1 then
  L22_1 = {}
  L21_1.target_list = L22_1
  L22_1 = {}
  L21_1.projectile_target_list = L22_1
  L22_1 = override_method
  L23_1 = L21_1.select_target
  L24_1 = L12_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.select_target = L22_1
  L22_1 = override_method
  L23_1 = L21_1.create_projectile
  L24_1 = L16_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.create_projectile = L22_1
  L22_1 = override_method
  L23_1 = L21_1.on_attack_frame_select_target
  L24_1 = L17_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.on_attack_frame_select_target = L22_1
  L22_1 = override_method
  L23_1 = L21_1.finish
  L24_1 = L18_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.finish = L22_1
end
