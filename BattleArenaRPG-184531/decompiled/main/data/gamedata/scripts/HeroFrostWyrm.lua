local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1

function L0_1(A0_2)
  local L1_2
  L1_2 = A0_2 or nil
  L1_2 = A0_2 and (A0_2 == 2851 or A0_2 == 284)
  return L1_2
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = L0_1
  L4_2 = A1_2.unit
  L4_2 = L4_2.proto
  L4_2 = L4_2.active_skin
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = A2_2
    L3_2 = A2_2.load_art
    L5_2 = "animation_HeroFrostWyrm_epic2_sp1_bullet"
    L3_2(L4_2, L5_2)
    L4_2 = A2_2
    L3_2 = A2_2.load_art
    L5_2 = "animation_HeroFrostWyrm_epic2_attack_bullet"
    L3_2(L4_2, L5_2)
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.HeroFrostWyrm_ult
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroFrostWyrm_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroFrostWyrm_atk3
  L5_2 = L0_1
  L6_2 = A1_2.proto
  L6_2 = L6_2.active_skin
  L5_2 = L5_2(L6_2)
  if L5_2 and L2_2 then
    L6_2 = L2_2.def
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L6_2
    L9_2 = {}
    L9_2.tile_art = "animation_HeroFrostWyrm_epic2_sp1_bullet"
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L10_2 = L10_2.HeroFrostWyrm_epic2_sp1_Explosion
    L9_2.impact_effect = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L2_2.def = L7_2
  end
  if L5_2 and L3_2 then
    L6_2 = L3_2.def
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L6_2
    L9_2 = {}
    L9_2.tile_art = "animation_HeroFrostWyrm_epic2_attack_bullet"
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L10_2 = L10_2.HeroFrostWyrm_epic2_attack_Explosion
    L9_2.impact_effect = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L3_2.def = L7_2
  end
  if L5_2 and L4_2 then
    L6_2 = L4_2.def
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L6_2
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L10_2 = L10_2.HeroFrostWyrm_epic2_sp3_Explosion
    L9_2.point_effect = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L4_2.def = L7_2
  end
