local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = 0.25
L1_1 = 200

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = L0_1
  if L4_2 <= L5_2 then
    L5_2 = relic
    L5_2 = L5_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.check_alive_ally
      L5_2 = L5_2(L6_2)
      if L5_2 or 0 < L4_2 then
        L6_2 = relic
        L7_2 = L6_2
        L6_2 = L6_2.activate
        L6_2(L7_2)
      end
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

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.unit
  L3_2 = common
  L3_2 = L3_2.wraptable
  L4_2 = assert
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.buff
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L5_2.time = L6_2
  L5_2.not_need_mod = true
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.search_all_targets
  L6_2 = L2_2.opp_camp
  L7_2 = {}
  L7_2.enchanted = true
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = Engine
    L10_2 = L10_2.calc_distance_linear
    L11_2 = L9_2.position
    L12_2 = L2_2.position
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L1_1
    if L10_2 <= L11_2 then
      L11_2 = Buff
      L11_2 = L11_2.create
      L12_2 = L3_2
      L13_2 = L9_2
      L14_2 = L2_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L12_2 = L3_2.time
      L11_2.timer = L12_2
      L13_2 = A0_2
      L12_2 = A0_2.apply_buff
      L14_2 = L9_2
      L15_2 = L11_2
      L12_2(L13_2, L14_2, L15_2)
    end
  end
end

L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.apply_start_change
L8_1 = L3_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.apply_start_change = L6_1
L5_1 = relic
L5_1.cast_after_death = true
L5_1 = relic
L6_1 = {}
L7_1 = {}
L7_1.time = 0.5
L7_1.name = "wait"
L8_1 = {}
L8_1.time = 0
L8_1.name = "activate"
L8_1.on_start = L4_1
L6_1[1] = L7_1
L6_1[2] = L8_1
L5_1.stages = L6_1
