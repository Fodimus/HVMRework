local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1
L0_1 = 182
L1_1 = 5019
L2_1 = require
L3_1 = "model.battle.buffs.defend"
L2_1 = L2_1(L3_1)
L3_1 = {}
L4_1 = {}
L4_1.enemy_fire = "HeroPunisher_flame"
L4_1.rune = "HeroDevastator_Sp2_Rune"
L4_1.self_fire = "HeroLordDemon_Sp3_Ring"
L3_1.HeroDevastator = L4_1
L4_1 = {}
L4_1.enemy_fire = "HeroPunisher_flame_skin_206"
L4_1.rune = "HeroDevastator_epic_1_Sp2_Rune"
L4_1.self_fire = "HeroLordDemon_epic_3_Sp3_Ring"
L3_1.HeroDevastator_epic_1 = L4_1
L4_1 = {}
L4_1.enemy_fire = "HeroPunisher_flame_skin_206"
L4_1.rune = "HeroDevastator_epic_1_Sp2_Rune"
L4_1.self_fire = "HeroLordDemon_epic_3_Sp3_Ring"
L3_1.HeroDevastator_epic_2 = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroDevastator_atk2
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.buff_def
    L6_2 = {}
    L7_2 = L3_1[L2_2]
    L7_2 = L7_2.rune
    L6_2.effect_name = L7_2
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L3_1[L2_2]
    L8_2 = L8_2.rune
    L7_2 = L7_2[L8_2]
    L6_2.effect = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.buff_def = L4_2
  end
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroDevastator_atk3
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.buff_def
    L7_2 = {}
    L8_2 = L3_1[L2_2]
    L8_2 = L8_2.self_fire
    L7_2.effect_name = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L3_1[L2_2]
    L9_2 = L9_2.self_fire
    L8_2 = L8_2[L9_2]
    L7_2.effect = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.buff_def = L5_2
  end
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroDevastator_ult
  if L5_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2.buff_def
    L8_2 = {}
    L9_2 = L3_1[L2_2]
    L9_2 = L9_2.enemy_fire
    L8_2.effect_name = L9_2
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L3_1[L2_2]
    L10_2 = L10_2.enemy_fire
    L9_2 = L9_2[L10_2]
    L8_2.effect = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.buff_def = L6_2
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = pairs
  L5_2 = A1_2.summon_mobs
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L8_2
    L9_2 = L8_2.is_alive
    L9_2 = L9_2(L10_2)
    if L9_2 then
      L10_2 = L8_2
      L9_2 = L8_2.do_die
      L9_2(L10_2)
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.skills
  L3_2 = L3_2.HeroDevastator_atk5
  if L3_2 then
    L4_2 = L3_2.def
    L4_2 = L4_2.base_value
    L2_2 = L2_2 + L4_2
  end
  return L2_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L1_1
  L5_2 = L5_2[L6_2]
  L6_2 = L2_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L5_2 = A1_2.manual_target
    if not L5_2 then
      L5_2 = A1_2.target
    end
    if L5_2 then
      L7_2 = L4_2
      L6_2 = L4_2.set_position_near_target
      L8_2 = L5_2
      L9_2 = 65
      L10_2 = 1
      L11_2 = 100
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
    end
  else
    L5_2 = A1_2.manual_target
    if not L5_2 then
      L5_2 = A1_2.target
    end
    L6_2 = nil
    if L5_2 then
      L6_2 = L5_2.position
    end
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = L6_2
    L10_2 = A3_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L1_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.reflection_damage
  L3_2 = L3_2[1]
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = ipairs
      L4_2 = A1_2.reflection_damage
      if not L4_2 then
        L4_2 = {}
      end
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = L7_2.target
        if L8_2 then
          L8_2 = L7_2.target
          if L8_2 ~= A1_2 then
            L8_2 = L7_2.target
            L9_2 = L8_2
            L8_2 = L8_2.is_alive
            L8_2 = L8_2(L9_2)
            if L8_2 then
              L8_2 = L7_2.target
              L9_2 = L8_2
              L8_2 = L8_2.take_damage
              L10_2 = L7_2.dmg_data
              L8_2 = L8_2(L9_2, L10_2)
              if L8_2 then
                L9_2 = L7_2.target
                L10_2 = L9_2
                L9_2 = L9_2.hurt
                L9_2(L10_2)
                L9_2 = L7_2.target
                L10_2 = L9_2
                L9_2 = L9_2.add_effect
                L11_2 = {}
                L12_2 = Defs
                L12_2 = L12_2.effects
                L12_2 = L12_2.by_name
                L12_2 = L12_2.hit
                L11_2.def = L12_2
                L9_2(L10_2, L11_2)
              end
            end
          end
        end
      end
    end
  end
  L3_2 = {}
  A1_2.reflection_damage = L3_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A1_2.caster
  L3_2 = A1_2.unit
  L4_2 = L3_2.position
  L6_2 = L2_2
  L5_2 = L2_2.get_affected_camp
  L7_2 = L2_2.opp_camp
  L8_2 = true
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = {}
  L7_2 = A1_2.power
  L6_2.amount = L7_2
  L7_2 = Constants
  L7_2 = L7_2.damage_type
  L7_2 = L7_2.phisical
  L6_2.damage_type = L7_2
  L6_2.field = "hp"
  L7_2 = A1_2.caster
  L6_2.source = L7_2
  L7_2 = ipairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = Engine
    L12_2 = L12_2.calc_distance_linear
    L13_2 = L4_2
    L14_2 = L11_2.position
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = A1_2.range
    if L12_2 <= L13_2 then
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L2_2.reflection_damage
      L15_2 = {}
      L15_2.target = L11_2
      L15_2.dmg_data = L6_2
      L13_2(L14_2, L15_2)
    end
  end
  L7_2 = A0_2
  L8_2 = A1_2
  L7_2(L8_2)
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.def
  L4_2 = L4_2.base_value
  L3_2.power = L4_2
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L3_2.range = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_removed_damage
  L6_2 = L12_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed_damage = L4_2
  return L3_2
