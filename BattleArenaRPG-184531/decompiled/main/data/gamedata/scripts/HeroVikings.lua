local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = 466
L1_1 = 467
L2_1 = 5019
L3_1 = 30
L4_1 = require
L5_1 = "model.battle.buffs.defend"
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = {}
L6_1.axe = "animation_HeroVikings_sp3_axe"
L5_1.HeroVikings = L6_1
L6_1 = {}
L6_1.axe = "animation_HeroVikings_epic_1_sp3_axe"
L5_1.HeroVikings_epic_1 = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = A1_2.unit
  L5_2 = L5_2.def
  L5_2 = L5_2.skelet
  L5_2 = L5_1[L5_2]
  L5_2 = L5_2.axe
  L3_2(L4_2, L5_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroVikings_atk3
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = L5_1[L2_2]
    L7_2 = L7_2.axe
    L6_2.tile_art = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2.step = 0
  L3_2.ult_dmg_time = 0
  L3_2.relic_ban = true
  L4_2 = common
  L4_2 = L4_2.copy
  L5_2 = L3_2.position
  L4_2 = L4_2(L5_2)
  L3_2.start_position = L4_2
  L4_2 = {}
  L3_2.skill_ult_affected_units = L4_2
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L5_2 = L2_1
  L4_2 = L4_2[L5_2]
  L5_2 = L4_1.create
  L6_2 = L4_2
  L7_2 = L3_2
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L3_2
  L6_2 = L3_2.add_buff
  L8_2 = L5_2
  L9_2 = L3_2
  L6_2(L7_2, L8_2, L9_2)
  A1_2.skillcast = true
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.remove_buff_by_id
  L5_2 = L2_1
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2.relic_ban = nil
  A1_2.skillcast = nil
  L3_2 = A1_2.unit
  L3_2 = L3_2.skills
  L3_2 = L3_2.HeroVikings_pasv2
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.take_effect_on
    L6_2 = A1_2.unit
    L7_2 = A1_2.unit
    L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = 4
  return L2_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.skillcast
  if L5_2 then
    L5_2 = A1_2.attack_counter
    if 1 <= L5_2 then
      L5_2 = false
      L6_2 = L4_2.ult_dmg_time
      L6_2 = L6_2 + A2_2
      L4_2.ult_dmg_time = L6_2
      L6_2 = L4_2.ult_dmg_time
      if 1 <= L6_2 then
        L6_2 = L4_2.ult_dmg_time
        L6_2 = L6_2 - 1
        L4_2.ult_dmg_time = L6_2
        L5_2 = true
      end
      L6_2 = L4_2.step
      L7_2 = L3_1
      L8_2 = L4_2.speeder
      L7_2 = L7_2 * L8_2
      L6_2 = L6_2 + L7_2
      L4_2.step = L6_2
      L6_2 = {}
      L7_2 = L4_2.start_position
      L7_2 = L7_2[1]
      L8_2 = L4_2.step
      L9_2 = L4_2.direction
      L8_2 = L8_2 * L9_2
      L7_2 = L7_2 + L8_2
      L8_2 = L4_2.start_position
      L8_2 = L8_2[2]
      L6_2[1] = L7_2
      L6_2[2] = L8_2
      L8_2 = L4_2
      L7_2 = L4_2.get_affected_camp
      L9_2 = L4_2.opp_camp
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
        L14_2 = L3_1
        L15_2 = L4_2.speeder
        L14_2 = L14_2 * L15_2
        if L13_2 < L14_2 then
          L15_2 = L12_2
          L14_2 = L12_2.is_invulnerable
          L14_2 = L14_2(L15_2)
          if not L14_2 then
            L15_2 = L12_2
            L14_2 = L12_2.is_stable
            L14_2 = L14_2(L15_2)
            if not L14_2 then
              L15_2 = A1_2
              L14_2 = A1_2.take_effect_on
              L16_2 = L12_2
              L17_2 = L4_2
              L14_2(L15_2, L16_2, L17_2)
            end
          end
        end
        if L5_2 then
          L14_2 = A1_2.def
          L14_2 = L14_2.script_args
          L14_2 = L14_2[1]
          if L13_2 <= L14_2 then
            L16_2 = L12_2
            L15_2 = L12_2.take_damage
            L17_2 = {}
            L18_2 = A1_2.def
            L18_2 = L18_2.base_value
            L17_2.amount = L18_2
            L18_2 = A1_2.def
            L18_2 = L18_2.damage_type
            L17_2.damage_type = L18_2
            L17_2.field = "hp"
            L17_2.source = L4_2
            L18_2 = A1_2.def
            L18_2 = L18_2.crit
            L18_2 = L18_2 / 100
            L17_2.crit_mod = L18_2
            L15_2(L16_2, L17_2)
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

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = nil
  L7_2 = A2_2
  L6_2 = A2_2.is_alive
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L6_2 = false
    return L6_2
  end
  L6_2 = L4_2.skill_ult_affected_units
  L6_2 = L6_2[A2_2]
  if not L6_2 then
    L8_2 = A2_2
    L7_2 = A2_2.take_damage
    L9_2 = {}
    L10_2 = A1_2.def
    L10_2 = L10_2.base_value
    L9_2.amount = L10_2
    L10_2 = A1_2.def
    L10_2 = L10_2.damage_type
    L9_2.damage_type = L10_2
    L9_2.field = "hp"
    L9_2.source = L4_2
    L10_2 = A1_2.def
    L10_2 = L10_2.crit
    L10_2 = L10_2 / 100
    L9_2.crit_mod = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L5_2 = L7_2
    L7_2 = L4_2.skill_ult_affected_units
    L7_2[A2_2] = true
  end
  L8_2 = A2_2
  L7_2 = A2_2.is_stable
  L7_2 = L7_2(L8_2)
  if not L7_2 then
    L8_2 = A2_2
    L7_2 = A2_2.hurt
    L7_2(L8_2)
    L8_2 = A2_2
    L7_2 = A2_2.knock_up
    L9_2 = 0.1
    L10_2 = {}
    L11_2 = L4_2.direction
    L12_2 = L3_1
    L11_2 = L11_2 * L12_2
    L12_2 = L4_2.speeder
    L11_2 = L11_2 * L12_2
    L12_2 = 0.5
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L7_2(L8_2, L9_2, L10_2)
  end
  L7_2 = true
  L8_2 = L5_2
  return L7_2, L8_2
end

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[2]
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2 = L7_2(L8_2)
  L7_2 = -L7_2
  L8_2 = true
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L10_2
    L11_2 = L10_2.is_invulnerable
    L11_2 = L11_2(L12_2)
    if not L11_2 then
      L11_2 = Engine
      L11_2 = L11_2.vec_sub
      L12_2 = L10_2.position
      L13_2 = L4_2.position
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L11_2[1]
      L13_2 = L4_2.direction
      L12_2 = L12_2 * L13_2
      L11_2[1] = L12_2
      L12_2 = A1_2.test_point_in_shape
      L13_2 = L11_2
      L12_2 = L12_2(L13_2)
      if L12_2 then
        L12_2 = A1_2.herovikings_atk2_buffs
        L12_2 = L12_2[L10_2]
        if not L12_2 then
          L12_2 = 0
        end
        if L3_2 > L12_2 then
          L13_2 = Defs
          L13_2 = L13_2.buffs
          L13_2 = L13_2.by_id
          L14_2 = L1_1
          L13_2 = L13_2[L14_2]
          L14_2 = common
          L14_2 = L14_2.wraptable
          L15_2 = L13_2
          L16_2 = {}
          L16_2.PHYSICAL_ARMOR = L2_2
          L14_2 = L14_2(L15_2, L16_2)
          L13_2 = L14_2
          L14_2 = Buff
          L14_2 = L14_2.create
          L15_2 = L13_2
          L16_2 = L10_2
          L17_2 = L4_2
          L14_2 = L14_2(L15_2, L16_2, L17_2)
          L16_2 = L10_2
          L15_2 = L10_2.add_buff
          L17_2 = L14_2
          L18_2 = L4_2
          L15_2(L16_2, L17_2, L18_2)
          L15_2 = A1_2.herovikings_atk2_buffs
          L16_2 = L12_2 + 1
          L15_2[L10_2] = L16_2
        end
      end
    end
  end
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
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
  L6_2 = A1_2.herovikings_atk3_buffs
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
    L10_2.PHYSICAL_DAMAGE = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = A2_2
    L9_2 = A2_2.add_buff
    L11_2 = L8_2
    L12_2 = A1_2.unit
    L9_2(L10_2, L11_2, L12_2)
    L9_2 = A1_2.herovikings_atk3_buffs
    L10_2 = L6_2 + 1
    L9_2[A2_2] = L10_2
  end
  L7_2 = L3_2
  L8_2 = L4_2
  return L7_2, L8_2
end

L16_1 = hero
L17_1 = override_method
L18_1 = hero
L18_1 = L18_1.reset
L19_1 = L7_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.reset = L17_1
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroVikings_ult
if L16_1 then
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_buff
  L19_1 = L2_1
  L17_1(L18_1, L19_1)
  L17_1 = override_method
  L18_1 = L16_1.start
  L19_1 = L8_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.start = L17_1
  L17_1 = override_method
  L18_1 = L16_1.update
  L19_1 = L12_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.update = L17_1
  L17_1 = override_method
  L18_1 = L16_1.finish
  L19_1 = L9_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.finish = L17_1
  L17_1 = override_method
  L18_1 = L16_1.take_effect_on
  L19_1 = L13_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_on = L17_1
  L17_1 = override_method
  L18_1 = L16_1.take_effect_on
  L19_1 = L11_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_at = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroVikings_atk2
if L17_1 then
  L18_1 = {}
  L17_1.herovikings_atk2_buffs = L18_1
  L18_1 = override_method
  L19_1 = L17_1.on_attack_frame
  L20_1 = L14_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.on_attack_frame = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroVikings_atk3
if L18_1 then
  L19_1 = {}
  L18_1.herovikings_atk3_buffs = L19_1
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_buff
  L21_1 = L0_1
  L19_1(L20_1, L21_1)
  L19_1 = override_method
  L20_1 = L18_1.preload_resources
  L21_1 = L6_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.preload_resources = L19_1
  L19_1 = override_method
  L20_1 = L18_1.take_effect_on
  L21_1 = L15_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_on = L19_1
end
