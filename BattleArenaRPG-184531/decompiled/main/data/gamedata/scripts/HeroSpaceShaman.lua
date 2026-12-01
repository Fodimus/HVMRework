local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1
L0_1 = 5019
L1_1 = 779
L2_1 = require
L3_1 = "model.battle.buffs.defend"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.buffs.fear"
L3_1 = L3_1(L4_1)

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.unit
  L2_2.in_teleport = true
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.unit
  L2_2.in_teleport = nil
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  A1_2.teleport_target = nil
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
  L6_2 = L2_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = override_method
  L8_2 = L6_2.on_added
  L9_2 = L4_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.on_added = L7_2
  L7_2 = override_method
  L8_2 = L6_2.on_removed
  L9_2 = L5_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.on_removed = L7_2
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  L8_2 = common
  L8_2 = L8_2.wraptable
  L9_2 = Defs
  L9_2 = L9_2.buffs
  L9_2 = L9_2.by_id
  L10_2 = L1_1
  L9_2 = L9_2[L10_2]
  L10_2 = {}
  L10_2.IGNORE_MAGIC_RESISTANCE = L7_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L2_1.create
  L10_2 = L8_2
  L11_2 = L4_2
  L12_2 = L4_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L11_2 = L4_2
  L10_2 = L4_2.add_buff
  L12_2 = L9_2
  L13_2 = L4_2
  L10_2(L11_2, L12_2, L13_2)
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
      L9_2 = -65
      L10_2 = 1
      L11_2 = 100
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
      A1_2.teleport_target = L5_2
    end
  else
    L5_2 = L4_2.in_teleport
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.remove_buff_by_id
      L7_2 = L0_1
      L5_2(L6_2, L7_2)
    end
    L5_2 = nil
    L6_2 = A1_2.teleport_target
    if L6_2 then
      L6_2 = A1_2.teleport_target
      L5_2 = L6_2.position
    else
      L6_2 = A1_2.manual_target
      if not L6_2 then
        L6_2 = A1_2.target
      end
      if L6_2 then
        L5_2 = L6_2.position
      end
    end
    L6_2 = A0_2
    L7_2 = A1_2
    L8_2 = L5_2
    L9_2 = A3_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A2_2
    L4_2 = A2_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A1_2.unit
      L4_2 = L4_2.skills
      L4_2 = L4_2.HeroSpaceShaman_pasv2
      L6_2 = L4_2
      L5_2 = L4_2.take_effect_on
      L7_2 = A2_2
      L5_2(L6_2, L7_2)
    end
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.in_teleport
  if L2_2 then
    L2_2 = A1_2.unit
    L3_2 = L2_2
    L2_2 = L2_2.remove_buff_by_id
    L4_2 = L0_1
    L2_2(L3_2, L4_2)
  end
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L1_1
  L2_2(L3_2, L4_2)
  A1_2.teleport_target = nil
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroSpaceShaman_pasv2
  L7_2 = L6_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  L4_2 = L4_2 + L7_2
  L7_2 = 1
  if A3_2 then
    L9_2 = A3_2
    L8_2 = A3_2.have_negative_buff
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L8_2 = L6_2.def
      L8_2 = L8_2.script_args
      L7_2 = L8_2[2]
    end
  end
  L8_2 = L4_2 * L7_2
  L9_2 = L5_2
  return L8_2, L9_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = 1
  if A3_2 then
    L8_2 = A3_2
    L7_2 = A3_2.have_negative_buff
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L7_2 = A1_2.def
      L7_2 = L7_2.script_args
      L6_2 = L7_2[3]
    end
  end
  L7_2 = L4_2 * L6_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.teleport_target
  if not L3_2 then
    L3_2 = A0_2
    L4_2 = A1_2
    L5_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  return L3_2
end

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = 4
  return L2_2
end

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  A1_2.teleport_target = nil
  A1_2.prev_teleport_target = nil
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = {}
  L4_2 = A1_2.unit
  L4_2 = L4_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L7_2 = A1_2
  L6_2 = A1_2.target_camp
  L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2)
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = A1_2.unit
    if L7_2 ~= L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.is_out_of_view
      L8_2 = L8_2(L9_2)
      if not L8_2 then
        L8_2 = L7_2.buff_effects
        L8_2 = L8_2.untargetable
        if L8_2 then
        else
          L8_2 = L7_2.def
          L8_2 = L8_2.role
          L9_2 = Constants
          L9_2 = L9_2.unit_role
          L9_2 = L9_2.killer
          if L8_2 ~= L9_2 then
            L8_2 = L7_2.def
            L8_2 = L8_2.role
            L9_2 = Constants
            L9_2 = L9_2.unit_role
            L9_2 = L9_2.doctor
            if L8_2 ~= L9_2 then
              goto lbl_40
            end
          end
          L8_2 = table
          L8_2 = L8_2.insert
          L9_2 = L3_2
          L10_2 = L7_2
          L8_2(L9_2, L10_2)
        end
      end
    end
    ::lbl_40::
  end
  L4_2 = L3_2[1]
  if L4_2 then
    L4_2 = A1_2.unit
    L4_2 = L4_2.battle
    L4_2 = L4_2.rand
    L6_2 = L4_2
    L5_2 = L4_2.random_element
    L7_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2)
    A1_2.target = L5_2
    L5_2 = A1_2.target
    return L5_2
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    return L4_2(L5_2, L6_2)
  end
