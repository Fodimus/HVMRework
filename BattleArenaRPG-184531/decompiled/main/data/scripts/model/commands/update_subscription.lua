local L0_139931, L6_139937 = require, "utils.common"
L0_139931 = L0_139931(L6_139937)
L6_139937 = require
local L6_139937, L2_139933 = L6_139937("model.commands.base"), "model.commands.base"
L2_139933 = require
local L2_139933, L3_139934 = L2_139933("model.defs"), "model.defs"
L3_139934 = require
L3_139934 = L3_139934("model.constants")
local L4_139935 = L0_139931.class, L6_139937
local L4_139935, L5_139936 = L4_139935(L6_139937), L6_139937
L5_139936 = {}
L5_139936.product_id = {type = "id", table = "donate"}
L5_139936.expires_at = {type = "number"}
L4_139935.arguments_def = L5_139936

function L5_139936(A0_139938, A1_139939)
  local L3_139940 = L4_139935.baseclass._init, A0_139938, "update_subscription"
  local L4_139941 = A0_139938, "update_subscription", A1_139939
  L3_139940(L4_139941, "update_subscription", A1_139939)
  local L5_139942 = "update_subscription"
end

L4_139935._init = L5_139936

function L5_139936(A0_139943, A1_139944)
  local L2_139945
  L2_139945 = L2_139933.donate
  L2_139945 = L2_139945.by_id
  L2_139945 = L2_139945[A0_139943.args.product_id]
  if not L2_139945.subscription then
    local L3_139946 = A0_139943.throw, "invalid product"
    L3_139946("invalid product")
    local L4_139947 = "invalid product"
  end
  L3_139946 = A1_139944.ds
  L3_139946 = L3_139946.donate
  L4_139947 = A0_139943.args
  L4_139947 = L4_139947.product_id
  L3_139946 = L3_139946[L4_139947]
  L4_139947 = L3_139946.expires_at
  if L4_139947 < A0_139943.args.expires_at then
    L4_139947 = A0_139943.args.expires_at
  end
  if L4_139947 < L3_139946.last_purchased_at then
    return
  end
  L3_139946.expires_at = L4_139947
  local L5_139948, L6_139949 = A1_139944.emmit_event, A1_139944, {
    name = "subscription_update"
  }
  L5_139948(L6_139949, {
    name = "subscription_update"
  })
  local L7_139950 = {
    name = "subscription_update"
  }
end

L4_139935.execute_impl = L5_139936
return L4_139935
