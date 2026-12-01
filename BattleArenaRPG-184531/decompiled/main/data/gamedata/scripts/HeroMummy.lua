local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = "HeroMummySnow"
L2_1 = {}
L3_1 = {}
L3_1.anim_sp3 = "animation_HeroMummy_Sp3"
L2_1.HeroMummy = L3_1
L3_1 = {}
L3_1.anim_sp3 = "animation_HeroMummy_Sp3"
L2_1.HeroMummy_rare_1 = L3_1
L3_1 = {}
L3_1.anim_sp3 = "animation_HeroMummy_Sp3_Snow"
L2_1.HeroMummySnow = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = hero
  L3_2 = L3_2.skills
  L3_2 = L3_2.HeroMummy_atk3
  if L3_2 then
    L4_2 = L3_2.def
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2
    L7_2 = {}
    L8_2 = L2_1[L2_2]
    L8_2 = L8_2.anim_sp3
    L7_2.tile_art = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.skills
  L2_2 = L2_2.HeroMummy_ult
  L3_2 = L2_2.count
  if L3_2 then
    L3_2 = L2_2.count
    if L3_2 <= 3 then
      L3_2 = 390
      L4_2 = L2_2.def
      L4_2 = L4_2.script_args
      L4_2 = L4_2[1]
      L5_2 = common
      L5_2 = L5_2.wraptable
      L6_2 = Defs
      L6_2 = L6_2.buffs
      L6_2 = L6_2.by_id
      L6_2 = L6_2[L3_2]
      L7_2 = {}
      L7_2.PHYSICAL_ARMOR = L4_2
      L5_2 = L5_2(L6_2, L7_2)
      L7_2 = A1_2
      L6_2 = A1_2.add_buff
      L8_2 = L5_2
      L9_2 = A0_2
      L6_2(L7_2, L8_2, L9_2)
      L6_2 = L2_2.armor_increased
      if not L6_2 then
        L6_2 = common
        L6_2 = L6_2.wraptable
        L7_2 = Defs
        L7_2 = L7_2.buffs
        L7_2 = L7_2.by_id
        L7_2 = L7_2[L3_2]
        L8_2 = {}
        L9_2 = -L4_2
        L8_2.PHYSICAL_ARMOR = L9_2
        L6_2 = L6_2(L7_2, L8_2)
        L5_2 = L6_2
        L7_2 = A0_2
        L6_2 = A0_2.add_buff
        L8_2 = L5_2
        L9_2 = A0_2
        L6_2(L7_2, L8_2, L9_2)
        L2_2.armor_increased = true
      end
    end
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.skills
  L2_2 = L2_2.HeroMummy_pasv2
  L3_2 = A0_2.skills
  L3_2 = L3_2.HeroMummy_ult
  if L2_2 then
    L4_2 = L3_2.count
    if L4_2 then
      L4_2 = L3_2.count
      if L4_2 <= 3 then
        L4_2 = A1_2.def
        L4_2 = L4_2.role
        L5_2 = Constants
        L5_2 = L5_2.unit_role
        L5_2 = L5_2.tank
        if L4_2 == L5_2 then
          L5_2 = L2_2
          L4_2 = L2_2.take_effect_on
          L6_2 = A1_2
          L7_2 = A0_2
          L4_2(L5_2, L6_2, L7_2)
        end
      end
    end
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A2_2
    L4_2 = A2_2.take_damage
    L6_2 = A1_2.damage
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = A2_2
    L5_2 = A2_2.add_effect
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L8_2 = L8_2.hit
    L7_2.def = L8_2
    L5_2(L6_2, L7_2)
    if 0 < L4_2 then
      L5_2 = L4_1
      L6_2 = A1_2.caster
      L7_2 = A2_2
      L5_2(L6_2, L7_2)
    end
    L5_2 = L5_1
    L6_2 = A1_2.caster
    L7_2 = A2_2
    L5_2(L6_2, L7_2)
  end
  return L3_2
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L0_1.baseclass
  L3_2 = L3_2.update
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.time
  if not (L3_2 <= 0) then
    L3_2 = A1_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = A1_2.unit
      L3_2 = L3_2.ult_casting
      if L3_2 then
        goto lbl_22
      end
    end
  end
  A1_2.timer = 0
  L4_2 = A1_2
  L3_2 = A1_2.terminate
  L3_2(L4_2)
  do return end
  ::lbl_22::
  L3_2 = A1_2.timer
  L3_2 = L3_2 + A2_2
  A1_2.timer = L3_2
  L3_2 = A1_2.time
  L3_2 = L3_2 - A2_2
  A1_2.time = L3_2
  L3_2 = A1_2.timer
  L4_2 = A1_2.start_damage
  if L3_2 > L4_2 then
    L3_2 = A1_2.timer
    L4_2 = A1_2.end_damage
    if L3_2 < L4_2 then
      L3_2 = A1_2.step
      L3_2 = L3_2 + 30
      A1_2.step = L3_2
      L3_2 = {}
      L4_2 = A1_2.position
      L4_2 = L4_2[1]
      L5_2 = A1_2.step
      L6_2 = A1_2.direction
      L5_2 = L5_2 * L6_2
      L4_2 = L4_2 + L5_2
      L5_2 = A1_2.position
      L5_2 = L5_2[2]
      L3_2[1] = L4_2
      L3_2[2] = L5_2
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
  end
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.attack_counter
  L2_2 = L2_2 + 1
  A1_2.attack_counter = L2_2
  L2_2 = A1_2.unit
  L3_2 = A1_2.attack_counter
  if L3_2 == 1 then
    L4_2 = A1_2
    L3_2 = A1_2.on_attack_frame_select_target
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      return
    end
    L3_2 = A1_2.count
    if not L3_2 then
      L3_2 = 0
    end
    L3_2 = L3_2 + 1
    A1_2.count = L3_2
    L2_2.ult_casting = true
    L3_2 = common
    L3_2 = L3_2.copy
    L4_2 = L2_2.position
    L3_2 = L3_2(L4_2)
    L4_2 = {}
    L5_2 = Constants
    L5_2 = L5_2.damage_type
    L5_2 = L5_2.magic
    L4_2.damage_type = L5_2
    L4_2.field = "hp"
    L5_2 = A1_2.def
    L5_2 = L5_2.base_value
    L4_2.amount = L5_2
    L4_2.source = L2_2
    L5_2 = {}
    L6_2 = L2_2.opp_camp
    L5_2.affected_camp = L6_2
    L5_2.position = L3_2
    L5_2.effect_scale = 0.14
    L5_2.effect = "HeroMummy#animation_HeroMummy_Sp1"
    L5_2.time = 10
    L5_2.z = 1
    L6_2 = L2_2.direction
    if L6_2 == -1 then
      L5_2.reflection = true
    else
      L5_2.reflection = false
    end
    L6_2 = {}
    L6_2.caster = L2_2
    L7_2 = L2_2.direction
    L6_2.direction = L7_2
    L6_2.start_damage = 2
    L6_2.end_damage = 4.6666
    L6_2.aoe = 100
    L6_2.damage = L4_2
    L6_2.step = 0
    L7_2 = {}
    L6_2.skillult_affected_units = L7_2
    L7_2 = L0_1.create
    L8_2 = L2_2
    L9_2 = L5_2
    L10_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = override_method
    L9_2 = L7_2.update
    L10_2 = L7_1
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.update = L8_2
    L8_2 = override_method
    L9_2 = L7_2.take_effect_on
    L10_2 = L6_1
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.take_effect_on = L8_2
    L8_2 = L2_2.battle
    L9_2 = L8_2
    L8_2 = L8_2.add_area
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    L9_2 = L2_2
    L8_2 = L2_2.set_mp
    L10_2 = L2_2.mp
    L11_2 = A1_2.def
    L11_2 = L11_2.gain_mp
    L12_2 = L2_2.battle
    L12_2 = L12_2.mp_bonus
    L11_2 = L11_2 * L12_2
    L10_2 = L10_2 + L11_2
    L8_2(L9_2, L10_2)
  else
    L4_2 = A1_2
    L3_2 = A1_2.reset_unit_manually_casting
    L3_2(L4_2)
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.armor_increased = nil
  L2_2 = A1_2.unit
  L2_2.ult_casting = nil
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.unit
  L3_2 = L2_2.battle
  L3_2 = L3_2.delegate
  if L3_2 then
    L3_2 = L2_2.battle
    L3_2 = L3_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.shake_camera_y
    L5_2 = 2
    L6_2 = 0.05
    L7_2 = 6
    L3_2(L4_2, L5_2, L6_2, L7_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
  return
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2.skills
  L2_2 = L2_2.HeroMummy_pasv
  if A1_2 <= 0 then
    return
  end
  L3_2 = L2_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L3_2 = L3_2 / 100
  L3_2 = L3_2 * A1_2
  L4_2 = L2_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[2]
  L4_2 = L4_2 / 100
  L4_2 = L4_2 * L3_2
  if A1_2 < L3_2 then
    L3_2 = A1_2
  end
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.heal_plus
  L7_2 = A0_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.foreach_alive_unit
  L9_2 = A0_2.self_camp
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
  for L10_2 in L7_2, L8_2, L9_2 do
    L11_2 = L10_2.config
    L11_2 = L11_2.is_summoned
    if not L11_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L5_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  L7_2 = ipairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L4_2 or L12_2
    if L11_2 ~= A0_2 or not L4_2 then
      L12_2 = L3_2 - L4_2
      L13_2 = #L5_2
      L12_2 = L12_2 / L13_2
    end
    L14_2 = L11_2
    L13_2 = L11_2.take_heal
    L15_2 = L12_2
    L16_2 = "hp"
    L17_2 = A0_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
    L14_2 = L11_2
    L13_2 = L11_2.add_effect
    L15_2 = {}
    L15_2.def = L6_2
    L13_2(L14_2, L15_2)
  end
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.is_alive
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A1_2.def
    L2_2 = L2_2.HEALTH_SUPPLY
    L3_2 = A1_2.def
    L3_2 = L3_2.time
    L2_2 = L2_2 * L3_2
    L3_2 = L11_1
    L4_2 = A1_2.unit
    L5_2 = -L2_2
    L3_2(L4_2, L5_2)
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = A2_2.HEALTH_SUPPLY
    if not L4_2 then
      L4_2 = A2_2.def
      L4_2 = L4_2.HEALTH_SUPPLY
    end
    if L4_2 and L4_2 < 0 then
      L5_2 = ipairs
      L6_2 = A1_2.buff_list
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = A2_2.id
        if not L10_2 then
          L10_2 = A2_2.def
          L10_2 = L10_2.id
        end
        L11_2 = L9_2.def
        L11_2 = L11_2.id
        if L11_2 == L10_2 then
          L11_2 = override_method
          L12_2 = L9_2.on_removed
          L13_2 = L12_1
          L11_2 = L11_2(L12_2, L13_2)
          L9_2.on_removed = L11_2
        end
      end
    end
    L5_2 = true
    return L5_2
  end
end

function L14_1(A0_2, A1_2, A2_2)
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
  L6_2 = L2_1[L3_2]
  L6_2 = L6_2.anim_sp3
  L4_2(L5_2, L6_2)
end

L15_1 = hero
L16_1 = override_method
L17_1 = hero
L17_1 = L17_1.reset
L18_1 = L3_1
L16_1 = L16_1(L17_1, L18_1)
L15_1.reset = L16_1
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroMummy_ult
L17_1 = L15_1
L16_1 = L15_1.register_additional_buff
L18_1 = 390
L16_1(L17_1, L18_1)
L17_1 = L15_1
L16_1 = L15_1.register_additional_effect
L18_1 = Defs
L18_1 = L18_1.effects
L18_1 = L18_1.by_name
L18_1 = L18_1.HeroMummy_Sp1
L16_1(L17_1, L18_1)
L16_1 = override_method
L17_1 = L15_1.on_attack_frame
L18_1 = L8_1
L16_1 = L16_1(L17_1, L18_1)
L15_1.on_attack_frame = L16_1
L16_1 = override_method
L17_1 = L15_1.finish
L18_1 = L9_1
L16_1 = L16_1(L17_1, L18_1)
L15_1.finish = L16_1
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroMummy_atk2
if L16_1 then
  L17_1 = override_method
  L18_1 = L16_1.do_attack
  L19_1 = L10_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.do_attack = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroMummy_pasv
if L17_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L20_1 = L20_1.heal_plus
  L18_1(L19_1, L20_1)
  L18_1 = hero
  L19_1 = override_method
  L20_1 = hero
  L20_1 = L20_1.add_buff
  L21_1 = L13_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.add_buff = L19_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroMummy_atk3
if L18_1 then
  L19_1 = override_method
  L20_1 = L18_1.preload_resources
  L21_1 = L14_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.preload_resources = L19_1
end
