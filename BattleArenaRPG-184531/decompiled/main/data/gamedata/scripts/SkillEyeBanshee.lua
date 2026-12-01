local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2.buff_effects
  L4_2 = L4_2.stun
  if L4_2 then
    L4_2 = A1_2.active_in_battle
    if not L4_2 then
      L4_2 = L3_2.relic_ban
      if not L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.activate
        L4_2(L5_2)
      end
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.unit
  L3_2 = 0
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = assert
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.buff
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2.time = L7_2
  L6_2.not_need_mod = true
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.search_all_targets
  L7_2 = L2_2.opp_camp
  L8_2 = {}
  L8_2.enchanted = true
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = 1
  L7_2 = 2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L11_2 = A0_2
    L10_2 = A0_2.get_random_target
    L12_2 = L5_2
    L10_2, L11_2 = L10_2(L11_2, L12_2)
    if not L10_2 then
      return
    end
    L12_2 = table
    L12_2 = L12_2.remove
    L13_2 = L5_2
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
    L12_2 = Buff
    L12_2 = L12_2.create
    L13_2 = L4_2
    L14_2 = L10_2
    L15_2 = A0_2.unit
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = L4_2.time
    L12_2.timer = L13_2
    L14_2 = A0_2
    L13_2 = A0_2.apply_buff
    L15_2 = L10_2
    L16_2 = L12_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    if L13_2 then
      L15_2 = L10_2
      L14_2 = L10_2.add_info_popup
      L16_2 = {}
      L16_2.field = "damage"
      L16_2.key = "battle.popup.stun"
      L14_2(L15_2, L16_2)
    end
    L3_2 = L3_2 + 1
    if 2 <= L3_2 then
      return
    end
  end
end

L2_1 = relic
L3_1 = override_method
L4_1 = relic
L4_1 = L4_1.update
L5_1 = L0_1
L3_1 = L3_1(L4_1, L5_1)
L2_1.update = L3_1
L2_1 = relic
L3_1 = {}
L4_1 = {}
L4_1.time = 0.5
L4_1.name = "wait"
L5_1 = {}
L5_1.time = 0
L5_1.name = "activate"
L5_1.on_start = L1_1
L3_1[1] = L4_1
L3_1[2] = L5_1
L2_1.stages = L3_1
