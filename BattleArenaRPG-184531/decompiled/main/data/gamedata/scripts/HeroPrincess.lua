local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = 494
L3_1 = require
L4_1 = "model.battle.buffs.retract"
L3_1 = L3_1(L4_1)
L4_1 = 390
L5_1 = {}
L6_1 = {}
L6_1.atk_bullet = "animation_HeroPrincess_atk_bullet"
L6_1.sp3_ice = "HeroPrincess_sp3_ice"
L5_1.HeroPrincess = L6_1
L6_1 = {}
L6_1.atk_bullet = "animation_HeroPrincess_epic_1_atk_bullet"
L6_1.sp3_ice = "HeroPrincess_epic_1_sp3_ice"
L5_1.HeroPrincess_epic_1 = L6_1
L6_1 = {}
L6_1.atk_bullet = "animation_HeroPrincess_epic_2_atk_bullet"
L6_1.sp3_ice = "HeroPrincess_epic_2_sp3_ice"
L5_1.HeroPrincess_epic_2 = L6_1
L6_1 = {}
L6_1.atk_bullet = "animation_HeroPrincess_epic_3_atk_bullet"
L6_1.sp3_ice = "HeroPrincess_sp3_ice"
L5_1.HeroPrincess_epic_3 = L6_1
L6_1 = {}
L6_1.atk_bullet = "animation_HeroPrincess_epic_4_atk_bullet"
L6_1.sp3_ice = "HeroPrincess_epic_4_sp3_ice"
L5_1.HeroPrincess_epic_4 = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroPrincess_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroPrincess_atk3
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = L5_1[L2_2]
    L8_2 = L8_2.atk_bullet
    L7_2.tile_art = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.buff_def
    L7_2 = {}
    L8_2 = L5_1[L2_2]
    L8_2 = L8_2.sp3_ice
    L7_2.effect_name = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L5_1[L2_2]
    L9_2 = L9_2.sp3_ice
    L8_2 = L8_2[L9_2]
    L7_2.effect = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.buff_def = L5_2
  end
end

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroPrincess_pasv2
  L4_2 = L3_2.affected_debuff_list
  L5_2 = A1_2.unit
  L4_2 = L4_2[L5_2]
  if L4_2 and 0 < L4_2 then
    L5_2 = L3_2.affected_debuff_list
    L6_2 = A1_2.unit
    L7_2 = L4_2 - 1
    L5_2[L6_2] = L7_2
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2(L6_2)
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroPrincess_pasv2
  L4_2 = L3_2.affected_debuff_list
  L5_2 = A1_2.unit
  L4_2 = L4_2[L5_2]
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = L3_2.affected_debuff_list
  L6_2 = A1_2.unit
  L7_2 = L4_2 + 1
  L5_2[L6_2] = L7_2
  L5_2 = A0_2
  L6_2 = A1_2
  return L5_2(L6_2)
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroPrincess_pasv2
  if L3_2 then
    L4_2 = L3_2.affected_debuff_list
    L4_2 = L4_2[A1_2]
    if not L4_2 then
      L4_2 = 0
    end
    L5_2 = L3_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[3]
    if L4_2 < L5_2 then
      L6_2 = L4_1
      L7_2 = L3_2.def
      L7_2 = L7_2.script_args
      L7_2 = L7_2[4]
      L8_2 = common
      L8_2 = L8_2.wraptable
      L9_2 = Defs
      L9_2 = L9_2.buffs
      L9_2 = L9_2.by_id
      L9_2 = L9_2[L6_2]
      L10_2 = {}
      L10_2.PHYSICAL_ARMOR = L7_2
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = Buff
      L9_2 = L9_2.create
      L10_2 = L8_2
      L11_2 = A1_2
      L12_2 = L2_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L10_2 = override_method
      L11_2 = L9_2.on_removed
      L12_2 = L8_1
      L10_2 = L10_2(L11_2, L12_2)
      L9_2.on_removed = L10_2
      L10_2 = override_method
      L11_2 = L9_2.on_added
      L12_2 = L9_1
      L10_2 = L10_2(L11_2, L12_2)
      L9_2.on_added = L10_2
      L11_2 = A1_2
      L10_2 = A1_2.add_buff
      L12_2 = L9_2
      L13_2 = L2_2
      L10_2(L11_2, L12_2, L13_2)
    end
  end
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A2_2.def
  L3_2 = L3_2.no_retraction
  L3_2 = L3_2 == true
  L5_2 = A2_2
  L4_2 = A2_2.is_invulnerable
  L4_2 = L4_2(L5_2)
  if not L3_2 and not L4_2 then
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L6_2 = L2_1
    L5_2 = L5_2[L6_2]
    L6_2 = Buff
    L6_2 = L6_2.check_add_buff
    L7_2 = A1_2.battle
    L7_2 = L7_2.rand
    L8_2 = L5_2
    L9_2 = A0_2.level
    L10_2 = A2_2
    L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    if L6_2 then
      L8_2 = L3_1.create
      L9_2 = L5_2
      L10_2 = A2_2
      L11_2 = A1_2
      L12_2 = 70
      L13_2 = A1_2
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
      L10_2 = A2_2
      L9_2 = A2_2.add_buff
      L11_2 = L8_2
      L12_2 = A1_2
      L9_2(L10_2, L11_2, L12_2)
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2.target_list
      L11_2 = A2_2
      L9_2(L10_2, L11_2)
    end
  end
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroPrincess_pasv2
  L7_2 = L6_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  L7_2 = 1 + L7_2
  L8_2 = L6_2.def
  L8_2 = L8_2.script_args
  L8_2 = L8_2[2]
  L9_2 = A1_2.target_list
  L9_2 = #L9_2
  L9_2 = L9_2 - 1
  L8_2 = L8_2 * L9_2
  L7_2 = L7_2 + L8_2
  L4_2 = L4_2 * L7_2
  L8_2 = L4_2
  L9_2 = L5_2
  return L8_2, L9_2
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.attack_counter
  if L3_2 == 1 then
    L3_2 = A1_2.unit
    L4_2 = L11_1
    L5_2 = A1_2
    L6_2 = L3_2
    L7_2 = A2_2
    L4_2(L5_2, L6_2, L7_2)
  else
    L3_2 = A1_2.attack_counter
    if L3_2 == 2 then
      L3_2 = A0_2
      L4_2 = A1_2
      L5_2 = A2_2
      L3_2 = L3_2(L4_2, L5_2)
      if L3_2 then
        L4_2 = L10_1
        L5_2 = A1_2
        L6_2 = A2_2
        L4_2(L5_2, L6_2)
      end
    end
  end
