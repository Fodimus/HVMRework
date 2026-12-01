local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1
L0_1 = require
L1_1 = "model.battle.buffs.defend"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.area"
L1_1 = L1_1(L2_1)
L2_1 = 5019
L3_1 = {}
L4_1 = {}
L4_1.ult_area = "HeroBrat_sp1_area"
L4_1.load_ult_area = "HeroBrat#animation_HeroBrat_sp1_area"
L3_1.HeroBrat = L4_1
L4_1 = {}
L4_1.ult_area = "HeroBrat_sp1_area"
L4_1.load_ult_area = "HeroBrat#animation_HeroBrat_sp1_area"
L3_1.HeroBrat_rare_1 = L4_1
L4_1 = {}
L4_1.ult_area = "HeroBrat_epic_1_sp1_area"
L4_1.load_ult_area = "HeroBrat_epic_1#animation_HeroBrat_epic_1_sp1_area"
L3_1.HeroBrat_epic_1 = L4_1
L4_1 = {}
L4_1.ult_area = "HeroBrat_sp1_area"
L4_1.load_ult_area = "HeroBrat#animation_HeroBrat_sp1_area"
L3_1.HeroBrat_epic_2 = L4_1
L4_1 = {}
L4_1.ult_area = "HeroBrat_sp1_area"
L4_1.load_ult_area = "HeroBrat#animation_HeroBrat_sp1_area"
L3_1.HeroBrat_epic_3 = L4_1
L4_1 = {}
L4_1.ult_area = "HeroBrat_sp1_area"
L4_1.load_ult_area = "HeroBrat#animation_HeroBrat_sp1_area"
L3_1.HeroBrat_epic_4 = L4_1
L4_1 = {}
L4_1.ult_area = "HeroBrat_epic_5_sp1_area"
L4_1.load_ult_area = "HeroBrat_epic_5#animation_HeroBrat_epic_5_sp1_area"
L3_1.HeroBrat_epic_5 = L4_1
L4_1 = {}
L4_1.ult_area = "HeroBrat_sp1_area"
L4_1.load_ult_area = "HeroBrat#animation_HeroBrat_sp1_area"
L3_1.HeroBrat_epic_6 = L4_1
L4_1 = {}
L4_1.ult_area = "HeroBrat_epic_1_sp1_area"
L4_1.load_ult_area = "HeroBrat_epic_1#animation_HeroBrat_epic_1_sp1_area"
L3_1.HeroBrat_epic_7 = L4_1
L4_1 = {}
L4_1.ult_area = "HeroBrat_sp1_area"
L4_1.load_ult_area = "HeroBrat#animation_HeroBrat_sp1_area"
L3_1.HeroBrat_epic_8 = L4_1
L4_1 = {}
L4_1.ult_area = "HeroBrat_sp1_area"
L4_1.load_ult_area = "HeroBrat#animation_HeroBrat_sp1_area"
L3_1.HeroBrat_epic_9 = L4_1
L4_1 = {}
L4_1.ult_area = "HeroBrat_sp1_area"
L4_1.load_ult_area = "HeroBrat#animation_HeroBrat_sp1_area"
L3_1.HeroBrat_epic_10 = L4_1
L4_1 = {}
L4_1.ult_area = "HeroBrat_sp1_area"
L4_1.load_ult_area = "HeroBrat#animation_HeroBrat_sp1_area"
L3_1.HeroBrat_epic_11 = L4_1
L4_1 = {}
L4_1.ult_area = "HeroBrat_epic_12_sp1_area"
L4_1.load_ult_area = "HeroBrat_epic_12#animation_HeroBrat_epic_12_sp1_area"
L3_1.HeroBrat_epic_12 = L4_1
L4_1 = {}
L4_1.ult_area = "HeroBrat_epic_13_sp1_area"
L4_1.load_ult_area = "HeroBrat_epic_13#animation_HeroBrat_epic_13_sp1_area"
L3_1.HeroBrat_epic_13 = L4_1
L4_1 = {}
L4_1.ult_area = "HeroBrat_sp1_area"
L4_1.load_ult_area = "HeroBrat#animation_HeroBrat_sp1_area"
L3_1.HeroBrat_epic_14 = L4_1
L4_1 = {}
L4_1.ult_area = "HeroBrat_sp1_area"
L4_1.load_ult_area = "HeroBrat#animation_HeroBrat_sp1_area"
L3_1.HeroBrat_epic_15 = L4_1
L4_1 = {}
L4_1.ult_area = "HeroBrat_sp1_area"
L4_1.load_ult_area = "HeroBrat#animation_HeroBrat_sp1_area"
L3_1.HeroBrat_epic_16 = L4_1
L4_1 = {}
L4_1.ult_area = "HeroBrat_sp1_area"
L4_1.load_ult_area = "HeroBrat#animation_HeroBrat_sp1_area"
L3_1.HeroBrat_epic_17 = L4_1
L4_1 = {}
L4_1.ult_area = "HeroBrat_sp1_area"
L4_1.load_ult_area = "HeroBrat#animation_HeroBrat_sp1_area"
L3_1.HeroBrat_epic_18 = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = A1_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = nil
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2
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
      goto lbl_16
    end
  end
  L4_2 = A1_2
  L3_2 = A1_2.terminate
  L3_2(L4_2)
  do return end
  ::lbl_16::
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = A1_2.affect_camp
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = A1_2.affected_unit
    L7_2 = L7_2[L6_2]
    if not L7_2 then
      L7_2 = Engine
      L7_2 = L7_2.calc_distance_sq
      L8_2 = L6_2.position
      L9_2 = A1_2.position
      L7_2 = L7_2(L8_2, L9_2)
      L7_2 = L7_2 ^ 0.5
      L8_2 = A1_2.aoe
      if not (L7_2 < L8_2) then
        goto lbl_105
      end
      L8_2 = L6_2.self_camp
      L9_2 = A1_2.self_camp
      L8_2 = L8_2 == L9_2
      if L8_2 then
        L9_2 = A1_2.healing
        if L9_2 then
          goto lbl_47
        end
      end
      L9_2 = A1_2.damage
      ::lbl_47::
      L10_2 = A1_2.skill_pasv
      if L10_2 and L8_2 then
        L10_2 = A1_2.skill_pasv
        L10_2 = L10_2[2]
        L9_2 = L9_2 + L10_2
      else
        L10_2 = A1_2.skill_pasv
        if L10_2 then
          L10_2 = A1_2.skill_pasv
          L10_2 = L10_2[1]
          L9_2 = L9_2 + L10_2
        end
      end
      L10_2 = common
      L10_2 = L10_2.wraptable
      L11_2 = Defs
      L11_2 = L11_2.buffs
      L11_2 = L11_2.by_id
      L12_2 = A1_2.buff_id
      L11_2 = L11_2[L12_2]
      L12_2 = {}
      L13_2 = L9_2 or L13_2
      if not L9_2 then
        L13_2 = 0
      end
      L12_2.HEALTH_SUPPLY = L13_2
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = Buff
      L11_2 = L11_2.create
      L12_2 = L10_2
      L13_2 = L6_2
      L14_2 = A1_2.unit
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L11_2.area = A1_2
      L12_2 = override_method
      L13_2 = L11_2.on_added
      L14_2 = L4_1
      L12_2 = L12_2(L13_2, L14_2)
      L11_2.on_added = L12_2
      L12_2 = override_method
      L13_2 = L11_2.on_removed
      L14_2 = L5_1
      L12_2 = L12_2(L13_2, L14_2)
      L11_2.on_removed = L12_2
      L13_2 = L6_2
      L12_2 = L6_2.add_buff
      L14_2 = L11_2
      L15_2 = A1_2.unit
      L12_2(L13_2, L14_2, L15_2)
    else
      L7_2 = A1_2.affected_unit
      L7_2 = L7_2[L6_2]
      if L7_2 then
        L8_2 = L6_2
        L7_2 = L6_2.remove_buff
        L9_2 = A1_2.affected_unit
        L9_2 = L9_2[L6_2]
        L7_2(L8_2, L9_2)
      end
    end
    ::lbl_105::
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A1_2.affected_unit
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L5_2
    L7_2 = L5_2.remove_buff
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.def
  L5_2 = L5_2.aoe_radius
  L6_2 = 5
  L7_2 = common
  L7_2 = L7_2.copy
  L8_2 = A1_2.target
  L8_2 = L8_2.position
  L7_2 = L7_2(L8_2)
  L8_2 = L4_2.def
  L8_2 = L8_2.skelet
  L9_2 = {}
  L10_2 = Constants
  L10_2 = L10_2.camp
  L10_2 = L10_2.both
  L9_2.affected_camp = L10_2
  L9_2.position = L7_2
  L10_2 = L3_1[L8_2]
  L10_2 = L10_2.load_ult_area
  L9_2.effect = L10_2
  L10_2 = L6_2 + 1
  L9_2.interval = L10_2
  L9_2.time = L6_2
  L10_2 = L4_2.skills
  L10_2 = L10_2.HeroBrat_pasv2
  if L10_2 then
    L12_2 = L10_2
    L11_2 = L10_2.take_effect_at
    L13_2 = L7_2
    L14_2 = A3_2
    L11_2(L12_2, L13_2, L14_2)
  end
  L11_2 = {}
  L11_2.aoe = L5_2
  L12_2 = A1_2.buff_def
  L12_2 = L12_2.id
  L11_2.buff_id = L12_2
  L12_2 = A1_2.buff_def
  L12_2 = L12_2.HEALTH_SUPPLY
  L11_2.damage = L12_2
  L12_2 = A1_2.def
  L12_2 = L12_2.script_args
  L12_2 = L12_2[1]
  L11_2.healing = L12_2
  if L10_2 then
    L12_2 = L10_2.def
    L12_2 = L12_2.script_args
    if L12_2 then
      goto lbl_51
    end
  end
  L12_2 = nil
  ::lbl_51::
  L11_2.skill_pasv = L12_2
  L12_2 = L1_1.create
  L13_2 = L4_2
  L14_2 = L9_2
  L15_2 = L11_2
  L12_2 = L12_2(L13_2, L14_2, L15_2)
  L13_2 = override_method
  L14_2 = L12_2.update
  L15_2 = L6_1
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.update = L13_2
  L13_2 = override_method
  L14_2 = L12_2.terminate
  L15_2 = L7_1
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.terminate = L13_2
  L13_2 = {}
  L12_2.affected_unit = L13_2
  L13_2 = L4_2.battle
  L14_2 = L13_2
  L13_2 = L13_2.add_area
  L15_2 = L12_2
  L13_2(L14_2, L15_2)
