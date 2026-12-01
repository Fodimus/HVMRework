local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = 606
L3_1 = 739
L4_1 = require
L5_1 = "model.battle.area"
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = {}
L6_1.sp3_barrel = "HeroScythe#animation_HeroScythe_sp3_barrel"
L6_1.sp3_barrel_effect = "HeroScythe_sp3_barrel"
L5_1.HeroScythe = L6_1
L6_1 = {}
L6_1.sp3_barrel = "HeroScythe_epic_1#animation_HeroScythe_epic_1_sp3_barrel"
L6_1.sp3_barrel_effect = "HeroScythe_epic_1_sp3_barrel"
L5_1.HeroScythe_epic_1 = L6_1
L6_1 = {}
L6_1.sp3_barrel = "HeroScythe_epic_2#animation_HeroScythe_epic_2_sp3_barrel"
L6_1.sp3_barrel_effect = "HeroScythe_epic_2_sp3_barrel"
L5_1.HeroScythe_epic_2 = L6_1
L6_1 = {}
L6_1.sp3_barrel = "HeroScythe_epic_3#animation_HeroScythe_epic_3_sp3_barrel"
L6_1.sp3_barrel_effect = "HeroScythe_epic_3_sp3_barrel"
L5_1.HeroScythe_epic_3 = L6_1
L6_1 = {}
L6_1.sp3_barrel = "HeroScythe_epic_4#animation_HeroScythe_epic_4_sp3_barrel"
L6_1.sp3_barrel_effect = "HeroScythe_epic_4_sp3_barrel"
L5_1.HeroScythe_epic_4 = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroScythe_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  A1_2.attack_counter = 0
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
  L7_2 = L4_2.skills
  L7_2 = L7_2.HeroScythe_pasv2
  if L7_2 then
    L8_2 = L4_2.battle
    L9_2 = L8_2
    L8_2 = L8_2.foreach_alive_unit
    L11_2 = L7_2
    L10_2 = L7_2.affected_camp
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L10_2(L11_2)
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    for L11_2 in L8_2, L9_2, L10_2 do
      L13_2 = L7_2
      L12_2 = L7_2.take_effect_on
      L14_2 = L11_2
      L15_2 = L4_2
      L12_2(L13_2, L14_2, L15_2)
    end
  end
end

