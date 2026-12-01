local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = 617
L1_1 = 618
L2_1 = 5019
L3_1 = require
L4_1 = "model.battle.buffs.defend"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.area"
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = {}
L6_1.atk_axe = "animation_HeroHogRider_atk_bullet"
L5_1.HeroHogRider = L6_1
L6_1 = {}
L6_1.atk_axe = "animation_HeroHogRider_epic_1_atk_bullet"
L5_1.HeroHogRider_epic_1 = L6_1
L6_1 = {}
L6_1.atk_axe = "animation_HeroHogRider_epic_2_atk_bullet"
L5_1.HeroHogRider_epic_2 = L6_1
L6_1 = {}
L6_1.atk_axe = "animation_HeroHogRider_epic_3_atk_bullet"
L5_1.HeroHogRider_epic_3 = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroHogRider_atk
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = L5_1[L2_2]
    L7_2 = L7_2.atk_axe
    L6_2.tile_art = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A2_2.self_camp
    L5_2 = A1_2.caster
    L5_2 = L5_2.opp_camp
    if L4_2 == L5_2 then
      L5_2 = A2_2
      L4_2 = A2_2.take_damage
      L6_2 = A1_2.damage
      L4_2(L5_2, L6_2)
      L4_2 = L0_1
      L5_2 = A1_2.armor_strip
      L6_2 = common
      L6_2 = L6_2.wraptable
      L7_2 = Defs
      L7_2 = L7_2.buffs
      L7_2 = L7_2.by_id
      L7_2 = L7_2[L4_2]
      L8_2 = {}
      L9_2 = -L5_2
      L8_2.PHYSICAL_ARMOR = L9_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = Buff
      L7_2 = L7_2.create
      L8_2 = L6_2
      L9_2 = A2_2
      L10_2 = A1_2.caster
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L9_2 = A2_2
      L8_2 = A2_2.add_buff
      L10_2 = L7_2
      L11_2 = A1_2.caster
      L8_2(L9_2, L10_2, L11_2)
      L9_2 = A2_2
      L8_2 = A2_2.add_effect
      L10_2 = {}
      L11_2 = Defs
      L11_2 = L11_2.effects
      L11_2 = L11_2.by_name
      L11_2 = L11_2.Flame_hit
      L10_2.def = L11_2
      L8_2(L9_2, L10_2)
    else
      L4_2 = L1_1
      L5_2 = A1_2.armor_gain
      L6_2 = A1_2.mresist
      L7_2 = nil
      if L6_2 then
        L8_2 = common
        L8_2 = L8_2.wraptable
        L9_2 = Defs
        L9_2 = L9_2.buffs
        L9_2 = L9_2.by_id
        L9_2 = L9_2[L4_2]
        L10_2 = {}
        L10_2.MAGIC_RESISTANCE = L6_2
        L10_2.PHYSICAL_ARMOR = L5_2
        L8_2 = L8_2(L9_2, L10_2)
        L7_2 = L8_2
      else
        L8_2 = common
        L8_2 = L8_2.wraptable
        L9_2 = Defs
        L9_2 = L9_2.buffs
        L9_2 = L9_2.by_id
        L9_2 = L9_2[L4_2]
        L10_2 = {}
        L10_2.PHYSICAL_ARMOR = L5_2
        L8_2 = L8_2(L9_2, L10_2)
        L7_2 = L8_2
      end
      L8_2 = Buff
      L8_2 = L8_2.create
      L9_2 = L7_2
      L10_2 = A2_2
      L11_2 = A1_2.caster
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      L10_2 = A2_2
      L9_2 = A2_2.add_buff
      L11_2 = L8_2
      L12_2 = A1_2.caster
      L9_2(L10_2, L11_2, L12_2)
    end
  end
  return L3_2
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L4_1.baseclass
  L3_2 = L3_2.update
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.step
  L3_2 = L3_2 + 70
  A1_2.step = L3_2
  L3_2 = {}
  L4_2 = A1_2.position
  L4_2 = L4_2[1]
  L5_2 = A1_2.step
  L6_2 = A1_2.direction
  L5_2 = L5_2 * L6_2
  L4_2 = L4_2 - L5_2
  L5_2 = A1_2.position
  L5_2 = L5_2[2]
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = A1_2.time
  if not (L4_2 <= 0) then
    L4_2 = A1_2.reflection
    if not L4_2 then
      L4_2 = L3_2[1]
      L5_2 = A1_2.end_x
      if L4_2 > L5_2 then
        goto lbl_41
      end
    end
    L4_2 = A1_2.reflection
    if L4_2 then
      L4_2 = L3_2[1]
      L5_2 = A1_2.end_x
      if L4_2 < L5_2 then
        goto lbl_41
      end
    end
    L4_2 = A1_2.unit
    L5_2 = L4_2
    L4_2 = L4_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_44
    end
  end
  ::lbl_41::
  L5_2 = A1_2
  L4_2 = A1_2.terminate
  L4_2(L5_2)
  do return end
  ::lbl_44::
  L4_2 = A1_2.unit
  L4_2 = L4_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L6_2 = A1_2.affect_camp
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = A1_2.skillult_affected_units
    L9_2 = L8_2[L7_2]
    if not L9_2 then
      L9_2 = Engine
      L9_2 = L9_2.calc_distance_sq
      L10_2 = L7_2.position
      L11_2 = L3_2
      L9_2 = L9_2(L10_2, L11_2)
      L9_2 = L9_2 ^ 0.5
      L10_2 = A1_2.aoe
      if L9_2 < L10_2 then
        L8_2[L7_2] = true
        L11_2 = A1_2
        L10_2 = A1_2.take_effect_on
        L12_2 = L7_2
        L10_2(L11_2, L12_2)
      end
    end
  end
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A1_2.unit
  L5_2 = L4_2.position
  L5_2 = L5_2[1]
  L6_2 = L4_2.direction
  L7_2 = L4_2.battle
  L7_2 = L7_2.stage_rect
  L7_2 = L7_2.maxX
  L6_2 = L6_2 * L7_2
  L5_2 = L5_2 + L6_2
  L6_2 = L4_2.position
  L6_2 = L6_2[2]
  L7_2 = {}
  L8_2 = L5_2
  L9_2 = L6_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L8_2 = L4_2.position
  L8_2 = L8_2[1]
  L9_2 = L4_2.skills
  L9_2 = L9_2.HeroHogRider_pasv2
  L10_2 = A1_2.def
  L10_2 = L10_2.base_value
  L11_2 = A1_2.def
  L11_2 = L11_2.script_args
  L11_2 = L11_2[1]
  L12_2 = L11_2
  L13_2 = nil
  if L9_2 then
    L14_2 = L9_2.def
    L14_2 = L14_2.base_value
    L10_2 = L10_2 + L14_2
    L14_2 = L9_2.def
    L14_2 = L14_2.script_args
    L14_2 = L14_2[1]
    L12_2 = L12_2 + L14_2
    L14_2 = L9_2.def
    L14_2 = L14_2.script_args
    L13_2 = L14_2[2]
  end
  L14_2 = {}
  L15_2 = Constants
  L15_2 = L15_2.damage_type
  L15_2 = L15_2.phisical
  L14_2.damage_type = L15_2
  L14_2.field = "hp"
  L14_2.amount = L10_2
  L14_2.source = L4_2
  L15_2 = {}
  L16_2 = A1_2.def
  L16_2 = L16_2.affected_camp
  L15_2.affected_camp = L16_2
  L15_2.position = L7_2
  L15_2.time = 10
  L15_2.z = 1
  L16_2 = L4_2.direction
  L16_2 = L16_2 == 1
  L15_2.reflection = L16_2
  L16_2 = {}
  L16_2.caster = L4_2
  L17_2 = L4_2.direction
  L16_2.direction = L17_2
  L16_2.armor_strip = L11_2
  L16_2.armor_gain = L12_2
  L16_2.mresist = L13_2
  L16_2.end_x = L8_2
  L16_2.aoe = 75
  L16_2.damage = L14_2
  L16_2.step = 0
  L17_2 = {}
  L16_2.skillult_affected_units = L17_2
  L17_2 = L4_1.create
  L18_2 = L4_2
  L19_2 = L15_2
  L20_2 = L16_2
  L17_2 = L17_2(L18_2, L19_2, L20_2)
  L18_2 = override_method
  L19_2 = L17_2.update
  L20_2 = L8_1
  L18_2 = L18_2(L19_2, L20_2)
  L17_2.update = L18_2
  L18_2 = override_method
  L19_2 = L17_2.take_effect_on
  L20_2 = L7_1
  L18_2 = L18_2(L19_2, L20_2)
  L17_2.take_effect_on = L18_2
  L18_2 = L4_2.battle
  L19_2 = L18_2
  L18_2 = L18_2.add_area
  L20_2 = L17_2
  L18_2(L19_2, L20_2)
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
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

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L5_2 = A1_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    L6_2 = 1.5
    L7_2 = L5_2 / L6_2
    L8_2 = {}
    L9_2 = L4_2.direction
    L9_2 = L9_2 * L7_2
    L10_2 = 0
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L4_2.walk_velocity = L8_2
    L9_2 = L4_2
    L8_2 = L4_2.update_velocity
    L8_2(L9_2)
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
    end
  end
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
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
          L13_2 = A1_2
          L12_2 = A1_2.take_effect_on
          L14_2 = L10_2
          L15_2 = L4_2
          L12_2(L13_2, L14_2, L15_2)
          L12_2 = A1_2.affected_targets
          L12_2[L10_2] = true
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

