local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.add_hide_hp
  L3_2(L4_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_hide_hp
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = {}
  A1_2.affected_units = L4_2
  L4_2 = {}
  A1_2.target_list = L4_2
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

function L6_1(A0_2, A1_2)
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

function L7_1(A0_2, A1_2, A2_2)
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

function L8_1(A0_2, A1_2, A2_2, A3_2)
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
      L5_2 = A1_2.affected_units
      L6_2 = A1_2.target
      L7_2 = A1_2.affected_units
      L8_2 = A1_2.target
      L7_2 = L7_2[L8_2]
      if not L7_2 then
        L7_2 = 0
      end
      L7_2 = L7_2 + 1
      L5_2[L6_2] = L7_2
      A1_2.target = nil
      L5_2 = {}
      A1_2.target_list = L5_2
    end
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 + A2_2
  A1_2.attack_timer = L3_2
  L3_2 = A1_2.attack_timer
  L4_2 = A1_2.interval
  if L3_2 >= L4_2 then
    L3_2 = A1_2.unit
    L3_2 = L3_2.skills
    L3_2 = L3_2.HeroAcrobat_pasv
    L5_2 = L3_2
    L4_2 = L3_2.take_effect_at
    L4_2(L5_2)
    A1_2.attack_timer = 0
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroAcrobat_pasv
  if L4_2 then
    L5_2 = L4_2.pasv_triggered
    L6_2 = L4_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[2]
    if L5_2 < L6_2 then
      L5_2 = A1_2.hp
      L6_2 = A1_2.attribs
      L6_2 = L6_2.HP
      L5_2 = L5_2 / L6_2
      L6_2 = L4_2.used
      if L6_2 then
        L6_2 = L4_2.def
        L6_2 = L6_2.script_args
        L6_2 = L6_2[1]
        if L5_2 > L6_2 then
          L4_2.used = nil
        end
      else
        L6_2 = L4_2.def
        L6_2 = L6_2.script_args
        L6_2 = L6_2[1]
        if L5_2 < L6_2 then
          L6_2 = Defs
          L6_2 = L6_2.buffs
          L6_2 = L6_2.by_id
          L7_2 = L4_2.def
          L7_2 = L7_2.script_args
          L7_2 = L7_2[3]
          L6_2 = L6_2[L7_2]
          L7_2 = Buff
          L7_2 = L7_2.create
          L8_2 = L6_2
          L9_2 = A1_2
          L10_2 = A1_2
          L7_2 = L7_2(L8_2, L9_2, L10_2)
          L7_2.attack_timer = 0
          L7_2.interval = 1
          L8_2 = override_method
          L9_2 = L7_2.update
          L10_2 = L9_1
          L8_2 = L8_2(L9_2, L10_2)
          L7_2.update = L8_2
          L9_2 = A1_2
          L8_2 = A1_2.add_buff
          L10_2 = L7_2
          L11_2 = A1_2
          L8_2(L9_2, L10_2, L11_2)
          L4_2.used = true
          L8_2 = L4_2.pasv_triggered
          L8_2 = L8_2 + 1
          L4_2.pasv_triggered = L8_2
        end
      end
    end
  end
  return L3_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroAcrobat_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = A1_2.unit
      L6_2 = L6_2.skills
      L6_2 = L6_2.HeroAcrobat_pasv2
      if L6_2 then
        L8_2 = L6_2
        L7_2 = L6_2.take_effect_on
        L9_2 = A2_2
        L7_2(L8_2, L9_2)
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroAcrobat_ult
if L13_1 then
  L14_1 = override_method
  L15_1 = L13_1.start
  L16_1 = L2_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.start = L14_1
  L14_1 = override_method
  L15_1 = L13_1.finish
  L16_1 = L3_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.finish = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroAcrobat_atk3
if L14_1 then
  L15_1 = {}
  L14_1.target_list = L15_1
  L15_1 = {}
  L14_1.affected_units = L15_1
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_buff
  L17_1 = L0_1
  L15_1(L16_1, L17_1)
  L15_1 = override_method
  L16_1 = L14_1.start
  L17_1 = L5_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.start = L15_1
  L15_1 = override_method
  L16_1 = L14_1.take_effect_at
  L17_1 = L8_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.take_effect_at = L15_1
  L15_1 = override_method
  L16_1 = L14_1.select_target
  L17_1 = L7_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.select_target = L15_1
  L15_1 = override_method
  L16_1 = L14_1.calc_events_multiplier
  L17_1 = L4_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.calc_events_multiplier = L15_1
  L15_1 = override_method
  L16_1 = L14_1.finish
  L17_1 = L6_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.finish = L15_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroAcrobat_pasv
if L15_1 then
  L16_1 = hero
  L17_1 = override_method
  L18_1 = hero
  L18_1 = L18_1.set_hp
  L19_1 = L10_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.set_hp = L17_1
  L15_1.pasv_triggered = 0
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroAcrobat_pasv2
if L16_1 then
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L19_1 = L19_1.HeroBladesKing_ult
  L17_1(L18_1, L19_1)
  L17_1 = override_method
  L18_1 = L13_1.take_effect_on
  L19_1 = L12_1
  L17_1 = L17_1(L18_1, L19_1)
  L13_1.take_effect_on = L17_1
  L17_1 = override_method
  L18_1 = L13_1.power
  L19_1 = L11_1
  L17_1 = L17_1(L18_1, L19_1)
  L13_1.power = L17_1
end