function L8_1(A0_2, A1_2)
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

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.unit
  L4_2 = A1_2.attack_counter
  if L4_2 == 1 then
    L4_2 = {}
    L5_2 = 1
    L6_2 = 0
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L5_2 = A1_2.def
    L5_2 = L5_2.knock_up
    L6_2 = A1_2.def
    L6_2 = L6_2.knock_back
    L7_2 = A2_2.position
    L7_2 = L7_2[1]
    L8_2 = L3_2.position
    L8_2 = L8_2[1]
    if L7_2 == L8_2 then
      L7_2 = Engine
      L7_2 = L7_2.vec_normalize
      L8_2 = {}
      L9_2 = L3_2.direction
      L10_2 = 0
      L8_2[1] = L9_2
      L8_2[2] = L10_2
      L7_2 = L7_2(L8_2)
      L4_2 = L7_2
    else
      L7_2 = Engine
      L7_2 = L7_2.vec_normalize
      L8_2 = Engine
      L8_2 = L8_2.vec_comp_mult
      L9_2 = {}
      L10_2 = 1
      L11_2 = 0
      L9_2[1] = L10_2
      L9_2[2] = L11_2
      L10_2 = Engine
      L10_2 = L10_2.vec_sub
      L11_2 = A2_2.position
      L12_2 = L3_2.position
      L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
      L8_2, L9_2, L10_2, L11_2, L12_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
      L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
      L4_2 = L7_2
    end
    L8_2 = A2_2
    L7_2 = A2_2.knock_up
    L9_2 = L5_2
    L10_2 = Engine
    L10_2 = L10_2.vec_mult
    L11_2 = L4_2
    L12_2 = L6_2
    L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    return L4_2(L5_2, L6_2)
  end
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.unit
    L7_2 = nil
    L8_2 = nil
    L9_2 = L6_2.battle
    L10_2 = L9_2
    L9_2 = L9_2.foreach_alive_unit
    L11_2 = L6_2.self_camp
    L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
    for L12_2 in L9_2, L10_2, L11_2 do
      L13_2 = A1_2.unit
      if L12_2 ~= L13_2 then
        L13_2 = L12_2.buff_effects
        L13_2 = L13_2.untargetable
        if not L13_2 then
          L13_2 = Engine
          L13_2 = L13_2.calc_distance_linear
          L14_2 = L12_2.position
          L15_2 = A1_2.unit
          L15_2 = L15_2.position
          L13_2 = L13_2(L14_2, L15_2)
          if not L8_2 or L8_2 > L13_2 then
            L8_2 = L13_2
            L7_2 = L12_2
          end
        end
      end
    end
    if L7_2 then
      L10_2 = L7_2
      L9_2 = L7_2.take_heal
      L11_2 = A1_2.def
      L11_2 = L11_2.script_args
      L11_2 = L11_2[1]
      L12_2 = "hp"
      L13_2 = L6_2
      L9_2(L10_2, L11_2, L12_2, L13_2)
    end
    L10_2 = L6_2
    L9_2 = L6_2.take_heal
    L11_2 = A1_2.def
    L11_2 = L11_2.script_args
    L11_2 = L11_2[1]
    L12_2 = "hp"
    L13_2 = L6_2
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.trigger_skill
  if L2_2 then
    L2_2 = A1_2.triggered
    if not L2_2 then
      L2_2 = A1_2.caster
      L3_2 = L2_2.battle
      L4_2 = L3_2
      L3_2 = L3_2.foreach_alive_unit
      L5_2 = Constants
      L5_2 = L5_2.camp
      L5_2 = L5_2.both
      L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
      for L6_2 in L3_2, L4_2, L5_2 do
        L7_2 = Engine
        L7_2 = L7_2.calc_distance_sq
        L8_2 = L6_2.position
        L9_2 = A1_2.position
        L7_2 = L7_2(L8_2, L9_2)
        L7_2 = L7_2 ^ 0.5
        L8_2 = A1_2.trigger_skill
        L8_2 = L8_2.def
        L8_2 = L8_2.aoe_radius
        if L7_2 < L8_2 then
          L8_2 = L6_2.self_camp
          L9_2 = A1_2.affected_camp
          if L8_2 == L9_2 then
            L8_2 = A1_2.trigger_skill
            L9_2 = L8_2
            L8_2 = L8_2.take_effect_on
            L10_2 = L6_2
            L8_2 = L8_2(L9_2, L10_2)
            if L8_2 then
              L9_2 = L6_2
              L8_2 = L6_2.remove_positive_buffs
              L8_2(L9_2)
              A1_2.enemy_triggered = true
            end
          else
            L9_2 = L6_2
            L8_2 = L6_2.take_heal
            L10_2 = A1_2.trigger_skill
            L10_2 = L10_2.def
            L10_2 = L10_2.script_args
            L10_2 = L10_2[1]
            L11_2 = "hp"
            L12_2 = L2_2
            L8_2(L9_2, L10_2, L11_2, L12_2)
            A1_2.ally_triggered = true
          end
        end
      end
      L3_2 = A1_2.ally_triggered
      if L3_2 then
        L3_2 = A1_2.enemy_triggered
        if L3_2 then
          L3_2 = common
          L3_2 = L3_2.wraptable
          L4_2 = Defs
          L4_2 = L4_2.buffs
          L4_2 = L4_2.by_id
          L5_2 = A1_2.trigger_skill
          L5_2 = L5_2.def
          L5_2 = L5_2.script_args
          L5_2 = L5_2[2]
          L4_2 = L4_2[L5_2]
          L5_2 = {}
          L6_2 = A1_2.trigger_skill
          L6_2 = L6_2.def
          L6_2 = L6_2.script_args
          L6_2 = L6_2[3]
          L5_2.shield_value = L6_2
          L3_2 = L3_2(L4_2, L5_2)
          L4_2 = Buff
          L4_2 = L4_2.create
          L5_2 = L3_2
          L6_2 = L2_2
          L7_2 = L2_2
          L4_2 = L4_2(L5_2, L6_2, L7_2)
          L6_2 = L2_2
          L5_2 = L2_2.add_buff
          L7_2 = L4_2
          L8_2 = A1_2.unit
          L5_2(L6_2, L7_2, L8_2)
        end
      end
      A1_2.triggered = true
    end
  end
  L2_2 = A1_2.delegate
  if L2_2 then
    L2_2 = A1_2.delegate
    L2_2 = L2_2._wait_terminate
    if not L2_2 then
      L2_2 = A1_2.delegate
      L2_2 = L2_2._show_end
      if L2_2 then
        return
      else
        L2_2 = A1_2.delegate
        L3_2 = L2_2
        L2_2 = L2_2.show_end_anim
        L2_2(L3_2)
        return
      end
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.def
  L3_2 = L3_2.skelet
  L4_2 = 3
  L5_2 = {}
  L6_2 = L2_2.opp_camp
  L5_2.affect_camp = L6_2
  L5_2.position = A1_2
  L6_2 = L5_1[L3_2]
  L6_2 = L6_2.sp3_barrel
  L5_2.effect = L6_2
  L5_2.effect_scale = 0.11
  L5_2.z = 1
  L6_2 = L4_2 + 1
  L5_2.interval = L6_2
  L5_2.time = L4_2
  L6_2 = {}
  L7_2 = L2_2.opp_camp
  L6_2.affected_camp = L7_2
  L6_2.caster = L2_2
  L6_2.trigger_skill = A0_2
  L7_2 = L4_1.create
  L8_2 = L2_2
  L9_2 = L5_2
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = override_method
  L9_2 = L7_2.terminate
  L10_2 = L11_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.terminate = L8_2
  L8_2 = {}
  L7_2.affected_unit = L8_2
  L8_2 = L2_2.battle
  L9_2 = L8_2
  L8_2 = L8_2.add_area
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.unit
  L5_2 = L4_2.battle
  L5_2 = L5_2.rand
  L6_2 = L4_2.battle
  L6_2 = L6_2.stage_rect
  L6_2 = L6_2.maxX
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[4]
  L9_2 = L5_2
  L8_2 = L5_2.random
  L10_2 = 100
  L11_2 = L6_2 - 100
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L10_2 = L5_2
  L9_2 = L5_2.random
  L11_2 = 100
  L12_2 = L6_2 - 100
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = math
  L10_2 = L10_2.abs
  L11_2 = L8_2 - L9_2
  L10_2 = L10_2(L11_2)
  if L7_2 > L10_2 then
    L11_2 = L7_2 - L10_2
    if L8_2 > L9_2 then
      L12_2 = L9_2 - L11_2
      if 100 < L12_2 then
        L9_2 = L9_2 - L11_2
      else
        L8_2 = L8_2 + L11_2
      end
    else
      L12_2 = L8_2 - L11_2
      if 100 < L12_2 then
        L8_2 = L8_2 - L11_2
      else
        L9_2 = L9_2 + L11_2
      end
    end
  end
  L11_2 = {}
  L12_2 = L8_2
  L14_2 = L5_2
  L13_2 = L5_2.random
  L15_2 = -30
  L16_2 = 30
  L13_2, L14_2, L15_2, L16_2, L17_2 = L13_2(L14_2, L15_2, L16_2)
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L11_2[3] = L14_2
  L11_2[4] = L15_2
  L11_2[5] = L16_2
  L11_2[6] = L17_2
  L12_2 = L12_1
  L13_2 = A1_2
  L14_2 = L11_2
  L12_2(L13_2, L14_2)
  L12_2 = {}
  L13_2 = L9_2
  L15_2 = L5_2
  L14_2 = L5_2.random
  L16_2 = -30
  L17_2 = 30
  L14_2, L15_2, L16_2, L17_2 = L14_2(L15_2, L16_2, L17_2)
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L12_2[3] = L15_2
  L12_2[4] = L16_2
  L12_2[5] = L17_2
  L11_2 = L12_2
  L12_2 = L12_1
  L13_2 = A1_2
  L14_2 = L11_2
  L12_2(L13_2, L14_2)
