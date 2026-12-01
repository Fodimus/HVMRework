local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 0.25
L1_1 = 3

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = L0_1
  if L4_2 <= L5_2 and 0 < L4_2 then
    L5_2 = relic
    L5_2 = L5_2.active_in_battle
    if not L5_2 then
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
  end
  return L3_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L2_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroArchangel_sp3
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroWitcher_epic_1_Sp3_FX
  L3_2(L4_2, L5_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.position
  L2_2 = L2_2[1]
  L3_2 = A0_2.position
  L3_2 = L3_2[1]
  if L2_2 >= L3_2 then
    L2_2 = A1_2.direction
    L2_2 = L2_2 < 0
    return L2_2
  else
    L2_2 = A1_2.direction
    L2_2 = 0 < L2_2
    return L2_2
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_affected_camp
  L5_2 = L2_2.opp_camp
  L6_2 = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L3_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.mp
    L3_3 = A1_3.mp
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = false
  L5_2 = 0
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L7_2 = #L3_2
  if 0 < L7_2 then
    L7_2 = ipairs
    L8_2 = L3_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L13_2 = L11_2
      L12_2 = L11_2.is_invulnerable
      L12_2 = L12_2(L13_2)
      if not L12_2 then
        if not L4_2 then
          L12_2 = L11_2.mp
          if L12_2 then
            goto lbl_41
          end
        end
        L12_2 = math
        L12_2 = L12_2.min
        L13_2 = L6_2
        L14_2 = L11_2.mp
        L12_2 = L12_2(L13_2, L14_2)
        ::lbl_41::
        L14_2 = L11_2
        L13_2 = L11_2.set_mp
        L15_2 = L11_2.mp
        L15_2 = L15_2 - L12_2
        L13_2 = L13_2(L14_2, L15_2)
        if L13_2 <= -1 then
          L15_2 = L11_2
          L14_2 = L11_2.add_info_popup
          L16_2 = {}
          L16_2.field = "mp"
          L17_2 = math
          L17_2 = L17_2.modf
          L18_2 = L13_2
          L17_2 = L17_2(L18_2)
          L16_2.str = L17_2
          L14_2(L15_2, L16_2)
          L15_2 = L11_2
          L14_2 = L11_2.add_effect
          L16_2 = {}
          L17_2 = Defs
          L17_2 = L17_2.effects
          L17_2 = L17_2.by_name
          L17_2 = L17_2.HeroArchangel_sp3
          L16_2.def = L17_2
          L17_2 = L5_1
          L18_2 = L2_2
          L19_2 = L11_2
          L17_2 = L17_2(L18_2, L19_2)
          L16_2.reflection = L17_2
          L14_2(L15_2, L16_2)
        end
        L14_2 = math
        L14_2 = L14_2.abs
        L15_2 = L13_2
        L14_2 = L14_2(L15_2)
        L6_2 = L6_2 - L14_2
        L5_2 = L5_2 + 1
      end
      L4_2 = true
      L12_2 = L1_1
      if L5_2 == L12_2 or L6_2 <= 0 then
        break
      end
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L8_2 = math
  L8_2 = L8_2.max
  L9_2 = L6_2
  L10_2 = 0
  L8_2 = L8_2(L9_2, L10_2)
  L7_2 = L7_2 - L8_2
  L9_2 = L2_2
  L8_2 = L2_2.set_mp
  L10_2 = L2_2.mp
  L10_2 = L10_2 + L7_2
  L8_2 = L8_2(L9_2, L10_2)
  if 0 < L8_2 then
    L10_2 = L2_2
    L9_2 = L2_2.add_info_popup
    L11_2 = {}
    L11_2.field = "mp"
    L12_2 = math
    L12_2 = L12_2.modf
    L13_2 = L8_2
    L12_2 = L12_2(L13_2)
    L11_2.str = L12_2
    L9_2(L10_2, L11_2)
  end
  L10_2 = L2_2
  L9_2 = L2_2.add_effect
  L11_2 = {}
  L12_2 = Defs
  L12_2 = L12_2.effects
  L12_2 = L12_2.by_name
  L12_2 = L12_2.HeroWitcher_epic_1_Sp3_FX
  L11_2.def = L12_2
  L9_2(L10_2, L11_2)
end

L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.apply_start_change
L10_1 = L3_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.apply_start_change = L8_1
L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.preload_resources
L10_1 = L4_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.preload_resources = L8_1
L7_1 = relic
L8_1 = {}
L9_1 = {}
L9_1.time = 0.5
L9_1.name = "wait"
L10_1 = {}
L10_1.time = 0
L10_1.name = "activate"
L10_1.on_start = L6_1
L8_1[1] = L9_1
L8_1[2] = L10_1
L7_1.stages = L8_1
