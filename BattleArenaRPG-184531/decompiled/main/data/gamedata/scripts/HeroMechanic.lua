local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1
L0_1 = 1019
L1_1 = {}
L2_1 = {}
L2_1.sp3_warp = "HeroSniper_epic_10_sp2_warp"
L2_1.sp5_area = "HeroMechanic_pasv2_area"
L2_1.atk_goal = "HeroMechanic_atk_goal"
L2_1.atk2_point = "HeroMechanic_sp2_goal"
L2_1.mob_skelet = "MonsMechanicBot"
L1_1.HeroMechanic = L2_1
L2_1 = {}
L2_1.sp3_warp = "HeroSniper_epic_10_sp2_warp"
L2_1.sp5_area = "HeroMechanic_epic_1_pasv2_area"
L2_1.atk_goal = "HeroMechanic_epic_1_atk_goal"
L2_1.atk2_point = "HeroMechanic_epic_1_sp2_goal"
L2_1.mob_skelet = "MonsMechanicBot_epic_1"
L1_1.HeroMechanic_epic_1 = L2_1
L2_1 = {}
L2_1.sp3_warp = "HeroSniper_epic_10_sp2_warp"
L2_1.sp5_area = "HeroMechanic_epic_2_pasv2_area"
L2_1.atk_goal = "HeroMechanic_epic_2_atk_goal"
L2_1.atk2_point = "HeroMechanic_epic_2_sp2_goal"
L2_1.mob_skelet = "MonsMechanicBot_epic_2"
L1_1.HeroMechanic_epic_2 = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroMechanic_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroMechanic_atk2
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L1_1[L2_2]
    L9_2 = L9_2.atk_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L1_1[L2_2]
    L8_2 = L8_2.atk_goal
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L1_1[L2_2]
    L9_2 = L9_2.atk2_point
    L8_2 = L8_2[L9_2]
    L7_2.point_effect = L8_2
    L8_2 = L1_1[L2_2]
    L8_2 = L8_2.atk2_point
    L7_2.point_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2.mob
  if L4_2 then
    L4_2 = A1_2.mob
    L5_2 = L4_2
    L4_2 = L4_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A1_2.mob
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

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.extra_damage
  L6_2 = L4_2 + L6_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L6_1(A0_2)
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
    L8_2 = A0_2.aoe_radius
    if L7_2 <= L8_2 then
      L8_2 = {}
      L9_2 = Constants
      L9_2 = L9_2.damage_type
      L9_2 = L9_2.magic
      L8_2.damage_type = L9_2
      L8_2.field = "hp"
      L8_2.source = A0_2
      L9_2 = A0_2.aoe_power
      L8_2.amount = L9_2
      L10_2 = L6_2
      L9_2 = L6_2.take_damage
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.aoe_atk_timer
  L3_2 = L3_2 + A2_2
  A1_2.aoe_atk_timer = L3_2
  L3_2 = A1_2.aoe_atk_timer
  L4_2 = A1_2.interval
  if L3_2 >= L4_2 then
    L3_2 = L6_1
    L4_2 = A1_2
    L3_2(L4_2)
    L3_2 = A1_2.aoe_atk_timer
    L4_2 = A1_2.interval
    L3_2 = L3_2 - L4_2
    A1_2.aoe_atk_timer = L3_2
  end
