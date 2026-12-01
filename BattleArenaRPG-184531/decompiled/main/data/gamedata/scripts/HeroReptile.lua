local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1
L0_1 = 473
L1_1 = 474
L2_1 = 5019
L3_1 = require
L4_1 = "model.battle.buffs.defend"
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = {}
L5_1.shield_sp2 = "HeroReptile_Sp2_Sphere"
L5_1.target_sp3 = "HeroReptile_Sp3_Explosion"
L4_1.HeroReptile = L5_1
L5_1 = {}
L5_1.shield_sp2 = "HeroReptile_Sp2_Sphere"
L5_1.target_sp3 = "HeroReptile_Sp3_Explosion"
L4_1.HeroReptile_epic_1 = L5_1
L5_1 = {}
L5_1.shield_sp2 = "HeroReptile_epic_2_Sp2_Sphere"
L5_1.target_sp3 = "HeroReptile_epic_2_Sp3_Explosion"
L4_1.HeroReptile_epic_2 = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = 5
  return L2_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroReptile_atk2
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.buff_def
    L6_2 = {}
    L7_2 = L4_1[L2_2]
    L7_2 = L7_2.shield_sp2
    L6_2.effect_name = L7_2
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L4_1[L2_2]
    L8_2 = L8_2.shield_sp2
    L7_2 = L7_2[L8_2]
    L6_2.effect = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.buff_def = L4_2
  end
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroReptile_atk3
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L4_1[L2_2]
    L9_2 = L9_2.target_sp3
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L4_1[L2_2]
    L8_2 = L8_2.target_sp3
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L4_2.relic_ban = true
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L2_1
  L5_2 = L5_2[L6_2]
  L6_2 = L3_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = {}
  A1_2.affected_targets = L7_2
  A1_2.removed_effects = 0
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L6_2 = L4_2
    L5_2 = L4_2.get_jump_borders
    L5_2 = L5_2(L6_2)
    L6_2 = L4_2.direction
    if L6_2 == 1 then
      L6_2 = L5_2.maxX
      L7_2 = L4_2.position
      L7_2 = L7_2[1]
      L6_2 = L6_2 - L7_2
      L6_2 = L6_2 - 75
      if L6_2 then
        goto lbl_22
      end
    end
    L6_2 = L4_2.position
    L6_2 = L6_2[1]
    L7_2 = L5_2.minX
    L6_2 = L6_2 - L7_2
    L6_2 = L6_2 + 75
    ::lbl_22::
    L7_2 = L4_2.direction
    if L7_2 == 1 then
      L7_2 = L5_2.maxY
      L8_2 = L4_2.position
      L8_2 = L8_2[2]
      L7_2 = L7_2 - L8_2
      if L7_2 then
        goto lbl_35
      end
    end
    L7_2 = L4_2.position
    L7_2 = L7_2[2]
    L8_2 = L5_2.minY
    L7_2 = L7_2 - L8_2
    ::lbl_35::
    L8_2 = 1.5
    L9_2 = L6_2 / L8_2
    L10_2 = L7_2 / L8_2
    L11_2 = {}
    L12_2 = L4_2.direction
    L12_2 = L12_2 * L9_2
    L13_2 = L4_2.direction
    L13_2 = L13_2 * L10_2
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L4_2.walk_velocity = L11_2
    L12_2 = L4_2
    L11_2 = L4_2.update_velocity
    L11_2(L12_2)
  else
    L5_2 = A1_2.attack_counter
    if L5_2 == 2 then
      L5_2 = {}
      L6_2 = 0
      L7_2 = 0
      L5_2[1] = L6_2
      L5_2[2] = L7_2
      L4_2.walk_velocity = L5_2
      L6_2 = L4_2
      L5_2 = L4_2.update_velocity
      L5_2(L6_2)
      L5_2 = A0_2
      L6_2 = A1_2
      L7_2 = A1_2.position
      L8_2 = A3_2
      L5_2(L6_2, L7_2, L8_2)
      L5_2 = L4_2.skills
      L5_2 = L5_2.HeroReptile_pasv2
      if L5_2 then
        L6_2 = A1_2.removed_effects
        if 0 < L6_2 then
          L6_2 = L5_2.def
          L6_2 = L6_2.base_value
          L7_2 = A1_2.removed_effects
          L6_2 = L6_2 * L7_2
          L8_2 = L4_2
          L7_2 = L4_2.take_heal
          L9_2 = L6_2
          L10_2 = "hp"
          L11_2 = L4_2
          L7_2(L8_2, L9_2, L10_2, L11_2)
          L8_2 = L4_2
          L7_2 = L4_2.add_effect
          L9_2 = {}
          L10_2 = Defs
          L10_2 = L10_2.effects
          L10_2 = L10_2.by_name
          L10_2 = L10_2.heal_plus
          L9_2.def = L10_2
          L7_2(L8_2, L9_2)
        end
      end
    end
  end
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L6_2 = L4_2
    L5_2 = L4_2.get_affected_camp
    L7_2 = L4_2.opp_camp
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = ipairs
    L7_2 = L5_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = Engine
      L11_2 = L11_2.calc_distance_linear
      L12_2 = L10_2.position
      L13_2 = L4_2.position
      L11_2 = L11_2(L12_2, L13_2)
      if L11_2 <= 50 then
        L12_2 = A1_2.affected_targets
        L12_2 = L12_2[L10_2]
        if not L12_2 then
          L13_2 = L10_2
          L12_2 = L10_2.take_damage
          L14_2 = {}
          L16_2 = A1_2
          L15_2 = A1_2.power
          L15_2 = L15_2(L16_2)
          L14_2.amount = L15_2
          L15_2 = A1_2.def
          L15_2 = L15_2.damage_type
          L14_2.damage_type = L15_2
          L14_2.field = "hp"
          L14_2.source = L4_2
          L12_2 = L12_2(L13_2, L14_2)
          if L12_2 then
            L14_2 = L10_2
            L13_2 = L10_2.add_effect
            L15_2 = {}
            L16_2 = Defs
            L16_2 = L16_2.effects
            L16_2 = L16_2.by_name
            L16_2 = L16_2.HeroDemonRobot_Sp2_Explosion
            L15_2.def = L16_2
            L13_2(L14_2, L15_2)
            L13_2 = A1_2.affected_targets
            L13_2[L10_2] = true
            L13_2 = L10_2.def
            L13_2 = L13_2.unit_type
            L14_2 = Constants
            L14_2 = L14_2.unit_type
            L14_2 = L14_2.hero
            if L13_2 == L14_2 then
              L14_2 = L10_2
              L13_2 = L10_2.remove_positive_buffs
              L13_2(L14_2)
            end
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

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L2_1
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.unit
  L2_2.relic_ban = false
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.buff_def
  L3_2 = L3_2.shield_value
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L5_2 = A1_2.unit
  L5_2 = L5_2.mp
  L4_2 = L4_2 * L5_2
  L3_2 = L3_2 + L4_2
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = A1_2.buff_def
  L6_2 = {}
  L6_2.shield_value = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = Buff
  L6_2 = L4_2
  L7_2 = A2_2
  L8_2 = A1_2.unit
  return L5_2(L6_2, L7_2, L8_2)
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroReptile_atk3
  L4_2 = L3_2.heroreptile_atk3_buffs
  L5_2 = A1_2.unit
  L4_2 = L4_2[L5_2]
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = L3_2.heroreptile_atk3_buffs
  L6_2 = A1_2.unit
  L7_2 = math
  L7_2 = L7_2.max
  L8_2 = L4_2 - 1
  L9_2 = 0
  L7_2 = L7_2(L8_2, L9_2)
  L5_2[L6_2] = L7_2
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroReptile_atk3
  L4_2 = L3_2.heroreptile_atk3_buffs
  L5_2 = A1_2.unit
  L4_2 = L4_2[L5_2]
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = L3_2.heroreptile_atk3_buffs
  L6_2 = A1_2.unit
  L7_2 = L3_2.heroreptile_atk3_buffs
  L8_2 = A1_2.unit
  L7_2 = L7_2[L8_2]
  if not L7_2 then
    L7_2 = 0
  end
  L7_2 = L7_2 + 1
  L5_2[L6_2] = L7_2
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2(L6_2)
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L5_2 = L3_2
    L6_2 = L4_2
    return L5_2, L6_2
  end
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L6_2 = A1_2.heroreptile_atk3_buffs
  L6_2 = L6_2[A2_2]
  if not L6_2 then
    L6_2 = 0
  end
  if L5_2 > L6_2 then
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[2]
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = Defs
    L9_2 = L9_2.buffs
    L9_2 = L9_2.by_id
    L10_2 = L0_1
    L9_2 = L9_2[L10_2]
    L10_2 = {}
    L10_2.MAGIC_RESISTANCE = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = Buff
    L9_2 = L9_2.create
    L10_2 = L8_2
    L11_2 = A2_2
    L12_2 = A1_2.unit
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = override_method
    L11_2 = L9_2.on_removed_damage
    L12_2 = L12_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.on_removed_damage = L10_2
    L10_2 = override_method
    L11_2 = L9_2.on_added
    L12_2 = L13_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.on_added = L10_2
    L11_2 = A2_2
    L10_2 = A2_2.add_buff
    L12_2 = L9_2
    L13_2 = A1_2.unit
    L10_2(L11_2, L12_2, L13_2)
  end
  L7_2 = L3_2
  L8_2 = L4_2
  return L7_2, L8_2
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.state
  L3_2 = Constants
  L3_2 = L3_2.unit_state
  L3_2 = L3_2.birth
  if L2_2 == L3_2 then
    L2_2 = A1_2.rebirth_timer
    if L2_2 then
      L2_2 = true
      return L2_2
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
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
  L3_2 = A1_2.rebirth_timer
  if L3_2 then
    L3_2 = A1_2.rebirth_timer
    L3_2 = L3_2 - A2_2
    A1_2.rebirth_timer = L3_2
    L3_2 = A1_2.rebirth_timer
    if L3_2 <= 0 then
      A1_2.rebirth_timer = nil
      L3_2 = A1_2.skills
      L3_2 = L3_2.HeroReptile_pasv
      L5_2 = A1_2
      L4_2 = A1_2.do_summon
      L4_2(L5_2)
      L5_2 = A1_2
      L4_2 = A1_2.show_skill
      L6_2 = L3_2.def
      L6_2 = L6_2.id
      L4_2(L5_2, L6_2)
    end
  end
