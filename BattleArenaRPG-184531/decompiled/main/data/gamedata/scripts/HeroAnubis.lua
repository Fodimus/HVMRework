local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1
L0_1 = {}
L1_1 = 0.1
L2_1 = 1.73
L3_1 = 3.4
L0_1[1] = L1_1
L0_1[2] = L2_1
L0_1[3] = L3_1
L1_1 = {}
L1_1.HeroAnubis = "HeroAnubis_Sp1_MagicSphere"
L1_1.HeroAnubis_epic_1 = "HeroAnubis_Sp1_MagicSphere"
L1_1.HeroAnubis_epic_2 = "HeroAnubis_epic2_Sp1_MagicSphere"
L1_1.HeroAnubis_rare_1 = "HeroAnubis_epic2_Sp1_MagicSphere"

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.attack_counter
  L2_2 = L2_2 + 1
  A1_2.attack_counter = L2_2
  L2_2 = A1_2.target
  L2_2 = L2_2.position
  L3_2 = A1_2.unit
  L5_2 = A1_2
  L4_2 = A1_2.select_force_target
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2.unit
  L6_2 = L5_2
  L5_2 = L5_2.get_affected_camp
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = Engine
    L11_2 = L11_2.calc_distance_linear
    L12_2 = L10_2.position
    L13_2 = L2_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = A1_2.min_range
    if L11_2 >= L12_2 then
      L12_2 = A1_2.max_range
      if L11_2 <= L12_2 then
        L12_2 = L4_2 or L12_2
        if not L4_2 then
          L12_2 = L10_2
        end
        A1_2.target = L12_2
        L13_2 = A1_2
        L12_2 = A1_2.do_attack
        L12_2(L13_2)
      end
    end
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroAnubis_atk4
  L3_2 = L3_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L3_2 = A0_2 * L3_2
  L3_2 = L3_2 * 0.01
  L2_2[1] = L3_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroAnubis_atk4
  L3_2 = L3_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[2]
  L3_2 = A0_2 * L3_2
  L3_2 = L3_2 * 0.01
  L2_2[2] = L3_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroAnubis_atk4
  L3_2 = L3_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[3]
  L3_2 = A0_2 * L3_2
  L3_2 = L3_2 * 0.01
  L2_2[3] = L3_2
  L3_2 = {}
  L4_2 = A1_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L6_2 = A1_2.self_camp
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    if L7_2 ~= A1_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L3_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L3_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.mp
    L3_3 = A0_3.attribs
    L3_3 = L3_3.MP
    L2_3 = L2_3 / L3_3
    L3_3 = A1_3.mp
    L4_3 = A1_3.attribs
    L4_3 = L4_3.MP
    L3_3 = L3_3 / L4_3
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L4_2 = A1_2.take_heal
  L6_2 = L2_2[1]
  L7_2 = "mp"
  L8_2 = A1_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = #L3_2
  if L4_2 == 0 then
    return
  end
  L4_2 = 2
  L5_2 = 1
  L6_2 = #L3_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L3_2[L8_2]
    L9_2 = L9_2.mp
    L10_2 = L3_2[L8_2]
    L10_2 = L10_2.attribs
    L10_2 = L10_2.MP
    if L9_2 < L10_2 then
      L9_2 = L3_2[L8_2]
      L10_2 = L9_2
      L9_2 = L9_2.take_heal
      L11_2 = L2_2[L4_2]
      L12_2 = "mp"
      L13_2 = A1_2
      L9_2(L10_2, L11_2, L12_2, L13_2)
      L4_2 = L4_2 + 1
      if 3 < L4_2 then
        return
      end
    end
  end
