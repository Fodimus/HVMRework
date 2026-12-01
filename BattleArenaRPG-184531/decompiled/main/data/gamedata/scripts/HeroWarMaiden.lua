local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.axe = "animation_HeroWarMaiden_atk_bullet"
L3_1.sword = "HeroWarMaiden_atk2_sword"
L2_1.HeroWarMaiden = L3_1
L3_1 = {}
L3_1.axe = "animation_HeroWarMaiden_rare1_atk_bullet"
L3_1.sword = "HeroWarMaiden_rare1_atk2_sword"
L2_1.HeroWarMaiden_rare_1 = L3_1
L3_1 = {}
L3_1.axe = "animation_HeroWarMaiden_epic1_atk_bullet"
L3_1.sword = "HeroWarMaiden_atk2_sword"
L2_1.HeroWarMaiden_epic_1 = L3_1
L3_1 = {}
L3_1.axe = "animation_HeroWarMaiden_epic2_atk_bullet"
L3_1.sword = "HeroWarMaiden_epic2_atk2_sword"
L2_1.HeroWarMaiden_epic_2 = L3_1
L3_1 = {}
L3_1.axe = "animation_HeroWarMaiden_epic3_atk_bullet"
L3_1.sword = "HeroWarMaiden_epic3_atk2_sword"
L2_1.HeroWarMaiden_epic_3 = L3_1

function L3_1(A0_2, A1_2, A2_2)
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
  L5_2 = L2_1[L5_2]
  L5_2 = L5_2.axe
  L3_2(L4_2, L5_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroWarMaiden_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroWarMaiden_atk2
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = L2_1[L2_2]
    L8_2 = L8_2.axe
    L7_2.tile_art = L8_2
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
    L9_2 = L2_1[L2_2]
    L9_2 = L9_2.sword
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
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

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.extra_power
  if L6_2 then
    L6_2 = A1_2.extra_power
    L4_2 = L4_2 + L6_2
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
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

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 and L4_2 then
    L5_2 = A1_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    L7_2 = A1_2
    L6_2 = A1_2.check_level
    L8_2 = A2_2
    L9_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    if L6_2 then
      L7_2 = A2_2
      L6_2 = A2_2.hurt
      L6_2(L7_2)
      L6_2 = A1_2.affected_enemies
      if not L6_2 then
        L6_2 = 0
      end
      L6_2 = L6_2 + 1
      A1_2.affected_enemies = L6_2
    end
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  A1_2.orig_target = nil
  L2_2 = A1_2.unit
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroWarMaiden_atk4
  if L2_2 then
    L3_2 = A1_2.affected_enemies
    if L3_2 then
      L3_2 = A1_2.affected_enemies
      if 1 < L3_2 then
        L3_2 = A1_2.count
        if L3_2 then
          L3_2 = A1_2.count
          L4_2 = L2_2.max_count
          if not (L3_2 <= L4_2) then
            goto lbl_51
          end
        end
        L3_2 = A1_2.buff_def
        L3_2 = L3_2.HEALTH_SUPPLY
        L4_2 = L2_2.def
        L4_2 = L4_2.script_args
        L4_2 = L4_2[3]
        L3_2 = L3_2 + L4_2
        L4_2 = common
        L4_2 = L4_2.wraptable
        L5_2 = A1_2.buff_def
        L6_2 = {}
        L6_2.HEALTH_SUPPLY = L3_2
        L4_2 = L4_2(L5_2, L6_2)
        A1_2.buff_def = L4_2
        L4_2 = A1_2.extra_power
        if not L4_2 then
          L4_2 = 0
        end
        L5_2 = A1_2.def
        L5_2 = L5_2.base_value
        L4_2 = L4_2 + L5_2
        A1_2.extra_power = L4_2
        L4_2 = A1_2.count
        if not L4_2 then
          L4_2 = 0
        end
        L4_2 = L4_2 + 1
        A1_2.count = L4_2
      end
    end
  end
  ::lbl_51::
  A1_2.affected_enemies = nil
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.caster
  L4_2 = L3_2
  L3_2 = L3_2.is_alive
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A1_2.caster
    L4_2 = L3_2
    L3_2 = L3_2.set_hp
    L5_2 = A1_2.caster
    L5_2 = L5_2.hp
    L6_2 = A1_2.def
    L6_2 = L6_2.HEALTH_SUPPLY
    L6_2 = L6_2 * A2_2
    L5_2 = L5_2 - L6_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.update
  L6_2 = L11_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.update = L4_2
  return L3_2
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 and L4_2 then
    L5_2 = A1_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    L7_2 = A2_2
    L6_2 = A2_2.take_damage
    L8_2 = {}
    L8_2.amount = L5_2
    L9_2 = Constants
    L9_2 = L9_2.damage_type
    L9_2 = L9_2.holy
    L8_2.damage_type = L9_2
    L8_2.field = "mp"
    L9_2 = A1_2.unit
    L8_2.source = L9_2
    L6_2(L7_2, L8_2)
  end
end

L14_1 = hero
L15_1 = override_method
L16_1 = hero
L16_1 = L16_1.reset
L17_1 = L4_1
L15_1 = L15_1(L16_1, L17_1)
L14_1.reset = L15_1
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroWarMaiden_ult
L16_1 = L14_1
L15_1 = L14_1.register_additional_buff
L17_1 = L0_1
L15_1(L16_1, L17_1)
L15_1 = override_method
L16_1 = L14_1.start
L17_1 = L5_1
L15_1 = L15_1(L16_1, L17_1)
L14_1.start = L15_1
L15_1 = override_method
L16_1 = L14_1.take_effect_at
L17_1 = L7_1
L15_1 = L15_1(L16_1, L17_1)
L14_1.take_effect_at = L15_1
L15_1 = override_method
L16_1 = L14_1.take_effect_on
L17_1 = L8_1
L15_1 = L15_1(L16_1, L17_1)
L14_1.take_effect_on = L15_1
L15_1 = override_method
L16_1 = L14_1.finish
L17_1 = L9_1
L15_1 = L15_1(L16_1, L17_1)
L14_1.finish = L15_1
L15_1 = override_method
L16_1 = L14_1.calc_events_multiplier
L17_1 = L10_1
L15_1 = L15_1(L16_1, L17_1)
L14_1.calc_events_multiplier = L15_1
L15_1 = override_method
L16_1 = L14_1.create_buff
L17_1 = L12_1
L15_1 = L15_1(L16_1, L17_1)
L14_1.create_buff = L15_1
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroWarMaiden_atk
if L15_1 then
  L16_1 = override_method
  L17_1 = L15_1.preload_resources
  L18_1 = L3_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.preload_resources = L16_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroWarMaiden_atk2
if L16_1 then
  L17_1 = override_method
  L18_1 = L16_1.take_effect_on
  L19_1 = L13_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_on = L17_1
  L17_1 = hero
  L18_1 = L17_1
  L17_1 = L17_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L20_1 = hero
  L20_1 = L20_1.def
  L20_1 = L20_1.skelet
  L20_1 = L2_1[L20_1]
  L20_1 = L20_1.sword
  L19_1 = L19_1[L20_1]
  L17_1(L18_1, L19_1)
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroWarMaiden_atk4
if L17_1 then
  L18_1 = override_method
  L19_1 = L14_1.power
  L20_1 = L6_1
  L18_1 = L18_1(L19_1, L20_1)
  L14_1.power = L18_1
  L18_1 = L17_1.def
  L18_1 = L18_1.script_args
  L18_1 = L18_1[1]
  L17_1.max_count = L18_1
end
