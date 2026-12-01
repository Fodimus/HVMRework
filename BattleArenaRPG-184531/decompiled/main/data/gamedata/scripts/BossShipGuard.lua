local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = hero
L0_1.sentinel_island_boss = true

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.unit
  L3_2 = L2_2.skills
  L3_2 = L3_2.BossShipGuard_atk2
  L4_2 = L3_2.def
  L6_2 = L2_2
  L5_2 = L2_2.is_alive
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L2_2
    L5_2 = L2_2.set_hp
    L7_2 = L4_2.script_args
    L7_2 = L7_2[2]
    L8_2 = L2_2.config
    L8_2 = L8_2.hp_mod
    if not L8_2 then
      L8_2 = 1
    end
    L7_2 = L7_2 * L8_2
    L5_2(L6_2, L7_2)
  end
  L2_2.is_dandan = false
  L5_2 = A0_2
  L6_2 = A1_2
  return L5_2(L6_2)
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L2_2.skills
    L3_2 = L3_2.BossShipGuard_atk3
    if L3_2 then
      L5_2 = L2_2
      L4_2 = L2_2.cast_skill
      L6_2 = L3_2
      L7_2 = L3_2.target
      L4_2(L5_2, L6_2, L7_2)
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  return L3_2(L4_2)
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.shield
  L3_2 = L3_2 - 1
  A1_2.shield = L3_2
  L3_2 = A1_2.shield
  if L3_2 <= 0 then
    L3_2 = A1_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.remove_buff
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
  return A2_2
end

