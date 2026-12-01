local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = 30
L1_1 = 3000
L2_1 = 152
L3_1 = 4058
L4_1 = 1016
L5_1 = "MonsGolem_epic_1"

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = A1_2.battle_initial_time
  if not L4_2 then
    L4_2 = L3_2.time
    L4_2 = L4_2 + A2_2
    A1_2.battle_initial_time = L4_2
  end
  L4_2 = A1_2.battle_initial_time
  L5_2 = L3_2.time
  L4_2 = L4_2 - L5_2
  L5_2 = L0_1
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L8_1(A0_2, A1_2, ...)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = ipairs
  L3_2 = A1_2.buff_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.def
    L7_2 = L7_2.id
    L8_2 = L1_1
    if L7_2 == L8_2 then
      L7_2 = true
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.battle
  L1_2 = L1_2.stage_rect
  L1_2 = L1_2.maxX
  L2_2 = A0_2.battle
  L2_2 = L2_2.stage_rect
  L2_2 = L2_2.minX
  L1_2 = L1_2 + L2_2
  L1_2 = L1_2 * 0.5
  return L1_2
end

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = Constants
  L5_2 = L5_2.damage_type
  L5_2 = L5_2.holy
  if A3_2 == L5_2 then
    return A2_2
  end
  L5_2 = A1_2.shield
  if L5_2 then
    L5_2 = Buff
    L5_2 = L5_2.is_shield_affected
    L6_2 = A1_2.def
    L6_2 = L6_2.shield_type
    L7_2 = A3_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.add_absorb_stat
      L7_2 = A2_2
      L5_2(L6_2, L7_2)
      L5_2 = A1_2.shield
      L5_2 = L5_2 - A2_2
      A1_2.shield = L5_2
      L5_2 = A1_2.shield
      if L5_2 <= 0 then
        L5_2 = A1_2.unit
        L6_2 = L5_2
        L5_2 = L5_2.remove_buff
        L7_2 = A1_2
        L5_2(L6_2, L7_2)
        L5_2 = A1_2.unit
        L6_2 = L5_2
        L5_2 = L5_2.add_info_popup
        L7_2 = {}
        L7_2.field = "hp"
        L8_2 = math
        L8_2 = L8_2.modf
        L9_2 = A1_2.shield
        L8_2 = L8_2(L9_2)
        L7_2.str = L8_2
        L5_2(L6_2, L7_2)
        L5_2 = A1_2.shield
        L5_2 = -L5_2
        return L5_2
      end
      L5_2 = A1_2.unit
      L6_2 = L5_2
      L5_2 = L5_2.add_info_popup
      L7_2 = {}
      L7_2.field = "hp"
      L8_2 = math
      L8_2 = L8_2.modf
      L9_2 = -A2_2
      L8_2 = L8_2(L9_2)
      L7_2.str = L8_2
      L5_2(L6_2, L7_2)
      L5_2 = 0
      return L5_2
    end
  end
  return A2_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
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
      L6_2 = A1_2
      L5_2 = A1_2.do_die
      L5_2(L6_2)
    end
  end
