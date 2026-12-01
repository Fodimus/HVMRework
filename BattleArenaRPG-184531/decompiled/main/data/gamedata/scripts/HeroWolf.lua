local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.atk = "HeroGryphon_atk"
L3_1.wolf = "MonsFrekiWolf"
L2_1.HeroWolf = L3_1
L3_1 = {}
L3_1.atk = "HeroGryphon_atk"
L3_1.wolf = "MonsFrekiWolf_rare_1"
L2_1.HeroWolf_rare_1 = L3_1
L3_1 = {}
L3_1.atk = "HeroGryphon_epic_1_atk"
L3_1.wolf = "MonsFrekiWolf_epic_1"
L2_1.HeroWolf_epic_1 = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.HeroWolf_atk
  L3_2 = A1_2.def
  L3_2 = L3_2.skelet
  if L2_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L2_2.def
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L2_1[L3_2]
    L8_2 = L8_2.atk
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L7_2 = L2_1[L3_2]
    L7_2 = L7_2.atk
    L6_2.impact_effect_name = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L2_2.def = L4_2
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2
  L4_2 = A1_2.handle_unit_die_event_for_summon
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.unit
  L3_2 = {}
  L3_2.id = 1018
  L4_2 = A0_2.level
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.level = L4_2
  L4_2 = L2_2.stars
  L3_2.stars = L4_2
  L4_2 = L2_2.rank
  L3_2.rank = L4_2
  L4_2 = {}
  L4_2.is_monster = true
  L4_2.estimate_rank = true
  L5_2 = L2_2.config
  L5_2 = L5_2.hp_mod
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.hp_mod = L5_2
  L5_2 = L2_2.config
  L5_2 = L5_2.dps_mod
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.dps_mod = L5_2
  L5_2 = Unit
  L5_2 = L5_2.create
  L6_2 = L3_2
  L7_2 = L2_2.self_camp
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L2_2.def
  L6_2 = L6_2.skelet
  L7_2 = common
  L7_2 = L7_2.wraptable
  L8_2 = L5_2.def
  L9_2 = {}
  L10_2 = L2_1[L6_2]
  L10_2 = L10_2.wolf
  L9_2.skelet = L10_2
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.def = L7_2
  L8_2 = L5_2
  L7_2 = L5_2.change_unit_skeleton
  L9_2 = 1
  L10_2 = L2_1[L6_2]
  L10_2 = L10_2.wolf
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = L2_2.skills
  L7_2 = L7_2.HeroWolf_atk4
  if L7_2 then
    L5_2.need_cast_atk4 = true
  end
  L5_2.target = A1_2
  L5_2.global_cd = 0
  L8_2 = override_method
  L9_2 = L5_2.handle_unit_die_event
  L10_2 = L4_1
  L8_2 = L8_2(L9_2, L10_2)
  L5_2.handle_unit_die_event = L8_2
  return L5_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.unit
  L3_2 = A1_2.manual_target
  if not L3_2 then
    L3_2 = A1_2.orig_target
    if not L3_2 then
      L3_2 = A1_2.target
    end
  end
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_25
    end
  end
  L5_2 = A1_2
  L4_2 = A1_2.select_target
  L4_2 = L4_2(L5_2)
  L3_2 = L4_2
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_25
    end
  end
  do return end
  ::lbl_25::
  L4_2 = nil
  L5_2 = nil
  L6_2 = L5_1
  L7_2 = A1_2
  L8_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L2_2.wolves
  if not L7_2 then
    L7_2 = {}
  end
  L2_2.wolves = L7_2
  L7_2 = A1_2.attack_counter
  if L7_2 == 1 then
    L7_2 = pairs
    L8_2 = L2_2.wolves
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      if L11_2 then
        L13_2 = L11_2
        L12_2 = L11_2.is_alive
        L12_2 = L12_2(L13_2)
        if L12_2 then
          L13_2 = L11_2
          L12_2 = L11_2.do_die
          L12_2(L13_2)
        end
      end
    end
    A1_2.orig_target = L3_2
    L8_2 = L6_2
    L7_2 = L6_2.get_position_near_target
    L9_2 = L3_2.position
    L10_2 = A1_2.unit
    L10_2 = L10_2.direction
    L11_2 = -60
    L12_2 = 25
    L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    L5_2 = L8_2
    L4_2 = L7_2
  else
    L8_2 = L6_2
    L7_2 = L6_2.get_position_near_target
    L9_2 = L3_2.position
    L10_2 = A1_2.unit
    L10_2 = L10_2.direction
    L11_2 = -65
    L12_2 = -20
    L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    L5_2 = L8_2
    L4_2 = L7_2
  end
  L6_2.direction = L5_2
  L7_2 = L2_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.summon_unit
  L9_2 = L6_2
  L10_2 = L4_2
  L11_2 = L2_2
  L12_2 = "Appear"
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  L7_2 = table
  L7_2 = L7_2.insert
  L8_2 = L2_2.wolves
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  A1_2.orig_target = nil
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.target
  A1_2.thrown_unit = L2_2
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.thrown_unit
  if L4_2 then
    L4_2 = A1_2.thrown_unit
    L4_2 = L4_2.knock_up_time
    if L4_2 <= 0 then
      L4_2 = A1_2.thrown_unit
      L5_2 = L4_2
      L4_2 = L4_2.add_effect
      L6_2 = {}
      L7_2 = Defs
      L7_2 = L7_2.effects
      L7_2 = L7_2.by_name
      L7_2 = L7_2.HeroWolf_atk3_Explosion
      L6_2.def = L7_2
      L4_2(L5_2, L6_2)
      A1_2.thrown_unit = nil
    end
  end
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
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