end

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.rebirth_timer
  if L2_2 then
  else
    L2_2 = A0_2
    L3_2 = A1_2
    L2_2(L3_2)
  end
end

function L18_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.state
  L3_2 = Constants
  L3_2 = L3_2.unit_state
  L3_2 = L3_2.birth
  if L2_2 == L3_2 then
    return
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L19_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L20_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A1_2
  L4_2 = A1_2.check_alive_ally
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L5_2 = A1_2.config
    L5_2 = L5_2.is_summoned
    if L5_2 then
      L5_2 = A0_2
      L6_2 = A1_2
      L7_2 = A2_2
      L8_2 = A3_2
      L5_2(L6_2, L7_2, L8_2)
      return
    end
  end
  L6_2 = A1_2
  L5_2 = A1_2.must_unit_die
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
    return
  end
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroReptile_pasv
  if L5_2 then
    L6_2 = A1_2.state
    L7_2 = Constants
    L7_2 = L7_2.unit_state
    L7_2 = L7_2.birth
    if L6_2 == L7_2 then
  end
  else
    if L5_2 then
      L6_2 = A1_2.is_reborned
      if not L6_2 then
        L7_2 = A1_2
        L6_2 = A1_2.set_action
        L8_2 = "Death"
        L9_2 = false
        L10_2 = true
        L6_2(L7_2, L8_2, L9_2, L10_2)
        L7_2 = A1_2
        L6_2 = A1_2.change_state
        L8_2 = Constants
        L8_2 = L8_2.unit_state
        L8_2 = L8_2.dying
        L6_2(L7_2, L8_2)
        A1_2.rebirth_timer = 2.5
        A1_2.is_reborned = 1
        L7_2 = A1_2
        L6_2 = A1_2.remove_all_buffs
        L6_2(L7_2)
        A1_2.can_cast_manual = false
        A1_2.disable_cast_manual_reason = "die"
        L6_2 = {}
        L7_2 = 0
        L8_2 = 0
        L6_2[1] = L7_2
        L6_2[2] = L8_2
        A1_2.walk_velocity = L6_2
        L6_2 = A1_2.attribs
        L6_2 = L6_2.HP
        L7_2 = L5_2.def
        L7_2 = L7_2.script_args
        L7_2 = L7_2[1]
        L7_2 = L7_2 / 100
        L6_2 = L6_2 * L7_2
        L8_2 = A1_2
        L7_2 = A1_2.set_hp
        L9_2 = L5_2.def
        L9_2 = L9_2.base_value
        L10_2 = A1_2.config
        L10_2 = L10_2.hp_mod
        if not L10_2 then
          L10_2 = 1
        end
        L9_2 = L9_2 * L10_2
        L9_2 = L6_2 + L9_2
        L7_2(L8_2, L9_2)
        A1_2.mp = 0
        L7_2 = Defs
        L7_2 = L7_2.buffs
        L7_2 = L7_2.by_id
        L8_2 = L1_1
        L7_2 = L7_2[L8_2]
        L8_2 = Buff
        L8_2 = L8_2.create
        L9_2 = L7_2
        L10_2 = A1_2
        L11_2 = A1_2
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L9_2 = override_method
        L10_2 = L8_2.is_conflict_with_unctontrolable
        L11_2 = L19_1
        L9_2 = L9_2(L10_2, L11_2)
        L8_2.is_conflict_with_unctontrolable = L9_2
        L10_2 = A1_2
        L9_2 = A1_2.add_buff
        L11_2 = L8_2
        L12_2 = A1_2
        L9_2(L10_2, L11_2, L12_2)
        L10_2 = A1_2
        L9_2 = A1_2.change_state
        L11_2 = Constants
        L11_2 = L11_2.unit_state
        L11_2 = L11_2.birth
        L9_2(L10_2, L11_2)
    end
    else
      L6_2 = A0_2
      L7_2 = A1_2
      L8_2 = A2_2
      L9_2 = A3_2
      L6_2(L7_2, L8_2, L9_2)
    end
  end