end

function L9_1(A0_2, A1_2)
  local L2_2
  L2_2 = 2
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
  L6_2 = L2_1
  L5_2 = L5_2[L6_2]
  L6_2 = L0_1.create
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
  L4_2 = L2_1
  L2_2(L3_2, L4_2)
  A1_2.attack_counter = 0
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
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
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.get_affected_camp
  L6_2 = A1_2
  L5_2 = A1_2.affected_camp
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A1_2.unit
    if L8_2 ~= L9_2 then
      L9_2 = L8_2.buff_effects
      L9_2 = L9_2.untargetable
      if not L9_2 then
        L9_2 = Engine
        L9_2 = L9_2.calc_distance_linear
        L10_2 = L8_2.position
        L11_2 = A1_2.unit
        L11_2 = L11_2.position
        L9_2 = L9_2(L10_2, L11_2)
        L10_2 = A1_2.affected_units
        L10_2 = L10_2[L8_2]
        if not L10_2 then
          L10_2 = 0
        end
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = A1_2.target_list
        L13_2 = {}
        L13_2.time = L10_2
        L13_2.distance = L9_2
        L13_2.unit = L8_2
        L11_2(L12_2, L13_2)
      end
    end
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = A1_2.target_list
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.time
    L3_3 = A1_3.time
    if L2_3 == L3_3 then
      L2_3 = A0_3.distance
      L3_3 = A1_3.distance
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    L2_3 = A0_3.time
    L3_3 = A1_3.time
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.target_list
  L4_2 = L4_2[1]
  if L4_2 then
    L5_2 = A1_2.affected_units
    L6_2 = L4_2.unit
    L7_2 = A1_2.affected_units
    L8_2 = L4_2.unit
    L7_2 = L7_2[L8_2]
    if not L7_2 then
      L7_2 = 0
    end
    L7_2 = L7_2 + 1
    L5_2[L6_2] = L7_2
    L5_2 = L4_2.unit
    A1_2.target = L5_2
    L5_2 = A1_2.target
    return L5_2
  end
  L5_2 = A1_2.target
  return L5_2
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if A2_2 then
    L5_2 = A1_2.affected_units
    L6_2 = A1_2.affected_units
    L6_2 = L6_2[A2_2]
    if not L6_2 then
      L6_2 = 0
    end
    L6_2 = L6_2 + 1
    L5_2[A2_2] = L6_2
    if L3_2 then
      L6_2 = A2_2
      L5_2 = A2_2.take_damage
      L7_2 = {}
      L8_2 = A1_2.def
      L8_2 = L8_2.script_args
      L8_2 = L8_2[1]
      L7_2.amount = L8_2
      L8_2 = Constants
      L8_2 = L8_2.damage_type
      L8_2 = L8_2.holy
      L7_2.damage_type = L8_2
      L7_2.field = "mp"
      L8_2 = A1_2.unit
      L7_2.source = L8_2
      L5_2(L6_2, L7_2)
    end
  end