end

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.unit
  L2_2 = A0_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[2]
  if not L2_2 or L2_2 == 0 then
    L3_2 = true
    return L3_2
  end
  L3_2 = L1_2.battle
  L3_2 = L3_2.rand
  L4_2 = L3_2
  L3_2 = L3_2.rand
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2 * 100
  if L2_2 >= L3_2 then
    L4_2 = true
    return L4_2
  end
  L4_2 = false
  return L4_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L3_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A1_2.def
    L3_2 = L3_2.script_args
    L3_2 = L3_2[1]
    if L3_2 then
      goto lbl_12
    end
  end
  L3_2 = 0
  ::lbl_12::
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  
  function L5_2(A0_3, A1_3, A2_3)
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
  
  L4_2.calc_z_speed = L5_2
  L6_2 = L4_2
  L5_2 = L4_2.calc_z_speed
  L7_2 = A1_2
  L8_2 = A1_2.target
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = {}
  L6_2 = L4_2.position
  L6_2 = L6_2[1]
  L7_2 = L4_2.position
  L7_2 = L7_2[2]
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.prev_position = L5_2
  L6_2 = L4_2
  L5_2 = L4_2.enable_track
  L7_2 = A1_2.target
  L5_2(L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.enable_jumps
  L7_2 = L3_2
  L5_2(L6_2, L7_2)
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L1_3 = math
    L1_3 = L1_3.huge
    L2_3 = A0_3.skill
    L2_3 = L2_3.def
    L2_3 = L2_3.script_args
    L2_3 = L2_3[4]
    L3_3 = nil
    L4_3 = A0_3.skill
    L4_3 = L4_3.unit
    L4_3 = L4_3.buff_effects
    L4_3 = L4_3.enchanted
    L5_3 = A0_3.skill
    L5_3 = L5_3.unit
    L5_3 = L5_3.battle
    L6_3 = L5_3
    L5_3 = L5_3.foreach_alive_unit
    L7_3 = A0_3.skill
    L8_3 = L7_3
    L7_3 = L7_3.target_camp
    L7_3, L8_3, L9_3, L10_3, L11_3 = L7_3(L8_3)
    L5_3, L6_3, L7_3 = L5_3(L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
    for L8_3 in L5_3, L6_3, L7_3 do
      L9_3 = A0_3.source
      if L8_3 == L9_3 then
      else
        L9_3 = L8_3.buff_effects
        L9_3 = L9_3.untargetable
        if L9_3 then
        else
          if L4_3 then
            L9_3 = A0_3.skill
            L9_3 = L9_3.unit
            if L8_3 == L9_3 then
          end
          else
            L9_3 = Engine
            L9_3 = L9_3.calc_distance_linear
            L10_3 = L8_3.position
            L11_3 = A0_3.source
            L11_3 = L11_3.position
            L9_3 = L9_3(L10_3, L11_3)
            if L1_3 < L9_3 or L2_3 < L9_3 then
            else
              L10_3 = A0_3.skill
              L10_3 = L10_3.min_range
              if L9_3 > L10_3 then
                L10_3 = A0_3.skill
                L10_3 = L10_3.max_range
                if L9_3 < L10_3 then
                  L3_3 = L8_3
                  L1_3 = L9_3
                end
              end
            end
          end
        end
      end
    end
    return L3_3
  end
  
  L4_2.find_next_target = L5_2
  return L4_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[2]
  if not L3_2 or L3_2 == 0 then
    return L2_2
  end
  L4_2 = L2_2 * L3_2
  L4_2 = L4_2 / 100
  return L4_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[3]
  L3_2 = 0
  L4_2 = pairs
  L5_2 = A0_2.targets
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    if L8_2 == A1_2 then
      L3_2 = L3_2 + 1
    end
  end
  L4_2 = L2_2 <= L3_2
  return L4_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = {}
  A1_2.targets = L2_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroFrostWyrm_atk4
  if L2_2 then
    L3_2 = L2_2.count
    if not L3_2 then
      L3_2 = 0
    end
    L3_2 = L3_2 + 1
    L2_2.count = L3_2
    L3_2 = L2_2.def
    L3_2 = L3_2.script_args
    L3_2 = L3_2[1]
    L4_2 = L2_2.count
    if L3_2 >= L4_2 or L3_2 == 0 then
      L5_2 = L2_2
      L4_2 = L2_2.take_effect_on
      L6_2 = A1_2.unit
      L7_2 = A1_2.unit
      L4_2(L5_2, L6_2, L7_2)
      L4_2 = A1_2.unit
      L5_2 = L4_2
      L4_2 = L4_2.show_skill
      L6_2 = L2_2.def
      L6_2 = L6_2.id
      L4_2(L5_2, L6_2)
    end
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A1_2.targets
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L6_1
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = Defs
    L4_2 = L4_2.buffs
    L4_2 = L4_2.by_id
    L4_2 = L4_2[367]
    L6_2 = A2_2
    L5_2 = A2_2.add_buff
    L7_2 = L4_2
    L8_2 = A1_2.unit
    L5_2(L6_2, L7_2, L8_2)
  end
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroFrostWyrm_ult
  if A3_2 == A1_2 then
    L5_2 = A3_2.current_skill
    if L5_2 then
      L5_2 = A3_2.current_skill
      if L5_2 == L4_2 then
        L5_2 = A2_2.config
        L5_2 = L5_2.is_summoned
        if not L5_2 then
          L5_2 = A1_2.skills
          L5_2 = L5_2.HeroFrostWyrm_atk5
          if L5_2 then
            L7_2 = L5_2
            L6_2 = L5_2.take_effect_on
            L8_2 = A2_2
            L9_2 = A1_2
            L6_2(L7_2, L8_2, L9_2)
            L7_2 = A1_2
            L6_2 = A1_2.show_skill
            L8_2 = L5_2.def
            L8_2 = L8_2.id
            L6_2(L7_2, L8_2)
          end
        end
      end
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroFrostWyrm_atk5
  L5_2 = pairs
  L6_2 = A1_2.skelets
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L9_2
    L10_2 = L9_2.is_alive
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L11_2 = L9_2
      L10_2 = L9_2.do_die
      L10_2(L11_2)
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A2_2.self_camp
  L5_2 = A1_2.self_camp
  if L4_2 == L5_2 then
    L5_2 = A1_2
    L4_2 = A1_2.check_alive_ally
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L5_2 = A1_2
      L4_2 = A1_2.do_die
      L4_2(L5_2)
    end
  end
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.def
  L5_2 = L4_2.plus_mul
  L6_2 = A1_2.unit
  L6_2 = L6_2.skill_level
  if not L6_2 then
    L6_2 = 1
  end
  L7_2 = A1_2.group_def
  L7_2 = L7_2.growths
  L7_2 = L7_2[1]
  L7_2 = L7_2.value
  L8_2 = A1_2.unit
  L8_2 = L8_2.attribs
  L9_2 = L4_2.plus_attr
  L8_2 = L8_2[L9_2]
  if not L8_2 then
    L8_2 = 0
  end
  L9_2 = L6_2 - 1
  L9_2 = L7_2 * L9_2
  L9_2 = L8_2 + L9_2
  L10_2 = L5_2 * L9_2
  L11_2 = L4_2.base_value
  L10_2 = L10_2 + L11_2
  L11_2 = L10_2
  L12_2 = 1
  return L11_2, L12_2
end

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A1_2.unit
  L5_2 = {}
  L5_2.id = 181
  L6_2 = A1_2.level
  if not L6_2 then
    L6_2 = 1
  end
  L5_2.level = L6_2
  L6_2 = L4_2.stars
  L5_2.stars = L6_2
  L6_2 = L4_2.rank
  L5_2.rank = L6_2
  L6_2 = {}
  L6_2.is_monster = true
  L6_2.estimate_rank = true
  L6_2.estimate_skill = true
  L7_2 = L4_2.config
  L7_2 = L7_2.hp_mod
  if not L7_2 then
    L7_2 = 1
  end
  L6_2.hp_mod = L7_2
  L7_2 = L4_2.config
  L7_2 = L7_2.dps_mod
  if not L7_2 then
    L7_2 = 1
  end
  L6_2.dps_mod = L7_2
  L7_2 = Unit
  L7_2 = L7_2.create
  L8_2 = L5_2
  L9_2 = L4_2.self_camp
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = A1_2.level
  if not L8_2 then
    L8_2 = 1
  end
  L7_2.skill_level = L8_2
  L8_2 = L4_2.direction
  L7_2.direction = L8_2
  L8_2 = override_method
  L9_2 = L7_2.on_end_battle
  L10_2 = L11_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_end_battle = L8_2
  L8_2 = override_method
  L9_2 = L7_2.handle_unit_die_event
  L10_2 = L12_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.handle_unit_die_event = L8_2
  L7_2.caster = L4_2
  L8_2 = L7_2.skills
  L8_2 = L8_2.MonsHeroFrostWyrm_atk
  if L8_2 then
    L9_2 = override_method
    L10_2 = L8_2.power
    L11_2 = L13_1
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.power = L9_2
  end
  L9_2 = L4_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.summon_unit
  L11_2 = L7_2
  L12_2 = A2_2.position
  L13_2 = L4_2
  L14_2 = "Birth"
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L9_2 = table
  L9_2 = L9_2.insert
  L10_2 = L4_2.skelets
  L11_2 = L7_2
  L9_2(L10_2, L11_2)
  A1_2.cd_remaining = 999
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = Defs
  L3_2 = L3_2.units
  L3_2 = L3_2.by_id
  L3_2 = L3_2[181]
  L4_2 = L3_2.basic_skill
  L5_2 = nil
  L6_2 = ipairs
  L7_2 = Defs
  L7_2 = L7_2.skill_slots
  L7_2 = L7_2.by_id
  L7_2 = L7_2[181]
  L7_2 = L7_2.groups
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.skill_id
    L12_2 = L4_2.id
    if L11_2 == L12_2 then
      L11_2 = L10_2.growths
      L5_2 = L11_2[1]
    end
  end
  if L5_2 then
    L6_2 = L4_2.base_value
    L7_2 = L5_2.value
    L8_2 = L5_2.mul
    L9_2 = A1_2.level
    L10_2 = L2_2 + L6_2
    L11_2 = L9_2 - 1
    L11_2 = L11_2 * L8_2
    L11_2 = L11_2 * L7_2
    L2_2 = L10_2 + L11_2
  end
  return L2_2
end

function L16_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  if not L2_2 or L2_2 == 0 then
    L2_2 = 4
  end
  return L2_2
end

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = pairs
  L3_2 = A1_2.skelets
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.is_alive
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L8_2 = L6_2
      L7_2 = L6_2.do_die
      L7_2(L8_2)
    end
  end
  L2_2 = {}
  A1_2.skelets = L2_2
end

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = pairs
  L3_2 = A1_2.skelets
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.is_alive
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L8_2 = L6_2
      L7_2 = L6_2.do_die
      L7_2(L8_2)
    end
  end
  L2_2 = {}
  A1_2.skelets = L2_2
end

L19_1 = hero
L20_1 = override_method
L21_1 = hero
L21_1 = L21_1.reset
L22_1 = L2_1
L20_1 = L20_1(L21_1, L22_1)
L19_1.reset = L20_1
L19_1 = hero
L19_1 = L19_1.on_monsters_pack_clear
if L19_1 then
  L19_1 = hero
  L20_1 = override_method
  L21_1 = hero
  L21_1 = L21_1.on_monsters_pack_clear
  L22_1 = L17_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.on_monsters_pack_clear = L20_1
  L19_1 = hero
  L20_1 = override_method
  L21_1 = hero
  L21_1 = L21_1.on_change_monsters_packs
  L22_1 = L18_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.on_change_monsters_packs = L20_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroFrostWyrm_ult
if L19_1 then
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_buff
  L22_1 = 367
  L20_1(L21_1, L22_1)
  L20_1 = override_method
  L21_1 = L19_1.create_projectile
  L22_1 = L4_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.create_projectile = L20_1
  L20_1 = override_method
  L21_1 = L19_1.calc_track_multiplier
  L22_1 = L5_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.calc_track_multiplier = L20_1
  L20_1 = override_method
  L21_1 = L19_1.take_effect_on
  L22_1 = L8_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.take_effect_on = L20_1
  L20_1 = override_method
  L21_1 = L19_1.do_attack
  L22_1 = L7_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.do_attack = L20_1
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_effect
  L22_1 = Defs
  L22_1 = L22_1.effects
  L22_1 = L22_1.by_name
  L22_1 = L22_1.HeroFrostWyrm_epic2_sp1_Explosion
  L20_1(L21_1, L22_1)
  L20_1 = override_method
  L21_1 = L19_1.preload_resources
  L22_1 = L1_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.preload_resources = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroFrostWyrm_atk
if L20_1 then
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_effect
  L23_1 = Defs
  L23_1 = L23_1.effects
  L23_1 = L23_1.by_name
  L23_1 = L23_1.HeroFrostWyrm_epic2_attack_Explosion
  L21_1(L22_1, L23_1)
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroFrostWyrm_atk3
if L21_1 then
  L23_1 = L21_1
  L22_1 = L21_1.register_additional_effect
  L24_1 = Defs
  L24_1 = L24_1.effects
  L24_1 = L24_1.by_name
  L24_1 = L24_1.HeroFrostWyrm_epic2_sp3_Explosion
  L22_1(L23_1, L24_1)
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroFrostWyrm_atk4
if L22_1 then
  L23_1 = override_method
  L24_1 = L22_1.calc_events_multiplier
  L25_1 = L16_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.calc_events_multiplier = L23_1
end
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.HeroFrostWyrm_atk5
if L23_1 then
  L24_1 = hero
  L25_1 = L24_1
  L24_1 = L24_1.register_additional_unit
  L26_1 = 181
  L27_1 = {}
  L28_1 = "Death"
  L29_1 = "Damaged"
  L30_1 = "Birth"
  L31_1 = "atk"
  L27_1[1] = L28_1
  L27_1[2] = L29_1
  L27_1[3] = L30_1
  L27_1[4] = L31_1
  L24_1(L25_1, L26_1, L27_1)
  L24_1 = hero
  L25_1 = {}
  L24_1.skelets = L25_1
  L24_1 = hero
  L25_1 = override_method
  L26_1 = hero
  L26_1 = L26_1.do_die
  L27_1 = L10_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.do_die = L25_1
  L24_1 = hero
  L25_1 = override_method
  L26_1 = hero
  L26_1 = L26_1.handle_unit_die_event
  L27_1 = L9_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.handle_unit_die_event = L25_1
  L24_1 = override_method
  L25_1 = L23_1.take_effect_on
  L26_1 = L14_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.take_effect_on = L24_1
  L24_1 = override_method
  L25_1 = L23_1.calc_gs
  L26_1 = L15_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.calc_gs = L24_1
end
