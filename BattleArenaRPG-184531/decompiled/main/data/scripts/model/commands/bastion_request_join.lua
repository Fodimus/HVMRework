local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = {}
L5_1.type = "id"
L5_1.table = "bastion_types"
L4_1.type_id = L5_1
L5_1 = {}
L5_1.type = "table"
L4_1.units = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "bastion_request_join"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.bastion
  L4_2 = L2_2
  L3_2 = L2_2.is_unlocked
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "locked"
    L3_2(L4_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_type_def
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "is requested"
    L3_2(L4_2)
  end
  L3_2 = 1
  L4_2 = 3
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2.args
    L7_2 = L7_2.units
    L7_2 = L7_2[L6_2]
    if not L7_2 then
      L8_2 = A0_2.throw
      L9_2 = "need comands"
      L8_2(L9_2)
    end
    L9_2 = A0_2
    L8_2 = A0_2.divide_units
    L10_2 = L7_2
    L8_2, L9_2 = L8_2(L9_2, L10_2)
    L10_2 = #L8_2
    if L10_2 < 1 then
      L11_2 = A0_2.throw
      L12_2 = "empty heroes"
      L11_2(L12_2)
    end
    if 5 < L10_2 then
      L11_2 = A0_2.throw
      L12_2 = "too many heroes"
      L11_2(L12_2)
    end
    L11_2 = #L9_2
    if 1 < L11_2 then
      L11_2 = A0_2.throw
      L12_2 = "too many pets"
      L11_2(L12_2)
    end
  end
  L3_2 = L2_1.bastion_types
  L3_2 = L3_2.by_id
  L4_2 = A0_2.args
  L4_2 = L4_2.type_id
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2.need_champion_pass
  if L4_2 then
    L5_2 = L2_2
    L4_2 = L2_2.has_champion_pass
    L6_2 = A1_2.exec_time
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L4_2 = A0_2.throw
      L5_2 = "need pass"
      L4_2(L5_2)
    end
  end
  L4_2 = L3_2.need_pass
  if L4_2 then
    L5_2 = L2_2
    L4_2 = L2_2.has_pass
    L6_2 = A1_2.exec_time
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L4_2 = A0_2.throw
      L5_2 = "need pass"
      L4_2(L5_2)
    end
  end
  L4_2 = L3_2.join_type
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L6_2 = "spend_"
  L7_2 = L4_2
  L6_2 = L6_2 .. L7_2
  L6_2 = L5_2[L6_2]
  L7_2 = L5_2
  L8_2 = L3_2.join_cost
  L9_2 = A0_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = L2_1
  L7_2 = L6_2
  L6_2 = L6_2.get_bastion_season
  L8_2 = A1_2.exec_time
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L7_2 = A0_2.throw
    L8_2 = "not found season_id"
    L7_2(L8_2)
  end
  L7_2 = 1
  L8_2 = 3
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = A1_2.ds
    L11_2 = L11_2.bastion_squad
    L11_2 = L11_2[L10_2]
    L12_2 = L11_2
    L11_2 = L11_2.set
    L13_2 = A0_2.args
    L13_2 = L13_2.units
    L13_2 = L13_2[L10_2]
    L14_2 = A0_2.throw
    L11_2(L12_2, L13_2, L14_2)
  end
  L8_2 = L2_2
  L7_2 = L2_2.join
  L9_2 = L3_2
  L10_2 = L6_2
  L7_2(L8_2, L9_2, L10_2)
end

L3_1.execute_impl = L4_1
return L3_1