end

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L5_2 = L3_2
    L6_2 = L4_2
    return L5_2, L6_2
  end
  L5_2 = A1_2.unit
  L5_2 = L5_2.is_reborned
  if L5_2 then
    L5_2 = A1_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[2]
    L6_2 = A1_2.unit
    L7_2 = L6_2
    L6_2 = L6_2.take_heal
    L8_2 = L5_2
    L9_2 = "hp"
    L10_2 = A1_2.unit
    L6_2(L7_2, L8_2, L9_2, L10_2)
    L6_2 = A1_2.unit
    L7_2 = L6_2
    L6_2 = L6_2.add_effect
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L9_2 = L9_2.heal_plus
    L8_2.def = L9_2
    L6_2(L7_2, L8_2)
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

L22_1 = hero
L23_1 = override_method
L24_1 = hero
L24_1 = L24_1.reset
L25_1 = L6_1
L23_1 = L23_1(L24_1, L25_1)
L22_1.reset = L23_1
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroReptile_ult
if L22_1 then
  L24_1 = L22_1
  L23_1 = L22_1.register_additional_buff
  L25_1 = L2_1
  L23_1(L24_1, L25_1)
  L24_1 = L22_1
  L23_1 = L22_1.register_additional_effect
  L25_1 = Defs
  L25_1 = L25_1.effects
  L25_1 = L25_1.by_name
  L25_1 = L25_1.heal_plus
  L23_1(L24_1, L25_1)
  L24_1 = L22_1
  L23_1 = L22_1.register_additional_effect
  L25_1 = Defs
  L25_1 = L25_1.effects
  L25_1 = L25_1.by_name
  L25_1 = L25_1.HeroDemonRobot_Sp2_Explosion
  L23_1(L24_1, L25_1)
  L23_1 = override_method
  L24_1 = L22_1.start
  L25_1 = L7_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.start = L23_1
  L23_1 = override_method
  L24_1 = L22_1.update
  L25_1 = L9_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.update = L23_1
  L23_1 = override_method
  L24_1 = L22_1.take_effect_at
  L25_1 = L8_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.take_effect_at = L23_1
  L23_1 = override_method
  L24_1 = L22_1.calc_events_multiplier
  L25_1 = L5_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.calc_events_multiplier = L23_1
  L23_1 = override_method
  L24_1 = L22_1.finish
  L25_1 = L10_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.finish = L23_1