end

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.caster
  L1_2 = L1_2.position
  L2_2 = A0_2.caster
  L3_2 = L2_2
  L2_2 = L2_2.get_affected_camp
  L4_2 = A0_2.caster
  L4_2 = L4_2.opp_camp
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = Engine
    L8_2 = L8_2.calc_distance_linear
    L9_2 = L7_2.position
    L10_2 = L1_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = A0_2.range
    if L8_2 <= L9_2 then
      L10_2 = L7_2
      L9_2 = L7_2.is_invulnerable
      L9_2 = L9_2(L10_2)
      if L9_2 then
        L10_2 = L7_2
        L9_2 = L7_2.add_invulnerable_popup
        L9_2(L10_2)
      else
        L10_2 = L7_2
        L9_2 = L7_2.take_damage
        L11_2 = {}
        L12_2 = A0_2.power
        L11_2.amount = L12_2
        L12_2 = Constants
        L12_2 = L12_2.damage_type
        L12_2 = L12_2.phisical
        L11_2.damage_type = L12_2
        L11_2.field = "hp"
        L12_2 = A0_2.caster
        L11_2.source = L12_2
        L9_2(L10_2, L11_2)
      end
    end
  end
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 + A2_2
  A1_2.attack_timer = L3_2
  L3_2 = A1_2.attack_timer
  if 1 <= L3_2 then
    A1_2.attack_timer = 0
    L3_2 = L14_1
    L4_2 = A1_2
    L3_2(L4_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.attack_timer = 0
  L4_2 = A1_2.def
  L4_2 = L4_2.base_value
  L3_2.power = L4_2
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L3_2.range = L4_2
  L4_2 = override_method
  L5_2 = L3_2.update
  L6_2 = L15_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.update = L4_2
  return L3_2
end

function L17_1(A0_2, A1_2)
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

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = 0
  L3_2 = pairs
  L4_2 = A0_2.summon_mobs
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.is_alive
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L2_2 = L2_2 + 1
    end
  end
  L3_2 = A1_2.script_args
  L3_2 = L3_2[1]
  if L2_2 >= L3_2 then
    L4_2 = false
    L5_2 = "max_mob_count"
    return L4_2, L5_2
  end
  L4_2 = true
  return L4_2
end

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.level
  if not L2_2 then
    L2_2 = 1
  end
  L3_2 = {}
  L4_2 = L0_1
  L3_2.id = L4_2
  L3_2.level = L2_2
  L4_2 = A0_2.stars
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.stars = L4_2
  L4_2 = A0_2.rank
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.rank = L4_2
  L4_2 = {}
  L4_2.is_monster = true
  L4_2.estimate_rank = true
  L4_2.estimate_skill = true
  L5_2 = A0_2.config
  L5_2 = L5_2.hp_mod
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.hp_mod = L5_2
  L5_2 = A0_2.config
  L5_2 = L5_2.dps_mod
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.dps_mod = L5_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = 0.84
    L3_3 = A1_3.direction
    L3_3 = L3_3 * L2_3
    L4_3 = L2_3
    return L3_3, L4_3
  end
  
  L6_2 = Unit
  L6_2 = L6_2.create
  L7_2 = L3_2
  L8_2 = A0_2.self_camp
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L6_2.skill_level = L2_2
  L7_2 = override_method
  L8_2 = L6_2.on_end_battle
  L9_2 = L19_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.on_end_battle = L7_2
  L7_2 = override_method
  L8_2 = L6_2.get_runtime_scale
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.get_runtime_scale = L7_2
  L7_2 = L6_2.skills
  L7_2 = L7_2.MonsFireElemental_HeroDevastator_atk
  if L7_2 then
    L8_2 = override_method
    L9_2 = L7_2.power
    L10_2 = L17_1
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.power = L8_2
  end
  return L6_2
end

L21_1 = {}
L22_1 = -10
L23_1 = -5
L24_1 = 5
L25_1 = 10
L21_1[1] = L22_1
L21_1[2] = L23_1
L21_1[3] = L24_1
L21_1[4] = L25_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroDevastator_atk4
  L4_2 = A1_2.self_camp
  L5_2 = A2_2.self_camp
  if L4_2 ~= L5_2 then
    L4_2 = L18_1
    L5_2 = A1_2
    L6_2 = L3_2.def
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = L20_1
      L5_2 = A1_2
      L6_2 = L3_2
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = A1_2.last_mob_offset
      if not L5_2 then
        L5_2 = 0
      end
      L5_2 = L5_2 + 1
      L6_2 = L21_1[L5_2]
      if not L6_2 then
        L5_2 = 1
        L6_2 = L21_1[1]
      end
      A1_2.last_mob_offset = L5_2
      L7_2 = Unit
      L8_2 = L7_2
      L7_2 = L7_2.get_position_near_target
      L9_2 = A2_2.position
      L10_2 = A1_2.direction
      L11_2 = -100
      L12_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A1_2.summon_mobs
      L10_2 = L4_2
      L8_2(L9_2, L10_2)
      L8_2 = A1_2.battle
      L9_2 = L8_2
      L8_2 = L8_2.summon_unit
      L10_2 = L4_2
      L11_2 = L7_2
      L12_2 = A1_2
      L13_2 = "Birth"
      L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
    end
  end
end

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L2_2 = A0_2.skills
    L2_2 = L2_2.HeroDevastator_ult
    L3_2 = A1_2.caster
    L3_2 = L3_2 == A0_2
    return L3_2
  end
  L2_2 = false
  return L2_2
end

function L24_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  if A3_2 == A1_2 then
    L5_2 = A3_2.action_name
    if L5_2 ~= "ult" then
      L5_2 = L23_1
      L6_2 = A1_2
      L7_2 = A4_2
      L5_2 = L5_2(L6_2, L7_2)
      if not L5_2 then
        goto lbl_61
      end
    end
    L5_2 = A1_2.skills
    L5_2 = L5_2.HeroDevastator_atk5
    L6_2 = A2_2.position
    L8_2 = A2_2
    L7_2 = A2_2.add_effect
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L10_2 = L10_2.HeroElemental_epic_1_ult_exp
    L9_2.def = L10_2
    L7_2(L8_2, L9_2)
    L8_2 = A3_2
    L7_2 = A3_2.get_affected_camp
    L9_2 = A3_2.opp_camp
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = Engine
      L13_2 = L13_2.calc_distance_linear
      L14_2 = L12_2.position
      L15_2 = L6_2
      L13_2 = L13_2(L14_2, L15_2)
      if L12_2 ~= A2_2 then
        L14_2 = L5_2.def
        L14_2 = L14_2.script_args
        L14_2 = L14_2[2]
        if L13_2 <= L14_2 then
          L15_2 = L12_2
          L14_2 = L12_2.is_invulnerable
          L14_2 = L14_2(L15_2)
          if not L14_2 then
            L15_2 = L12_2
            L14_2 = L12_2.take_damage
            L16_2 = {}
            L17_2 = L5_2.def
            L17_2 = L17_2.script_args
            L17_2 = L17_2[1]
            L16_2.amount = L17_2
            L17_2 = Constants
            L17_2 = L17_2.damage_type
            L17_2 = L17_2.phisical
            L16_2.damage_type = L17_2
            L16_2.field = "hp"
            L16_2.source = A3_2
            L14_2(L15_2, L16_2)
          end
        end
      end
    end
  end
  ::lbl_61::
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

L25_1 = hero
L26_1 = override_method
L27_1 = hero
L27_1 = L27_1.reset
L28_1 = L4_1
L26_1 = L26_1(L27_1, L28_1)
L25_1.reset = L26_1
L25_1 = hero
L26_1 = L25_1
L25_1 = L25_1.register_additional_effect
L27_1 = Defs
L27_1 = L27_1.effects
L27_1 = L27_1.by_name
L28_1 = L3_1.HeroDevastator_epic_1
L28_1 = L28_1.enemy_fire
L27_1 = L27_1[L28_1]
L25_1(L26_1, L27_1)
L25_1 = hero
L26_1 = L25_1
L25_1 = L25_1.register_additional_effect
L27_1 = Defs
L27_1 = L27_1.effects
L27_1 = L27_1.by_name
L28_1 = L3_1.HeroDevastator_epic_1
L28_1 = L28_1.rune
L27_1 = L27_1[L28_1]
L25_1(L26_1, L27_1)
L25_1 = hero
L26_1 = L25_1
L25_1 = L25_1.register_additional_effect
L27_1 = Defs
L27_1 = L27_1.effects
L27_1 = L27_1.by_name
L28_1 = L3_1.HeroDevastator_epic_1
L28_1 = L28_1.self_fire
L27_1 = L27_1[L28_1]
L25_1(L26_1, L27_1)
L25_1 = hero
L25_1 = L25_1.skills
L25_1 = L25_1.HeroDevastator_ult
L27_1 = L25_1
L26_1 = L25_1.register_additional_buff
L28_1 = L1_1
L26_1(L27_1, L28_1)
L26_1 = override_method
L27_1 = L25_1.start
L28_1 = L8_1
L26_1 = L26_1(L27_1, L28_1)
L25_1.start = L26_1
L26_1 = override_method
L27_1 = L25_1.take_effect_at
L28_1 = L9_1
L26_1 = L26_1(L27_1, L28_1)
L25_1.take_effect_at = L26_1
L26_1 = override_method
L27_1 = L25_1.calc_events_multiplier
L28_1 = L6_1
L26_1 = L26_1(L27_1, L28_1)
L25_1.calc_events_multiplier = L26_1
L26_1 = override_method
L27_1 = L25_1.finish
L28_1 = L10_1
L26_1 = L26_1(L27_1, L28_1)
L25_1.finish = L26_1
L26_1 = hero
L26_1 = L26_1.skills
L26_1 = L26_1.HeroDevastator_atk2
if L26_1 then
  L27_1 = override_method
  L28_1 = L26_1.create_buff
  L29_1 = L13_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.create_buff = L27_1
  L27_1 = hero
  L28_1 = {}
  L27_1.reflection_damage = L28_1
  L27_1 = hero
  L28_1 = override_method
  L29_1 = hero
  L29_1 = L29_1.do_delay_damage
  L30_1 = L11_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.do_delay_damage = L28_1
end
L27_1 = hero
L27_1 = L27_1.skills
L27_1 = L27_1.HeroDevastator_atk3
if L27_1 then
  L28_1 = override_method
  L29_1 = L27_1.create_buff
  L30_1 = L16_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.create_buff = L28_1
end
L28_1 = hero
L28_1 = L28_1.skills
L28_1 = L28_1.HeroDevastator_atk4
if L28_1 then
  L29_1 = hero
  L30_1 = L29_1
  L29_1 = L29_1.register_additional_unit
  L31_1 = L0_1
  L32_1 = {}
  L33_1 = "Birth"
  L34_1 = "Death"
  L35_1 = "Damaged"
  L36_1 = "Idle"
  L37_1 = "atk"
  L32_1[1] = L33_1
  L32_1[2] = L34_1
  L32_1[3] = L35_1
  L32_1[4] = L36_1
  L32_1[5] = L37_1
  L29_1(L30_1, L31_1, L32_1)
  L29_1 = hero
  L30_1 = override_method
  L31_1 = hero
  L31_1 = L31_1.handle_summon_unit_event
  L32_1 = L22_1
  L30_1 = L30_1(L31_1, L32_1)
  L29_1.handle_summon_unit_event = L30_1
  L29_1 = hero
  L30_1 = override_method
  L31_1 = hero
  L31_1 = L31_1.do_die
  L32_1 = L5_1
  L30_1 = L30_1(L31_1, L32_1)
  L29_1.do_die = L30_1
  L29_1 = hero
  L30_1 = {}
  L29_1.summon_mobs = L30_1
end
L29_1 = hero
L29_1 = L29_1.skills
L29_1 = L29_1.HeroDevastator_atk5
if L29_1 then
  L30_1 = override_method
  L31_1 = L25_1.power
  L32_1 = L7_1
  L30_1 = L30_1(L31_1, L32_1)
  L25_1.power = L30_1
  L31_1 = L29_1
  L30_1 = L29_1.register_additional_effect
  L32_1 = Defs
  L32_1 = L32_1.effects
  L32_1 = L32_1.by_name
  L32_1 = L32_1.HeroElemental_epic_1_ult_exp
  L30_1(L31_1, L32_1)
  L30_1 = hero
  L31_1 = override_method
  L32_1 = hero
  L32_1 = L32_1.handle_unit_die_event
  L33_1 = L24_1
  L31_1 = L31_1(L32_1, L33_1)
  L30_1.handle_unit_die_event = L31_1
end
