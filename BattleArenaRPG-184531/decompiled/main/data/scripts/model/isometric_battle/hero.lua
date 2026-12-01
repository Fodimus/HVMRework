local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.isometric_battle.unit"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.isometric_battle.engine"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L4_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = L0_1.merge
  L7_2 = A2_2 or L7_2
  if not A2_2 then
    L7_2 = {}
  end
  L8_2 = {}
  L8_2.estimate_rank = false
  L8_2.estimate_skill = false
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  A0_2.will_cast_manual_skill = false
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.baseclass
  L1_2 = L1_2.init_attribs
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.apply_depths_chaos_attribs
  L1_2(L2_2)
end

L4_1.init_attribs = L5_1
L5_1 = {}
L6_1 = {}
L6_1.HP = 18
L6_1.PHYSICAL_ARMOR = 0.15
L5_1.STRENGTH = L6_1
L6_1 = {}
L6_1.MAGIC_STRENGTH = 2.4
L6_1.MAGIC_RESISTANCE = 0.1
L5_1.INTELLIGENCE = L6_1
L6_1 = {}
L6_1.PHYSICAL_DAMAGE = 0.4
L6_1.PHYSICAL_CRIT = 0.4
L6_1.PHYSICAL_ARMOR = 0.08
L5_1.AGILITY = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = A0_2.battle
  if not L1_2 then
    return
  end
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2.battle
  L3_2 = L3_2.active_buffs
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = assert
    L8_2 = L6_2.passive_attr
    L7_2 = L7_2(L8_2)
    L8_2 = L1_2[L7_2]
    if not L8_2 then
      L8_2 = {}
      L1_2[L7_2] = L8_2
    end
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L1_2[L7_2]
    L10_2 = L6_2
    L8_2(L9_2, L10_2)
  end
  L2_2 = pairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.attribs
    L7_2 = L7_2[L5_2]
    L8_2 = 0
    L9_2 = ipairs
    L10_2 = L6_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L13_2.add
      if L14_2 then
        L14_2 = L0_1.str_round
        L15_2 = L13_2.value
        L14_2 = L14_2(L15_2)
        L8_2 = L8_2 + L14_2
      else
        L14_2 = L0_1.str_round
        L15_2 = L13_2.value
        L15_2 = L15_2 / 100
        L15_2 = L7_2 * L15_2
        L14_2 = L14_2(L15_2)
        L8_2 = L8_2 + L14_2
      end
    end
    L9_2 = A0_2.attribs
    L10_2 = L0_1.str_round
    L11_2 = A0_2.attribs
    L11_2 = L11_2[L5_2]
    if not L11_2 then
      L11_2 = 0
    end
    L10_2 = L10_2(L11_2)
    L10_2 = L10_2 + L8_2
    L9_2[L5_2] = L10_2
    L9_2 = L5_1[L5_2]
    if L9_2 then
      L9_2 = L5_1[L5_2]
      L10_2 = pairs
      L11_2 = L9_2
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        L15_2 = A0_2.attribs
        L16_2 = L0_1.str_round
        L17_2 = A0_2.attribs
        L17_2 = L17_2[L13_2]
        L18_2 = L0_1.str_round
        L19_2 = L8_2 * L14_2
        L18_2 = L18_2(L19_2)
        L17_2 = L17_2 + L18_2
        L16_2 = L16_2(L17_2)
        L15_2[L13_2] = L16_2
      end
    end
  end
  L2_2 = ipairs
  L3_2 = A0_2.battle
  L3_2 = L3_2.active_debuffs
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = assert
    L8_2 = L6_2.tag
    L7_2 = L7_2(L8_2)
    L8_2 = A0_2.attribs
    L8_2 = L8_2[L7_2]
    if L8_2 then
      if L7_2 == "SPEED_MOD" then
        L8_2 = A0_2.attribs
        L9_2 = L0_1.str_round
        L10_2 = L0_1.str_round
        L11_2 = L6_2.value
        L11_2 = L11_2 / 100
        L11_2 = 1 - L11_2
        L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L10_2(L11_2)
        L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
        L8_2[L7_2] = L9_2
      else
        L8_2 = A0_2.attribs
        L8_2 = L8_2[L7_2]
        if L8_2 == 0 then
          L8_2 = 1
          if L8_2 then
            goto lbl_124
          end
        end
        L8_2 = A0_2.attribs
        L8_2 = L8_2[L7_2]
        ::lbl_124::
        L9_2 = L0_1.str_round
        L10_2 = L6_2.value
        L10_2 = L10_2 / 100
        L10_2 = L8_2 * L10_2
        L9_2 = L9_2(L10_2)
        L10_2 = A0_2.attribs
        L11_2 = L0_1.str_round
        L12_2 = A0_2.attribs
        L12_2 = L12_2[L7_2]
        if not L12_2 then
          L12_2 = 0
        end
        L11_2 = L11_2(L12_2)
        L11_2 = L11_2 - L9_2
        L10_2[L7_2] = L11_2
      end
    end
  end