end

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  L5_2 = L5_2 % 2
  if L5_2 == 1 then
    L6_2 = A1_2
    L5_2 = A1_2.select_target
    L7_2 = nil
    L5_2(L6_2, L7_2)
    L5_2 = A1_2.target
    if L5_2 then
      L5_2 = -1
      L6_2 = A1_2.prev_teleport_target
      if L6_2 then
        L6_2 = A1_2.prev_teleport_target
        L7_2 = A1_2.target
        if L6_2 == L7_2 then
          L6_2 = A1_2.target
          L6_2 = L6_2.position
          L6_2 = L6_2[1]
          L7_2 = L4_2.position
          L7_2 = L7_2[1]
          if L6_2 > L7_2 then
            L6_2 = L4_2.direction
            L5_2 = 1 * L6_2
          else
            L6_2 = L4_2.direction
            L5_2 = -1 * L6_2
          end
        end
      end
      L7_2 = L4_2
      L6_2 = L4_2.set_position_near_target
      L8_2 = A1_2.target
      L9_2 = L5_2 * 65
      L10_2 = 1
      L11_2 = 100
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
      L6_2 = A1_2.target
      A1_2.teleport_target = L6_2
    end
  else
    L5_2 = nil
    L6_2 = A1_2.teleport_target
    if L6_2 then
      L6_2 = A1_2.teleport_target
      L5_2 = L6_2.position
    else
      L6_2 = A1_2.target
      if L6_2 then
        L6_2 = A1_2.target
        L5_2 = L6_2.position
      end
    end
    L6_2 = A0_2
    L7_2 = A1_2
    L8_2 = L5_2
    L9_2 = A3_2
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = A1_2.teleport_target
    if not L6_2 then
      L6_2 = A1_2.target
    end
    A1_2.prev_teleport_target = L6_2
    A1_2.teleport_target = nil
  end
end

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L5_2 = L3_2.skills
  L5_2 = L5_2.HeroSpaceShaman_pasv
  if L5_2 then
    L6_2 = L5_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    L4_2 = L4_2 + L6_2
  end
  L7_2 = L3_2
  L6_2 = L3_2.take_heal
  L8_2 = L4_2
  L9_2 = "hp"
  L10_2 = L3_2
  L6_2(L7_2, L8_2, L9_2, L10_2)
end

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroSpaceShaman_pasv
  L7_2 = L6_2.def
  L7_2 = L7_2.base_value
  L4_2 = L4_2 + L7_2
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L19_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L20_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = {}
  A1_2.affected_units = L4_2
end

function L21_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.source_skill
  if L2_2 then
    L2_2 = A1_2.source_skill
    L2_2 = L2_2.affected_units
    if L2_2 then
      L2_2 = A1_2.source_skill
      L2_2 = L2_2.affected_units
      L3_2 = A1_2.unit
      L2_2[L3_2] = true
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L3_1.create
  L4_2 = A1_2.buff_def
  L5_2 = A2_2
  L6_2 = A1_2.unit
  L7_2 = A2_2.direction
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2.source_skill = A1_2
  L4_2 = override_method
  L5_2 = L3_2.on_added
  L6_2 = L21_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_added = L4_2
  return L3_2
end

function L23_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[6]
  L4_2 = A1_2.buff_def
  L6_2 = A1_2
  L5_2 = A1_2.check_level
  L7_2 = A2_2
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if not L5_2 then
    A1_2.buff_def = nil
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
  A1_2.buff_def = L4_2
end