end

function L14_1(A0_2, A1_2, A2_2, A3_2)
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
      L5_2 = {}
      A1_2.target_list = L5_2
    end
  end
end

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L6_2 = #L5_2
  if L6_2 < 1 then
    return
  end
  L7_2 = L4_2.battle
  L7_2 = L7_2.rand
  L9_2 = L7_2
  L8_2 = L7_2.random
  L10_2 = A1_2.def
  L10_2 = L10_2.script_args
  L10_2 = L10_2[1]
  L11_2 = A1_2.def
  L11_2 = L11_2.script_args
  L11_2 = L11_2[2]
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = math
  L9_2 = L9_2.min
  L10_2 = L8_2
  L11_2 = L6_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = 1
  L11_2 = L9_2
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L15_2 = L7_2
    L14_2 = L7_2.random
    L16_2 = 1
    L17_2 = #L5_2
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    L15_2 = L5_2[L14_2]
    L17_2 = A1_2
    L16_2 = A1_2.take_effect_on
    L18_2 = L15_2
    L19_2 = L4_2
    L16_2(L17_2, L18_2, L19_2)
    L16_2 = table
    L16_2 = L16_2.remove
    L17_2 = L5_2
    L18_2 = L14_2
    L16_2(L17_2, L18_2)
  end
