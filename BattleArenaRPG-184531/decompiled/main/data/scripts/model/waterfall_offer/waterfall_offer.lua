local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = {}

function L3_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L6_2 = A2_2.exec_time
  L7_2 = A0_2[A1_2]
  L9_2 = L7_2
  L8_2 = L7_2.find_offer
  L10_2 = L6_2
  L11_2 = A4_2
  L12_2 = A5_2
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  if not L8_2 then
    return
  end
  L10_2 = A0_2
  L9_2 = A0_2.get_active_offer
  L11_2 = L6_2
  L9_2 = L9_2(L10_2, L11_2)
  if L9_2 then
    L10_2 = A0_2
    L9_2 = A0_2.add_to_queue
    L11_2 = A1_2
    L12_2 = L8_2
    L9_2(L10_2, L11_2, L12_2)
  else
    L10_2 = A0_2
    L9_2 = A0_2.remove_from_queue
    L11_2 = A1_2
    L9_2(L10_2, L11_2)
    L10_2 = L7_2
    L9_2 = L7_2.start
    L11_2 = A2_2
    L12_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    if L9_2 then
      L10_2 = A0_2
      L9_2 = A0_2.add_stat
      L11_2 = A3_2
      L12_2 = A1_2
      L13_2 = L8_2
      L15_2 = L7_2
      L14_2 = L7_2.get_stat_params
      L14_2, L15_2 = L14_2(L15_2)
      L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    end
  end
end

L2_1.try_start = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = A0_2
  L3_2 = A0_2.get_active_offer
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_queue
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.try_add_retro_offers_to_queue
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = L3_2[1]
  if L4_2 then
    L5_2 = L4_2.type
    L5_2 = A0_2[L5_2]
    L7_2 = L5_2
    L6_2 = L5_2.start
    L8_2 = A1_2
    L9_2 = L4_2.id
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    if L6_2 then
      L7_2 = A0_2
      L6_2 = A0_2.add_stat
      L8_2 = A2_2
      L9_2 = L4_2.type
      L10_2 = L4_2.id
      L12_2 = L5_2
      L11_2 = L5_2.get_stat_params
      L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L11_2(L12_2)
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    end
    L6_2 = table
    L6_2 = L6_2.remove
    L7_2 = L3_2
    L8_2 = 1
    L6_2(L7_2, L8_2)
    L7_2 = A0_2
    L6_2 = A0_2.set_queue
    L8_2 = L3_2
    L6_2(L7_2, L8_2)
  else
    L5_2 = pairs
    L6_2 = L0_1.waterfall_offers
    L6_2 = L6_2.by_type_sorted
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L9_2.type
      L10_2 = A0_2[L10_2]
      L12_2 = L10_2
      L11_2 = L10_2.find_season_offer
      L13_2 = A1_2.exec_time
      L11_2, L12_2 = L11_2(L12_2, L13_2)
      if L11_2 and L12_2 then
        L14_2 = L10_2
        L13_2 = L10_2.start
        L15_2 = A1_2
        L16_2 = L11_2
        L17_2 = L12_2
        L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
        if L13_2 then
          L14_2 = A0_2
          L13_2 = A0_2.add_stat
          L15_2 = A2_2
          L16_2 = L9_2.type
          L17_2 = L11_2
          L19_2 = L10_2
          L18_2 = L10_2.get_stat_params
          L18_2, L19_2 = L18_2(L19_2)
          L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
          break
        end
      end
    end
  end
end

L2_1.process_login = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = pairs
  L3_2 = L0_1.waterfall_offers
  L3_2 = L3_2.by_type_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.is_type_in_queue
    L9_2 = L6_2.type
    L10_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    if not L7_2 then
      L7_2 = L6_2.type
      L7_2 = A0_2[L7_2]
      L8_2 = L7_2
      L7_2 = L7_2.find_retro_offer
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L8_2 = table
        L8_2 = L8_2.insert
        L9_2 = A1_2
        L10_2 = {}
        L11_2 = L6_2.type
        L10_2.type = L11_2
        L10_2.id = L7_2
        L8_2(L9_2, L10_2)
      end
    end
  end
