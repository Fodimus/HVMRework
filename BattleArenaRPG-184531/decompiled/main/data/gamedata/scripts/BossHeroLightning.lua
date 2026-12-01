local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = hero
L0_1.company_boss = true

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.get_init_dir
  L4_2 = L4_2(L5_2)
  L4_2 = 350 * L4_2
  L4_2 = 400 - L4_2
  L5_2 = L3_2.position
  L5_2 = L5_2[1]
  L4_2 = L4_2 - L5_2
  L5_2 = A1_2.current_phase
  L5_2 = L5_2.duration
  L6_2 = L4_2 / L5_2
  L7_2 = {}
  L8_2 = L6_2
  L9_2 = 0
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L3_2.walk_velocity = L7_2
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.unit
  L3_2 = {}
  L4_2 = 0
  L5_2 = 0
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.walk_velocity = L3_2
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

L2_1 = hero
L2_1 = L2_1.skills
L2_1 = L2_1.BossHeroLightning_atk2
if L2_1 then
  L3_1 = override_method
  L4_1 = L2_1.start
  L5_1 = L0_1
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.start = L3_1
  L3_1 = override_method
  L4_1 = L2_1.finish
  L5_1 = L1_1
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.finish = L3_1
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.BossHeroLightning_atk2
  if L2_2 then
    L2_2.cd_remaining = 0
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.impact_counter
  if not L4_2 then
    A1_2.impact_counter = 0
  else
    L4_2 = A1_2.impact_counter
    L4_2 = L4_2 + 1
    L4_2 = L4_2 % 3
    A1_2.impact_counter = L4_2
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = {}
  L7_2 = Defs
  L7_2 = L7_2.effects
  L7_2 = L7_2.by_name
  L7_2 = L7_2.Lightning_sp1_effect
  L6_2.def = L7_2
  L6_2.external = true
  
  function L7_2()
    local L0_3, L1_3, L2_3
    L0_3 = A2_2.delegate
    L1_3 = L0_3
    L0_3 = L0_3.play_effect
    L2_3 = L6_2
    L0_3(L1_3, L2_3)
  end
  
  L8_2 = A2_2.delegate
  if L8_2 then
    L8_2 = A2_2.delegate
    L9_2 = L8_2
    L8_2 = L8_2.start_with_delay
    L10_2 = A1_2.impact_counter
    L10_2 = 0.1 * L10_2
    L11_2 = L7_2
    L8_2(L9_2, L10_2, L11_2)
  end
  L8_2 = L4_2
  L9_2 = L5_2
  return L8_2, L9_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = 0.5
  L3_2 = A1_2.buff_def
  L3_2 = L3_2.PHYSICAL_DAMAGE
  L4_2 = A1_2.buff_def
  L4_2 = L4_2.MAGIC_STRENGTH
  L5_2 = A1_2.unit
  L5_2 = L5_2.attribs_gs
  L5_2 = L5_2.PHYSICAL_DAMAGE
  L5_2 = L3_2 * L5_2
  L6_2 = A1_2.unit
  L6_2 = L6_2.attribs_gs
  L6_2 = L6_2.MAGIC_STRENGTH
  L6_2 = L4_2 * L6_2
  L5_2 = L5_2 + L6_2
  L5_2 = L2_2 * L5_2
  return L5_2
end

L6_1 = hero
L7_1 = override_method
L8_1 = hero
L8_1 = L8_1.reset
L9_1 = L3_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.reset = L7_1
L6_1 = hero
L6_1 = L6_1.skills
L6_1 = L6_1.BossHeroLightning_ult
if L6_1 then
  L8_1 = L6_1
  L7_1 = L6_1.register_additional_effect
  L9_1 = Defs
  L9_1 = L9_1.effects
  L9_1 = L9_1.by_name
  L9_1 = L9_1.Lightning_sp1_effect
  L7_1(L8_1, L9_1)
  L7_1 = override_method
  L8_1 = L6_1.take_effect_on
  L9_1 = L4_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.take_effect_on = L7_1
end
L7_1 = hero
L7_1 = L7_1.skills
L7_1 = L7_1.BossHeroLightning_atk2
if L7_1 then
  L8_1 = override_method
  L9_1 = L7_1.calc_gs
  L10_1 = L5_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.calc_gs = L8_1
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = nil
  L5_2 = 1
  L6_2 = 2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L10_2 = A1_2
    L9_2 = A1_2.select_target
    L9_2(L10_2)
    if not L4_2 then
      L4_2 = A1_2.target
    end
    L4_2.BossHeroLightning_atk5_selected = true
    L9_2 = A1_2.target
    if L9_2 then
      L10_2 = A1_2
      L9_2 = A1_2.take_effect_on
      L11_2 = A1_2.target
      L9_2(L10_2, L11_2)
    end
  end
  L4_2.BossHeroLightning_atk5_selected = nil
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A1_2
  L2_2 = A1_2.target_selector
  L2_2 = L2_2(L3_2)
  L3_2 = math
  L3_2 = L3_2.huge
  L3_2 = -L3_2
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
  L10_2, L11_2, L12_2, L13_2, L14_2 = L10_2(L11_2)
  L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  for L11_2 in L8_2, L9_2, L10_2 do
    L12_2 = L11_2.buff_effects
    L12_2 = L12_2.untargetable
    if L12_2 then
    elseif L7_2 and L11_2 == L5_2 then
    else
      L13_2 = L11_2
      L12_2 = L11_2.is_force_target
      L14_2 = L5_2.position
      L12_2 = L12_2(L13_2, L14_2)
      if L12_2 then
        L4_2 = L11_2
        break
      else
        L12_2 = L11_2.BossHeroLightning_atk5_selected
        if L12_2 then
        else
          L12_2 = Engine
          L12_2 = L12_2.calc_distance_linear
          L13_2 = L11_2.position
          L14_2 = L6_2
          L12_2 = L12_2(L13_2, L14_2)
          L13_2 = A1_2.min_range
          if L12_2 >= L13_2 then
            L13_2 = A1_2.max_range
            if L12_2 <= L13_2 then
              L13_2 = L2_2
              L14_2 = L11_2
              L13_2 = L13_2(L14_2)
              if L3_2 < L13_2 then
                L3_2 = L13_2
                L4_2 = L11_2
              end
            end
          end
        end
      end
    end
  end
  A1_2.target = L4_2
  return L4_2
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A2_2.basic_skill
  L3_2.cd_remaining = 0
  A2_2.global_cd = 0
end

L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.BossHeroLightning_atk5
if L11_1 then
  L12_1 = override_method
  L13_1 = L11_1.select_target
  L14_1 = L9_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.select_target = L12_1
  L12_1 = override_method
  L13_1 = L11_1.take_effect_at
  L14_1 = L8_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_at = L12_1
  L12_1 = override_method
  L13_1 = L11_1.take_effect_on
  L14_1 = L10_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_on = L12_1
end
