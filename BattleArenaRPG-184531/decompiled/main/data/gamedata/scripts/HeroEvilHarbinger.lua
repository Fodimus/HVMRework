local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1
L0_1 = "HeroPunisher_flame"
L1_1 = {}
L1_1.HeroEvilHarbinger = "MonsGolem"
L1_1.HeroEvilHarbinger_epic_1 = "MonsGolem_epic_1"
L1_1.HeroEvilHarbinger_epic_2 = "MonsGolem_epic_2"
L1_1.HeroEvilHarbinger_epic_3 = "MonsGolem_epic_3"
L1_1.HeroEvilHarbinger_epic_4 = "MonsGolem_epic_4"

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.proto
  L3_2 = L3_2.active_skin
  L4_2 = L3_2 or L4_2
  L4_2 = L3_2 and (L3_2 == 3601 or L3_2 == 3602)
  L5_2 = L3_2 or L5_2
  L5_2 = L3_2 and L3_2 == 3603
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.load_art
    L8_2 = "animation_HeroEvilHarbinger_epic2_attack_bullet"
    L6_2(L7_2, L8_2)
  elseif L5_2 then
    L7_2 = A2_2
    L6_2 = A2_2.load_art
    L8_2 = "animation_HeroEvilHarbinger_epic4_attack_bullet"
    L6_2(L7_2, L8_2)
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L3_2 = A1_2
  L2_2 = A1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = A1_2.proto
  L2_2 = L2_2.active_skin
  L3_2 = L2_2 or L3_2
  L3_2 = L2_2 and (L2_2 == 3601 or L2_2 == 3602)
  A1_2.is_epic_skelet = L3_2
  L3_2 = L2_2 or L3_2
  L3_2 = L2_2 and L2_2 == 3603
  A1_2.is_epic4_skelet = L3_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroEvilHarbinger_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroEvilHarbinger_atk2
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroEvilHarbinger_atk3
  L6_2 = A1_2.is_epic_skelet
  if not L6_2 then
    L6_2 = A1_2.is_epic4_skelet
    if not L6_2 then
      goto lbl_91
    end
  end
  L6_2 = "HeroEvilHarbinger_epic2_atk_explosion"
  L7_2 = "HeroEvilHarbinger_epic2_atk2_explosion"
  L8_2 = "animation_HeroEvilHarbinger_epic2_attack_bullet"
  L9_2 = "HeroEvilHarbinger_epic2_fire_rain"
  L10_2 = A1_2.is_epic4_skelet
  if L10_2 then
    L6_2 = "HeroEvilHarbinger_epic4_atk_explosion"
    L7_2 = "HeroEvilHarbinger_epic4_atk2_explosion"
    L8_2 = "animation_HeroEvilHarbinger_epic4_attack_bullet"
    L9_2 = "HeroEvilHarbinger_epic4_fire_rain"
  end
  L10_2 = L3_2.def
  L11_2 = common
  L11_2 = L11_2.wraptable
  L12_2 = L10_2
  L13_2 = {}
  L14_2 = Defs
  L14_2 = L14_2.effects
  L14_2 = L14_2.by_name
  L14_2 = L14_2[L6_2]
  L13_2.impact_effect = L14_2
  L11_2 = L11_2(L12_2, L13_2)
  L3_2.def = L11_2
  if L4_2 then
    L11_2 = L4_2.def
    L12_2 = common
    L12_2 = L12_2.wraptable
    L13_2 = L11_2
    L14_2 = {}
    L14_2.tile_art = L8_2
    L15_2 = Defs
    L15_2 = L15_2.effects
    L15_2 = L15_2.by_name
    L15_2 = L15_2[L7_2]
    L14_2.impact_effect = L15_2
    L12_2 = L12_2(L13_2, L14_2)
    L4_2.def = L12_2
  end
  if L5_2 then
    L11_2 = L5_2.def
    L12_2 = common
    L12_2 = L12_2.wraptable
    L13_2 = L11_2
    L14_2 = {}
    L15_2 = Defs
    L15_2 = L15_2.effects
    L15_2 = L15_2.by_name
    L15_2 = L15_2[L9_2]
    L14_2.point_effect = L15_2
    L12_2 = L12_2(L13_2, L14_2)
    L5_2.def = L12_2
  end
  ::lbl_91::
  L6_2 = A1_2.skills
  L6_2 = L6_2.HeroEvilHarbinger_atk4
  if L6_2 then
    L7_2 = A1_2.skillatk4_cast
    if not L7_2 then
      L7_2 = L6_2.def
      L7_2 = L7_2.script_args
      L7_2 = L7_2[1]
      L8_2 = A1_2.battle
      L9_2 = L8_2
      L8_2 = L8_2.foreach_alive_unit
      L10_2 = A1_2.self_camp
      L10_2 = -L10_2
      L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
      for L11_2 in L8_2, L9_2, L10_2 do
        L13_2 = L6_2
        L12_2 = L6_2.check_level
        L14_2 = L11_2
        L15_2 = L7_2
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        if L12_2 then
          L13_2 = L11_2
          L12_2 = L11_2.add_must_die
          L14_2 = {}
          L14_2.caster = A1_2
          L12_2(L13_2, L14_2)
        end
      end
      A1_2.skillatk4_cast = true
    end
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2.golem
  if L4_2 then
    L4_2 = A1_2.golem
    L5_2 = L4_2
    L4_2 = L4_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A1_2.golem
      L5_2 = L4_2
      L4_2 = L4_2.do_die
      L4_2(L5_2)
    end
  end
  L4_2 = A1_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L6_2 = A1_2.self_camp
  L6_2 = -L6_2
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L9_2 = L7_2
    L8_2 = L7_2.delete_must_die
    L10_2 = A1_2
    L8_2(L9_2, L10_2)
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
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
  L4_2 = A1_2.fire_effect
  if L4_2 then
    L4_2 = A1_2.fire_effect
    L5_2 = L4_2
    L4_2 = L4_2.destroy
    L4_2(L5_2)
    A1_2.fire_effect = nil
  end
