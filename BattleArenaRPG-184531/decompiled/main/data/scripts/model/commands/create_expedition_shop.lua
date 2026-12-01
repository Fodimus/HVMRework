local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.shop"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L7_1 = {}
L7_1.type = "number"
L6_1.start_time = L7_1
L7_1 = {}
L7_1.type = "number"
L6_1.level = L7_1
L7_1 = {}
L7_1.type = "number"
L6_1.line_id = L7_1
L7_1 = {}
L7_1.type = "number"
L6_1.shop_id = L7_1
L7_1 = {}
L7_1.type = "number"
L7_1.optional = true
L6_1.guild_id = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "create_expedition_shop"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.args
  L2_2 = L2_2.guild_id
  if L2_2 then
    L2_2 = A1_2.guild
    L2_2 = L2_2.id
    L3_2 = A0_2.args
    L3_2 = L3_2.guild_id
    if L2_2 ~= L3_2 then
      return
    end
  end
  L2_2 = A0_2.args
  L2_2 = L2_2.shop_id
  L3_2 = A1_2.ds
  L3_2 = L3_2.shop_expedition
  L3_2 = L3_2[L2_2]
  L5_2 = L3_2
  L4_2 = L3_2.is_exist
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.emmit_stat_error
    L6_2 = {}
    L6_2.name = "shop not created"
    L6_2.reason = "already exists"
    L7_2 = {}
    L6_2.bt = L7_2
    L4_2(L5_2, L6_2)
    return
  end
  L4_2 = L3_2.config
  L5_2 = A0_2.args
  L5_2 = L5_2.start_time
  L4_2.last_appear_at = L5_2
  L4_2 = L3_2.config
  L5_2 = A0_2.args
  L5_2 = L5_2.level
  L4_2.level = L5_2
  L4_2 = L3_2.config
  L5_2 = A0_2.args
  L5_2 = L5_2.line_id
  L4_2.line = L5_2
  L4_2 = L4_1.foreach_shop
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = L4_1.get_shop
    L9_2 = A1_2
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L8_2
    L9_2 = L8_2.need_remove
    L11_2 = A1_2.exec_time
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L9_2 = A1_2.data_storage
      L10_2 = L9_2
      L9_2 = L9_2.remove_key
      L11_2 = L7_2
      L9_2(L10_2, L11_2)
    end
  end
end

L5_1.execute_impl = L6_1
return L5_1