end

L2_1.try_add_retro_offers_to_queue = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = ipairs
  L4_2 = A2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.type
    if L8_2 == A1_2 then
      L8_2 = true
      return L8_2
    end
  end
  L3_2 = false
  return L3_2
end

L2_1.is_type_in_queue = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.is_active
    L9_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      return L6_2
    end
  end
  L2_2 = nil
  return L2_2
end

L2_1.get_active_offer = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = ipairs
  L5_2 = A0_2
  L4_2 = A0_2.get_queue
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L4_2(L5_2)
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.type
    if L8_2 ~= A1_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L2_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.set_queue
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L2_1.remove_from_queue = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.get_queue
  L3_2 = L3_2(L4_2)
  L4_2 = false
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.type
    if L10_2 == A1_2 then
      L9_2.id = A2_2
      L4_2 = true
    end
  end
  if not L4_2 then
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = L3_2
    L7_2 = {}
    L7_2.type = A1_2
    L7_2.id = A2_2
    L5_2(L6_2, L7_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.set_queue
  L7_2 = L3_2
  L5_2(L6_2, L7_2)
end

L2_1.add_to_queue = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A0_2
  L4_2 = A0_2.get_active_offer
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.do_purchase
    L7_2 = A1_2
    L8_2 = A2_2
    L9_2 = A3_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
    L5_2 = L4_2.def
    if L5_2 then
      L5_2 = L4_2.def
      L5_2 = L5_2.type
    end
    A2_2.waterfall_type = L5_2
  end
end

L2_1.do_purchase = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = A0_2.info
  L2_2 = L2_2.queue
  if L2_2 ~= 0 then
    L2_2 = A0_2.info
    L2_2 = L2_2.queue
    if L2_2 ~= "" then
      goto lbl_12
    end
  end
  do return L1_2 end
  goto lbl_36
  ::lbl_12::
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = A0_2.info
  L3_2 = L3_2.queue
  L4_2 = "([^;]+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = string
    L6_2 = L6_2.match
    L7_2 = L5_2
    L8_2 = "^(%w+):(%d+)$"
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L1_2
    L10_2 = {}
    L10_2.type = L6_2
    L11_2 = tonumber
    L12_2 = L7_2
    L11_2 = L11_2(L12_2)
    L10_2.id = L11_2
    L8_2(L9_2, L10_2)
  end
  ::lbl_36::
  return L1_2
end

L2_1.get_queue = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = #A1_2
  if L2_2 == 0 then
    L2_2 = A0_2.info
    L2_2.queue = 0
  else
    L2_2 = {}
    L3_2 = ipairs
    L4_2 = A1_2
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L2_2
      L10_2 = L7_2.type
      L11_2 = ":"
      L12_2 = L7_2.id
      L10_2 = L10_2 .. L11_2 .. L12_2
      L8_2(L9_2, L10_2)
    end
    L3_2 = A0_2.info
    L4_2 = table
    L4_2 = L4_2.concat
    L5_2 = L2_2
    L6_2 = ";"
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.queue = L4_2
  end
end

L2_1.set_queue = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = {}
  L6_2 = "waterfall_offer"
  L5_2.k1 = A2_2
  L7_2 = tostring
  L8_2 = A3_2
  L7_2 = L7_2(L8_2)
  L5_2.k2 = L7_2
  L5_2[1] = L6_2
  if A4_2 then
    L6_2 = pairs
    L7_2 = A4_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L5_2[L9_2] = L10_2
    end
  end
  L7_2 = A1_2
  L6_2 = A1_2.emmit_stat_event
  L8_2 = "start"
  L9_2 = L5_2
  L6_2(L7_2, L8_2, L9_2)
end

L2_1.add_stat = L3_1
return L2_1