L24_1 = 70

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = math
  L3_2 = L3_2.huge
  L4_2 = math
  L4_2 = L4_2.huge
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L3_2 = nil
  L4_2 = A1_2.skill
  L4_2 = L4_2.unit
  L4_2 = L4_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L6_2 = A1_2.skill
  L7_2 = L6_2
  L6_2 = L6_2.target_camp
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L6_2(L7_2)
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = A1_2.source
    if L7_2 ~= L8_2 then
      L8_2 = L7_2.buff_effects
      L8_2 = L8_2.untargetable
      if L8_2 then
      else
        L8_2 = A1_2.skill
        L8_2 = L8_2.affected_units
        L8_2 = L8_2[L7_2]
        if L8_2 then
        else
          L8_2 = A1_2.affect_times
          L8_2 = L8_2[L7_2]
          if not L8_2 then
            L8_2 = 0
          end
          L9_2 = L2_2[1]
          if L8_2 > L9_2 then
          else
            L9_2 = Engine
            L9_2 = L9_2.calc_distance_linear
            L10_2 = L7_2.position
            L11_2 = A1_2.source
            L11_2 = L11_2.position
            L9_2 = L9_2(L10_2, L11_2)
            L10_2 = L24_1
            L9_2 = L9_2 - L10_2
            L10_2 = L2_2[2]
            if L9_2 > L10_2 then
            else
              L10_2 = A1_2.skill
              L10_2 = L10_2.min_range
              if L9_2 > L10_2 then
                L10_2 = A1_2.skill
                L10_2 = L10_2.max_range
                if L9_2 < L10_2 then
                  L3_2 = L7_2
                  L10_2 = {}
                  L11_2 = L8_2
                  L12_2 = L9_2
                  L10_2[1] = L11_2
                  L10_2[2] = L12_2
                  L2_2 = L10_2
                end
              end
            end
          end
        end
      end
    end
  end
  return L3_2
end

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 0
  L2_2 = A0_2.skill
  L2_2 = L2_2.unit
  L2_2 = L2_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.foreach_alive_unit
  L4_2 = A0_2.skill
  L5_2 = L4_2
  L4_2 = L4_2.target_camp
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = A0_2.source
    if L5_2 ~= L6_2 then
      L6_2 = L5_2.buff_effects
      L6_2 = L6_2.untargetable
      if L6_2 then
      else
        L1_2 = L1_2 + 1
      end
    end
  end
  L2_2 = math
  L2_2 = L2_2.min
  L3_2 = A0_2.jumps_remaining
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.jumps_remaining = L2_2
end

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = override_method
  L4_2 = L2_2.find_next_target
  L5_2 = L25_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.find_next_target = L3_2
  L3_2 = L26_1
  L4_2 = L2_2
  L3_2(L4_2)
  return L2_2
end

function L28_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[4]
  L3_2 = L2_2 * L3_2
  return L3_2
end

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = 0
  L3_2 = 40
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L5_2 = L4_2 * L3_2
  L2_2 = L2_2 + L5_2
  return L2_2
end

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroSpaceShaman_atk2
  if L2_2 then
    L3_2 = 0
    L5_2 = A1_2
    L4_2 = A1_2.gs_by_damage_type
    L4_2 = L4_2(L5_2)
    L3_2 = L3_2 + L4_2
    L5_2 = L2_2
    L4_2 = L2_2.calc_events_multiplier
    L4_2 = L4_2(L5_2)
    L6_2 = L2_2
    L5_2 = L2_2.calc_aoe_multiplier
    L5_2 = L5_2(L6_2)
    L7_2 = L2_2
    L6_2 = L2_2.calc_track_multiplier
    L6_2 = L6_2(L7_2)
    L8_2 = L2_2
    L7_2 = L2_2.calc_skill_portion
    L7_2 = L7_2(L8_2)
    L8_2 = L3_2 * L4_2
    L8_2 = L8_2 * L5_2
    L8_2 = L8_2 * L7_2
    L3_2 = L8_2 * L6_2
    L8_2 = A1_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[4]
    L8_2 = L3_2 * L8_2
    return L8_2
  end
  L3_2 = 0
  return L3_2
end

L31_1 = hero
L31_1 = L31_1.skills
L31_1 = L31_1.HeroSpaceShaman_ult
if L31_1 then
  L32_1 = override_method
  L33_1 = L31_1.start
  L34_1 = L6_1
  L32_1 = L32_1(L33_1, L34_1)
  L31_1.start = L32_1
  L32_1 = override_method
  L33_1 = L31_1.take_effect_at
  L34_1 = L7_1
  L32_1 = L32_1(L33_1, L34_1)
  L31_1.take_effect_at = L32_1
  L32_1 = override_method
  L33_1 = L31_1.finish
  L34_1 = L9_1
  L32_1 = L32_1(L33_1, L34_1)
  L31_1.finish = L32_1
  L32_1 = override_method
  L33_1 = L31_1.calc_events_multiplier
  L34_1 = L13_1
  L32_1 = L32_1(L33_1, L34_1)
  L31_1.calc_events_multiplier = L32_1
  L32_1 = override_method
  L33_1 = L31_1.select_target
  L34_1 = L12_1
  L32_1 = L32_1(L33_1, L34_1)
  L31_1.select_target = L32_1
  L32_1 = override_method
  L33_1 = L31_1.calc_gs
  L34_1 = L28_1
  L32_1 = L32_1(L33_1, L34_1)
  L31_1.calc_gs = L32_1
  L33_1 = L31_1
  L32_1 = L31_1.register_additional_buff
  L34_1 = L0_1
  L32_1(L33_1, L34_1)
  L33_1 = L31_1
  L32_1 = L31_1.register_additional_buff
  L34_1 = L1_1
  L32_1(L33_1, L34_1)
