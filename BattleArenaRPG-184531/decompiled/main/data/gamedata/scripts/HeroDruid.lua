local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.unit
  L4_2 = L3_2.hp
  L4_2 = L4_2 - 1
  if A2_2 <= L4_2 then
    return A2_2
  else
    L6_2 = A1_2
    L5_2 = A1_2.add_absorb_stat
    L7_2 = A2_2
    L5_2(L6_2, L7_2)
    L5_2 = A2_2 - L4_2
    L6_2 = A1_2.shield
    if L5_2 < L6_2 then
      L6_2 = A1_2.shield
      L6_2 = L6_2 - L5_2
      A1_2.shield = L6_2
      L7_2 = L3_2
      L6_2 = L3_2.add_info_popup
      L8_2 = {}
      L8_2.field = "damage"
      L8_2.key = "battle.popup.shield"
      L8_2.pause = 0.5
      L6_2(L7_2, L8_2)
    else
      L5_2 = A1_2.shield
      A1_2.shield = 0
      L7_2 = L3_2
      L6_2 = L3_2.remove_buff
      L8_2 = A1_2
      L6_2(L7_2, L8_2)
    end
    L6_2 = A2_2 - L5_2
    return L6_2
  end
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_damaged
  L6_2 = L0_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_damaged = L4_2
  return L3_2
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroDruid_pasv2
  if L4_2 then
    L5_2 = L4_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    L6_2 = L4_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[2]
    L7_2 = pairs
    L8_2 = A2_2.def
    L8_2 = L8_2.tags
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      if L11_2 == "elf" then
        L6_2 = 1
        break
      end
    end
    L7_2 = A2_2.mp
    L9_2 = A2_2
    L8_2 = A2_2.set_mp
    L10_2 = A2_2.mp
    L11_2 = L5_2 * L6_2
    L10_2 = L10_2 + L11_2
    L8_2(L9_2, L10_2)
    L8_2 = A2_2.mp
    L8_2 = L8_2 - L7_2
    if 1 <= L8_2 then
      L10_2 = A2_2
      L9_2 = A2_2.add_info_popup
      L11_2 = {}
      L11_2.field = "mp"
      L12_2 = math
      L12_2 = L12_2.modf
      L13_2 = L8_2
      L12_2 = L12_2(L13_2)
      L11_2.str = L12_2
      L9_2(L10_2, L11_2)
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.unit
  L5_2 = L4_2.skills
  L5_2 = L5_2.HeroDruid_pasv2
  if L5_2 then
    L6_2 = L5_2.def
    L6_2 = L6_2.base_value
    L3_2 = L3_2 + L6_2
  end
  return L3_2
end

L4_1 = hero
L4_1 = L4_1.skills
L4_1 = L4_1.HeroDruid_atk3
if L4_1 then
  L5_1 = override_method
  L6_1 = L4_1.create_buff
  L7_1 = L1_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.create_buff = L5_1
end
L5_1 = hero
L5_1 = L5_1.skills
L5_1 = L5_1.HeroDruid_ult
if L5_1 then
  L6_1 = override_method
  L7_1 = L5_1.take_effect_on
  L8_1 = L2_1
  L6_1 = L6_1(L7_1, L8_1)
  L5_1.take_effect_on = L6_1
  L6_1 = hero
  L6_1 = L6_1.skills
  L6_1 = L6_1.HeroDruid_pasv2
  if L6_1 then
    L7_1 = override_method
    L8_1 = L5_1.power
    L9_1 = L3_1
    L7_1 = L7_1(L8_1, L9_1)
    L5_1.power = L7_1
  end
end