end

L4_1.apply_depths_chaos_attribs = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L4_1.is_out_of_view = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.move
  if not L2_2 then
    L2_2 = A0_2.destination
    if not L2_2 then
      goto lbl_22
    end
  end
  L2_2 = A0_2.current_skill
  if L2_2 then
    L2_2 = A0_2.current_skill
    L3_2 = A0_2.manual_skill
    if L2_2 ~= L3_2 then
      L2_2 = A0_2.current_skill
      L3_2 = L2_2
      L2_2 = L2_2.interrupt
      L2_2(L3_2)
    end
  end
  ::lbl_22::
end

L4_1.update = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.buff_effects
  L2_2 = L2_2.building
  if not L2_2 then
    L2_2 = A0_2.buff_effects
    L2_2 = L2_2.immoblilize
  end
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.do_idle
    L3_2(L4_2)
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.is_main_hero
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A0_2.destination
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.find_destination_path
      L5_2 = A0_2.destination
      L5_2 = L5_2.position
      L3_2 = L3_2(L4_2, L5_2)
      if L3_2 then
        L4_2 = L2_1.calc_distance_sq
        L5_2 = A0_2.destination
        L5_2 = L5_2.position
        L6_2 = A0_2.position
        L4_2 = L4_2(L5_2, L6_2)
        L5_2 = A0_2.radius
        L6_2 = A0_2.radius
        L5_2 = L5_2 * L6_2
        L6_2 = A0_2.speeder
        L5_2 = L5_2 * L6_2
        L6_2 = A0_2.speeder
        L5_2 = L5_2 * L6_2
        if L4_2 <= L5_2 then
          L6_2 = A0_2
          L5_2 = A0_2.do_idle
          L5_2(L6_2)
          A0_2.destination = nil
        else
          L6_2 = A0_2
          L5_2 = A0_2.do_walk
          L7_2 = L3_2
          L5_2(L6_2, L7_2)
        end
      else
        L5_2 = A0_2
        L4_2 = A0_2.walk_to_destination
        L6_2 = A0_2.destination
        L4_2(L5_2, L6_2)
      end
    else
      L3_2 = A0_2.move
      if L3_2 then
        L4_2 = A0_2
        L3_2 = A0_2.do_walk
        L5_2 = A0_2.move
        L3_2(L4_2, L5_2)
      else
        L3_2 = L4_1.baseclass
        L3_2 = L3_2.process_ai
        L4_2 = A0_2
        L5_2 = A1_2
        L3_2(L4_2, L5_2)
      end
    end
  else
    L3_2 = L4_1.baseclass
    L3_2 = L3_2.process_ai
    L4_2 = A0_2
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
end

