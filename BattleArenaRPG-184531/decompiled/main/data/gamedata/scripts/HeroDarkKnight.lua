local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1
L0_1 = 831
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.sp1_goal = "HeroDarkKnight_sp1_goal"
L3_1.sp2_aura = "HeroDarkKnight_sp2_goal"
L2_1.HeroDarkKnight = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroDarkKnight_epic_1_sp1_goal"
L3_1.sp2_aura = "HeroDarkKnight_epic_1_sp2_goal"
L2_1.HeroDarkKnight_epic_1 = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroDarkKnight_epic_2_sp1_goal"
L3_1.sp2_aura = "HeroDarkKnight_epic_1_sp2_goal"
L2_1.HeroDarkKnight_epic_2 = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroDarkKnight_heroic_1_sp1_goal"
L3_1.sp2_aura = "HeroDarkKnight_heroic_1_sp2_goal"
L2_1.HeroDarkKnight_heroic_1 = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroDarkKnight_ult
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = L2_1[L2_2]
    L7_2 = L7_2.sp1_goal
    L6_2.impact_effect_name = L7_2
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L2_1[L2_2]
    L8_2 = L8_2.sp1_goal
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroDarkKnight_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[4]
    L4_2 = L4_2 + L7_2
  end
  L7_2 = A3_2.hp
  L8_2 = A3_2.attribs
  L8_2 = L8_2.HP
  L7_2 = L7_2 / L8_2
  L8_2 = A1_2.def
  L8_2 = L8_2.script_args
  L8_2 = L8_2[1]
  if L7_2 <= L8_2 then
    L8_2 = A1_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[2]
    L4_2 = L4_2 * L8_2
  end
  if L6_2 then
    L8_2 = L6_2.ult_improved
    if L8_2 then
      L8_2 = L6_2.def
      L8_2 = L8_2.script_args
      L8_2 = L8_2[5]
      L4_2 = L4_2 * L8_2
    end
  end
  L8_2 = L4_2
  L9_2 = L5_2
  return L8_2, L9_2
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.unit
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.opp_camp
  if L4_2 == L5_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L7_2 = A2_2
      L6_2 = A2_2.is_alive
      L6_2 = L6_2(L7_2)
      if L6_2 then
        L6_2 = A1_2.unit
        L6_2 = L6_2.skills
        L6_2 = L6_2.HeroDarkKnight_pasv
        if L6_2 then
          L7_2 = A2_2.hp
          L8_2 = A2_2.attribs
          L8_2 = L8_2.HP
          L7_2 = L7_2 / L8_2
          L8_2 = L6_2.def
          L8_2 = L8_2.script_args
          L8_2 = L8_2[1]
          if L7_2 <= L8_2 then
            L8_2 = A1_2.unit
            L8_2 = L8_2.need_pasv_cast
            if not L8_2 then
              L8_2 = A1_2.unit
              L9_2 = {}
              L8_2.need_pasv_cast = L9_2
            end
            L8_2 = table
            L8_2 = L8_2.insert
            L9_2 = A1_2.unit
            L9_2 = L9_2.need_pasv_cast
            L10_2 = A2_2
            L8_2(L9_2, L10_2)
          end
        end
      end
    end
    L6_2 = L4_2
    L7_2 = L5_2
    return L6_2, L7_2
  else
    L4_2 = Defs
    L4_2 = L4_2.effects
    L4_2 = L4_2.by_name
    L4_2 = L4_2.heal_plus
    L6_2 = A2_2
    L5_2 = A2_2.take_heal
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L8_2 = "hp"
    L9_2 = L3_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
    L6_2 = A2_2
    L5_2 = A2_2.add_effect
    L7_2 = {}
    L7_2.def = L4_2
    L5_2(L6_2, L7_2)
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 + A2_2
  A1_2.attack_timer = L3_2
  L3_2 = A1_2.attack_timer
  L4_2 = A1_2.interval
  if L3_2 >= L4_2 then
    L3_2 = A1_2.unit
    L3_2 = L3_2.skills
    L3_2 = L3_2.HeroDarkKnight_atk2
    L5_2 = L3_2
    L4_2 = L3_2.take_effect_at
    L4_2(L5_2)
    L5_2 = L3_2
    L4_2 = L3_2.take_effect_on
    L6_2 = A1_2.unit
    L4_2(L5_2, L6_2)
    A1_2.attack_timer = 0
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.def
  L2_2 = L2_2.skelet
  L3_2 = Defs
  L3_2 = L3_2.buffs
  L3_2 = L3_2.by_id
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[2]
  L3_2 = L3_2[L4_2]
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = L3_2
  L6_2 = {}
  L7_2 = L2_1[L2_2]
  L7_2 = L7_2.sp2_aura
  L6_2.effect_name = L7_2
  L7_2 = Defs
  L7_2 = L7_2.effects
  L7_2 = L7_2.by_name
  L8_2 = L2_1[L2_2]
  L8_2 = L8_2.sp2_aura
  L7_2 = L7_2[L8_2]
  L6_2.effect = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2 = L4_2
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = L3_2
  L6_2 = A1_2.unit
  L7_2 = A1_2.unit
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L4_2.attack_timer = 0
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[3]
  L4_2.interval = L5_2
  L5_2 = override_method
  L6_2 = L4_2.update
  L7_2 = L6_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.update = L5_2
  L5_2 = override_method
  L6_2 = L4_2.is_conflict_invulnerable
  L7_2 = L7_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.is_conflict_invulnerable = L5_2
  L5_2 = override_method
  L6_2 = L4_2.is_conflict_invincible
  L7_2 = L7_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.is_conflict_invincible = L5_2
  L5_2 = A1_2.unit
  L6_2 = L5_2
  L5_2 = L5_2.add_buff
  L7_2 = L4_2
  L8_2 = A1_2.unit
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2(L6_2)
end