end

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.unit
  L2_2 = {}
  L3_2 = L4_1
  L2_2.id = L3_2
  L3_2 = L1_2.level
  L2_2.level = L3_2
  L3_2 = L1_2.stars
  L2_2.stars = L3_2
  L3_2 = L1_2.rank
  L2_2.rank = L3_2
  L3_2 = {}
  L3_2.is_monster = true
  L3_2.estimate_rank = true
  L4_2 = L1_2.config
  L4_2 = L4_2.hp_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.hp_mod = L4_2
  L4_2 = L1_2.config
  L4_2 = L4_2.dps_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.dps_mod = L4_2
  L4_2 = Unit
  L4_2 = L4_2.create
  L5_2 = L2_2
  L6_2 = L1_2.self_camp
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L1_2.direction
  L4_2.direction = L5_2
  L5_2 = override_method
  L6_2 = L4_2.on_end_battle
  L7_2 = L7_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.on_end_battle = L5_2
  L5_2 = override_method
  L6_2 = L4_2.is_force_target
  L7_2 = L8_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.is_force_target = L5_2
  L5_2 = override_method
  L6_2 = L4_2.handle_unit_die_event
  L7_2 = L11_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.handle_unit_die_event = L5_2
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = Defs
  L6_2 = L6_2.buffs
  L6_2 = L6_2.by_id
  L7_2 = L2_1
  L6_2 = L6_2[L7_2]
  L7_2 = {}
  L7_2.effect_name = "Shield_physic"
  L8_2 = Defs
  L8_2 = L8_2.effects
  L8_2 = L8_2.by_name
  L8_2 = L8_2.Shield_physic
  L7_2.effect = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L4_2
  L6_2 = L4_2.add_buff
  L8_2 = L5_2
  L9_2 = L4_2
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L4_2
  L6_2 = L4_2.add_buff
  L8_2 = Defs
  L8_2 = L8_2.buffs
  L8_2 = L8_2.by_id
  L9_2 = L1_1
  L8_2 = L8_2[L9_2]
  L9_2 = L4_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = assert
  L8_2 = Defs
  L8_2 = L8_2.buffs
  L8_2 = L8_2.by_id
  L9_2 = L3_1
  L8_2 = L8_2[L9_2]
  L7_2 = L7_2(L8_2)
  L8_2 = {}
  L10_2 = A0_2
  L9_2 = A0_2.get_arg0
  L9_2 = L9_2(L10_2)
  L10_2 = L4_2.attribs
  L10_2 = L10_2.HP
  L9_2 = L9_2 - L10_2
  L8_2.shield_value = L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = Buff
  L7_2 = L7_2.create
  L8_2 = L6_2
  L9_2 = L4_2
  L10_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = override_method
  L9_2 = L7_2.on_damaged
  L10_2 = L10_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_damaged = L8_2
  L8_2 = common
  L8_2 = L8_2.wraptable
  L9_2 = L4_2.def
  L10_2 = {}
  L11_2 = L5_1
  L10_2.skelet = L11_2
  L8_2 = L8_2(L9_2, L10_2)
  L4_2.def = L8_2
  L9_2 = L4_2
  L8_2 = L4_2.change_unit_skeleton
  L10_2 = 1
  L11_2 = L5_1
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = L1_2.battle
  L9_2 = L8_2
  L8_2 = L8_2.summon_unit
  L10_2 = L4_2
  L11_2 = {}
  L12_2 = L9_1
  L13_2 = L1_2
  L12_2 = L12_2(L13_2)
  L13_2 = 0
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L12_2 = L1_2
  L13_2 = "Birth"
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  L9_2 = L4_2
  L8_2 = L4_2.add_buff
  L10_2 = L7_2
  L11_2 = L4_2
  L8_2(L9_2, L10_2, L11_2)
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L3_2 = L3_2.delegate
  if L3_2 then
    L3_2 = L2_2.battle
    L3_2 = L3_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.add_effect
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L6_2 = L6_2.HeroBabyDragon_laser_goal_atk3
    L5_2.def = L6_2
    L6_2 = {}
    L7_2 = L9_1
    L8_2 = L2_2
    L7_2 = L7_2(L8_2)
    L8_2 = 0
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L5_2.origin = L6_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = L12_1
  L4_2 = A0_2
  L3_2(L4_2)
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_unit
  L5_2 = L4_1
  L6_2 = {}
  L7_2 = "Birth"
  L8_2 = "Death"
  L9_2 = "Damaged"
  L10_2 = "Idle"
  L11_2 = "Move"
  L12_2 = "atk"
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L6_2[5] = L11_2
  L6_2[6] = L12_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_skelet
  L5_2 = L5_1
  L6_2 = {}
  L7_2 = "Birth"
  L8_2 = "Death"
  L9_2 = "Damaged"
  L10_2 = "Idle"
  L11_2 = "Move"
  L12_2 = "atk"
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L6_2[5] = L11_2
  L6_2[6] = L12_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroBabyDragon_laser_goal_atk3
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Shield_physic
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Druid_shield
  L3_2(L4_2, L5_2)
end

L15_1 = relic
L16_1 = override_method
L17_1 = relic
L17_1 = L17_1.preload_resources
L18_1 = L14_1
L16_1 = L16_1(L17_1, L18_1)
L15_1.preload_resources = L16_1
L15_1 = relic
L16_1 = override_method
L17_1 = relic
L17_1 = L17_1.update
L18_1 = L6_1
L16_1 = L16_1(L17_1, L18_1)
L15_1.update = L16_1
L15_1 = relic
L16_1 = {}
L17_1 = {}
L17_1.time = 0.5
L17_1.name = "wait"
L18_1 = {}
L18_1.time = 0
L18_1.name = "apply"
L18_1.on_start = L13_1
L16_1[1] = L17_1
L16_1[2] = L18_1
L15_1.stages = L16_1