L4_1.process_ai = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L2_2 = A0_2.ai_target
  if L2_2 then
    L2_2 = A0_2.ai_target
    L3_2 = L2_2
    L2_2 = L2_2.is_alive
    L2_2 = L2_2(L3_2)
    if L2_2 then
      A0_2.destination_path = nil
      return
    end
  end
  L2_2 = A1_2
  L3_2 = L2_1.transform_to_orth
  L4_2 = A0_2.position
  L4_2 = L4_2[1]
  L5_2 = A0_2.position
  L5_2 = L5_2[2]
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.orth_to_grid
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = math
  L6_2 = L6_2.floor
  L7_2 = L4_2[1]
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2 + 1
  L7_2 = math
  L7_2 = L7_2.floor
  L8_2 = L4_2[2]
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2 + 1
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = L2_1.iso_to_grid
  L7_2 = L2_2[1]
  L8_2 = L2_2[2]
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2[1]
  L8_2 = L4_2[1]
  L7_2 = L7_2 - L8_2
  L8_2 = L6_2[2]
  L9_2 = L4_2[2]
  L8_2 = L8_2 - L9_2
  L9_2 = L7_2 * L7_2
  L10_2 = L8_2 * L8_2
  L9_2 = L9_2 + L10_2
  L9_2 = L9_2 ^ 0.5
  L10_2 = {}
  L11_2 = L7_2 / L9_2
  L12_2 = L8_2 / L9_2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L11_2 = L2_1.radius_raycast
  L12_2 = A0_2.battle
  L12_2 = L12_2.map
  L13_2 = L4_2
  L14_2 = L10_2
  L15_2 = L9_2
  L16_2 = A0_2.radius
  L17_2 = L2_1.tile_size
  L16_2 = L16_2 / L17_2
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
  if not L11_2 then
    return A1_2
  end
  L11_2 = L2_1.a_star_search
  L12_2 = A0_2.battle
  L12_2 = L12_2.map
  L13_2 = L5_2
  L14_2 = L6_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  A0_2.destination_path = L11_2
  L11_2 = A0_2.destination_path
  if not L11_2 then
    return
  end
  L11_2 = A0_2.destination_path
  L11_2 = #L11_2
  L12_2 = nil
  L13_2 = L11_2
  L14_2 = 1
  L15_2 = -1
  for L16_2 = L13_2, L14_2, L15_2 do
    L17_2 = A0_2.destination_path
    L17_2 = L17_2[L16_2]
    L18_2 = L17_2[1]
    L18_2 = L18_2 - 0.5
    L19_2 = L4_2[1]
    L18_2 = L18_2 - L19_2
    L19_2 = L17_2[2]
    L19_2 = L19_2 - 0.5
    L20_2 = L4_2[2]
    L19_2 = L19_2 - L20_2
    L20_2 = L18_2 * L18_2
    L21_2 = L19_2 * L19_2
    L20_2 = L20_2 + L21_2
    L20_2 = L20_2 ^ 0.5
    L21_2 = {}
    L22_2 = L18_2 / L20_2
    L23_2 = L19_2 / L20_2
    L21_2[1] = L22_2
    L21_2[2] = L23_2
    L22_2 = L2_1.radius_raycast
    L23_2 = A0_2.battle
    L23_2 = L23_2.map
    L24_2 = L4_2
    L25_2 = L21_2
    L26_2 = L20_2
    L27_2 = A0_2.radius
    L28_2 = L2_1.tile_size
    L27_2 = L27_2 / L28_2
    L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2, L27_2)
    if not L22_2 then
      L12_2 = L17_2
      break
    end
  end
  L13_2 = A1_2
  if L12_2 then
    L14_2 = L12_2[1]
    L15_2 = L6_2[1]
    if L14_2 == L15_2 then
      L14_2 = L12_2[2]
      L15_2 = L6_2[2]
      if L14_2 == L15_2 then
        goto lbl_131
      end
    end
    L14_2 = L2_1.grid_to_iso
    L15_2 = L12_2[1]
    L16_2 = L12_2[2]
    L14_2 = L14_2(L15_2, L16_2)
    L13_2 = L14_2
  end
  ::lbl_131::
  return L13_2
end