end

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2.get_affected_camp
  L3_2 = A0_2.opp_camp
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = Engine
    L7_2 = L7_2.calc_distance_linear
    L8_2 = L6_2.position
    L9_2 = A0_2.position
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A0_2.damage_dist
    if L7_2 <= L8_2 then
      L8_2 = {}
      L9_2 = Constants
      L9_2 = L9_2.damage_type
      L9_2 = L9_2.holy
      L8_2.damage_type = L9_2
      L8_2.field = "hp"
      L8_2.source = A0_2
      L9_2 = A0_2.damage_power
      L8_2.amount = L9_2
      L10_2 = L6_2
      L9_2 = L6_2.take_damage
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A1_2.shield_effect
  if not L3_2 then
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
  L3_2 = A1_2.need_holy_damage
  if L3_2 then
    L3_2 = A1_2.fire_effect
    if not L3_2 then
      L3_2 = A1_2.state
      L4_2 = Constants
      L4_2 = L4_2.unit_state
      L4_2 = L4_2.birth
      if L3_2 ~= L4_2 then
        L3_2 = A1_2.config
        L3_2 = L3_2.is_epic2_skin
        if L3_2 then
          L3_2 = "HeroEvilHarbinger_epic2_flame"
          L0_1 = L3_2
        else
          L3_2 = A1_2.config
          L3_2 = L3_2.is_epic4_skin
          if L3_2 then
            L3_2 = "HeroEvilHarbinger_epic4_flame"
            L0_1 = L3_2
          end
        end
        L4_2 = A1_2
        L3_2 = A1_2.add_effect
        L5_2 = {}
        L6_2 = Defs
        L6_2 = L6_2.effects
        L6_2 = L6_2.by_name
        L7_2 = L0_1
        L6_2 = L6_2[L7_2]
        L5_2.def = L6_2
        L3_2 = L3_2(L4_2, L5_2)
        A1_2.fire_effect = L3_2
      end
    end
  end
  L3_2 = A1_2.need_holy_damage
  if L3_2 then
    L3_2 = A1_2.attack_timer
    if not L3_2 then
      L3_2 = 0
    end
    L3_2 = L3_2 + A2_2
    A1_2.attack_timer = L3_2
    L3_2 = A1_2.attack_timer
    if 1 <= L3_2 then
      L3_2 = L7_1
      L4_2 = A1_2
      L3_2(L4_2)
      A1_2.attack_timer = 0
    end
  end