end

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.unit
  L2_2 = L1_2.config
  L2_2 = L2_2.hp_mod
  if not L2_2 then
    L2_2 = 1
  end
  L3_2 = L1_2.skills
  L3_2 = L3_2.HeroMechanic_pasv
  L4_2 = L1_2.skills
  L4_2 = L4_2.HeroMechanic_pasv2
  if L3_2 then
    L5_2 = L3_2.def
    L5_2 = L5_2.base_value
    L5_2 = L5_2 / 100
    L2_2 = L2_2 + L5_2
  end
  L5_2 = {}
  L6_2 = L0_1
  L5_2.id = L6_2
  L6_2 = A0_2.level
  if not L6_2 then
    L6_2 = 1
  end
  L5_2.level = L6_2
  L6_2 = L1_2.stars
  L5_2.stars = L6_2
  L6_2 = L1_2.rank
  L5_2.rank = L6_2
  L6_2 = L1_2.proto
  L6_2 = L6_2.selected_at
  L5_2.selected_at = L6_2
  L6_2 = {}
  L6_2.is_monster = true
  L6_2.estimate_skill = true
  L6_2.hp_mod = L2_2
  L7_2 = Unit
  L7_2 = L7_2.create
  L8_2 = L5_2
  L9_2 = L1_2.self_camp
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = override_method
  L9_2 = L7_2.on_end_battle
  L10_2 = L4_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_end_battle = L8_2
  L8_2 = common
  L8_2 = L8_2.wraptable
  L9_2 = L7_2.def
  L10_2 = {}
  L11_2 = L1_2.def
  L11_2 = L11_2.skelet
  L11_2 = L1_1[L11_2]
  L11_2 = L11_2.mob_skelet
  L10_2.skelet = L11_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.def = L8_2
  if L4_2 then
    L8_2 = override_method
    L9_2 = L7_2.update
    L10_2 = L7_1
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.update = L8_2
    L7_2.aoe_atk_timer = 0
    L7_2.interval = 1
    L8_2 = L4_2.def
    L8_2 = L8_2.base_value
    L7_2.aoe_power = L8_2
    L8_2 = L4_2.def
    L8_2 = L8_2.aoe_radius
    L7_2.aoe_radius = L8_2
    L8_2 = L7_2.skills
    L8_2 = L8_2.MonsMechanicBot_atk
    if L8_2 then
      L9_2 = L4_2.def
      L9_2 = L9_2.script_args
      L9_2 = L9_2[1]
      L8_2.extra_damage = L9_2
      L9_2 = override_method
      L10_2 = L8_2.power
      L11_2 = L5_1
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.power = L9_2
    end
  end
  L8_2 = L7_2
  if L4_2 then
    L9_2 = true
    if L9_2 then
      goto lbl_93
    end
  end
  L9_2 = false
  ::lbl_93::
  return L8_2, L9_2
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A1_2.unit
  L5_2 = L4_2.mob
  if L5_2 then
    L5_2 = L4_2.mob
    L6_2 = L5_2
    L5_2 = L5_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = L4_2.mob
      L6_2 = L5_2
      L5_2 = L5_2.do_die
      L5_2(L6_2)
    end
  end
  L5_2 = A1_2.manual_target
  if not L5_2 then
    L5_2 = A1_2.target
  end
  if L5_2 then
    L6_2 = L8_1
    L7_2 = A1_2
    L6_2, L7_2 = L6_2(L7_2)
    L8_2 = Unit
    L9_2 = L8_2
    L8_2 = L8_2.get_position_near_target
    L10_2 = L5_2.position
    L11_2 = L5_2.direction
    L11_2 = -L11_2
    L12_2 = -60
    L13_2 = 0
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
    L9_2 = L4_2.battle
    L10_2 = L9_2
    L9_2 = L9_2.summon_unit
    L11_2 = L6_2
    L12_2 = L8_2
    L13_2 = L4_2
    L14_2 = "Birth"
    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    if L7_2 then
      L10_2 = L6_2
      L9_2 = L6_2.add_effect
      L11_2 = {}
      L12_2 = Defs
      L12_2 = L12_2.effects
      L12_2 = L12_2.by_name
      L13_2 = L4_2.def
      L13_2 = L13_2.skelet
      L13_2 = L1_1[L13_2]
      L13_2 = L13_2.sp5_area
      L12_2 = L12_2[L13_2]
      L11_2.def = L12_2
      L11_2.unremovable_effect = true
      L11_2.external = true
      L9_2(L10_2, L11_2)
    end
    L4_2.mob = L6_2
    L9_2 = A0_2
    L10_2 = A1_2
    L11_2 = A2_2
    L12_2 = A3_2
    L9_2(L10_2, L11_2, L12_2)
  end