end
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.HeroReptile_atk2
if L23_1 then
  L24_1 = override_method
  L25_1 = L23_1.create_buff
  L26_1 = L11_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.create_buff = L24_1
  L24_1 = hero
  L25_1 = L24_1
  L24_1 = L24_1.register_additional_effect
  L26_1 = Defs
  L26_1 = L26_1.effects
  L26_1 = L26_1.by_name
  L27_1 = hero
  L27_1 = L27_1.def
  L27_1 = L27_1.skelet
  L27_1 = L4_1[L27_1]
  L27_1 = L27_1.shield_sp2
  L26_1 = L26_1[L27_1]
  L24_1(L25_1, L26_1)
end
L24_1 = hero
L24_1 = L24_1.skills
L24_1 = L24_1.HeroReptile_atk3
if L24_1 then
  L25_1 = {}
  L24_1.heroreptile_atk3_buffs = L25_1
  L26_1 = L24_1
  L25_1 = L24_1.register_additional_effect
  L27_1 = Defs
  L27_1 = L27_1.effects
  L27_1 = L27_1.by_name
  L27_1 = L27_1.HeroOlen_shield
  L25_1(L26_1, L27_1)
  L25_1 = override_method
  L26_1 = L24_1.take_effect_on
  L27_1 = L14_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.take_effect_on = L25_1
  L25_1 = hero
  L26_1 = L25_1
  L25_1 = L25_1.register_additional_effect
  L27_1 = Defs
  L27_1 = L27_1.effects
  L27_1 = L27_1.by_name
  L28_1 = hero
  L28_1 = L28_1.def
  L28_1 = L28_1.skelet
  L28_1 = L4_1[L28_1]
  L28_1 = L28_1.target_sp3
  L27_1 = L27_1[L28_1]
  L25_1(L26_1, L27_1)
