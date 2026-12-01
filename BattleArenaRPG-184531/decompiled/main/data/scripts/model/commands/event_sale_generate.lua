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
L5_1.type = "string"
L5_1.optional = true
L4_1.collection = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "event_sale_generate"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.event_sale
  L3_2 = A0_2.args
  L3_2 = L3_2.collection
  if not L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.need_generate_items
    L5_2 = A1_2.exec_time
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      L3_2 = A0_2.throw
      L4_2 = "dont need generate"
      L3_2(L4_2)
    end
    L4_2 = L2_2
    L3_2 = L2_2.generate_packs
    L5_2 = A1_2
    L6_2 = A0_2
    L3_2(L4_2, L5_2, L6_2)
  else
    L3_2 = L2_1.action_settings
    L3_2 = L3_2.event_sale_reload_price
    L4_2 = A1_2.ds
    L4_2 = L4_2.user
    L4_2 = L4_2.resources
    L4_2 = L4_2.gold
    if L3_2 > L4_2 then
      L4_2 = A0_2.throw
      L5_2 = "need more gold"
      L4_2(L5_2)
    end
    L4_2 = A1_2.ds
    L4_2 = L4_2.user
    L5_2 = L4_2
    L4_2 = L4_2.spend_gold
    L6_2 = L3_2
    L7_2 = A0_2
    L4_2(L5_2, L6_2, L7_2)
    L5_2 = L2_2
    L4_2 = L2_2.generate_pack
    L6_2 = A1_2
    L7_2 = A0_2
    L8_2 = A0_2.args
    L8_2 = L8_2.collection
    L4_2(L5_2, L6_2, L7_2, L8_2)
    A0_2.spent_gold = L3_2
  end
end

L3_1.execute_impl = L4_1
return L3_1