end

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L7_2 = L4_2.opp_camp
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = #L5_2
  if L6_2 < 1 then
    return
  end
  L7_2 = math
  L7_2 = L7_2.min
  L8_2 = 2
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L4_2.battle
  L8_2 = L8_2.rand
  L9_2 = 1
  L10_2 = L7_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L14_2 = L8_2
    L13_2 = L8_2.random
    L15_2 = 1
    L16_2 = #L5_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L14_2 = L5_2[L13_2]
    L15_2 = A0_2
    L16_2 = A1_2
    L17_2 = L14_2.position
    L18_2 = A3_2
    L15_2(L16_2, L17_2, L18_2)
    L15_2 = table
    L15_2 = L15_2.remove
    L16_2 = L5_2
    L17_2 = L13_2
    L15_2(L16_2, L17_2)
  end
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A1_2.unit
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2.def
  L6_2 = L6_2.skelet
  L7_2 = A1_2.target
  if A2_2 == L7_2 then
    L7_2 = A1_2.attack_counter
    if L7_2 == 1 and L4_2 then
      L8_2 = A2_2
      L7_2 = A2_2.is_stable
      L7_2 = L7_2(L8_2)
      if not L7_2 then
        L7_2 = common
        L7_2 = L7_2.copy
        L8_2 = A2_2.position
        L7_2 = L7_2(L8_2)
        L8_2 = L3_2.direction
        L8_2 = -L8_2
        L9_2 = {}
        L10_2 = Defs
        L10_2 = L10_2.effects
        L10_2 = L10_2.by_name
        L11_2 = L1_1[L6_2]
        L11_2 = L11_2.sp3_warp
        L10_2 = L10_2[L11_2]
        L9_2.def = L10_2
        L10_2 = {}
        L11_2 = L7_2[1]
        L12_2 = 50 * L8_2
        L11_2 = L11_2 + L12_2
        L12_2 = L7_2[2]
        L10_2[1] = L11_2
        L10_2[2] = L12_2
        L9_2.origin = L10_2
        L10_2 = A1_2.unit
        L10_2 = L10_2.battle
        L10_2 = L10_2.delegate
        if L10_2 then
          L10_2 = A1_2.unit
          L10_2 = L10_2.battle
          L10_2 = L10_2.delegate
          L11_2 = L10_2
          L10_2 = L10_2.add_effect
          L12_2 = L9_2
          L10_2(L11_2, L12_2)
        end
        L10_2 = L3_2.battle
        L10_2 = L10_2.stage_rect
        L10_2 = L10_2.maxX
        L10_2 = L10_2 * 0.5
        L11_2 = {}
        L12_2 = L10_2 - 100
        L12_2 = L12_2 * L8_2
        L12_2 = L10_2 - L12_2
        L13_2 = A2_2.position
        L13_2 = L13_2[2]
        L11_2[1] = L12_2
        L11_2[2] = L13_2
        A2_2.position = L11_2
        A2_2.direction = L8_2
        L11_2 = common
        L11_2 = L11_2.copy
        L12_2 = A2_2.position
        L11_2 = L11_2(L12_2)
        L7_2 = L11_2
        L11_2 = {}
        L12_2 = Defs
        L12_2 = L12_2.effects
        L12_2 = L12_2.by_name
        L13_2 = L1_1[L6_2]
        L13_2 = L13_2.sp3_warp
        L12_2 = L12_2[L13_2]
        L11_2.def = L12_2
        L12_2 = {}
        L13_2 = L7_2[1]
        L14_2 = 50 * L8_2
        L13_2 = L13_2 + L14_2
        L14_2 = L7_2[2]
        L12_2[1] = L13_2
        L12_2[2] = L14_2
        L11_2.origin = L12_2
        L9_2 = L11_2
        L11_2 = A1_2.unit
        L11_2 = L11_2.battle
        L11_2 = L11_2.delegate
        if L11_2 then
          L11_2 = A1_2.unit
          L11_2 = L11_2.battle
          L11_2 = L11_2.delegate
          L12_2 = L11_2
          L11_2 = L11_2.add_effect
          L13_2 = L9_2
          L11_2(L12_2, L13_2)
        end
      end
    end
  end
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_counter
  if 1 <= L3_2 then
    L3_2 = A1_2.target
    return L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

