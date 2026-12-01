local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = hero
L0_1.sentinel_island_boss = true
L0_1 = hero
L0_1.not_back = true

function L0_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.position
  L2_2[1] = 550
  L2_2 = A1_2.position
  L2_2[2] = 25
end

function L1_1(A0_2, A1_2)
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.position
  L3_2 = L2_2[1]
  L4_2 = L2_2[2]
  L5_2 = A1_2.stage_rect
  if not L5_2 then
    L5_2 = Engine
    L5_2 = L5_2.stage_rect
  end
  L6_2 = 60
  L7_2 = L5_2.minX
  L7_2 = L7_2 + L6_2
  L7_2 = L3_2 < L7_2
  return L7_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = {}
  L4_2 = "Death"
  L5_2 = "Birth"
  L6_2 = "ability"
  L7_2 = "Damaged_1"
  L8_2 = "Cheer_1"
  L9_2 = "Move_1"
  L10_2 = "Idle_1"
  L11_2 = "Death_1"
  L12_2 = "Birth_1"
  L13_2 = "atk_1"
  L14_2 = "atk2_1"
  L15_2 = "ability_1"
  L16_2 = "Damaged_2"
  L17_2 = "Cheer_2"
  L18_2 = "Move_2"
  L19_2 = "Idle_2"
  L20_2 = "Death_2"
  L21_2 = "Birth_2"
  L22_2 = "atk_2"
  L23_2 = "atk2_2"
  L24_2 = "ability_2"
  L25_2 = "Transform"
  L26_2 = "Transform_1"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L3_2[6] = L9_2
  L3_2[7] = L10_2
  L3_2[8] = L11_2
  L3_2[9] = L12_2
  L3_2[10] = L13_2
  L3_2[11] = L14_2
  L3_2[12] = L15_2
  L3_2[13] = L16_2
  L3_2[14] = L17_2
  L3_2[15] = L18_2
  L3_2[16] = L19_2
  L3_2[17] = L20_2
  L3_2[18] = L21_2
  L3_2[19] = L22_2
  L3_2[20] = L23_2
  L3_2[21] = L24_2
  L3_2[22] = L25_2
  L3_2[23] = L26_2
  L5_2 = A1_2
  L4_2 = A1_2.register_additional_skelet
  L6_2 = A1_2.def
  L6_2 = L6_2.skelet
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
end

L4_1 = hero
L5_1 = override_method
L6_1 = hero
L6_1 = L6_1.preload_resources
L7_1 = L3_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.preload_resources = L5_1
L4_1 = hero
L5_1 = override_method
L6_1 = hero
L6_1 = L6_1.reset
L7_1 = L0_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.reset = L5_1
L4_1 = hero
L5_1 = override_method
L6_1 = hero
L6_1 = L6_1.is_out_of_view
L7_1 = L2_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.is_out_of_view = L5_1
L4_1 = hero
L5_1 = override_method
L6_1 = hero
L6_1 = L6_1.notify_ult_casting
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.notify_ult_casting = L5_1