end
L25_1 = hero
L25_1 = L25_1.skills
L25_1 = L25_1.HeroReptile_pasv
if L25_1 then
  L26_1 = hero
  L27_1 = override_method
  L28_1 = hero
  L28_1 = L28_1.do_die
  L29_1 = L20_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.do_die = L27_1
  L26_1 = hero
  L27_1 = override_method
  L28_1 = hero
  L28_1 = L28_1.hurt
  L29_1 = L18_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.hurt = L27_1
  L26_1 = hero
  L27_1 = override_method
  L28_1 = hero
  L28_1 = L28_1.on_action_finished
  L29_1 = L17_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.on_action_finished = L27_1
  L26_1 = hero
  L27_1 = override_method
  L28_1 = hero
  L28_1 = L28_1.update
  L29_1 = L16_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.update = L27_1
  L26_1 = hero
  L27_1 = override_method
  L28_1 = hero
  L28_1 = L28_1.is_reborn
  L29_1 = L15_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.is_reborn = L27_1
  L26_1 = hero
  L26_1 = L26_1.skills
  L26_1 = L26_1.HeroReptile_atk
  if L26_1 then
    L28_1 = L26_1
    L27_1 = L26_1.register_additional_effect
    L29_1 = Defs
    L29_1 = L29_1.effects
    L29_1 = L29_1.by_name
    L29_1 = L29_1.heal_plus
    L27_1(L28_1, L29_1)
    L27_1 = override_method
    L28_1 = L26_1.take_effect_on
    L29_1 = L21_1
    L27_1 = L27_1(L28_1, L29_1)
    L26_1.take_effect_on = L27_1
  end
end