function L9_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = {}
  A1_2.affected_units = L4_2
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

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  A1_2.attack_counter = 0
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_counter
  if L3_2 == 0 then
    L3_2 = A0_2
    L4_2 = A1_2
    L5_2 = A2_2
    return L3_2(L4_2, L5_2)
  end
  L3_2 = A1_2.attack_counter
  L3_2 = L3_2 % 2
  if L3_2 == 0 then
    L3_2 = A1_2.target
    return L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.target
  return L3_2
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  if L5_2 then
    L5_2 = A1_2.attack_counter
    L5_2 = L5_2 % 2
    if L5_2 == 1 then
      L6_2 = L4_2
      L5_2 = L4_2.set_position_near_target
      L7_2 = A1_2.target
      L8_2 = 65
      L9_2 = 1
      L10_2 = 100
      L11_2 = 1
      L12_2 = L4_2.direction
      L12_2 = -L12_2
      L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    else
      L5_2 = A0_2
      L6_2 = A1_2
      L7_2 = A1_2.target
      L7_2 = L7_2.position
      L8_2 = A3_2
      L5_2(L6_2, L7_2, L8_2)
      A1_2.target = nil
    end
  end
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.need_pasv_cast
  if L3_2 then
    L3_2 = ipairs
    L4_2 = A1_2.need_pasv_cast
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = A1_2.skills
      L8_2 = L8_2.HeroDarkKnight_pasv
      if L8_2 then
        L10_2 = L7_2
        L9_2 = L7_2.is_alive
        L9_2 = L9_2(L10_2)
        if L9_2 then
          L10_2 = L8_2
          L9_2 = L8_2.take_effect_on
          L11_2 = L7_2
          L9_2(L10_2, L11_2)
        end
      end
    end
    A1_2.need_pasv_cast = nil
  end
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = A1_2.unit
      L5_2 = L5_2.skills
      L5_2 = L5_2.HeroDarkKnight_pasv
      if L5_2 then
        L6_2 = A2_2.hp
        L7_2 = A2_2.attribs
        L7_2 = L7_2.HP
        L6_2 = L6_2 / L7_2
        L7_2 = L5_2.def
        L7_2 = L7_2.script_args
        L7_2 = L7_2[1]
        if L6_2 <= L7_2 then
          L7_2 = A1_2.unit
          L7_2 = L7_2.need_pasv_cast
          if not L7_2 then
            L7_2 = A1_2.unit
            L8_2 = {}
            L7_2.need_pasv_cast = L8_2
          end
          L7_2 = table
          L7_2 = L7_2.insert
          L8_2 = A1_2.unit
          L8_2 = L8_2.need_pasv_cast
          L9_2 = A2_2
          L7_2(L8_2, L9_2)
        end
      end
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = A1_2.unit
      L5_2 = L5_2.skills
      L5_2 = L5_2.HeroDarkKnight_pasv2
      if L5_2 then
        L6_2 = L5_2.ult_improved
        if L6_2 then
          L7_2 = L5_2
          L6_2 = L5_2.take_effect_on
          L8_2 = A2_2
          L6_2(L7_2, L8_2)
        end
      end
      L6_2 = A1_2.unit
      L6_2 = L6_2.skills
      L6_2 = L6_2.HeroDarkKnight_pasv
      if L6_2 then
        L8_2 = A2_2
        L7_2 = A2_2.is_alive
        L7_2 = L7_2(L8_2)
        if L7_2 then
          L7_2 = A2_2.hp
          L8_2 = A2_2.attribs
          L8_2 = L8_2.HP
          L7_2 = L7_2 / L8_2
          L8_2 = L6_2.def
          L8_2 = L8_2.script_args
          L8_2 = L8_2[1]
          if L7_2 <= L8_2 then
            L8_2 = A1_2.unit
            L8_2 = L8_2.need_pasv_cast
            if not L8_2 then
              L8_2 = A1_2.unit
              L9_2 = {}
              L8_2.need_pasv_cast = L9_2
            end
            L8_2 = table
            L8_2 = L8_2.insert
            L9_2 = A1_2.unit
            L9_2 = L9_2.need_pasv_cast
            L10_2 = A2_2
            L8_2(L9_2, L10_2)
          end
        end
      end
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.change_state
  L3_2 = Constants
  L3_2 = L3_2.unit_state
  L3_2 = L3_2.dying
  L1_2(L2_2, L3_2)
  L1_2 = {}
  L2_2 = 0
  L3_2 = 0
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  A0_2.walk_velocity = L1_2
  L1_2 = 1
  L2_2 = A0_2.skills
  L2_2 = L2_2.HeroDarkKnight_pasv2
  if L2_2 then
    L3_2 = A0_2.attribs
    L3_2 = L3_2.HP
    L4_2 = L2_2.def
    L4_2 = L4_2.script_args
    L5_2 = L2_2.pasv_triggered
    L4_2 = L4_2[L5_2]
    L1_2 = L3_2 * L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.set_hp
  L5_2 = L1_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.attribs
  L3_2 = L3_2.MP
  A0_2.mp = L3_2
  A0_2.can_cast_manual = false
  A0_2.disable_cast_manual_reason = "die"
  L4_2 = A0_2
  L3_2 = A0_2.remove_all_buffs
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.add_revival_defend_buff
  L5_2 = A0_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.change_state
  L5_2 = Constants
  L5_2 = L5_2.unit_state
  L5_2 = L5_2.birth
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.do_summon
  L5_2 = "Idle"
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.add_info_popup
  L5_2 = {}
  L5_2.field = "cure"
  L5_2.key = "battle.popup.resurrection"
  L3_2(L4_2, L5_2)