function L3_1(A0_2)
  local L1_2
  L1_2 = 12
  return L1_2
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2
  L3_2 = A1_2.must_unit_die
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A0_2
    L4_2 = A1_2
    L5_2 = A2_2
    L3_2(L4_2, L5_2)
    return
  end
  L3_2 = A1_2.is_dandan
  if not L3_2 then
    A1_2.is_dandan = true
    L4_2 = A1_2
    L3_2 = A1_2.change_state
    L5_2 = Constants
    L5_2 = L5_2.unit_state
    L5_2 = L5_2.dying
    L3_2(L4_2, L5_2)
    L4_2 = A1_2
    L3_2 = A1_2.remove_all_buffs
    L3_2(L4_2)
    A1_2.can_cast_manual = false
    A1_2.disable_cast_manual_reason = "die"
    L3_2 = {}
    L4_2 = 0
    L5_2 = 0
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    A1_2.walk_velocity = L3_2
    L3_2 = L3_1
    L4_2 = A1_2
    L3_2 = L3_2(L4_2)
    A1_2.hp = L3_2
    A1_2.mp = 0
    L3_2 = 158
    L4_2 = Defs
    L4_2 = L4_2.buffs
    L4_2 = L4_2.by_id
    L4_2 = L4_2[L3_2]
    L5_2 = Buff
    L5_2 = L5_2.create
    L6_2 = L4_2
    L7_2 = A1_2
    L8_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      L6_2 = override_method
      L7_2 = L5_2.on_removed
      L8_2 = L0_1
      L6_2 = L6_2(L7_2, L8_2)
      L5_2.on_removed = L6_2
    end
    L7_2 = A1_2
    L6_2 = A1_2.add_buff
    L8_2 = L5_2
    L9_2 = A1_2
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = A1_2.need_die
    if not L6_2 then
      L3_2 = 5015
      L6_2 = Defs
      L6_2 = L6_2.buffs
      L6_2 = L6_2.by_id
      L6_2 = L6_2[158]
      L6_2 = L6_2.time
      L7_2 = A1_2.hp
      L8_2 = common
      L8_2 = L8_2.wraptable
      L9_2 = Defs
      L9_2 = L9_2.buffs
      L9_2 = L9_2.by_id
      L9_2 = L9_2[L3_2]
      L10_2 = {}
      L10_2.time = L6_2
      L10_2.shield_value = L7_2
      L10_2.not_need_mod = true
      L8_2 = L8_2(L9_2, L10_2)
      L4_2 = L8_2
      L8_2 = Buff
      L8_2 = L8_2.create
      L9_2 = L4_2
      L10_2 = A1_2
      L11_2 = A1_2
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      if L8_2 then
        L9_2 = override_method
        L10_2 = L8_2.on_damaged
        L11_2 = L2_1
        L9_2 = L9_2(L10_2, L11_2)
        L8_2.on_damaged = L9_2
      end
      L10_2 = A1_2
      L9_2 = A1_2.add_buff
      L11_2 = L8_2
      L12_2 = A1_2
      L9_2(L10_2, L11_2, L12_2)
    end
    L3_2 = 126
    L6_2 = Defs
    L6_2 = L6_2.buffs
    L6_2 = L6_2.by_id
    L4_2 = L6_2[L3_2]
    L6_2 = Buff
    L6_2 = L6_2.create
    L7_2 = L4_2
    L8_2 = A1_2
    L9_2 = A1_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    if L6_2 then
      L7_2 = override_method
      L8_2 = L6_2.on_removed
      L9_2 = L1_1
      L7_2 = L7_2(L8_2, L9_2)
      L6_2.on_removed = L7_2
    end
    L8_2 = A1_2
    L7_2 = A1_2.add_buff
    L9_2 = L6_2
    L10_2 = A1_2
    L7_2(L8_2, L9_2, L10_2)
    L3_2 = 135
    L7_2 = Defs
    L7_2 = L7_2.buffs
    L7_2 = L7_2.by_id
    L4_2 = L7_2[L3_2]
    L8_2 = A1_2
    L7_2 = A1_2.add_buff
    L9_2 = L4_2
    L10_2 = A1_2
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = Constants
    L7_2 = L7_2.unit_state
    L7_2 = L7_2.birth
    A1_2.state = L7_2
    L7_2 = A1_2.skills
    L7_2 = L7_2.BossShipGuard_atk2
    if L7_2 then
      L9_2 = A1_2
      L8_2 = A1_2.cast_skill
      L10_2 = L7_2
      L11_2 = L7_2.target
      L8_2(L9_2, L10_2, L11_2)
    end
  else
    L3_2 = A0_2
    L4_2 = A1_2
    L5_2 = A2_2
    L3_2(L4_2, L5_2)
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = ipairs
  L5_2 = A1_2.buff_list
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.def
    L9_2 = L9_2.id
    if L9_2 == 158 then
      L9_2 = 1
      return L9_2
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  return L4_2(L5_2, L6_2, L7_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2, A7_2)
  local L8_2, L9_2, L10_2
  L9_2 = A2_2
  L8_2 = A2_2.take_damage
  L10_2 = {}
  L10_2.amount = A3_2
  L10_2.damage_type = A4_2
  L10_2.field = A5_2
  L10_2.source = A6_2
  L10_2.coefficient = 0.25
  L10_2.crit_mod = A7_2
  L8_2 = L8_2(L9_2, L10_2)
  return L8_2
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A0_2.unit
  L3_2 = L3_2.def
  L3_2 = L3_2.skelet
  L4_2 = {}
  A1_2.phase_list = L4_2
  L4_2 = A0_2.unit
  L4_2 = L4_2.def
  L4_2 = L4_2.skelet
  L5_2 = {}
  L5_2.action_name = A2_2
  L6_2 = Defs
  L7_2 = L6_2
  L6_2 = L6_2.get_animations_info
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L6_2 = L6_2.anim
  L6_2 = L6_2[A2_2]
  if L6_2 then
    L7_2 = L6_2.duration
    L5_2.duration = L7_2
    L7_2 = {}
    L8_2 = ipairs
    L9_2 = L6_2.events
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = {}
      L14_2 = L12_2.time
      L13_2.time = L14_2
      L13_2.type = "attack"
      L14_2 = L12_2.x
      L13_2.x = L14_2
      L14_2 = L12_2.y
      L13_2.y = L14_2
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L7_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    end
    L5_2.event_list = L7_2
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A1_2.phase_list
    L10_2 = L5_2
    L8_2(L9_2, L10_2)
  end
  L7_2 = A1_2.phase_list
  return L7_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.skills
  L2_2 = L2_2.BossShipGuard_atk
  L3_2 = L2_2.def
  L4_2 = L7_1
  L5_2 = A1_2
  L6_2 = L2_2
  L7_2 = "atk"
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = L3_2
  L6_2 = {}
  L7_2 = Constants
  L7_2 = L7_2.skill_track_type
  L7_2 = L7_2.projectile
  L6_2.track_type = L7_2
  L7_2 = Defs
  L7_2 = L7_2.effects
  L7_2 = L7_2.by_name
  L7_2 = L7_2.BossShipGuard_explosion
  L6_2.impact_effect = L7_2
  L6_2.tile_art = "animation_BossShipGuard_bullet"
  L6_2.aoe_origin = ""
  L6_2.aoe_form = ""
  L6_2.aoe_radius = 0
  L6_2.point_effect = nil
  L7_2 = Defs
  L7_2 = L7_2.effects
  L7_2 = L7_2.by_name
  L7_2 = L7_2.BossShipGuard_explosion
  L6_2.point_effect = L7_2
  L7_2 = Constants
  L7_2 = L7_2.damage_type
  L7_2 = L7_2.phisical
  L6_2.damage_type = L7_2
  L6_2.plus_attr = "PHYSICAL_DAMAGE"
  L6_2.plus_mul = 1
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.def = L4_2
  L5_2 = L2_2
  L4_2 = L2_2.set_aoe_shape_function
  L4_2(L5_2)
  L4_2 = A1_2.unit
  L4_2.atk4_buff = false
  L5_2 = A0_2
  L6_2 = A1_2
  return L5_2(L6_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L8_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L4_2 = L3_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.BossShipGuard_atk
  L5_2 = L4_2.def
  L6_2 = L7_1
  L7_2 = A1_2
  L8_2 = L4_2
  L9_2 = "atk5"
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = L5_2
  L8_2 = {}
  L9_2 = Constants
  L9_2 = L9_2.skill_track_type
  L9_2 = L9_2.basic
  L8_2.track_type = L9_2
  L8_2.tile_art = ""
  L8_2.aoe_origin = "target"
  L8_2.aoe_form = "circle"
  L8_2.aoe_radius = 100
  L9_2 = Constants
  L9_2 = L9_2.damage_type
  L9_2 = L9_2.magic
  L8_2.damage_type = L9_2
  L9_2 = Defs
  L9_2 = L9_2.effects
  L9_2 = L9_2.by_name
  L9_2 = L9_2.hit
  L8_2.impact_effect = L9_2
  L8_2.point_effect = nil
  L8_2.plus_attr = "MAGIC_STRENGTH"
  L8_2.plus_mul = 0.6
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.def = L6_2
  L7_2 = L4_2
  L6_2 = L4_2.set_aoe_shape_function
  L6_2(L7_2)
  L6_2 = L4_2.unit
  L6_2.atk4_buff = true
  return L3_2
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = A1_2.def
  L4_2 = A1_2.attack_counter
  L5_2 = 0
  if L4_2 == 1 then
    L6_2 = 162
    L7_2 = Defs
    L7_2 = L7_2.buffs
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L6_2]
    L8_2 = L2_2.attribs
    L8_2 = L8_2.HP
    L8_2 = -L8_2
    L5_2 = L8_2 * 0.15
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = L7_2
    L10_2 = {}
    L10_2.HEALTH_SUPPLY = L5_2
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L2_2
    L9_2 = L2_2.add_buff
    L11_2 = L8_2
    L12_2 = L2_2
    L9_2(L10_2, L11_2, L12_2)
  end
  L6_2 = L2_2.attribs
  L6_2 = L6_2.HP
  L5_2 = L6_2 * 0.15
  L6_2 = L2_2.hp
  if L6_2 == 1 then
    L6_2 = nil
    L7_2 = ipairs
    L8_2 = L2_2.buff_list
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2.def
      L12_2 = L12_2.id
      if L12_2 == 31 then
        L6_2 = L11_2
        break
      end
    end
    if L6_2 then
      L7_2 = L5_2 * 0.8
      L8_2 = L6_2.shield
      if L7_2 < L8_2 then
        L8_2 = L6_2.shield
        L8_2 = L8_2 - L7_2
        L6_2.shield = L8_2
        return
      else
        L7_2 = L6_2.shield
        L6_2.shield = 0
        L9_2 = L2_2
        L8_2 = L2_2.remove_buff
        L10_2 = L6_2
        L8_2(L9_2, L10_2)
        L9_2 = L2_2
        L8_2 = L2_2.do_die
        L8_2(L9_2)
      end
    end
    L8_2 = L2_2
    L7_2 = L2_2.do_die
    L7_2(L8_2)
  end
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.remove_buff_by_id
  L5_2 = 162
  L3_2(L4_2, L5_2)
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = 125
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  L6_2 = L2_2
  L5_2 = L2_2.add_buff
  L7_2 = L4_2
  L8_2 = L2_2
  L5_2(L6_2, L7_2, L8_2)
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A1_2.unit
  L4_2 = L3_2.atk4_buff
  if L4_2 then
    L4_2 = false
    L5_2 = "atk4_buff"
    return L4_2, L5_2
  end
  L4_2 = true
  return L4_2
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = ipairs
  L4_2 = A1_2.buff_list
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.def
    L8_2 = L8_2.id
    if L8_2 == 152 then
      A1_2.uncontroll = true
    else
      A1_2.uncontroll = false
    end
  end
  L3_2 = A1_2.uncontroll
  if not L3_2 then
    L3_2 = 152
    L4_2 = Defs
    L4_2 = L4_2.buffs
    L4_2 = L4_2.by_id
    L4_2 = L4_2[L3_2]
    L6_2 = A1_2
    L5_2 = A1_2.add_buff
    L7_2 = L4_2
    L8_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L15_1 = hero
