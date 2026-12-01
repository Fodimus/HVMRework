local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.skills
  L2_2 = L2_2.HeroButcher_pasv
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.take_effect_on
    L5_2 = A1_2
    L6_2 = A0_2
    L3_2(L4_2, L5_2, L6_2)
  end
  L3_2 = A0_2.skills
  L3_2 = L3_2.HeroButcher_pasv2
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.take_effect_on
    L6_2 = A1_2
    L7_2 = A0_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.remove_buff_by_id
  L3_2 = 407
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.remove_buff_by_id
  L3_2 = 408
  L1_2(L2_2, L3_2)
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.time
  if L3_2 <= 0 then
    return
  end
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = A1_2.affect_camp
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = L6_2.buff_effects
    L7_2 = L7_2.untargetable
    if L7_2 then
    else
      L7_2 = Engine
      L7_2 = L7_2.calc_distance_sq
      L8_2 = L6_2.position
      L9_2 = A1_2.position
      L7_2 = L7_2(L8_2, L9_2)
      L7_2 = L7_2 ^ 0.5
      L8_2 = A1_2.aoe
      if L7_2 < L8_2 then
        L8_2 = A1_2.affected_unit
        L8_2 = L8_2[L6_2]
        if not L8_2 then
          L8_2 = A1_2.affected_unit
          L8_2[L6_2] = true
          L8_2 = 403
          L9_2 = A1_2.damage
          L10_2 = common
          L10_2 = L10_2.wraptable
          L11_2 = Defs
          L11_2 = L11_2.buffs
          L11_2 = L11_2.by_id
          L11_2 = L11_2[L8_2]
          L12_2 = {}
          L12_2.HEALTH_SUPPLY = L9_2
          L10_2 = L10_2(L11_2, L12_2)
          L11_2 = Buff
          L11_2 = L11_2.create
          L12_2 = L10_2
          L13_2 = L6_2
          L14_2 = A1_2.unit
          L11_2 = L11_2(L12_2, L13_2, L14_2)
          L13_2 = L6_2
          L12_2 = L6_2.add_buff
          L14_2 = L11_2
          L15_2 = A1_2.unit
          L12_2(L13_2, L14_2, L15_2)
          L12_2 = Defs
          L12_2 = L12_2.buffs
          L12_2 = L12_2.by_id
          L10_2 = L12_2[404]
          L13_2 = L6_2
          L12_2 = L6_2.add_buff
          L14_2 = L10_2
          L15_2 = A1_2.unit
          L12_2(L13_2, L14_2, L15_2)
          L12_2 = L1_1
          L13_2 = A1_2.unit
          L14_2 = L6_2
          L12_2(L13_2, L14_2)
        end
      else
        L8_2 = A1_2.affected_unit
        L8_2 = L8_2[L6_2]
        if L8_2 then
          L8_2 = A1_2.affected_unit
          L8_2[L6_2] = nil
          L9_2 = L6_2
          L8_2 = L6_2.remove_buff_by_id
          L10_2 = 403
          L8_2(L9_2, L10_2)
          L9_2 = L6_2
          L8_2 = L6_2.remove_buff_by_id
          L10_2 = 404
          L8_2(L9_2, L10_2)
          L8_2 = L2_1
          L9_2 = L6_2
          L8_2(L9_2)
        end
      end
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.foreach_alive_unit
  L4_2 = A1_2.affect_camp
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L7_2 = L5_2
    L6_2 = L5_2.remove_buff_by_id
    L8_2 = 403
    L6_2(L7_2, L8_2)
    L7_2 = L5_2
    L6_2 = L5_2.remove_buff_by_id
    L8_2 = 404
    L6_2(L7_2, L8_2)
    L7_2 = L5_2
    L6_2 = L5_2.remove_buff_by_id
    L8_2 = 407
    L6_2(L7_2, L8_2)
    L7_2 = L5_2
    L6_2 = L5_2.remove_buff_by_id
    L8_2 = 408
    L6_2(L7_2, L8_2)
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[2]
  L6_2 = common
  L6_2 = L6_2.copy
  L7_2 = A2_2.position
  L6_2 = L6_2(L7_2)
  L7_2 = A1_2.unit
  L8_2 = {}
  L9_2 = L7_2.opp_camp
  L8_2.affected_camp = L9_2
  L8_2.position = L6_2
  L8_2.effect = "HeroButcher#animation_HeroButcher_Sp1_pool"
  L9_2 = L5_2 + 1
  L8_2.interval = L9_2
  L8_2.time = L5_2
  L9_2 = A1_2.def
  L9_2 = L9_2.script_args
  L9_2 = L9_2[3]
  L8_2.effect_scale = L9_2
  L8_2.z = -300
  L9_2 = {}
  L9_2.aoe = L4_2
  L9_2.start_damage = 0
  L10_2 = A1_2.def
  L10_2 = L10_2.script_args
  L10_2 = L10_2[4]
  L9_2.damage = L10_2
  L10_2 = L0_1.create
  L11_2 = L7_2
  L12_2 = L8_2
  L13_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = override_method
  L12_2 = L10_2.update
  L13_2 = L3_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.update = L11_2
  L11_2 = override_method
  L12_2 = L10_2.terminate
  L13_2 = L4_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.terminate = L11_2
  L11_2 = {}
  L10_2.affected_unit = L11_2
  L11_2 = L7_2.battle
  L12_2 = L11_2
  L11_2 = L11_2.add_area
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.target
  L3_2 = A1_2.unit
  L4_2 = 0.6
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L3_2.target = L2_2
    L5_2 = L2_2.current_skill
    if L5_2 then
      L5_2 = L2_2.current_skill
      L6_2 = L5_2
      L5_2 = L5_2.interrupt
      L5_2(L6_2)
    end
    L5_2 = A1_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    L6_2 = 409
    L7_2 = Defs
    L7_2 = L7_2.buffs
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L6_2]
    L9_2 = L2_2
    L8_2 = L2_2.add_buff
    L10_2 = L7_2
    L11_2 = L3_2
    L8_2(L9_2, L10_2, L11_2)
    L9_2 = L2_2
    L8_2 = L2_2.is_stable
    L8_2 = L8_2(L9_2)
    if not L8_2 then
      L8_2 = L3_2.position
      L8_2 = L8_2[1]
      L9_2 = L2_2.position
      L9_2 = L9_2[1]
      L8_2 = L8_2 - L9_2
      L9_2 = L3_2.direction
      L9_2 = L5_2 * L9_2
      L8_2 = L8_2 + L9_2
      L9_2 = L3_2.position
      L9_2 = L9_2[2]
      L10_2 = L2_2.position
      L10_2 = L10_2[2]
      L9_2 = L9_2 - L10_2
      L10_2 = L8_2 / L4_2
      L11_2 = L9_2 / L4_2
      L12_2 = math
      L12_2 = L12_2.abs
      L13_2 = L3_2.position
      L13_2 = L13_2[1]
      L14_2 = L2_2.position
      L14_2 = L14_2[1]
      L13_2 = L13_2 - L14_2
      L12_2 = L12_2(L13_2)
      if L5_2 > L12_2 then
        L12_2 = L2_2.walk_velocity
        L12_2[1] = 0
      else
        L12_2 = L2_2.walk_velocity
        L12_2[1] = L10_2
      end
      L12_2 = L2_2.walk_velocity
      L12_2[2] = L11_2
      L13_2 = L2_2
      L12_2 = L2_2.update_velocity
      L12_2(L13_2)
    end
    L8_2 = L2_2.frozen_model
    if L8_2 then
      L9_2 = L2_2
      L8_2 = L2_2.unfreeze
      L8_2(L9_2)
    end
  else
    L5_2 = A1_2.attack_counter
    if L5_2 == 2 then
      L5_2 = L3_2.target
      if L5_2 then
        L5_2 = L3_2.target
        L6_2 = L5_2
        L5_2 = L5_2.is_alive
        L5_2 = L5_2(L6_2)
        if L5_2 then
          L5_2 = L3_2.target
          L6_2 = {}
          L7_2 = 0
          L8_2 = 0
          L6_2[1] = L7_2
          L6_2[2] = L8_2
          L5_2.walk_velocity = L6_2
          L5_2 = L3_2.target
          L6_2 = L5_2
          L5_2 = L5_2.update_velocity
          L5_2(L6_2)
          L5_2 = L3_2.target
          L6_2 = L5_2
          L5_2 = L5_2.remove_buff_by_id
          L7_2 = 409
          L5_2(L6_2, L7_2)
          L5_2 = A0_2
          L6_2 = A1_2
          L7_2 = L3_2.target
          L7_2 = L7_2.position
          L5_2(L6_2, L7_2)
          L3_2.target = nil
        end
      end
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.unit
  L4_2 = L3_2.target
  if L4_2 then
    L4_2 = L3_2.target
    L5_2 = L4_2
    L4_2 = L4_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = L3_2.target
      L5_2 = {}
      L6_2 = 0
      L7_2 = 0
      L5_2[1] = L6_2
      L5_2[2] = L7_2
      L4_2.walk_velocity = L5_2
      L4_2 = L3_2.target
      L5_2 = L4_2
      L4_2 = L4_2.update_velocity
      L4_2(L5_2)
      L4_2 = L3_2.target
      L5_2 = L4_2
      L4_2 = L4_2.remove_buff_by_id
      L6_2 = 409
      L4_2(L5_2, L6_2)
      L3_2.target = nil
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.add_effect
  L4_2 = {}
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroButcher_Sp3_fx
  L4_2.def = L5_2
  L5_2 = A1_2.unit
  L5_2 = L5_2.position
  L4_2.origin = L5_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.eff
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.eff
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
  end
  L2_2 = A1_2.unit
  L2_2 = L2_2.delegate
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.make_visible
    L4_2 = {}
    L4_2.alpha = 1
    L4_2.time = 0.3
    L2_2(L3_2, L4_2)
  end
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_hide_hp
  L2_2(L3_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  L2_2 = A0_2.power
  L1_2.amount = L2_2
  L2_2 = Constants
  L2_2 = L2_2.damage_type
  L2_2 = L2_2.phisical
  L1_2.damage_type = L2_2
  L1_2.field = "hp"
  L2_2 = A0_2.caster
  L1_2.source = L2_2
  L2_2 = A0_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.take_damage
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2.caster
    L4_2 = L3_2
    L3_2 = L3_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = A0_2.heal
      L4_2 = A0_2.caster
      L5_2 = L4_2
      L4_2 = L4_2.take_heal
      L6_2 = L3_2
      L7_2 = "hp"
      L8_2 = A0_2.caster
      L4_2(L5_2, L6_2, L7_2, L8_2)
      L4_2 = {}
      L5_2 = Defs
      L5_2 = L5_2.effects
      L5_2 = L5_2.by_name
      L5_2 = L5_2.heal_plus
      L4_2.def = L5_2
      L4_2.external = true
      L5_2 = A0_2.caster
      L6_2 = L5_2
      L5_2 = L5_2.add_effect
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
    end
  end
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L2_2 = L2_2.delayed_actions
  if not L2_2 then
    L2_2 = A1_2.caster
    L3_2 = {}
    L2_2.delayed_actions = L3_2
  end
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A1_2.caster
  L3_2 = L3_2.delayed_actions
  L4_2 = 1
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A2_2.battle
  L4_2 = L4_2.delegate
  if L4_2 then
    L5_2 = A2_2
    L4_2 = A2_2.add_effect
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L7_2 = L7_2.HeroButcher_Sp3_fx
    L6_2.def = L7_2
    L7_2 = A2_2.position
    L6_2.origin = L7_2
    L4_2(L5_2, L6_2)
    L4_2 = A2_2.battle
    L4_2 = L4_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.add_effect
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L7_2 = L7_2.HeroButcher_Sp3_pool
    L6_2.def = L7_2
    L7_2 = A2_2.position
    L6_2.origin = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    A2_2.eff = L4_2
  end
  L4_2 = A2_2.delegate
  if L4_2 then
    L4_2 = A2_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.make_visible
    L6_2 = {}
    L6_2.alpha = 0
    L6_2.time = 0.3
    L4_2(L5_2, L6_2)
  end
  L5_2 = A2_2
  L4_2 = A2_2.add_hide_hp
  L4_2(L5_2)
  L4_2 = A1_2.def
  L4_2 = L4_2.base_value
  L3_2.power = L4_2
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L3_2.heal = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L9_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_removed_damage
  L6_2 = L11_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed_damage = L4_2
  return L3_2
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.check_enough_enemies
  L5_2 = 1
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = false
    L4_2 = "not_enough_enemies"
    return L3_2, L4_2
  else
    L3_2 = A2_2.def
    L3_2 = L3_2.unit_type
    L4_2 = Constants
    L4_2 = L4_2.unit_type
    L4_2 = L4_2.hero
    if L3_2 == L4_2 then
      L3_2 = A2_2.config
      L3_2 = L3_2.is_boss
      if not L3_2 then
        L3_2 = A2_2.config
        L3_2 = L3_2.relic_untargetable
        if not L3_2 then
          L3_2 = A0_2
          L4_2 = A1_2
          L5_2 = A2_2
          return L3_2(L4_2, L5_2)
      end
    end
    else
      L3_2 = false
      L4_2 = "not_correct_unit_type_enemies"
      return L3_2, L4_2
    end
  end
end

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = 0
  L3_2 = 40
  L4_2 = A1_2.def
  L4_2 = L4_2.base_value
  L5_2 = L4_2 * L3_2
  L2_2 = L2_2 + L5_2
  return L2_2
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.delayed_actions
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = A1_2.delayed_actions
      L3_2 = #L3_2
      L4_2 = L3_2
      L5_2 = 1
      L6_2 = -1
      for L7_2 = L4_2, L5_2, L6_2 do
        L8_2 = A1_2.delayed_actions
        L8_2 = L8_2[L7_2]
        L9_2 = L10_1
        L10_2 = L8_2
        L9_2(L10_2)
        L9_2 = A1_2.delayed_actions
        L9_2[L7_2] = nil
      end
      A1_2.delayed_actions = nil
    end
  end
end

L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroButcher_ult
L18_1 = L16_1
L17_1 = L16_1.register_additional_effect
L19_1 = Defs
L19_1 = L19_1.effects
L19_1 = L19_1.by_name
L19_1 = L19_1.HeroButcher_Sp1_pool
L17_1(L18_1, L19_1)
L17_1 = override_method
L18_1 = L16_1.take_effect_on
L19_1 = L5_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.take_effect_on = L17_1
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroButcher_atk2
if L17_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_buff
  L20_1 = 65
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L17_1.take_effect_at
  L20_1 = L6_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_at = L18_1
  L18_1 = override_method
  L19_1 = L17_1.calc_events_multiplier
  L20_1 = L7_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.calc_events_multiplier = L18_1
  L18_1 = override_method
  L19_1 = L17_1.finish
  L20_1 = L8_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.finish = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroButcher_atk3
if L18_1 then
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_effect
  L21_1 = Defs
  L21_1 = L21_1.effects
  L21_1 = L21_1.by_name
  L21_1 = L21_1.HeroButcher_Sp3_pool
  L19_1(L20_1, L21_1)
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_effect
  L21_1 = Defs
  L21_1 = L21_1.effects
  L21_1 = L21_1.by_name
  L21_1 = L21_1.HeroButcher_Sp3_fx
  L19_1(L20_1, L21_1)
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_effect
  L21_1 = Defs
  L21_1 = L21_1.effects
  L21_1 = L21_1.by_name
  L21_1 = L21_1.heal_plus
  L19_1(L20_1, L21_1)
  L19_1 = override_method
  L20_1 = L18_1.can_cast_with_target
  L21_1 = L13_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.can_cast_with_target = L19_1
  L19_1 = override_method
  L20_1 = L18_1.create_buff
  L21_1 = L12_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.create_buff = L19_1
  L19_1 = override_method
  L20_1 = L18_1.gs_by_damage_type
  L21_1 = L14_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.gs_by_damage_type = L19_1
  L19_1 = hero
  L20_1 = override_method
  L21_1 = hero
  L21_1 = L21_1.do_delay_damage
  L22_1 = L15_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.do_delay_damage = L20_1
end