L14_1 = hero
L15_1 = override_method
L16_1 = hero
L16_1 = L16_1.reset
L17_1 = L2_1
L15_1 = L15_1(L16_1, L17_1)
L14_1.reset = L15_1
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroMechanic_ult
if L14_1 then
  L15_1 = hero
  L16_1 = L15_1
  L15_1 = L15_1.register_additional_skelet
  L17_1 = hero
  L17_1 = L17_1.def
  L17_1 = L17_1.skelet
  L17_1 = L1_1[L17_1]
  L17_1 = L17_1.mob_skelet
  L18_1 = {}
  L19_1 = "Birth"
  L20_1 = "Death"
  L21_1 = "Damaged"
  L22_1 = "Idle"
  L23_1 = "Move"
  L24_1 = "atk"
  L18_1[1] = L19_1
  L18_1[2] = L20_1
  L18_1[3] = L21_1
  L18_1[4] = L22_1
  L18_1[5] = L23_1
  L18_1[6] = L24_1
  L15_1(L16_1, L17_1, L18_1)
  L15_1 = hero
  L16_1 = override_method
  L17_1 = hero
  L17_1 = L17_1.do_die
  L18_1 = L3_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.do_die = L16_1
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_effect
  L17_1 = Defs
  L17_1 = L17_1.effects
  L17_1 = L17_1.by_name
  L17_1 = L17_1.hit
  L15_1(L16_1, L17_1)
  L15_1 = override_method
  L16_1 = L14_1.take_effect_at
  L17_1 = L9_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.take_effect_at = L15_1
  L15_1 = override_method
  L16_1 = L14_1.calc_events_multiplier
  L17_1 = L10_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.calc_events_multiplier = L15_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroMechanic_atk
if L15_1 then
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L19_1 = hero
  L19_1 = L19_1.def
  L19_1 = L19_1.skelet
  L19_1 = L1_1[L19_1]
  L19_1 = L19_1.atk_goal
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroMechanic_atk2
if L16_1 then
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L20_1 = hero
  L20_1 = L20_1.def
  L20_1 = L20_1.skelet
  L20_1 = L1_1[L20_1]
  L20_1 = L20_1.atk2_point
  L19_1 = L19_1[L20_1]
  L17_1(L18_1, L19_1)
  L17_1 = override_method
  L18_1 = L16_1.take_effect_at
  L19_1 = L11_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_at = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroMechanic_atk3
if L17_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L21_1 = hero
  L21_1 = L21_1.def
  L21_1 = L21_1.skelet
  L21_1 = L1_1[L21_1]
  L21_1 = L21_1.sp3_warp
  L20_1 = L20_1[L21_1]
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L17_1.take_effect_on
  L20_1 = L12_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_on = L18_1
  L18_1 = override_method
  L19_1 = L17_1.select_target
  L20_1 = L13_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.select_target = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroMechanic_pasv2
if L18_1 then
  L20_1 = L17_1
  L19_1 = L17_1.register_additional_effect
  L21_1 = Defs
  L21_1 = L21_1.effects
  L21_1 = L21_1.by_name
  L22_1 = hero
  L22_1 = L22_1.def
  L22_1 = L22_1.skelet
  L22_1 = L1_1[L22_1]
  L22_1 = L22_1.sp5_area
  L21_1 = L21_1[L22_1]
  L19_1(L20_1, L21_1)
end
