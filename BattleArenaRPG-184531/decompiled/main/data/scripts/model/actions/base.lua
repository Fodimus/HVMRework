local L0_1, L1_1, L2_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = {}

function L2_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.actions
  L1_2 = L1_2.by_name
  L2_2 = A0_2.name
  L1_2 = L1_2[L2_2]
  return L1_2
end

L1_1.get_def = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = error
  L3_2 = "not implemented get_info for action:"
  L4_2 = A0_2.name
  if not L4_2 then
    L4_2 = "unknow"
  end
  L3_2 = L3_2 .. L4_2
  L2_2(L3_2)
end

L1_1.get_info = L2_1

function L2_1(A0_2, A1_2)
end

L1_1.process_login = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L1_1.get_info_for_donate = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = {}
  return L3_2
end

L1_1.get_skins_exeptions = L2_1
return L1_1