end
L32_1 = hero
L32_1 = L32_1.skills
L32_1 = L32_1.HeroSpaceShaman_atk2
if L32_1 then
  L33_1 = override_method
  L34_1 = L32_1.start
  L35_1 = L14_1
  L33_1 = L33_1(L34_1, L35_1)
  L32_1.start = L33_1
  L33_1 = override_method
  L34_1 = L32_1.select_target
  L35_1 = L15_1
  L33_1 = L33_1(L34_1, L35_1)
  L32_1.select_target = L33_1
  L33_1 = override_method
  L34_1 = L32_1.take_effect_at
  L35_1 = L16_1
  L33_1 = L33_1(L34_1, L35_1)
  L32_1.take_effect_at = L33_1
  L33_1 = override_method
  L34_1 = L32_1.take_effect_on
  L35_1 = L17_1
  L33_1 = L33_1(L34_1, L35_1)
  L32_1.take_effect_on = L33_1
  L33_1 = override_method
  L34_1 = L32_1.calc_events_multiplier
  L35_1 = L19_1
  L33_1 = L33_1(L34_1, L35_1)
  L32_1.calc_events_multiplier = L33_1
  L33_1 = override_method
  L34_1 = L32_1.calc_gs
  L35_1 = L28_1
  L33_1 = L33_1(L34_1, L35_1)
  L32_1.calc_gs = L33_1
end
L33_1 = hero
L33_1 = L33_1.skills
L33_1 = L33_1.HeroSpaceShaman_atk3
if L33_1 then
  L34_1 = override_method
  L35_1 = L33_1.start
  L36_1 = L20_1
  L34_1 = L34_1(L35_1, L36_1)
  L33_1.start = L34_1
  L34_1 = override_method
  L35_1 = L33_1.take_effect_on
  L36_1 = L23_1
  L34_1 = L34_1(L35_1, L36_1)
  L33_1.take_effect_on = L34_1
  L34_1 = override_method
  L35_1 = L33_1.create_buff
  L36_1 = L22_1
  L34_1 = L34_1(L35_1, L36_1)
  L33_1.create_buff = L34_1
  L34_1 = override_method
  L35_1 = L33_1.create_chain
  L36_1 = L27_1
  L34_1 = L34_1(L35_1, L36_1)
  L33_1.create_chain = L34_1
  L34_1 = override_method
  L35_1 = L33_1.calc_gs
  L36_1 = L28_1
  L34_1 = L34_1(L35_1, L36_1)
  L33_1.calc_gs = L34_1
end
L34_1 = hero
L34_1 = L34_1.skills
L34_1 = L34_1.HeroSpaceShaman_pasv
if L34_1 and L32_1 then
  L35_1 = override_method
  L36_1 = L32_1.power
  L37_1 = L18_1
  L35_1 = L35_1(L36_1, L37_1)
  L32_1.power = L35_1
  L35_1 = override_method
  L36_1 = L34_1.gs_by_damage_type
  L37_1 = L29_1
  L35_1 = L35_1(L36_1, L37_1)
  L34_1.gs_by_damage_type = L35_1
  L35_1 = override_method
  L36_1 = L34_1.calc_gs
  L37_1 = L30_1
  L35_1 = L35_1(L36_1, L37_1)
  L34_1.calc_gs = L35_1
end
L35_1 = hero
L35_1 = L35_1.skills
L35_1 = L35_1.HeroSpaceShaman_pasv2
if L35_1 and L31_1 then
  L36_1 = override_method
  L37_1 = L31_1.power
  L38_1 = L10_1
  L36_1 = L36_1(L37_1, L38_1)
  L31_1.power = L36_1
  L36_1 = override_method
  L37_1 = L31_1.take_effect_on
  L38_1 = L8_1
  L36_1 = L36_1(L37_1, L38_1)
  L31_1.take_effect_on = L36_1
  L36_1 = override_method
  L37_1 = L31_1.power
  L38_1 = L11_1
  L36_1 = L36_1(L37_1, L38_1)
  L35_1.power = L36_1
  L36_1 = override_method
  L37_1 = L35_1.calc_events_multiplier
  L38_1 = L13_1
  L36_1 = L36_1(L37_1, L38_1)
  L35_1.calc_events_multiplier = L36_1
  L36_1 = override_method
  L37_1 = L35_1.calc_gs
  L38_1 = L28_1
  L36_1 = L36_1(L37_1, L38_1)
  L35_1.calc_gs = L36_1
end