L16_1 = override_method
L17_1 = hero
L17_1 = L17_1.update
L18_1 = L14_1
L16_1 = L16_1(L17_1, L18_1)
L15_1.update = L16_1
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.BossShipGuard_atk4
if L15_1 then
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L18_1 = L18_1.hit
  L16_1(L17_1, L18_1)
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L18_1 = L18_1.BossShipGuard_explosion
  L16_1(L17_1, L18_1)
  L16_1 = override_method
  L17_1 = L15_1.create_buff
  L18_1 = L9_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.create_buff = L16_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.BossShipGuard_atk2
if L16_1 then
  L17_1 = hero
  L18_1 = override_method
  L19_1 = hero
  L19_1 = L19_1.do_die
  L20_1 = L4_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.do_die = L18_1
  L17_1 = hero
  L18_1 = override_method
  L19_1 = hero
  L19_1 = L19_1.get_lost_hp_after_immunity
  L20_1 = L5_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.get_lost_hp_after_immunity = L18_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.BossShipGuard_ult
if L17_1 then
  L18_1 = override_method
  L19_1 = L17_1.on_attack_frame
  L20_1 = L10_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.on_attack_frame = L18_1
  L18_1 = override_method
  L19_1 = L17_1.get_damage
  L20_1 = L6_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.get_damage = L18_1
  L18_1 = override_method
  L19_1 = L17_1.finish
  L20_1 = L11_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.finish = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.BossShipGuard_atk3
if L18_1 then
  L19_1 = override_method
  L20_1 = L18_1.on_attack_frame
  L21_1 = L12_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.on_attack_frame = L19_1
  L19_1 = override_method
  L20_1 = L18_1.can_cast_with_target
  L21_1 = L13_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.can_cast_with_target = L19_1
end
