local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = 1.6666666
L1_1 = 3.266666
L2_1 = 5019
L3_1 = require
L4_1 = "model.battle.buffs.defend"
L3_1 = L3_1(L4_1)
L4_1 = {}
L4_1.attack_1 = "attack_1"
L4_1.attack_2 = "attack_2"

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = A1_2.unit
  L5_2.ult_casting = true
  L5_2 = L4_1.attack_1
  A1_2.frame_state = L5_2
  L5_2 = {}
  A1_2.affected_skillult_list = L5_2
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
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L2_1
  L2_2(L3_2, L4_2)
  L2_2 = {}
  A1_2.affected_skillult_list = L2_2
  L2_2 = A1_2.unit
  L2_2.ult_casting = nil
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.ult_casting
  if L4_2 then
    L4_2 = A1_2.def
    L5_2 = A1_2.current_phase_elapsed
    L6_2 = L0_1
    if L5_2 > L6_2 then
      L5_2 = A1_2.frame_state
      L6_2 = L4_1.attack_1
      if L5_2 == L6_2 then
        L5_2 = L4_1.attack_2
        A1_2.frame_state = L5_2
        L6_2 = A1_2
        L5_2 = A1_2.do_attack
        L5_2(L6_2)
    end
    else
      L5_2 = A1_2.current_phase_elapsed
      L6_2 = L1_1
      if L5_2 > L6_2 then
        L5_2 = A1_2.frame_state
        L6_2 = L4_1.attack_2
        if L5_2 == L6_2 then
          A1_2.frame_state = nil
          L6_2 = A1_2
          L5_2 = A1_2.do_attack
          L5_2(L6_2)
        end
      end
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A1_2.attack_counter
  if L3_2 == 1 then
    L4_2 = A1_2.frame_state
    L5_2 = L4_1.attack_2
    if L4_2 == L5_2 then
      return
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = A1_2.affected_skillult_list
    L6_2 = L6_2[A2_2]
    if not L6_2 then
      L6_2 = nil
      L7_2 = 456
      L8_2 = ipairs
      L9_2 = A1_2.unit
      L9_2 = L9_2.buff_list
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L13_2 = L12_2.def
        L13_2 = L13_2.id
        if L13_2 == L7_2 then
          L13_2 = L12_2.def
          L13_2 = L13_2.time
          L12_2.timer = L13_2
          L6_2 = true
          break
        end
      end
      if not L6_2 then
        L8_2 = A1_2.def
        L8_2 = L8_2.script_args
        L8_2 = L8_2[1]
        L9_2 = common
        L9_2 = L9_2.wraptable
        L10_2 = Defs
        L10_2 = L10_2.buffs
        L10_2 = L10_2.by_id
        L10_2 = L10_2[L7_2]
        L11_2 = {}
        L11_2.PHYSICAL_ARMOR = L8_2
        L9_2 = L9_2(L10_2, L11_2)
        L11_2 = A2_2
        L10_2 = A2_2.add_buff
        L12_2 = L9_2
        L13_2 = A1_2.unit
        L10_2(L11_2, L12_2, L13_2)
      end
      L8_2 = A1_2.affected_skillult_list
      L8_2[A2_2] = true
    end
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.HeroJet_atk4
    if L6_2 then
      L7_2 = A1_2.attack_counter
      L8_2 = L6_2.def
      L8_2 = L8_2.script_args
      L8_2 = L8_2[1]
      L10_2 = A1_2
      L9_2 = A1_2.check_level
      L11_2 = A2_2
      L12_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      if not L9_2 then
        L9_2 = L6_2.def
        L10_2 = common
        L10_2 = L10_2.wraptable
        L11_2 = L9_2
        L12_2 = {}
        L12_2.knock_back = 0
        L12_2.knock_up = 0
        L10_2 = L10_2(L11_2, L12_2)
        L6_2.def = L10_2
        L11_2 = L6_2
        L10_2 = L6_2.take_effect_on
        L12_2 = A2_2
        L13_2 = A1_2.unit
        L10_2(L11_2, L12_2, L13_2)
        L6_2.def = L9_2
      else
        L10_2 = L6_2
        L9_2 = L6_2.take_effect_on
        L11_2 = A2_2
        L12_2 = A1_2.unit
        L9_2(L10_2, L11_2, L12_2)
      end
      if L7_2 == 2 then
        L9_2 = 460
        L10_2 = Defs
        L10_2 = L10_2.buffs
        L10_2 = L10_2.by_id
        L10_2 = L10_2[L9_2]
        L12_2 = A2_2
        L11_2 = A2_2.add_buff
        L13_2 = L10_2
        L14_2 = A1_2.unit
        L11_2(L12_2, L13_2, L14_2)
      end
    end
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2
  L3_2 = A1_2.select_force_target
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2.config
    L4_2 = L4_2.is_summoned
    if not L4_2 then
      A1_2.target = L3_2
      L4_2 = A1_2.target
      return L4_2
    end
  end
  A1_2.target = nil
  L4_2 = A1_2.affected_list
  if not L4_2 then
    L4_2 = A1_2.unit
    L5_2 = L4_2
    L4_2 = L4_2.get_affected_camp
    L7_2 = A1_2
    L6_2 = A1_2.affected_camp
    L6_2 = L6_2(L7_2)
    L7_2 = true
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    A1_2.affected_list = L4_2
    L4_2 = A1_2.affected_list
    L4_2 = #L4_2
    if L4_2 == 0 then
      L4_2 = nil
      return L4_2
    end
  end
  L4_2 = A1_2.unit
  L4_2 = L4_2.battle
  L4_2 = L4_2.rand
  L6_2 = L4_2
  L5_2 = L4_2.random
  L7_2 = 1
  L8_2 = A1_2.affected_list
  L8_2 = #L8_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = A1_2.affected_list
  L6_2 = L6_2[L5_2]
  A1_2.target = L6_2
  L6_2 = A1_2.target
  return L6_2
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.target
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.add_projectile
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = nil
  return L3_2
end

L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroJet_ult
if L11_1 then
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_buff
  L14_1 = L2_1
  L12_1(L13_1, L14_1)
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_buff
  L14_1 = 456
  L12_1(L13_1, L14_1)
  L12_1 = override_method
  L13_1 = L11_1.start
  L14_1 = L5_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.start = L12_1
  L12_1 = override_method
  L13_1 = L11_1.finish
  L14_1 = L6_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.finish = L12_1
  L12_1 = override_method
  L13_1 = L11_1.update
  L14_1 = L7_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.update = L12_1
  L12_1 = override_method
  L13_1 = L11_1.take_effect_on
  L14_1 = L8_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_on = L12_1
  L12_1 = {}
  L11_1.affected_skillult_list = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroJet_atk2
if L12_1 then
  L13_1 = override_method
  L14_1 = L12_1.select_target
  L15_1 = L9_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.select_target = L13_1
  L13_1 = override_method
  L14_1 = L12_1.create_projectile
  L15_1 = L10_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.create_projectile = L13_1
end