end

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.attack_counter
  if L2_2 == 1 then
    L2_2 = A0_2
    L3_2 = A1_2
    L2_2(L3_2)
  else
    L2_2 = A1_2.attack_counter
    if L2_2 == 2 then
      L2_2 = A1_2.unit
      L3_2 = ipairs
      L4_2 = A1_2.target_list
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L9_2 = L7_2
        L8_2 = L7_2.is_alive
        L8_2 = L8_2(L9_2)
        if L8_2 then
          L9_2 = L7_2
          L8_2 = L7_2.remove_buff_by_id
          L10_2 = L2_1
          L8_2(L9_2, L10_2)
          L9_2 = A1_2
          L8_2 = A1_2.take_effect_on
          L10_2 = L7_2
          L11_2 = L2_2
          L8_2(L9_2, L10_2, L11_2)
        end
      end
    end
  end
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = {}
  A1_2.target_list = L2_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L16_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L17_1(A0_2, A1_2, A2_2)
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

function L18_1(A0_2, A1_2, A2_2, A3_2)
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
  L6_2 = L0_1
  L5_2 = L5_2[L6_2]
  L6_2 = L1_1.create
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

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 then
    if L5_2 then
      L8_2 = L4_2
      L7_2 = L4_2.set_position_near_target
      L9_2 = L5_2
      L10_2 = -65
      L11_2 = 1
      L12_2 = 100
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  else
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = A1_2.position
    L10_2 = A3_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.caster
  L3_2 = A1_2.unit
  L4_2 = L2_2.skills
  L4_2 = L4_2.HeroPrincess_atk3
  if L4_2 then
    L5_2 = {}
    L6_2 = Constants
    L6_2 = L6_2.damage_type
    L6_2 = L6_2.phisical
    L5_2.damage_type = L6_2
    L5_2.field = "hp"
    L5_2.source = L2_2
    L7_2 = L4_2
    L6_2 = L4_2.power
    L6_2 = L6_2(L7_2)
    L5_2.amount = L6_2
    L7_2 = L2_2
    L6_2 = L2_2.get_affected_camp
    L8_2 = L2_2.opp_camp
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = ipairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      if L11_2 ~= L3_2 then
        L12_2 = Engine
        L12_2 = L12_2.calc_distance_linear
        L13_2 = L3_2.position
        L14_2 = L11_2.position
        L12_2 = L12_2(L13_2, L14_2)
        L13_2 = L4_2.def
        L13_2 = L13_2.script_args
        L13_2 = L13_2[2]
        if L12_2 < L13_2 then
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = L2_2.reflection_damage
          L15_2 = {}
          L15_2.target = L11_2
          L15_2.dmg_data = L5_2
          L13_2(L14_2, L15_2)
        end
      end
    end
  end