end

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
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
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroDarkKnight_pasv2
  if L4_2 then
    L5_2 = L4_2.pasv_triggered
    L6_2 = L4_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[7]
    if L5_2 < L6_2 then
      L5_2 = L4_2.pasv_triggered
      L5_2 = L5_2 + 1
      L4_2.pasv_triggered = L5_2
      L5_2 = L17_1
      L6_2 = A1_2
      L5_2(L6_2)
      L4_2.ult_improved = true
      return
  end
  else
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L19_1 = hero
L20_1 = override_method
L21_1 = hero
L21_1 = L21_1.reset
L22_1 = L3_1
L20_1 = L20_1(L21_1, L22_1)
L19_1.reset = L20_1
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroDarkKnight_ult
if L19_1 then
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_effect
  L22_1 = Defs
  L22_1 = L22_1.effects
  L22_1 = L22_1.by_name
  L23_1 = hero
  L23_1 = L23_1.def
  L23_1 = L23_1.skelet
  L23_1 = L2_1[L23_1]
  L23_1 = L23_1.sp1_goal
  L22_1 = L22_1[L23_1]
  L20_1(L21_1, L22_1)
  L20_1 = override_method
  L21_1 = L19_1.power
  L22_1 = L4_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.power = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroDarkKnight_atk2
