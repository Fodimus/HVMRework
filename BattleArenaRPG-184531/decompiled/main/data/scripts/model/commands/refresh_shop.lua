local L0_134087, L5_134092 = require, "utils.common"
L0_134087 = L0_134087(L5_134092)
L5_134092 = require
local L5_134092, L2_134089 = L5_134092("model.commands.base"), "model.commands.base"
L2_134089 = require
L2_134089 = L2_134089("model.constants")
local L3_134090 = L0_134087.class, L5_134092
local L3_134090, L4_134091 = L3_134090(L5_134092), L5_134092
L4_134091 = {}
L4_134091.shop = {type = "string"}
L4_134091.shop_id = {type = "number", optional = true}
L4_134091.paid = {type = "boolean", optional = true}
L3_134090.arguments_def = L4_134091

function L4_134091(A0_134093, A1_134094)
  local L3_134095 = L3_134090.baseclass._init, A0_134093, "refresh_shop"
  local L4_134096 = A0_134093, "refresh_shop", A1_134094
  L3_134095(L4_134096, "refresh_shop", A1_134094)
  local L5_134097 = "refresh_shop"
end

L3_134090._init = L4_134091

function L4_134091(A0_134098, A1_134099)
  local L2_134100
  L2_134100 = A0_134098.args
  L2_134100 = L2_134100.shop
  local L3_134101 = "shop_", L2_134100
  local L3_134101, L4_134102 = L3_134101 .. L2_134100, L2_134100
  L4_134102 = A1_134099.ds
  L4_134102 = L4_134102[L3_134101]
  if A0_134098.args.shop_id then
    L4_134102 = L4_134102[A0_134098.args.shop_id]
  end
  if not L4_134102:is_unlocked() then
    A0_134098.throw("try refresh locked shop")
  end
  if not L4_134102:is_summoned(A1_134099.exec_time) then
    local L5_134103 = A0_134098.throw, "try refresh unsommoned shop"
    L5_134103("try refresh unsommoned shop")
  end
  L5_134103 = A0_134098.args
  L5_134103 = L5_134103.paid
  if L5_134103 then
    if A1_134099.ds.champion_privileges:bonus_is_available(A1_134099.exec_time, A0_134098.args.shop .. "_refresh") then
      A0_134098.use_privileges = A0_134098.args.shop .. "_refresh"
      L5_134103 = nil
    else
      if L4_134102:get_paid_reset_price(A1_134099.exec_time) > A1_134099.data_storage:get("user", "resources", L2_134089.currency._tostring[L4_134102:get_paid_reset_price(A1_134099.exec_time)]) then
      end
      local L12_134110 = A1_134099.ds.champion_privileges:bonus_is_available(A1_134099.exec_time, A0_134098.args.shop .. "_refresh"), L4_134102:get_paid_reset_price(A1_134099.exec_time)
      local L13_134111 = L4_134102:get_paid_reset_price(A1_134099.exec_time)
      local L14_134112 = L4_134102:get_paid_reset_price(A1_134099.exec_time)
      repeat
        A0_134098.spent_currency = L13_134111
        A0_134098.currency = L2_134089.currency._tostring[L14_134112]
        do break end -- pseudo-goto
        L13_134111 = L4_134102
        L12_134110 = L4_134102.need_refresh
        L14_134112 = A1_134099.exec_time
        L12_134110 = L12_134110(L13_134111, L14_134112)
        if not L12_134110 then
          L12_134110 = A0_134098.throw
          L13_134111 = "shop cannot be refreshed at this time"
          L12_134110(L13_134111)
        end
      until true
    end
  end
  L13_134111 = L4_134102
  L12_134110 = L4_134102.reset
  L14_134112 = A1_134099.exec_time
  L12_134110 = L12_134110(L13_134111, L14_134112, L5_134103)
  L14_134112 = L4_134102
  L13_134111 = L4_134102.generate_items
  local L9_134107 = A1_134099, A1_134099.exec_time
  local L10_134108 = A1_134099.exec_time, L12_134110
  L13_134111(L14_134112, L9_134107, L10_134108, L12_134110)
  local L11_134109 = L12_134110
end

L3_134090.execute_impl = L4_134091
return L3_134090