end

function L9_1(A0_2, A1_2)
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

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2.golem = nil
  L1_2 = {}
  L1_2.id = 1016
  L2_2 = A0_2.skills
  L2_2 = L2_2.HeroEvilHarbinger_ult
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
  L3_2 = A0_2.is_epic_skelet
  L2_2.is_epic2_skin = L3_2
  L3_2 = A0_2.is_epic4_skelet
  L2_2.is_epic4_skin = L3_2
  L3_2 = Unit
  L3_2 = L3_2.create
  L4_2 = L1_2
  L5_2 = A0_2.self_camp
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.skills
  L4_2 = L4_2.HeroEvilHarbinger_ult
  L4_2 = L4_2.level
  L3_2.skill_level = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_end_battle
  L6_2 = L5_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_end_battle = L4_2
  L4_2 = override_method
  L5_2 = L3_2.do_die
  L6_2 = L6_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.do_die = L4_2
  L4_2 = override_method
  L5_2 = L3_2.update
  L6_2 = L8_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.update = L4_2
  L4_2 = A0_2.proto
  L4_2 = L4_2.active_skin
  L5_2 = L4_2 or L5_2
  L5_2 = L4_2 and (L4_2 == 360 or L4_2 == 3601 or L4_2 == 3602 or L4_2 == 3603)
  if L5_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L3_2.def
    L8_2 = {}
    L9_2 = A0_2.def
    L9_2 = L9_2.skelet
    L9_2 = L1_1[L9_2]
    L8_2.skelet = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.def = L6_2
    L7_2 = L3_2
    L6_2 = L3_2.change_unit_skeleton
    L8_2 = 1
    L9_2 = A0_2.def
    L9_2 = L9_2.skelet
    L9_2 = L1_1[L9_2]
    L6_2(L7_2, L8_2, L9_2)
  end
  L6_2 = L3_2.skills
  L6_2 = L6_2.MonsGolem_atk
  if L6_2 then
    L7_2 = override_method
    L8_2 = L6_2.power
    L9_2 = L9_1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.power = L7_2
  end
  L7_2 = A0_2.skills
  L7_2 = L7_2.HeroEvilHarbinger_atk5
  if L7_2 then
    L3_2.need_holy_damage = true
    L8_2 = L7_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[1]
    L3_2.damage_dist = L8_2
    L8_2 = L7_2.def
    L8_2 = L8_2.base_value
    L3_2.damage_power = L8_2
  end
  return L3_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  L6_2 = A1_2.def
  if L5_2 == 1 then
    L7_2 = A1_2.unit
    L7_2 = L7_2.golem
    if L7_2 then
      L7_2 = A1_2.unit
      L7_2 = L7_2.golem
      L8_2 = L7_2
      L7_2 = L7_2.is_alive
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L7_2 = A1_2.unit
        L7_2 = L7_2.golem
        L8_2 = L7_2
        L7_2 = L7_2.do_die
        L7_2(L8_2)
      end
    end
    L7_2 = A1_2.manual_target
    if not L7_2 then
      L7_2 = A1_2.target
    end
    if L7_2 then
      L8_2 = L10_1
      L9_2 = A1_2.unit
      L8_2 = L8_2(L9_2)
      L9_2 = Unit
      L10_2 = L9_2
      L9_2 = L9_2.get_position_near_target
      L11_2 = L7_2.position
      L12_2 = L7_2.direction
      L12_2 = -L12_2
      L13_2 = -60
      L14_2 = 0
      L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
      L10_2 = A1_2.unit
      L10_2 = L10_2.battle
      L11_2 = L10_2
      L10_2 = L10_2.summon_unit
      L12_2 = L8_2
      L13_2 = L9_2
      L14_2 = A1_2.unit
      L15_2 = "Birth"
      L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
      L10_2 = A1_2.unit
      L10_2.golem = L8_2
    end
  else
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = A2_2
    L10_2 = A3_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L12_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.buff_effects
  L2_2 = L2_2.enchanted
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L3_2 = L3_2.alive_camps
  L5_2 = A1_2
  L4_2 = A1_2.affected_camp
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2[L4_2]
  L4_2 = {}
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L5_2 = L5_2.rand
  L7_2 = L5_2
  L6_2 = L5_2.random
  L8_2 = 1
  L9_2 = 7
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = 1
  L8_2 = L6_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L3_2[L10_2]
    if L11_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L4_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    else
      L13_2 = L5_2
      L12_2 = L5_2.random
      L14_2 = 1
      L15_2 = #L3_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L4_2
      L15_2 = L3_2[L12_2]
      L13_2(L14_2, L15_2)
    end
  end
  L7_2 = pairs
  L8_2 = L4_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.buff_effects
    L12_2 = L12_2.untargetable
    if L12_2 then
    else
      if L2_2 then
        L12_2 = A1_2.unit
        if L11_2 == L12_2 then
      end
      else
        A1_2.target = L11_2
        L12_2 = A0_2
        L13_2 = A1_2
        L12_2 = L12_2(L13_2)
        L14_2 = L12_2
        L13_2 = L12_2.enable_track
        L15_2 = A1_2.target
        L13_2(L14_2, L15_2)
        L13_2 = A1_2.unit
        L13_2 = L13_2.battle
        L14_2 = L13_2
        L13_2 = L13_2.add_projectile
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      end
    end
  end
