local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = {}
L2_1 = {}
L2_1.sp1_card_b = "HeroSwindler_sp1_goal_b"
L2_1.sp1_card_y = "HeroSwindler_sp1_goal_y"
L2_1.atk_bullet = "animation_HeroSwindler_atk_bullet"
L2_1.hero_holo = "HeroSwindler_holo"
L1_1.HeroSwindler = L2_1
L2_1 = {}
L2_1.sp1_card_b = "HeroSwindler_epic_1_sp1_goal_b"
L2_1.sp1_card_y = "HeroSwindler_epic_1_sp1_goal_y"
L2_1.atk_bullet = "animation_HeroSwindler_atk_bullet"
L2_1.hero_holo = "HeroSwindler_epic_1_holo"
L1_1.HeroSwindler_epic_1 = L2_1
L2_1 = {}
L2_1.sp1_card_b = "HeroSwindler_epic_2_sp1_goal_b"
L2_1.sp1_card_y = "HeroSwindler_epic_2_sp1_goal_y"
L2_1.atk_bullet = "animation_HeroSwindler_epic_2_atk_bullet"
L2_1.hero_holo = "HeroSwindler_epic_2_holo"
L1_1.HeroSwindler_epic_2 = L2_1
L2_1 = {}
L2_1.sp1_card_b = "HeroSwindler_epic_3_sp1_goal_b"
L2_1.sp1_card_y = "HeroSwindler_epic_3_sp1_goal_y"
L2_1.atk_bullet = "animation_HeroSwindler_epic_3_atk_bullet"
L2_1.hero_holo = "HeroSwindler_epic_3_holo"
L1_1.HeroSwindler_epic_3 = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroSwindler_atk
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = L1_1[L2_2]
    L7_2 = L7_2.atk_bullet
    L6_2.tile_art = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroSwindler_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A1_2.attack_counter
  L2_2 = L2_2 + 1
  A1_2.attack_counter = L2_2
  L2_2 = A1_2.unit
  L3_2 = A1_2.attack_counter
  if L3_2 == 1 then
    L3_2 = L2_2.def
    L3_2 = L3_2.skelet
    L4_2 = {}
    A1_2.affected_units = L4_2
    L5_2 = L2_2
    L4_2 = L2_2.get_affected_camp
    L7_2 = A1_2
    L6_2 = A1_2.affected_camp
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L6_2(L7_2)
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    L5_2 = ipairs
    L6_2 = L4_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L2_2.battle
      L10_2 = L10_2.rand
      L11_2 = L10_2
      L10_2 = L10_2.random
      L12_2 = 1
      L13_2 = 100
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L10_2 = L10_2 % 2
      L10_2 = L10_2 == 0
      L11_2 = A1_2.affected_units
      L11_2[L9_2] = L10_2
      L11_2 = L2_2.battle
      L11_2 = L11_2.delegate
      if L11_2 then
        if L10_2 then
          L11_2 = L1_1[L3_2]
          L11_2 = L11_2.sp1_card_b
          if L11_2 then
            goto lbl_45
          end
        end
        L11_2 = L1_1[L3_2]
        L11_2 = L11_2.sp1_card_y
        ::lbl_45::
        L12_2 = L2_2.battle
        L12_2 = L12_2.delegate
        L13_2 = L12_2
        L12_2 = L12_2.add_effect
        L14_2 = {}
        L15_2 = Defs
        L15_2 = L15_2.effects
        L15_2 = L15_2.by_name
        L15_2 = L15_2[L11_2]
        L14_2.def = L15_2
        L15_2 = L9_2.position
        L14_2.origin = L15_2
        L15_2 = L2_2.direction
        L14_2.dir = L15_2
        L12_2(L13_2, L14_2)
      end
    end
    return
  end
  L3_2 = A1_2.unit
  L3_2 = L3_2.skills
  L3_2 = L3_2.HeroSwindler_pasv2
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  if L3_2 then
    L5_2 = L3_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    L4_2 = L4_2 + L5_2
  end
  L5_2 = pairs
  L6_2 = A1_2.affected_units
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    if L9_2 then
      L11_2 = L8_2
      L10_2 = L8_2.take_damage
      L12_2 = {}
      L12_2.amount = L4_2
      L13_2 = Constants
      L13_2 = L13_2.damage_type
      L13_2 = L13_2.holy
      L12_2.damage_type = L13_2
      L12_2.field = "hp"
      L12_2.source = L2_2
      L10_2(L11_2, L12_2)
    else
      L11_2 = A1_2
      L10_2 = A1_2.take_effect_on
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
    end
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.attack_counter
  if 1 < L6_2 then
    L6_2 = A1_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    L4_2 = L4_2 * L6_2
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.primed_holos
  L3_2 = L3_2[1]
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = A1_2.primed_holos
      L3_2 = #L3_2
      L4_2 = L3_2
      L5_2 = 1
      L6_2 = -1
      for L7_2 = L4_2, L5_2, L6_2 do
        L8_2 = A1_2.primed_holos
        L8_2 = L8_2[L7_2]
        L9_2 = L8_2.timer
        L9_2 = L9_2 - A2_2
        L8_2.timer = L9_2
        L9_2 = L8_2.timer
        if L9_2 <= 0 then
          L9_2 = L8_2.skill
          L10_2 = L9_2
          L9_2 = L9_2.take_effect_at
          L11_2 = L8_2.position
          L9_2(L10_2, L11_2)
          L9_2 = A1_2.primed_holos
          L9_2[L7_2] = nil
        end
      end
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L3_2 = L3_2.delegate
  if L3_2 then
    L3_2 = L2_2.battle
    L3_2 = L3_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.add_effect
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L7_2 = L2_2.def
    L7_2 = L7_2.skelet
    L7_2 = L1_1[L7_2]
    L7_2 = L7_2.hero_holo
    L6_2 = L6_2[L7_2]
    L5_2.def = L6_2
    L5_2.origin = A1_2
    L6_2 = L2_2.direction
    L5_2.dir = L6_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = L2_2.primed_holos
  L5_2 = {}
  L5_2.skill = A0_2
  L5_2.position = A1_2
  L5_2.timer = 0.9
  L3_2(L4_2, L5_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L3_2 = A1_2.target
  L3_2 = L3_2.position
  L3_2 = L3_2[1]
  L4_2 = A1_2.unit
  L4_2 = L4_2.direction
  L4_2 = 50 * L4_2
  L3_2 = L3_2 - L4_2
  L4_2 = A1_2.target
  L4_2 = L4_2.position
  L4_2 = L4_2[2]
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L3_2 = L7_1
  L4_2 = A1_2
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2.state
  L4_2 = Constants
  L4_2 = L4_2.unit_state
  L4_2 = L4_2.dying
  if L3_2 == L4_2 then
    L3_2 = A1_2.need_cast_pasv
    if L3_2 then
      L3_2 = A1_2.battle
      L3_2 = L3_2.rand
      L4_2 = nil
      L5_2 = A1_2.battle
      L5_2 = L5_2.stage_rect
      L5_2 = L5_2.maxX
      L6_2 = A1_2.skills
      L6_2 = L6_2.HeroSwindler_pasv
      L7_2 = 1
      L8_2 = 3
      L9_2 = 1
      for L10_2 = L7_2, L8_2, L9_2 do
        L11_2 = {}
        L13_2 = L3_2
        L12_2 = L3_2.random
        L14_2 = 100
        L15_2 = L5_2 - 100
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        L13_2 = A1_2.position
        L13_2 = L13_2[2]
        L11_2[1] = L12_2
        L11_2[2] = L13_2
        L4_2 = L11_2
        L11_2 = L7_1
        L12_2 = L6_2
        L13_2 = L4_2
        L11_2(L12_2, L13_2)
      end
      A1_2.need_cast_pasv = nil
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A1_2
  L2_2 = A1_2.check_alive_ally
  L2_2 = L2_2(L3_2)
  A1_2.need_cast_pasv = L2_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L11_1(A0_2, A1_2, A2_2)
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
  L6_2 = L1_1[L3_2]
  L6_2 = L6_2.atk_bullet
  L4_2(L5_2, L6_2)
end

L12_1 = hero
L13_1 = override_method
L14_1 = hero
L14_1 = L14_1.reset
L15_1 = L2_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.reset = L13_1
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroSwindler_atk
if L12_1 then
  L13_1 = override_method
  L14_1 = L12_1.preload_resources
  L15_1 = L11_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.preload_resources = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroSwindler_ult
if L13_1 then
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L17_1 = hero
  L17_1 = L17_1.def
  L17_1 = L17_1.skelet
  L17_1 = L1_1[L17_1]
  L17_1 = L17_1.sp1_card_b
  L16_1 = L16_1[L17_1]
  L14_1(L15_1, L16_1)
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L17_1 = hero
  L17_1 = L17_1.def
  L17_1 = L17_1.skelet
  L17_1 = L1_1[L17_1]
  L17_1 = L17_1.sp1_card_y
  L16_1 = L16_1[L17_1]
  L14_1(L15_1, L16_1)
  L14_1 = override_method
  L15_1 = L13_1.on_attack_frame
  L16_1 = L4_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.on_attack_frame = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroSwindler_atk2
if L14_1 then
  L15_1 = override_method
  L16_1 = L14_1.power
  L17_1 = L5_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.power = L15_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroSwindler_atk3
if L15_1 then
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L19_1 = hero
  L19_1 = L19_1.def
  L19_1 = L19_1.skelet
  L19_1 = L1_1[L19_1]
  L19_1 = L19_1.hero_holo
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
  L16_1 = override_method
  L17_1 = L15_1.do_attack
  L18_1 = L8_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.do_attack = L16_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroSwindler_pasv
if L16_1 then
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L20_1 = hero
  L20_1 = L20_1.def
  L20_1 = L20_1.skelet
  L20_1 = L1_1[L20_1]
  L20_1 = L20_1.hero_holo
  L19_1 = L19_1[L20_1]
  L17_1(L18_1, L19_1)
  L17_1 = hero
  L18_1 = override_method
  L19_1 = hero
  L19_1 = L19_1.set_death_action
  L20_1 = L10_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.set_death_action = L18_1
  L17_1 = hero
  L18_1 = override_method
  L19_1 = hero
  L19_1 = L19_1.update
  L20_1 = L9_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.update = L18_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroSwindler_pasv2
if L17_1 then
  L18_1 = override_method
  L19_1 = L13_1.power
  L20_1 = L3_1
  L18_1 = L18_1(L19_1, L20_1)
  L13_1.power = L18_1
end
if L15_1 or L17_1 then
  L18_1 = hero
  L19_1 = {}
  L18_1.primed_holos = L19_1
  L18_1 = hero
  L19_1 = override_method
  L20_1 = hero
  L20_1 = L20_1.do_delay_damage
  L21_1 = L6_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.do_delay_damage = L19_1
end