function L11_1(A0_2, A1_2, A2_2, A3_2)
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
    L5_2 = nil
    L6_2 = A1_2.target
    if L6_2 then
      L6_2 = A1_2.target
      L5_2 = L6_2.position
    end
    L6_2 = A0_2
    L7_2 = A1_2
    L8_2 = L5_2
    L9_2 = A3_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L12_1(A0_2, A1_2)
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

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

L14_1 = hero
L15_1 = L14_1
L14_1 = L14_1.register_additional_unit
L16_1 = 1018
L17_1 = {}
L18_1 = "Appear"
L19_1 = "Move"
L20_1 = "Idle"
L21_1 = "Damaged"
L22_1 = "Death"
L23_1 = "atk"
L17_1[1] = L18_1
L17_1[2] = L19_1
L17_1[3] = L20_1
L17_1[4] = L21_1
L17_1[5] = L22_1
L17_1[6] = L23_1
L14_1(L15_1, L16_1, L17_1)
L14_1 = hero
L15_1 = L14_1
L14_1 = L14_1.register_additional_skelet
L16_1 = hero
L16_1 = L16_1.def
L16_1 = L16_1.skelet
L16_1 = L2_1[L16_1]
L16_1 = L16_1.wolf
L17_1 = {}
L18_1 = "Appear"
L19_1 = "Move"
L20_1 = "Idle"
L21_1 = "Damaged"
L22_1 = "Death"
L23_1 = "atk"
L17_1[1] = L18_1
L17_1[2] = L19_1
L17_1[3] = L20_1
L17_1[4] = L21_1
L17_1[5] = L22_1
L17_1[6] = L23_1
L14_1(L15_1, L16_1, L17_1)
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroWolf_ult
if L14_1 then
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_effect
  L17_1 = Defs
  L17_1 = L17_1.effects
  L17_1 = L17_1.by_name
  L17_1 = L17_1.hit
  L15_1(L16_1, L17_1)
  L15_1 = override_method
  L16_1 = L14_1.do_attack
  L17_1 = L6_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.do_attack = L15_1
  L15_1 = override_method
  L16_1 = L14_1.finish
  L17_1 = L7_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.finish = L15_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroWolf_atk
if L15_1 then
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L18_1 = L18_1.HeroGryphon_epic_1_atk
  L16_1(L17_1, L18_1)
  L16_1 = hero
  L17_1 = override_method
  L18_1 = hero
  L18_1 = L18_1.reset
  L19_1 = L3_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.reset = L17_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroWolf_atk2
if L16_1 then
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L19_1 = L19_1.HeroWolf_atk3_Explosion
  L17_1(L18_1, L19_1)
  L17_1 = override_method
  L18_1 = L16_1.on_attack_frame
  L19_1 = L8_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.on_attack_frame = L17_1
  L17_1 = override_method
  L18_1 = L16_1.update
  L19_1 = L9_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.update = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroWolf_atk3
if L17_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_buff
  L20_1 = L0_1
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L17_1.start
  L20_1 = L10_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.start = L18_1
  L18_1 = override_method
  L19_1 = L17_1.take_effect_at
  L20_1 = L11_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_at = L18_1
  L18_1 = override_method
  L19_1 = L17_1.finish
  L20_1 = L12_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.finish = L18_1
  L18_1 = override_method
  L19_1 = L17_1.calc_events_multiplier
  L20_1 = L13_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.calc_events_multiplier = L18_1
end