end

function L14_1(A0_2, A1_2)
  local L2_2
  L2_2 = 4
  return L2_2
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = Defs
  L3_2 = L3_2.buffs
  L3_2 = L3_2.by_id
  L3_2 = L3_2[431]
  L4_2 = A1_2.unit
  L5_2 = L4_2
  L4_2 = L4_2.add_buff
  L6_2 = L3_2
  L7_2 = A1_2.unit
  L4_2(L5_2, L6_2, L7_2)
end

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2
  L3_2 = A1_2.select_force_target
  L3_2 = L3_2(L4_2)
  if L3_2 then
    A1_2.target = L3_2
    L4_2 = A1_2.target
    return L4_2
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2 = L4_2
  if L3_2 then
    L4_2 = L3_2.def
    L4_2 = L4_2.role
    L5_2 = Constants
    L5_2 = L5_2.unit_role
    L5_2 = L5_2.doctor
    if L4_2 == L5_2 then
      A1_2.target = L3_2
  end
  else
    L4_2 = A1_2.def
    L4_2 = L4_2.target_type
    L5_2 = Constants
    L5_2 = L5_2.skill_target_type
    L5_2 = L5_2.random
    if L4_2 ~= L5_2 then
      L4_2 = A1_2.def
      L5_2 = common
      L5_2 = L5_2.wraptable
      L6_2 = A1_2.def
      L7_2 = {}
      L8_2 = Constants
      L8_2 = L8_2.skill_target_type
      L8_2 = L8_2.random
      L7_2.target_type = L8_2
      L5_2 = L5_2(L6_2, L7_2)
      A1_2.def = L5_2
      L5_2 = A0_2
      L6_2 = A1_2
      L7_2 = A2_2
      L5_2 = L5_2(L6_2, L7_2)
      A1_2.target = L5_2
      A1_2.def = L4_2
    else
      L4_2 = A0_2
      L5_2 = A1_2
      L6_2 = A2_2
      L4_2 = L4_2(L5_2, L6_2)
      A1_2.target = L4_2
    end
  end
  L4_2 = A1_2.target
  return L4_2
end

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = 431
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L18_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.pasv_triggered = nil
end

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.pasv_triggered
  if not L3_2 then
    L3_2 = A1_2.skills
    L3_2 = L3_2.HeroEvilHarbinger_atk4
    L4_2 = L3_2.def
    L4_2 = L4_2.script_args
    L4_2 = L4_2[1]
    if L3_2 then
      L5_2 = A1_2.battle
      L6_2 = L5_2
      L5_2 = L5_2.foreach_alive_unit
      L7_2 = A1_2.self_camp
      L7_2 = -L7_2
      L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
      for L8_2 in L5_2, L6_2, L7_2 do
        L10_2 = L3_2
        L9_2 = L3_2.check_level
        L11_2 = L8_2
        L12_2 = L4_2
        L9_2 = L9_2(L10_2, L11_2, L12_2)
        if L9_2 then
          L10_2 = L8_2
          L9_2 = L8_2.add_must_die
          L11_2 = {}
          L11_2.caster = A1_2
          L9_2(L10_2, L11_2)
        end
      end
    end
    A1_2.pasv_triggered = true
  end
