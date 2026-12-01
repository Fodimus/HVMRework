local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.atk_explosion = "HeroMei_atk_explosion"
L3_1.sp1_explosion = "HeroMei_Sp1_explosion"
L3_1.sp2_explosion = "HeroMei_Sp2_explosion"
L3_1.sp3_explosion = "HeroMei_Sp3_explosion"
L3_1.sp3_laser = "animation_HeroMei_Sp3_laser"
L2_1.HeroMei = L3_1
L3_1 = {}
L3_1.atk_explosion = "HeroMei_atk_explosion"
L3_1.sp1_explosion = "HeroMei_Sp1_explosion"
L3_1.sp2_explosion = "HeroMei_Sp2_explosion"
L3_1.sp3_explosion = "HeroMei_Sp3_explosion"
L3_1.sp3_laser = "animation_HeroMei_Sp3_laser"
L2_1.HeroMei_rare_1 = L3_1
L3_1 = {}
L3_1.atk_explosion = "HeroMei_atk_explosion"
L3_1.sp1_explosion = "HeroMei_Sp1_explosion"
L3_1.sp2_explosion = "HeroMei_Sp2_explosion"
L3_1.sp3_explosion = "HeroMei_Sp3_explosion"
L3_1.sp3_laser = "animation_HeroMei_Sp3_laser"
L2_1.HeroMei_epic_1 = L3_1
L3_1 = {}
L3_1.atk_explosion = "HeroMei_epic_2_atk_explosion"
L3_1.sp1_explosion = "HeroMei_epic_2_Sp1_explosion"
L3_1.sp2_explosion = "HeroMei_epic_2_Sp2_explosion"
L3_1.sp3_explosion = "HeroMei_epic_2_Sp3_explosion"
L3_1.sp3_laser = "animation_HeroMei_epic_2_Sp3_laser"
L2_1.HeroMei_epic_2 = L3_1
L3_1 = {}
L3_1.atk_explosion = "HeroMei_epic_2_atk_explosion"
L3_1.sp1_explosion = "HeroMei_epic_2_Sp1_explosion"
L3_1.sp2_explosion = "HeroMei_epic_2_Sp2_explosion"
L3_1.sp3_explosion = "HeroMei_epic_2_Sp3_explosion"
L3_1.sp3_laser = "animation_HeroMei_epic_2_Sp3_laser"
L2_1.HeroMei_epic_3 = L3_1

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
  L5_2 = L5_2.sp3_laser
  L3_2(L4_2, L5_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.HeroMei_ult
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroMei_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroMei_atk2
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroMei_atk3
  L6_2 = L3_2.def
  L7_2 = common
  L7_2 = L7_2.wraptable
  L8_2 = L6_2
  L9_2 = {}
  L10_2 = Defs
  L10_2 = L10_2.effects
  L10_2 = L10_2.by_name
  L11_2 = A1_2.def
  L11_2 = L11_2.skelet
  L11_2 = L2_1[L11_2]
  L11_2 = L11_2.atk_explosion
  L10_2 = L10_2[L11_2]
  L9_2.impact_effect = L10_2
  L7_2 = L7_2(L8_2, L9_2)
  L3_2.def = L7_2
  if L2_2 then
    L7_2 = L2_2.def
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = L7_2
    L10_2 = {}
    L11_2 = Defs
    L11_2 = L11_2.effects
    L11_2 = L11_2.by_name
    L12_2 = A1_2.def
    L12_2 = L12_2.skelet
    L12_2 = L2_1[L12_2]
    L12_2 = L12_2.sp1_explosion
    L11_2 = L11_2[L12_2]
    L10_2.point_effect = L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L2_2.def = L8_2
  end
  if L4_2 then
    L7_2 = L4_2.def
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = L7_2
    L10_2 = {}
    L11_2 = Defs
    L11_2 = L11_2.effects
    L11_2 = L11_2.by_name
    L12_2 = A1_2.def
    L12_2 = L12_2.skelet
    L12_2 = L2_1[L12_2]
    L12_2 = L12_2.sp2_explosion
    L11_2 = L11_2[L12_2]
    L10_2.point_effect = L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L4_2.def = L8_2
  end
  if L5_2 then
    L7_2 = L5_2.def
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = L7_2
    L10_2 = {}
    L11_2 = A1_2.def
    L11_2 = L11_2.skelet
    L11_2 = L2_1[L11_2]
    L11_2 = L11_2.sp3_laser
    L10_2.chain_effect = L11_2
    L11_2 = Defs
    L11_2 = L11_2.effects
    L11_2 = L11_2.by_name
    L12_2 = A1_2.def
    L12_2 = L12_2.skelet
    L12_2 = L2_1[L12_2]
    L12_2 = L12_2.sp3_explosion
    L11_2 = L11_2[L12_2]
    L10_2.impact_effect = L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L5_2.def = L8_2
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.unit
  L3_2 = A1_2.attack_counter
  if L3_2 then
    L3_2 = A1_2.attack_counter
    if L3_2 == 0 then
      L4_2 = L2_2
      L3_2 = L2_2.get_jump_borders
      L3_2 = L3_2(L4_2)
      L4_2 = L2_2.direction
      if L4_2 == 1 then
        L4_2 = L3_2.maxX
        L5_2 = L2_2.position
        L5_2 = L5_2[1]
        L4_2 = L4_2 - L5_2
        L5_2 = A1_2.def
        L5_2 = L5_2.x_shift
        L4_2 = L4_2 - L5_2
        if L4_2 then
          goto lbl_29
        end
      end
      L4_2 = L2_2.position
      L4_2 = L4_2[1]
      L5_2 = L3_2.minX
      L4_2 = L4_2 - L5_2
      L5_2 = A1_2.def
      L5_2 = L5_2.x_shift
      L4_2 = L4_2 + L5_2
      ::lbl_29::
      L5_2 = L2_2.direction
      if L5_2 == 1 then
        L5_2 = L3_2.maxY
        L6_2 = L2_2.position
        L6_2 = L6_2[2]
        L5_2 = L5_2 - L6_2
        if L5_2 then
          goto lbl_42
        end
      end
      L5_2 = L2_2.position
      L5_2 = L5_2[2]
      L6_2 = L3_2.minY
      L5_2 = L5_2 - L6_2
      ::lbl_42::
      L6_2 = 1.2
      L7_2 = L4_2 / L6_2
      L8_2 = L5_2 / L6_2
      L9_2 = {}
      L10_2 = L2_2.direction
      L10_2 = L10_2 * L7_2
      L11_2 = L2_2.direction
      L11_2 = L11_2 * L8_2
      L9_2[1] = L10_2
      L9_2[2] = L11_2
      L2_2.walk_velocity = L9_2
      L9_2 = {}
      L10_2 = L2_2.position
      L10_2 = L10_2[1]
      L11_2 = L2_2.position
      L11_2 = L11_2[2]
      L9_2[1] = L10_2
      L9_2[2] = L11_2
      L2_2.origin_position = L9_2
      L10_2 = L2_2
      L9_2 = L2_2.update_velocity
      L9_2(L10_2)
      L9_2 = Defs
      L9_2 = L9_2.buffs
      L9_2 = L9_2.by_id
      L10_2 = L0_1
      L9_2 = L9_2[L10_2]
      L10_2 = L1_1.create
      L11_2 = L9_2
      L12_2 = L2_2
      L13_2 = L2_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L12_2 = L2_2
      L11_2 = L2_2.add_buff
      L13_2 = L10_2
      L14_2 = L2_2
      L11_2(L12_2, L13_2, L14_2)
      L11_2 = A1_2.attack_counter
      L11_2 = L11_2 + 1
      A1_2.attack_counter = L11_2
  end
  else
    L3_2 = A1_2.attack_counter
    if L3_2 then
      L3_2 = A1_2.attack_counter
      if L3_2 == 12 then
        L3_2 = {}
        L4_2 = 0
        L5_2 = 0
        L3_2[1] = L4_2
        L3_2[2] = L5_2
        L2_2.walk_velocity = L3_2
        L3_2 = L2_2.origin_position
        if L3_2 then
          L3_2 = {}
          L4_2 = L2_2.origin_position
          L4_2 = L4_2[1]
          L5_2 = L2_2.origin_position
          L5_2 = L5_2[2]
          L3_2[1] = L4_2
          L3_2[2] = L5_2
          L2_2.position = L3_2
        end
    end
    else
      L3_2 = A0_2
      L4_2 = A1_2
      L3_2(L4_2)
    end
  end
end

function L6_1(A0_2, A1_2)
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

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.unit
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L5_2 = L2_2
  L4_2 = L2_2.remove_buff_by_id
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2 - 2
  return L2_2
end

L9_1 = hero
L10_1 = override_method
L11_1 = hero
L11_1 = L11_1.reset
L12_1 = L4_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.reset = L10_1
L9_1 = hero
L10_1 = L9_1
L9_1 = L9_1.register_additional_effect
L11_1 = Defs
L11_1 = L11_1.effects
L11_1 = L11_1.by_name
L11_1 = L11_1.HeroMei_epic_2_atk_explosion
L9_1(L10_1, L11_1)
L9_1 = hero
L10_1 = L9_1
L9_1 = L9_1.register_additional_effect
L11_1 = Defs
L11_1 = L11_1.effects
L11_1 = L11_1.by_name
L11_1 = L11_1.HeroMei_epic_2_Sp1_explosion
L9_1(L10_1, L11_1)
L9_1 = hero
L10_1 = L9_1
L9_1 = L9_1.register_additional_effect
L11_1 = Defs
L11_1 = L11_1.effects
L11_1 = L11_1.by_name
L11_1 = L11_1.HeroMei_epic_2_Sp2_explosion
L9_1(L10_1, L11_1)
L9_1 = hero
L10_1 = L9_1
L9_1 = L9_1.register_additional_effect
L11_1 = Defs
L11_1 = L11_1.effects
L11_1 = L11_1.by_name
L11_1 = L11_1.HeroMei_epic_2_Sp3_explosion
L9_1(L10_1, L11_1)
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroMei_atk2
if L9_1 then
  L11_1 = L9_1
  L10_1 = L9_1.register_additional_buff
  L12_1 = L0_1
  L10_1(L11_1, L12_1)
  L10_1 = override_method
  L11_1 = L9_1.on_attack_frame
  L12_1 = L5_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.on_attack_frame = L10_1
  L10_1 = override_method
  L11_1 = L9_1.interrupt
  L12_1 = L7_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.interrupt = L10_1
  L10_1 = override_method
  L11_1 = L9_1.calc_events_multiplier
  L12_1 = L8_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.calc_events_multiplier = L10_1
  L10_1 = override_method
  L11_1 = L9_1.finish
  L12_1 = L6_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.finish = L10_1
end
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroMei_atk3
if L10_1 then
  L11_1 = override_method
  L12_1 = L10_1.preload_resources
  L13_1 = L3_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.preload_resources = L11_1
end