end

function L14_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.action_loop = false
  A0_2.action_name = A1_2
  L2_2 = math
  L2_2 = L2_2.max
  L3_2 = 0
  L4_2 = A0_2.action_elapsed
  L5_2 = A0_2.action_duration
  L4_2 = L4_2 - L5_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.action_elapsed = L2_2
  L2_2 = Defs
  L3_2 = L2_2
  L2_2 = L2_2.get_animations_info
  L4_2 = A0_2.def
  L4_2 = L4_2.skelet
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.anim
  L2_2 = L2_2[A1_2]
  L2_2 = L2_2.duration
  A0_2.action_duration = L2_2
  L2_2 = A0_2.delegate
  if L2_2 and A1_2 then
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.do_action
    L4_2 = A1_2
    L5_2 = false
    L2_2(L3_2, L4_2, L5_2)
  end
end

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.change_state
  L4_2 = Constants
  L4_2 = L4_2.unit_state
  L4_2 = L4_2.dying
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L3_2 = 0
  L4_2 = 0
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A0_2.walk_velocity = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.set_hp
  L4_2 = A1_2.def
  L4_2 = L4_2.base_value
  L2_2(L3_2, L4_2)
  A0_2.mp = 0
  A0_2.can_cast_manual = false
  A0_2.disable_cast_manual_reason = "die"
  L3_2 = A0_2
  L2_2 = A0_2.remove_all_buffs
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.add_revival_defend_buff
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.change_state
  L4_2 = Constants
  L4_2 = L4_2.unit_state
  L4_2 = L4_2.birth
  L2_2(L3_2, L4_2)
  L2_2 = L15_1
  L3_2 = A0_2
  L4_2 = "Idle"
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.do_summon
  L4_2 = "Idle"
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.add_info_popup
  L4_2 = {}
  L4_2.field = "cure"
  L4_2.key = "battle.popup.resurrection"
  L2_2(L3_2, L4_2)