end

L20_1 = hero
L21_1 = override_method
L22_1 = hero
L22_1 = L22_1.reset
L23_1 = L3_1
L21_1 = L21_1(L22_1, L23_1)
L20_1.reset = L21_1
L20_1 = hero
L20_1 = L20_1.proto
if L20_1 then
  L20_1 = hero
  L20_1 = L20_1.proto
  L20_1 = L20_1.active_skin
  if L20_1 then
    goto lbl_43
  end
end
L20_1 = nil
::lbl_43::
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroEvilHarbinger_ult
if L21_1 then
  L22_1 = hero
  L23_1 = L22_1
  L22_1 = L22_1.register_additional_effect
  L24_1 = Defs
  L24_1 = L24_1.effects
  L24_1 = L24_1.by_name
  L24_1 = L24_1.Shield_physic
  L22_1(L23_1, L24_1)
  L22_1 = hero
  L23_1 = L22_1
  L22_1 = L22_1.register_additional_effect
  L24_1 = Defs
  L24_1 = L24_1.effects
  L24_1 = L24_1.by_name
  L24_1 = L24_1.HeroPunisher_flame
  L22_1(L23_1, L24_1)
  L22_1 = hero
  L23_1 = L22_1
  L22_1 = L22_1.register_additional_effect
  L24_1 = Defs
  L24_1 = L24_1.effects
  L24_1 = L24_1.by_name
  L24_1 = L24_1.hit
  L22_1(L23_1, L24_1)
  if L20_1 and (L20_1 == 3601 or L20_1 == 3602) then
    L22_1 = hero
    L23_1 = L22_1
    L22_1 = L22_1.register_additional_effect
    L24_1 = Defs
    L24_1 = L24_1.effects
    L24_1 = L24_1.by_name
    L24_1 = L24_1.HeroEvilHarbinger_epic2_flame
    L22_1(L23_1, L24_1)
    L22_1 = hero
    L23_1 = L22_1
    L22_1 = L22_1.register_additional_effect
    L24_1 = Defs
    L24_1 = L24_1.effects
    L24_1 = L24_1.by_name
    L24_1 = L24_1.HeroEvilHarbinger_epic2_atk_explosion
    L22_1(L23_1, L24_1)
  elseif L20_1 and L20_1 == 3603 then
    L22_1 = hero
    L23_1 = L22_1
    L22_1 = L22_1.register_additional_effect
    L24_1 = Defs
    L24_1 = L24_1.effects
    L24_1 = L24_1.by_name
    L24_1 = L24_1.HeroEvilHarbinger_epic4_flame
    L22_1(L23_1, L24_1)
    L22_1 = hero
    L23_1 = L22_1
    L22_1 = L22_1.register_additional_effect
    L24_1 = Defs
    L24_1 = L24_1.effects
    L24_1 = L24_1.by_name
    L24_1 = L24_1.HeroEvilHarbinger_epic4_atk_explosion
    L22_1(L23_1, L24_1)
  end
  L22_1 = hero
  L23_1 = L22_1
  L22_1 = L22_1.register_additional_unit
  L24_1 = 1016
  L25_1 = {}
  L26_1 = "Birth"
  L27_1 = "Death"
  L28_1 = "Damaged"
  L29_1 = "Idle"
  L30_1 = "Move"
  L31_1 = "atk"
  L25_1[1] = L26_1
  L25_1[2] = L27_1
  L25_1[3] = L28_1
  L25_1[4] = L29_1
  L25_1[5] = L30_1
  L25_1[6] = L31_1
  L22_1(L23_1, L24_1, L25_1)
  L22_1 = hero
  L23_1 = L22_1
  L22_1 = L22_1.register_additional_skelet
  L24_1 = hero
  L24_1 = L24_1.def
  L24_1 = L24_1.skelet
  L24_1 = L1_1[L24_1]
  L25_1 = {}
  L26_1 = "Birth"
  L27_1 = "Death"
  L28_1 = "Damaged"
  L29_1 = "Idle"
  L30_1 = "Move"
  L31_1 = "atk"
  L25_1[1] = L26_1
  L25_1[2] = L27_1
  L25_1[3] = L28_1
  L25_1[4] = L29_1
  L25_1[5] = L30_1
  L25_1[6] = L31_1
  L22_1(L23_1, L24_1, L25_1)
  L22_1 = hero
  L23_1 = override_method
  L24_1 = hero
  L24_1 = L24_1.do_die
  L25_1 = L4_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.do_die = L23_1
  L22_1 = override_method
  L23_1 = L21_1.take_effect_at
  L24_1 = L11_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.take_effect_at = L22_1
  L22_1 = override_method
  L23_1 = L21_1.calc_events_multiplier
  L24_1 = L12_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.calc_events_multiplier = L22_1
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroEvilHarbinger_atk2
if L22_1 then
  if L20_1 and (L20_1 == 3601 or L20_1 == 3602) then
    L24_1 = L22_1
    L23_1 = L22_1.register_additional_effect
    L25_1 = Defs
    L25_1 = L25_1.effects
    L25_1 = L25_1.by_name
    L25_1 = L25_1.HeroEvilHarbinger_epic2_atk2_explosion
    L23_1(L24_1, L25_1)
  elseif L20_1 and L20_1 == 3603 then
    L24_1 = L22_1
    L23_1 = L22_1.register_additional_effect
    L25_1 = Defs
    L25_1 = L25_1.effects
    L25_1 = L25_1.by_name
    L25_1 = L25_1.HeroEvilHarbinger_epic4_atk2_explosion
    L23_1(L24_1, L25_1)
  end
  L23_1 = override_method
  L24_1 = L22_1.create_projectile
  L25_1 = L13_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.create_projectile = L23_1
  L23_1 = override_method
  L24_1 = L22_1.calc_events_multiplier
  L25_1 = L14_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.calc_events_multiplier = L23_1
  L23_1 = override_method
  L24_1 = L22_1.preload_resources
  L25_1 = L2_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.preload_resources = L23_1