end

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_removed_damage
  L6_2 = L21_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed_damage = L4_2
  return L3_2
end

function L23_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.def
  L3_2 = L3_2.skelet
  L5_2 = A2_2
  L4_2 = A2_2.load_art
  L6_2 = L5_1[L3_2]
  L6_2 = L6_2.atk_bullet
  L4_2(L5_2, L6_2)
end

function L24_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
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

L25_1 = hero
L26_1 = override_method
L27_1 = hero
L27_1 = L27_1.reset
L28_1 = L6_1
L26_1 = L26_1(L27_1, L28_1)
L25_1.reset = L26_1
L25_1 = hero
L25_1 = L25_1.skills
L25_1 = L25_1.HeroPrincess_ult
if L25_1 then
  L26_1 = {}
  L25_1.target_list = L26_1
  L27_1 = L25_1
  L26_1 = L25_1.register_additional_buff
  L28_1 = L2_1
  L26_1(L27_1, L28_1)
  L26_1 = override_method
  L27_1 = L25_1.take_effect_on
  L28_1 = L13_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.take_effect_on = L26_1
  L26_1 = override_method
  L27_1 = L25_1.take_effect_at
  L28_1 = L14_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.take_effect_at = L26_1
  L26_1 = override_method
  L27_1 = L25_1.finish
  L28_1 = L15_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.finish = L26_1
  L26_1 = override_method
  L27_1 = L25_1.calc_events_multiplier
  L28_1 = L7_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.calc_events_multiplier = L26_1
end
L26_1 = hero
L26_1 = L26_1.skills
L26_1 = L26_1.HeroPrincess_atk
if L26_1 then
  L27_1 = override_method
  L28_1 = L26_1.preload_resources
  L29_1 = L23_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.preload_resources = L27_1
end
L27_1 = hero
L27_1 = L27_1.skills
L27_1 = L27_1.HeroPrincess_atk2
if L27_1 then
  L29_1 = L27_1
  L28_1 = L27_1.register_additional_buff
  L30_1 = L0_1
  L28_1(L29_1, L30_1)
  L28_1 = override_method
  L29_1 = L27_1.start
  L30_1 = L18_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.start = L28_1
  L28_1 = override_method
  L29_1 = L27_1.take_effect_at
  L30_1 = L19_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.take_effect_at = L28_1
  L28_1 = override_method
  L29_1 = L27_1.calc_events_multiplier
  L30_1 = L16_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.calc_events_multiplier = L28_1
  L28_1 = override_method
  L29_1 = L27_1.finish
  L30_1 = L20_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.finish = L28_1
  L28_1 = override_method
  L29_1 = L27_1.select_target
  L30_1 = L17_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.select_target = L28_1
end
L28_1 = hero
L28_1 = L28_1.skills
L28_1 = L28_1.HeroPrincess_atk3
if L28_1 then
  L30_1 = L28_1
  L29_1 = L28_1.register_additional_effect
  L31_1 = Defs
  L31_1 = L31_1.effects
  L31_1 = L31_1.by_name
  L32_1 = hero
  L32_1 = L32_1.def
  L32_1 = L32_1.skelet
  L32_1 = L5_1[L32_1]
  L32_1 = L32_1.sp3_ice
  L31_1 = L31_1[L32_1]
  L29_1(L30_1, L31_1)
  L29_1 = override_method
  L30_1 = L28_1.create_buff
  L31_1 = L22_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.create_buff = L29_1
  L29_1 = hero
  L30_1 = {}
  L29_1.reflection_damage = L30_1
  L29_1 = hero
  L30_1 = override_method
  L31_1 = hero
  L31_1 = L31_1.do_delay_damage
  L32_1 = L24_1
  L30_1 = L30_1(L31_1, L32_1)
  L29_1.do_delay_damage = L30_1
end
L29_1 = hero
L29_1 = L29_1.skills
L29_1 = L29_1.HeroPrincess_pasv2
if L29_1 then
  L30_1 = {}
  L29_1.affected_debuff_list = L30_1
  L31_1 = L29_1
  L30_1 = L29_1.register_additional_buff
  L32_1 = 390
  L30_1(L31_1, L32_1)
  L30_1 = override_method
  L31_1 = L25_1.power
  L32_1 = L12_1
  L30_1 = L30_1(L31_1, L32_1)
  L25_1.power = L30_1
end