if L20_1 then
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_buff
  L23_1 = L20_1.def
  L23_1 = L23_1.script_args
  L23_1 = L23_1[2]
  L21_1(L22_1, L23_1)
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_effect
  L23_1 = Defs
  L23_1 = L23_1.effects
  L23_1 = L23_1.by_name
  L24_1 = hero
  L24_1 = L24_1.def
  L24_1 = L24_1.skelet
  L24_1 = L2_1[L24_1]
  L24_1 = L24_1.sp2_aura
  L23_1 = L23_1[L24_1]
  L21_1(L22_1, L23_1)
  L21_1 = override_method
  L22_1 = L20_1.take_effect_on
  L23_1 = L5_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_on = L21_1
  L21_1 = override_method
  L22_1 = L20_1.do_attack
  L23_1 = L8_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.do_attack = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroDarkKnight_atk3
if L21_1 then
  L22_1 = override_method
  L23_1 = L21_1.start
  L24_1 = L10_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.start = L22_1
  L23_1 = L21_1
  L22_1 = L21_1.register_additional_buff
  L24_1 = L0_1
  L22_1(L23_1, L24_1)
  L22_1 = override_method
  L23_1 = L21_1.select_target
  L24_1 = L12_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.select_target = L22_1
  L22_1 = override_method
  L23_1 = L21_1.calc_events_multiplier
  L24_1 = L9_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.calc_events_multiplier = L22_1
  L22_1 = override_method
  L23_1 = L21_1.take_effect_at
  L24_1 = L13_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.take_effect_at = L22_1
  L22_1 = override_method
  L23_1 = L21_1.finish
  L24_1 = L11_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.finish = L22_1
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroDarkKnight_pasv
if L22_1 then
  L23_1 = hero
  L24_1 = override_method
  L25_1 = hero
  L25_1 = L25_1.do_delay_damage
  L26_1 = L14_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.do_delay_damage = L24_1
  if L21_1 then
    L23_1 = override_method
    L24_1 = L21_1.take_effect_on
    L25_1 = L15_1
    L23_1 = L23_1(L24_1, L25_1)
    L21_1.take_effect_on = L23_1
  end
end
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.HeroDarkKnight_pasv2
if L23_1 then
  L23_1.pasv_triggered = 0
  L24_1 = hero
  L25_1 = override_method
  L26_1 = hero
  L26_1 = L26_1.do_die
  L27_1 = L18_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.do_die = L25_1
end
if (L23_1 or L22_1) and L19_1 then
  L24_1 = override_method
  L25_1 = L19_1.take_effect_on
  L26_1 = L16_1
  L24_1 = L24_1(L25_1, L26_1)
  L19_1.take_effect_on = L24_1
end