function L13_1(A0_2, A1_2)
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

function L14_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L15_1(A0_2, A1_2, A2_2)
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
  L6_2 = L6_2.atk_axe
  L4_2(L5_2, L6_2)
end

L16_1 = hero
L17_1 = override_method
L18_1 = hero
L18_1 = L18_1.reset
L19_1 = L6_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.reset = L17_1
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroHogRider_atk
if L16_1 then
  L17_1 = override_method
  L18_1 = L16_1.preload_resources
  L19_1 = L15_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.preload_resources = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroHogRider_ult
if L17_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_buff
  L20_1 = L0_1
  L18_1(L19_1, L20_1)
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_buff
  L20_1 = L1_1
  L18_1(L19_1, L20_1)
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L20_1 = L20_1.Flame_hit
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L17_1.take_effect_at
  L20_1 = L9_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_at = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroHogRider_atk3
if L18_1 then
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_buff
  L21_1 = L2_1
  L19_1(L20_1, L21_1)
  L19_1 = override_method
  L20_1 = L18_1.start
  L21_1 = L10_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.start = L19_1
  L19_1 = override_method
  L20_1 = L18_1.update
  L21_1 = L12_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.update = L19_1
  L19_1 = override_method
  L20_1 = L18_1.take_effect_at
  L21_1 = L11_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_at = L19_1
  L19_1 = override_method
  L20_1 = L18_1.calc_events_multiplier
  L21_1 = L14_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.calc_events_multiplier = L19_1
  L19_1 = override_method
  L20_1 = L18_1.finish
  L21_1 = L13_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.finish = L19_1
end
