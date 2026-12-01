local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.abilities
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

function L2_1(A0_2, A1_2, A2_2)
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
      L5_2 = L1_1
      L6_2 = A1_2.caster
      L7_2 = A2_2
      L5_2(L6_2, L7_2)
    end
  end
  return L3_2
end

function L3_1(A0_2, A1_2, A2_2)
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
      goto lbl_18
    end
  end
  A1_2.timer = 0
  L4_2 = A1_2
  L3_2 = A1_2.terminate
  L3_2(L4_2)
  do return end
  ::lbl_18::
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

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.attack_counter
  L2_2 = L2_2 + 1
  A1_2.attack_counter = L2_2
  L2_2 = A1_2.unit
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
  L10_2 = L3_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.update = L8_2
  L8_2 = override_method
  L9_2 = L7_2.take_effect_on
  L10_2 = L2_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.take_effect_on = L8_2
  L8_2 = L2_2.battle
  L9_2 = L8_2
  L8_2 = L8_2.add_area
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.armor_increased = nil
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = {}
  A1_2.phase_list = L3_2
  L3_2 = A2_2 or L3_2
  if not A2_2 then
    L3_2 = A1_2.unit
    L3_2 = L3_2.def
    L3_2 = L3_2.skelet
  end
  L4_2 = "ability"
  L5_2 = {}
  L5_2.action_name = L4_2
  L6_2 = Defs
  L7_2 = L6_2
  L6_2 = L6_2.get_animations_info
  L8_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  L6_2 = L6_2.anim
  L6_2 = L6_2[L4_2]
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
      L14_2 = L14_2 - 0.5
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
  else
    L7_2 = log
    L7_2 = L7_2.debug
    L8_2 = "not found animation info for "
    L9_2 = L3_2
    L10_2 = "#"
    L11_2 = L4_2
    L12_2 = " for skill "
    L13_2 = A1_2.def
    L13_2 = L13_2.id
    L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2
    L7_2(L8_2)
  end
end

L7_1 = ability
L8_1 = L7_1
L7_1 = L7_1.register_additional_buff
L9_1 = 390
L7_1(L8_1, L9_1)
L7_1 = ability
L8_1 = L7_1
L7_1 = L7_1.register_additional_effect
L9_1 = Defs
L9_1 = L9_1.effects
L9_1 = L9_1.by_name
L9_1 = L9_1.HeroMummy_Sp1
L7_1(L8_1, L9_1)
L7_1 = ability
L8_1 = override_method
L9_1 = ability
L9_1 = L9_1.on_attack_frame
L10_1 = L4_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.on_attack_frame = L8_1
L7_1 = ability
L8_1 = override_method
L9_1 = ability
L9_1 = L9_1.finish
L10_1 = L5_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.finish = L8_1
L7_1 = ability
L8_1 = override_method
L9_1 = ability
L9_1 = L9_1.build_phase_list
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.build_phase_list = L8_1
