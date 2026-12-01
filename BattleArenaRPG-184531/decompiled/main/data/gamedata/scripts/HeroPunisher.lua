local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.attack_counter
  if L3_2 == 1 then
    L4_2 = 283
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L5_2 = L5_2[L4_2]
    L6_2 = Buff
    L6_2 = L6_2.create
    L7_2 = L5_2
    L8_2 = A2_2
    L9_2 = A1_2.unit
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L8_2 = A2_2
    L7_2 = A2_2.add_buff
    L9_2 = L6_2
    L10_2 = A1_2.unit
    L7_2(L8_2, L9_2, L10_2)
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2.attack_counter
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L6_2 = L6_2 / 100
  L7_2 = L5_2 - 1
  L6_2 = L6_2 * L7_2
  L7_2 = 1 + L6_2
  L7_2 = L4_2 * L7_2
  return L7_2
end

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.unit
  L2_2 = L1_2.battle
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.foreach_alive_unit
    L5_2 = L1_2.opp_camp
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L8_2 = L6_2
      L7_2 = L6_2.remove_buff_by_id
      L9_2 = 283
      L7_2(L8_2, L9_2)
    end
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L2_1
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L2_1
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if A2_2 then
    L5_2 = A2_2
    L4_2 = A2_2.add_info_popup
    L6_2 = {}
    L6_2.field = "damage"
    L6_2.key = "battle.popup.slow_down"
    L4_2(L5_2, L6_2)
  end
  return L3_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.unit
  L5_2 = L4_2.proto
  L5_2 = L5_2.active_skin
  if L5_2 and L5_2 == 206 then
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L6_2 = L6_2.HeroPunisher_flame_skin_206
    if L6_2 then
      L7_2 = common
      L7_2 = L7_2.wraptable
      L8_2 = L3_2.def
      L9_2 = {}
      L9_2.effect = L6_2
      L7_2 = L7_2(L8_2, L9_2)
      L3_2.def = L7_2
    end
  end
  return L3_2
end

L7_1 = hero
L7_1 = L7_1.skills
L7_1 = L7_1.HeroPunisher_ult
if L7_1 then
  L9_1 = L7_1
  L8_1 = L7_1.register_additional_buff
  L10_1 = 283
  L8_1(L9_1, L10_1)
  L8_1 = override_method
  L9_1 = L7_1.power
  L10_1 = L1_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.power = L8_1
  L8_1 = override_method
  L9_1 = L7_1.interrupt
  L10_1 = L4_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.interrupt = L8_1
  L8_1 = override_method
  L9_1 = L7_1.take_effect_on
  L10_1 = L0_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.take_effect_on = L8_1
  L8_1 = override_method
  L9_1 = L7_1.finish
  L10_1 = L3_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.finish = L8_1
end
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroPunisher_atk3
if L8_1 then
  L9_1 = override_method
  L10_1 = L8_1.create_buff
  L11_1 = L5_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.create_buff = L9_1
end
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroPunisher_atk2
if L9_1 then
  L11_1 = L9_1
  L10_1 = L9_1.register_additional_effect
  L12_1 = Defs
  L12_1 = L12_1.effects
  L12_1 = L12_1.by_name
  L12_1 = L12_1.HeroPunisher_flame_skin_206
  L10_1(L11_1, L12_1)
  L10_1 = override_method
  L11_1 = L9_1.create_buff
  L12_1 = L6_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.create_buff = L10_1
end