L4_1.find_destination_path = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.is_alive
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L1_2 = A0_2.walk_velocity
  L1_2[1] = 0
  L1_2 = A0_2.walk_velocity
  L1_2[2] = 0
  L2_2 = A0_2
  L1_2 = A0_2.update_velocity
  L1_2(L2_2)
  L1_2 = A0_2.idle_action
  L2_2 = A0_2.state
  L3_2 = L3_1.unit_state
  L3_2 = L3_2.idle
  if L2_2 ~= L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.change_state
    L4_2 = L3_1.unit_state
    L4_2 = L4_2.idle
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.set_action
    L4_2 = L1_2
    L5_2 = true
    L2_2(L3_2, L4_2, L5_2)
  end
  L2_2 = A0_2.action_name
  if L2_2 ~= L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.set_action
    L4_2 = L1_2
    L5_2 = true
    L2_2(L3_2, L4_2, L5_2)
  end
end

L4_1.do_idle = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = 0
  L2_2 = 0
  L4_2 = A0_2
  L3_2 = A0_2.is_main_hero
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = A0_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.foreach_alive_unit
    L5_2 = A0_2.self_camp
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L7_2 = L2_1.calc_distance_sq
      L8_2 = A0_2.position
      L9_2 = L6_2.position
      L7_2 = L7_2(L8_2, L9_2)
      L7_2 = L7_2 ^ 0.5
      L8_2 = A0_2.radius
      L9_2 = L6_2.radius
      L8_2 = L8_2 + L9_2
      L8_2 = L8_2 - L7_2
      L9_2 = 0 < L8_2
      if A0_2 ~= L6_2 and L9_2 then
        L10_2 = L6_2.collide
        if not L10_2 then
          L10_2 = A0_2.position
          L10_2 = L10_2[1]
          L11_2 = L6_2.position
          L11_2 = L11_2[1]
          L10_2 = L10_2 - L11_2
          L11_2 = A0_2.position
          L11_2 = L11_2[2]
          L12_2 = L6_2.position
          L12_2 = L12_2[2]
          L11_2 = L11_2 - L12_2
          if L7_2 ~= 0 then
            L12_2 = L10_2 / L7_2
            L12_2 = L12_2 * L8_2
            L1_2 = L1_2 + L12_2
            L12_2 = L11_2 / L7_2
            L12_2 = L12_2 * L8_2
            L2_2 = L2_2 + L12_2
          end
        end
      end
    end
  end
  L3_2 = A0_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = A0_2.opp_camp
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = L2_1.calc_distance_sq
    L8_2 = A0_2.position
    L9_2 = L6_2.position
    L7_2 = L7_2(L8_2, L9_2)
    L7_2 = L7_2 ^ 0.5
    L8_2 = A0_2.radius
    L9_2 = L6_2.radius
    L8_2 = L8_2 + L9_2
    L8_2 = L8_2 - L7_2
    L9_2 = 0 < L8_2
    if A0_2 ~= L6_2 and L9_2 then
      L10_2 = A0_2.position
      L10_2 = L10_2[1]
      L11_2 = L6_2.position
      L11_2 = L11_2[1]
      L10_2 = L10_2 - L11_2
      L11_2 = A0_2.position
      L11_2 = L11_2[2]
      L12_2 = L6_2.position
      L12_2 = L12_2[2]
      L11_2 = L11_2 - L12_2
      if L7_2 ~= 0 then
        L12_2 = L10_2 / L7_2
        L12_2 = L12_2 * L8_2
        L1_2 = L1_2 + L12_2
        L12_2 = L11_2 / L7_2
        L12_2 = L12_2 * L8_2
        L2_2 = L2_2 + L12_2
      end
    end
  end
  L3_2 = L1_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L4_1.collide_with_units = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.destination
  if L2_2 then
    A0_2.destination = nil
  end
  A0_2.move = A1_2
end

L4_1.set_move = L6_1

function L6_1(A0_2)
  local L1_2
end

L4_1.hurt = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.delegate
  if L1_2 then
    L1_2 = A0_2.delegate
    L1_2 = L1_2.play_portal_anim
    if L1_2 then
      L1_2 = A0_2.delegate
      L2_2 = L1_2
      L1_2 = L1_2.play_portal_anim
      L1_2(L2_2)
    end
  end
end

L4_1.play_portal_anim = L6_1
return L4_1