end

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  if A2_2 == A1_2 then
    L3_2 = Defs
    L3_2 = L3_2.buffs
    L3_2 = L3_2.by_id
    L4_2 = L3_1
    L3_2 = L3_2[L4_2]
    L4_2 = Buff
    L4_2 = L4_2.create
    L5_2 = L3_2
    L6_2 = A1_2
    L7_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = override_method
    L6_2 = L4_2.is_conflict_invulnerable
    L7_2 = L14_1
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.is_conflict_invulnerable = L5_2
    L5_2 = override_method
    L6_2 = L4_2.is_conflict_invincible
    L7_2 = L14_1
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.is_conflict_invincible = L5_2
    L6_2 = A1_2
    L5_2 = A1_2.add_buff
    L7_2 = L4_2
    L8_2 = A1_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A1_2
  L4_2 = A1_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L5_2 = A1_2
  L4_2 = A1_2.must_unit_die
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L4_2 = A1_2.pasv_triggered
  if not L4_2 then
    L4_2 = A1_2.skills
    L4_2 = L4_2.HeroScythe_pasv
    L5_2 = L16_1
    L6_2 = A1_2
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
    A1_2.pasv_triggered = true
    return
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroScythe_ult
if L19_1 then
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_buff
  L22_1 = L0_1
  L20_1(L21_1, L22_1)
  L20_1 = override_method
  L21_1 = L19_1.start
  L22_1 = L7_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.start = L20_1
  L20_1 = override_method
  L21_1 = L19_1.take_effect_on
  L22_1 = L9_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.take_effect_on = L20_1
  L20_1 = override_method
  L21_1 = L19_1.finish
  L22_1 = L8_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.finish = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroScythe_atk2
if L20_1 then
  L21_1 = override_method
  L22_1 = L20_1.take_effect_on
  L23_1 = L10_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_on = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroScythe_atk3
if L21_1 then
  L23_1 = L21_1
  L22_1 = L21_1.register_additional_effect
  L24_1 = Defs
  L24_1 = L24_1.effects
  L24_1 = L24_1.by_name
  L25_1 = hero
  L25_1 = L25_1.def
  L25_1 = L25_1.skelet
  L25_1 = L5_1[L25_1]
  L25_1 = L25_1.sp3_barrel_effect
  L24_1 = L24_1[L25_1]
  L22_1(L23_1, L24_1)
  L23_1 = L21_1
  L22_1 = L21_1.register_additional_effect
  L24_1 = Defs
  L24_1 = L24_1.effects
  L24_1 = L24_1.by_name
  L24_1 = L24_1.HeroScythe_sp3_barrel
  L22_1(L23_1, L24_1)
  L22_1 = override_method
  L23_1 = L21_1.take_effect_at
  L24_1 = L13_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.take_effect_at = L22_1
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroScythe_pasv
if L22_1 then
  L23_1 = hero
  L24_1 = override_method
  L25_1 = hero
  L25_1 = L25_1.on_remove_revival_defend
  L26_1 = L17_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.on_remove_revival_defend = L24_1
  L24_1 = L22_1
  L23_1 = L22_1.register_additional_buff
  L25_1 = L2_1
  L23_1(L24_1, L25_1)
  L24_1 = L22_1
  L23_1 = L22_1.register_additional_buff
  L25_1 = L3_1
  L23_1(L24_1, L25_1)
  L23_1 = hero
  L24_1 = override_method
  L25_1 = hero
  L25_1 = L25_1.do_die
  L26_1 = L18_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.do_die = L24_1
end
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.HeroScythe_pasv2
if L23_1 then
  L24_1 = override_method
  L25_1 = L19_1.power
  L26_1 = L6_1
  L24_1 = L24_1(L25_1, L26_1)
  L19_1.power = L24_1
end