end

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L4_2 = -10
  L5_2 = 5
  if L3_2 < 0 then
    L6_2 = L3_2 * L4_2
    if L6_2 then
      goto lbl_15
    end
  end
  L6_2 = L3_2 * L5_2
  ::lbl_15::
  L7_2 = A1_2.unit
  L7_2 = L7_2.skills
  L7_2 = L7_2.HeroBrat_ult
  L8_2 = 5
  if L7_2 then
    L9_2 = L7_2.buff_def
    L8_2 = L9_2.time
  end
  L6_2 = L6_2 * L8_2
  L2_2 = L2_2 + L6_2
  return L2_2
end

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = 0
  L3_2 = A1_2.unit
  L3_2 = L3_2.skills
  L3_2 = L3_2.HeroBrat_ult
  if L3_2 then
    L4_2 = L3_2.def
    L2_2 = L4_2.aoe_radius
    if not L2_2 or L2_2 == 0 then
      L2_2 = 50
    end
    if 0 < L2_2 then
      L4_2 = L2_2 - 50
      L4_2 = L4_2 * 0.25
      L2_2 = 50 + L4_2
    end
    L2_2 = L2_2 / 50
  end
  return L2_2
end

function L18_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroBrat_ult
if L19_1 then
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_effect
  L22_1 = Defs
  L22_1 = L22_1.effects
  L22_1 = L22_1.by_name
  L23_1 = hero
  L23_1 = L23_1.def
  L23_1 = L23_1.skelet
  L23_1 = L3_1[L23_1]
  L23_1 = L23_1.ult_area
  L22_1 = L22_1[L23_1]
  L20_1(L21_1, L22_1)
  L20_1 = override_method
  L21_1 = L19_1.take_effect_at
  L22_1 = L8_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.take_effect_at = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroBrat_atk2
if L20_1 then
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_buff
  L23_1 = L2_1
  L21_1(L22_1, L23_1)
  L21_1 = {}
  L20_1.target_list = L21_1
  L21_1 = override_method
  L22_1 = L20_1.start
  L23_1 = L10_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.start = L21_1
  L21_1 = override_method
  L22_1 = L20_1.select_target
  L23_1 = L12_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.select_target = L21_1
  L21_1 = override_method
  L22_1 = L20_1.calc_events_multiplier
  L23_1 = L9_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.calc_events_multiplier = L21_1
  L21_1 = override_method
  L22_1 = L20_1.take_effect_at
  L23_1 = L14_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_at = L21_1
  L21_1 = override_method
  L22_1 = L20_1.take_effect_on
  L23_1 = L13_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_on = L21_1
  L21_1 = override_method
  L22_1 = L20_1.finish
  L23_1 = L11_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.finish = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroBrat_atk3
if L21_1 then
  L22_1 = override_method
  L23_1 = L21_1.take_effect_at
  L24_1 = L15_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.take_effect_at = L22_1
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroBrat_pasv2
if L22_1 then
  L23_1 = override_method
  L24_1 = L22_1.gs_by_buff
  L25_1 = L16_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.gs_by_buff = L23_1
  L23_1 = override_method
  L24_1 = L22_1.calc_aoe_multiplier
  L25_1 = L17_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.calc_aoe_multiplier = L23_1
  L23_1 = override_method
  L24_1 = L22_1.calc_events_multiplier
  L25_1 = L18_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.calc_events_multiplier = L23_1
end