end
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.HeroEvilHarbinger_atk3
if L23_1 then
  L25_1 = L23_1
  L24_1 = L23_1.register_additional_buff
  L26_1 = 431
  L24_1(L25_1, L26_1)
  if L20_1 and (L20_1 == 3601 or L20_1 == 3602) then
    L25_1 = L23_1
    L24_1 = L23_1.register_additional_effect
    L26_1 = Defs
    L26_1 = L26_1.effects
    L26_1 = L26_1.by_name
    L26_1 = L26_1.HeroEvilHarbinger_epic2_fire_rain
    L24_1(L25_1, L26_1)
  elseif L20_1 and L20_1 == 3603 then
    L25_1 = L23_1
    L24_1 = L23_1.register_additional_effect
    L26_1 = Defs
    L26_1 = L26_1.effects
    L26_1 = L26_1.by_name
    L26_1 = L26_1.HeroEvilHarbinger_epic4_fire_rain
    L24_1(L25_1, L26_1)
  end
  L24_1 = override_method
  L25_1 = L23_1.start
  L26_1 = L15_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.start = L24_1
  L24_1 = override_method
  L25_1 = L23_1.select_target
  L26_1 = L16_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.select_target = L24_1
  L24_1 = override_method
  L25_1 = L23_1.finish
  L26_1 = L17_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.finish = L24_1
end
L24_1 = hero
L24_1 = L24_1.skills
L24_1 = L24_1.HeroEvilHarbinger_atk4
if L24_1 then
  L25_1 = hero
  L26_1 = L25_1
  L25_1 = L25_1.register_additional_effect
  L27_1 = Defs
  L27_1 = L27_1.effects
  L27_1 = L27_1.by_name
  L27_1 = L27_1.Mark_death
  L25_1(L26_1, L27_1)
  L25_1 = hero
  L26_1 = override_method
  L27_1 = hero
  L27_1 = L27_1.update
  L28_1 = L19_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.update = L26_1
  L25_1 = hero
  L26_1 = override_method
  L27_1 = hero
  L27_1 = L27_1.reset
  L28_1 = L18_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.reset = L26_1
end
