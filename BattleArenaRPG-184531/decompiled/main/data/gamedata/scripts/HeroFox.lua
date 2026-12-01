local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1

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
  L4_2 = L3_2 and L3_2 == 344
  if L4_2 then
    L6_2 = A2_2
    L5_2 = A2_2.load_art
    L7_2 = "animation_HeroFox_rare1_sp1_sphere"
    L5_2(L6_2, L7_2)
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.proto
  L2_2 = L2_2.active_skin
  L3_2 = L2_2 or L3_2
  L3_2 = L2_2 and L2_2 == 344
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroFox_ult
  L5_2 = L4_2.def
  if L3_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2
    L8_2 = {}
    L8_2.tile_art = "animation_HeroFox_rare1_sp1_sphere"
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L9_2 = L9_2.explosion_snd
    L8_2.impact_effect = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.def = L6_2
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = {}
  A1_2.targets = L2_2
  A1_2.dmg_coeff = 0
  L2_2 = A1_2.unit
  L2_2 = L2_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.foreach_alive_unit
  L5_2 = A1_2
  L4_2 = A1_2.affected_camp
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2)
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = A1_2.target
    if L5_2 ~= L6_2 then
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = A1_2.targets
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
  end
  L2_2 = A1_2.targets
  L2_2 = #L2_2
  L2_2 = L2_2 + 1
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.projectile
  if L4_2 then
    L4_2 = A1_2.unit
    L4_2 = L4_2.projectile
    L5_2 = L4_2
    L4_2 = L4_2.enable_jumps
    L6_2 = 0
    L4_2(L5_2, L6_2)
    L4_2 = A1_2.unit
    L4_2 = L4_2.projectile
    L5_2 = L4_2
    L4_2 = L4_2.terminate
    L4_2(L5_2)
  end
  L4_2 = A1_2.unit
  L4_2.projectile = L3_2
  
  function L4_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L3_3 = A1_3.def
    L4_3 = {}
    L5_3 = L3_3.tile_speed_xy
    L6_3 = L3_3.tile_speed_z
    L4_3[1] = L5_3
    L4_3[2] = L6_3
    L5_3 = L3_3.aim_target
    if L5_3 then
      L5_3 = L3_3.tile_speed_z
      if L5_3 == 0 then
        L5_3 = L3_3.tile_gravity
        if L5_3 == 0 then
          L5_3 = Constants
          L5_3 = L5_3.reference_unit_hight
          L6_3 = A2_3.def
          L6_3 = L6_3.height
          if not L6_3 then
            L6_3 = 1
          end
          L5_3 = L5_3 * L6_3
          L5_3 = L5_3 * 0.6
          L6_3 = A0_3.height
          L6_3 = L5_3 - L6_3
          L7_3 = Engine
          L7_3 = L7_3.calc_distance_sq
          L8_3 = A0_3.position
          L9_3 = A2_3.position
          L7_3 = L7_3(L8_3, L9_3)
          L7_3 = L7_3 ^ 0.5
          L8_3 = L6_3 * L6_3
          L9_3 = L7_3 * L7_3
          L8_3 = L8_3 + L9_3
          L8_3 = L8_3 ^ 0.5
          L9_3 = L6_3 / L8_3
          L10_3 = L4_3[1]
          L10_3 = L10_3 * L9_3
          A0_3.z_speed = L10_3
      end
    end
    else
      L5_3 = L4_3[2]
      A0_3.z_speed = L5_3
    end
  end
  
  L3_2.calc_z_speed = L4_2
  L5_2 = L3_2
  L4_2 = L3_2.calc_z_speed
  L6_2 = A1_2
  L7_2 = A1_2.target
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = {}
  L5_2 = L3_2.position
  L5_2 = L5_2[1]
  L6_2 = L3_2.position
  L6_2 = L6_2[2]
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.prev_position = L4_2
  L5_2 = L3_2
  L4_2 = L3_2.enable_track
  L6_2 = A1_2.target
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.enable_jumps
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L1_3 = math
    L1_3 = L1_3.huge
    L2_3 = nil
    L3_3 = nil
    L4_3 = A0_3.skill
    L4_3 = L4_3.unit
    L4_3 = L4_3.buff_effects
    L4_3 = L4_3.enchanted
    L5_3 = A0_3.skill
    L5_3 = L5_3.targets
    L5_3 = #L5_3
    if L5_3 ~= 0 then
      L5_3 = A0_3.source
      if L5_3 then
        goto lbl_18
      end
    end
    L5_3 = nil
    do return L5_3 end
    ::lbl_18::
    L5_3 = pairs
    L6_3 = A0_3.skill
    L6_3 = L6_3.targets
    L5_3, L6_3, L7_3 = L5_3(L6_3)
    for L8_3, L9_3 in L5_3, L6_3, L7_3 do
      L10_3 = A0_3.source
      if L9_3 == L10_3 then
      else
        L10_3 = L9_3.buff_effects
        L10_3 = L10_3.untargetable
        if L10_3 then
        else
          if L4_3 then
            L10_3 = A0_3.skill
            L10_3 = L10_3.unit
            if L9_3 == L10_3 then
          end
          else
            L11_3 = L9_3
            L10_3 = L9_3.is_alive
            L10_3 = L10_3(L11_3)
            if not L10_3 then
            else
              L10_3 = Engine
              L10_3 = L10_3.calc_distance_linear
              L11_3 = L9_3.position
              L12_3 = A0_3.source
              L12_3 = L12_3.position
              L10_3 = L10_3(L11_3, L12_3)
              if L1_3 < L10_3 then
              else
                L11_3 = A0_3.skill
                L11_3 = L11_3.min_range
                if L10_3 > L11_3 then
                  L11_3 = A0_3.skill
                  L11_3 = L11_3.max_range
                  if L10_3 < L11_3 then
                    L2_3 = L9_3
                    L1_3 = L10_3
                    L3_3 = L8_3
                  end
                end
              end
            end
          end
        end
      end
    end
    if L3_3 then
      L5_3 = table
      L5_3 = L5_3.remove
      L6_3 = A0_3.skill
      L6_3 = L6_3.targets
      L7_3 = L3_3
      L5_3(L6_3, L7_3)
    end
    return L2_3
  end
  
  L3_2.find_next_target = L4_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L2_3 = A0_3.skill
    L2_3 = L2_3.def
    L2_3 = L2_3.aoe_origin
    if L2_3 ~= "" then
      L3_3 = A0_3.skill
      L4_3 = L3_3
      L3_3 = L3_3.take_effect_at
      L5_3 = A1_3.position
      L6_3 = A0_3
      L3_3(L4_3, L5_3, L6_3)
    else
      L3_3 = A0_3.skill
      L4_3 = L3_3
      L3_3 = L3_3.take_effect_on
      L5_3 = A1_3
      L6_3 = A0_3
      L3_3, L4_3 = L3_3(L4_3, L5_3, L6_3)
      if L3_3 then
        L6_3 = A1_3
        L5_3 = A1_3.is_alive
        L5_3 = L5_3(L6_3)
        if not L5_3 then
          L5_3 = A1_3.config
          L5_3 = L5_3.is_summoned
          if not L5_3 then
            L5_3 = A0_3.skill
            L5_3 = L5_3.unit
            L5_3 = L5_3.battle
            L6_3 = L5_3
            L5_3 = L5_3.foreach_alive_unit
            L7_3 = A0_3.skill
            L8_3 = L7_3
            L7_3 = L7_3.affected_camp
            L7_3, L8_3, L9_3, L10_3, L11_3 = L7_3(L8_3)
            L5_3, L6_3, L7_3 = L5_3(L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
            for L8_3 in L5_3, L6_3, L7_3 do
              L9_3 = table
              L9_3 = L9_3.insert
              L10_3 = A0_3.skill
              L10_3 = L10_3.targets
              L11_3 = L8_3
              L9_3(L10_3, L11_3)
            end
            L5_3 = A0_3.skill
            L5_3.dmg_coeff = 0
            L5_3 = L3_2
            L6_3 = L5_3
            L5_3 = L5_3.enable_jumps
            L7_3 = A0_3.skill
            L7_3 = L7_3.targets
            L7_3 = #L7_3
            L7_3 = L7_3 + 1
            L5_3(L6_3, L7_3)
          end
        end
      end
    end
    L3_3 = A0_3.affect_times
    L4_3 = A0_3.affect_times
    L4_3 = L4_3[A1_3]
    if not L4_3 then
      L4_3 = 0
    end
    L4_3 = L4_3 + 1
    L3_3[A1_3] = L4_3
  end
  
  L3_2.hit = L4_2
  return L3_2
end

function L3_1(A0_2, A1_2)
  local L2_2
  L2_2 = 4
  return L2_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[2]
  L6_2 = L4_2 * L6_2
  L6_2 = L6_2 / 100
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  L7_2 = L7_2 / 100
  L8_2 = A1_2.dmg_coeff
  L8_2 = L4_2 * L8_2
  L8_2 = L8_2 * L7_2
  L8_2 = L4_2 - L8_2
  L9_2 = L6_2 or L9_2
  if not (L6_2 > L8_2) or not L6_2 then
    L9_2 = L8_2
  end
  L10_2 = L9_2
  L11_2 = L5_2
  return L10_2, L11_2
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.unit
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroFox_atk4
  if L4_2 then
    L7_2 = A1_2.dmg_coeff
    L7_2 = L7_2 + 1
    A1_2.dmg_coeff = L7_2
    if L6_2 then
      L8_2 = L6_2
      L7_2 = L6_2.take_effect_at
      L9_2 = A2_2.position
      L7_2(L8_2, L9_2)
    end
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.unit
  L4_2 = L3_2.opp_camp
  L5_2 = A2_2.self_camp
  if L4_2 == L5_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
  else
    L4_2 = A1_2.def
    L4_2 = L4_2.script_args
    L4_2 = L4_2[1]
    L6_2 = A2_2
    L5_2 = A2_2.take_heal
    L7_2 = L4_2
    L8_2 = "hp"
    L9_2 = L3_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L6_2 = L6_2.heal_plus
    L5_2.def = L6_2
    L5_2.external = true
    L7_2 = A2_2
    L6_2 = A2_2.add_effect
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A1_2.unit
  L4_2 = A1_2.unit
  L4_2 = L4_2.battle
  L4_2 = L4_2.rand
  L5_2 = A1_2.def
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  if not L6_2 then
    L6_2 = 30
  end
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[2]
  if not L7_2 then
    L7_2 = 100
  end
  L8_2 = A1_2.def
  L8_2 = L8_2.script_args
  L8_2 = L8_2[3]
  if not L8_2 then
    L8_2 = 1
  end
  L9_2 = A1_2.def
  L9_2 = L9_2.script_args
  L9_2 = L9_2[4]
  if not L9_2 then
    L9_2 = 5
  end
  L11_2 = L4_2
  L10_2 = L4_2.random
  L12_2 = L6_2
  L13_2 = L7_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L12_2 = L4_2
  L11_2 = L4_2.random
  L13_2 = L8_2
  L14_2 = L9_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L11_2 = L11_2 / 10
  L12_2 = common
  L12_2 = L12_2.wraptable
  L13_2 = L5_2
  L14_2 = {}
  L14_2.knock_up = L11_2
  L14_2.knock_back = L10_2
  L14_2.no_dodge = true
  L12_2 = L12_2(L13_2, L14_2)
  A1_2.def = L12_2
  L12_2 = A0_2
  L13_2 = A1_2
  L14_2 = A2_2
  L12_2(L13_2, L14_2)
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2.projectile
  if L4_2 then
    L4_2 = A1_2.projectile
    L5_2 = L4_2
    L4_2 = L4_2.enable_jumps
    L6_2 = 0
    L4_2(L5_2, L6_2)
    L4_2 = A1_2.projectile
    L5_2 = L4_2
    L4_2 = L4_2.terminate
    L4_2(L5_2)
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroFox_ult
if L9_1 then
  L11_1 = L9_1
  L10_1 = L9_1.register_additional_effect
  L12_1 = Defs
  L12_1 = L12_1.effects
  L12_1 = L12_1.by_name
  L12_1 = L12_1.explosion_snd
  L10_1(L11_1, L12_1)
  L10_1 = override_method
  L11_1 = L9_1.create_projectile
  L12_1 = L2_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.create_projectile = L10_1
  L10_1 = override_method
  L11_1 = L9_1.take_effect_on
  L12_1 = L5_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.take_effect_on = L10_1
  L10_1 = override_method
  L11_1 = L9_1.calc_track_multiplier
  L12_1 = L3_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.calc_track_multiplier = L10_1
  L10_1 = override_method
  L11_1 = L9_1.power
  L12_1 = L4_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.power = L10_1
  L10_1 = hero
  L11_1 = override_method
  L12_1 = hero
  L12_1 = L12_1.do_die
  L13_1 = L8_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.do_die = L11_1
  L10_1 = hero
  L11_1 = override_method
  L12_1 = hero
  L12_1 = L12_1.reset
  L13_1 = L1_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.reset = L11_1
  L10_1 = override_method
  L11_1 = L9_1.preload_resources
  L12_1 = L0_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.preload_resources = L10_1
end
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroFox_atk2
if L10_1 then
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_effect
  L13_1 = Defs
  L13_1 = L13_1.effects
  L13_1 = L13_1.by_name
  L13_1 = L13_1.heal_plus
  L11_1(L12_1, L13_1)
  L11_1 = override_method
  L12_1 = L10_1.take_effect_on
  L13_1 = L6_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_on = L11_1
end
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroFox_atk3
if L11_1 then
  L12_1 = override_method
  L13_1 = L11_1.take_effect_on
  L14_1 = L7_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_on = L12_1
end