end

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.caster
  L1_2 = L1_2.skills
  L1_2 = L1_2.HeroAnubis_ult
  L2_2 = A0_2.caster
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroAnubis_atk4
  L3_2 = A0_2.unit
  L3_2 = L3_2.position
  L4_2 = A0_2.caster
  L4_2 = L4_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L7_2 = L1_2
  L6_2 = L1_2.affected_camp
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L6_2(L7_2)
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = L1_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[1]
    if not L8_2 then
      L8_2 = 100
    end
    L9_2 = Engine
    L9_2 = L9_2.calc_distance_linear
    L10_2 = L7_2.position
    L11_2 = L3_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L1_2.min_range
    if L9_2 >= L10_2 and L8_2 >= L9_2 then
      L11_2 = L7_2
      L10_2 = L7_2.take_damage
      L12_2 = {}
      L13_2 = A0_2.power
      L12_2.amount = L13_2
      L13_2 = Constants
      L13_2 = L13_2.damage_type
      L13_2 = L13_2.phisical
      L12_2.damage_type = L13_2
      L12_2.field = "hp"
      L13_2 = A0_2.caster
      L12_2.source = L13_2
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 then
        L12_2 = L7_2
        L11_2 = L7_2.add_effect
        L13_2 = {}
        L14_2 = Defs
        L14_2 = L14_2.effects
        L14_2 = L14_2.by_name
        L14_2 = L14_2.hit
        L13_2.def = L14_2
        L11_2(L12_2, L13_2)
        if L2_2 then
          L12_2 = L2_2
          L11_2 = L2_2.check_level
          L13_2 = L7_2
          L14_2 = L2_2.def
          L14_2 = L14_2.script_args
          L14_2 = L14_2[4]
          L11_2 = L11_2(L12_2, L13_2, L14_2)
          if L11_2 then
            L13_2 = L2_2
            L12_2 = L2_2.take_effect_on
            L14_2 = L7_2
            L15_2 = A0_2.caster
            L12_2, L13_2 = L12_2(L13_2, L14_2, L15_2)
            if L12_2 and L13_2 then
              L14_2 = A0_2.stolen_energy
              if L14_2 then
                L14_2 = A0_2.stolen_energy
                L14_2 = L14_2 + L13_2
                A0_2.stolen_energy = L14_2
              end
            end
          end
        end
      end
    end
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 and A2_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = {}
      L7_2 = Defs
      L7_2 = L7_2.effects
      L7_2 = L7_2.by_name
      L8_2 = A1_2.unit
      L8_2 = L8_2.def
      L8_2 = L8_2.skelet
      L8_2 = L1_1[L8_2]
      L7_2 = L7_2[L8_2]
      L6_2.def = L7_2
      L8_2 = A2_2
      L7_2 = A2_2.add_effect
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 + A2_2
  A1_2.attack_timer = L3_2
  L3_2 = A1_2.attack_timer
  L4_2 = A1_2.time
  if L3_2 >= L4_2 then
    L3_2 = A1_2.attack_count
    L3_2 = L3_2 + 1
    A1_2.attack_count = L3_2
    L3_2 = A1_2.attack_count
    L3_2 = L0_1[L3_2]
    if not L3_2 then
      L3_2 = math
      L3_2 = L3_2.huge
    end
    A1_2.time = L3_2
    L3_2 = L4_1
    L4_2 = A1_2
    L3_2(L4_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.caster
  if L2_2 then
    L2_2 = A1_2.caster
    L3_2 = L2_2
    L2_2 = L2_2.is_alive
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = A1_2.stolen_energy
      if L2_2 then
        L2_2 = A1_2.stolen_energy
        if 0 < L2_2 then
          L2_2 = L3_1
          L3_2 = A1_2.stolen_energy
          L4_2 = A1_2.caster
          L2_2(L3_2, L4_2)
          A1_2.stolen_energy = nil
        end
      end
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.attack_timer = 0
  L3_2.attack_count = 1
  L4_2 = L0_1[1]
  L3_2.time = L4_2
  L4_2 = A1_2.def
  L4_2 = L4_2.base_value
  L3_2.power = L4_2
  L4_2 = override_method
  L5_2 = L3_2.update
  L6_2 = L6_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.update = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L7_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L4_2 = L3_2.caster
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroAnubis_atk4
  if L4_2 then
    L3_2.stolen_energy = 0
  end
  return L3_2
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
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

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.shield_effect
  if L4_2 then
    L4_2 = A1_2.shield_effect
    L5_2 = L4_2
    L4_2 = L4_2.destroy
    L4_2(L5_2)
    A1_2.shield_effect = nil
  end
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2.summon_hyena
  if L4_2 then
    L4_2 = A1_2.summon_hyena
    L5_2 = L4_2
    L4_2 = L4_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A1_2.summon_hyena
      L5_2 = L4_2
      L4_2 = L4_2.do_die
      L4_2(L5_2)
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.shield_effect
  if not L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = A1_2
      L3_2 = A1_2.add_effect
      L5_2 = {}
      L6_2 = Defs
      L6_2 = L6_2.effects
      L6_2 = L6_2.by_name
      L6_2 = L6_2.Shield_physic
      L5_2.def = L6_2
      L3_2 = L3_2(L4_2, L5_2)
      A1_2.shield_effect = L3_2
    end
  end
end

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.def
  L3_2 = L2_2.plus_mul
  L4_2 = A1_2.unit
  L4_2 = L4_2.skill_level
  if not L4_2 then
    L4_2 = 1
  end
  L5_2 = A1_2.group_def
  L5_2 = L5_2.growths
  L5_2 = L5_2[1]
  L5_2 = L5_2.value
  L6_2 = A1_2.unit
  L6_2 = L6_2.attribs
  L7_2 = L2_2.plus_attr
  L6_2 = L6_2[L7_2]
  if not L6_2 then
    L6_2 = 0
  end
  L7_2 = L4_2 - 1
  L7_2 = L5_2 * L7_2
  L7_2 = L6_2 + L7_2
  L8_2 = L3_2 * L7_2
  L9_2 = L2_2.base_value
  L8_2 = L8_2 + L9_2
  L9_2 = L8_2
  L10_2 = 1
  return L9_2, L10_2
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = 0.9
  L3_2 = A1_2.direction
  L3_2 = L3_2 * L2_2
  L4_2 = L2_2
  return L3_2, L4_2
end

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = {}
  L1_2.id = 179
  L2_2 = A0_2.skills
  L2_2 = L2_2.HeroAnubis_atk3
  L2_2 = L2_2.level
  L1_2.level = L2_2
  L2_2 = A0_2.stars
  L1_2.stars = L2_2
  L2_2 = A0_2.rank
  L1_2.rank = L2_2
  L2_2 = {}
  L2_2.is_monster = true
  L2_2.estimate_rank = true
  L3_2 = A0_2.config
  L3_2 = L3_2.hp_mod
  if not L3_2 then
    L3_2 = 1
  end
  L2_2.hp_mod = L3_2
  L3_2 = A0_2.config
  L3_2 = L3_2.dps_mod
  if not L3_2 then
    L3_2 = 1
  end
  L2_2.dps_mod = L3_2
  L3_2 = Unit
  L3_2 = L3_2.create
  L4_2 = L1_2
  L5_2 = A0_2.self_camp
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.skills
  L4_2 = L4_2.HeroAnubis_atk3
  L4_2 = L4_2.level
  L3_2.skill_level = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_end_battle
  L6_2 = L9_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_end_battle = L4_2
  L4_2 = override_method
  L5_2 = L3_2.handle_unit_die_event
  L6_2 = L10_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.handle_unit_die_event = L4_2
  L4_2 = override_method
  L5_2 = L3_2.update
  L6_2 = L13_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.update = L4_2
  L4_2 = override_method
  L5_2 = L3_2.do_die
  L6_2 = L11_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.do_die = L4_2
  L4_2 = override_method
  L5_2 = L3_2.get_runtime_scale
  L6_2 = L15_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.get_runtime_scale = L4_2
  L4_2 = L3_2.skills
  L4_2 = L4_2.MonsHyena_HeroAnubis_atk
  if L4_2 then
    L5_2 = override_method
    L6_2 = L4_2.power
    L7_2 = L14_1
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.power = L5_2
  end
  return L3_2
end

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L16_1
  L4_2 = A1_2.unit
  L3_2 = L3_2(L4_2)
  L4_2 = Unit
  L5_2 = L4_2
  L4_2 = L4_2.get_position_near_target
  L6_2 = A1_2.unit
  L6_2 = L6_2.position
  L7_2 = A1_2.unit
  L7_2 = L7_2.direction
  L8_2 = 100
  L9_2 = 0
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.summon_unit
  L7_2 = L3_2
  L8_2 = L4_2
  L9_2 = A1_2.unit
  L10_2 = "Birth"
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = A1_2.unit
  L5_2.summon_hyena = L3_2
end

function L18_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_alive
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.hp
    L2_2 = A0_2.attribs
    L2_2 = L2_2.HP
    L1_2 = L1_2 / L2_2
    if L1_2 < 0.5 then
      L1_2 = A0_2.skillatk3
      if not L1_2 then
        L1_2 = A0_2.summon_hyena
        if L1_2 then
          L1_2 = A0_2.summon_hyena
          L2_2 = L1_2
          L1_2 = L1_2.is_alive
          L1_2 = L1_2(L2_2)
          if L1_2 then
            goto lbl_31
          end
        end
        L1_2 = A0_2.buff_effects
        L1_2 = L1_2.stun
        if not L1_2 then
          L1_2 = A0_2.current_skill
          if not L1_2 then
            L1_2 = true
            return L1_2
          end
        end
      end
    end
  end
  ::lbl_31::
  L1_2 = false
  return L1_2
end

function L19_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2.skillatk3 = nil
end

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = L18_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A1_2.skills
    L3_2 = L3_2.HeroAnubis_atk3
    L5_2 = L3_2
    L4_2 = L3_2.select_target
    L4_2 = L4_2(L5_2)
    if L3_2 and L4_2 then
      L5_2 = L3_2.count
      L6_2 = L3_2.max_count
      if L5_2 < L6_2 then
        L5_2 = L3_2.count
        L5_2 = L5_2 + 1
        L3_2.count = L5_2
        A1_2.skillatk3 = true
        L6_2 = A1_2
        L5_2 = A1_2.cast_skill
        L7_2 = L3_2
        L5_2(L6_2, L7_2)
      end
    end
  end
end

L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroAnubis_ult
L22_1 = hero
L23_1 = L22_1
L22_1 = L22_1.register_additional_effect
L24_1 = Defs
L24_1 = L24_1.effects
L24_1 = L24_1.by_name
L24_1 = L24_1.hit
L22_1(L23_1, L24_1)
L22_1 = hero
L23_1 = L22_1
L22_1 = L22_1.register_additional_effect
L24_1 = Defs
L24_1 = L24_1.effects
L24_1 = L24_1.by_name
L24_1 = L24_1.HeroAnubis_Sp1_MagicSphere
L22_1(L23_1, L24_1)
L22_1 = hero
L23_1 = L22_1
L22_1 = L22_1.register_additional_effect
L24_1 = Defs
L24_1 = L24_1.effects
L24_1 = L24_1.by_name
L24_1 = L24_1.HeroAnubis_epic2_Sp1_MagicSphere
L22_1(L23_1, L24_1)
L22_1 = override_method
L23_1 = L21_1.create_buff
L24_1 = L8_1
L22_1 = L22_1(L23_1, L24_1)
L21_1.create_buff = L22_1
L22_1 = override_method
L23_1 = L21_1.take_effect_on
L24_1 = L5_1
L22_1 = L22_1(L23_1, L24_1)
L21_1.take_effect_on = L22_1
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroAnubis_atk2
if L22_1 then
  L23_1 = override_method
  L24_1 = L22_1.on_attack_frame
  L25_1 = L2_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.on_attack_frame = L23_1
end
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.HeroAnubis_atk3
if L23_1 then
  L24_1 = hero
  L25_1 = L24_1
  L24_1 = L24_1.register_additional_unit
  L26_1 = 179
  L27_1 = {}
  L28_1 = "Birth"
  L29_1 = "Death"
  L30_1 = "Damaged"
  L31_1 = "Idle"
  L32_1 = "atk"
  L27_1[1] = L28_1
  L27_1[2] = L29_1
  L27_1[3] = L30_1
  L27_1[4] = L31_1
  L27_1[5] = L32_1
  L24_1(L25_1, L26_1, L27_1)
  L24_1 = hero
  L25_1 = L24_1
  L24_1 = L24_1.register_additional_effect
  L26_1 = Defs
  L26_1 = L26_1.effects
  L26_1 = L26_1.by_name
  L26_1 = L26_1.Shield_physic
  L24_1(L25_1, L26_1)
  L24_1 = hero
  L25_1 = override_method
  L26_1 = hero
  L26_1 = L26_1.update
  L27_1 = L20_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.update = L25_1
  L24_1 = hero
  L25_1 = override_method
  L26_1 = hero
  L26_1 = L26_1.do_die
  L27_1 = L12_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.do_die = L25_1
  L24_1 = override_method
  L25_1 = L23_1.take_effect_on
  L26_1 = L17_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.take_effect_on = L24_1
  L24_1 = override_method
  L25_1 = L23_1.finish
  L26_1 = L19_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.finish = L24_1
  L24_1 = L23_1.def
  L24_1 = L24_1.script_args
  L24_1 = L24_1[1]
  if not L24_1 then
    L24_1 = 1
  end
  L23_1.max_count = L24_1
  L23_1.count = 0
end
