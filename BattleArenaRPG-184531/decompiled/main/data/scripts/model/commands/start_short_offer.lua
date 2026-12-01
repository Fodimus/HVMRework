local L0_137947, L5_137952 = require, "utils.common"
L0_137947 = L0_137947(L5_137952)
L5_137952 = require
local L5_137952, L2_137949 = L5_137952("model.commands.base"), "model.commands.base"
L2_137949 = require
L2_137949 = L2_137949("model.defs")
local L3_137950 = L0_137947.class, L5_137952
local L3_137950, L4_137951 = L3_137950(L5_137952), L5_137952
L4_137951 = {}
L4_137951.offer_name = {type = "string", optional = true}
L4_137951.item_id = {type = "number", optional = true}
L3_137950.arguments_def = L4_137951

function L4_137951(A0_137953, A1_137954)
  local L3_137955 = L3_137950.baseclass._init, A0_137953, "start_short_offer"
  local L4_137956 = A0_137953, "start_short_offer", A1_137954
  L3_137955(L4_137956, "start_short_offer", A1_137954)
  local L5_137957 = "start_short_offer"
end

L3_137950._init = L4_137951

function L4_137951(A0_137958, A1_137959)
  local L2_137960, L3_137961, L4_137962, L5_137963
  L2_137960 = A1_137959.ds
  L2_137960 = L2_137960.short_offers
  L3_137961 = A0_137958.args
  L3_137961 = L3_137961.offer_name
  L4_137962 = nil
  L5_137963 = {}
  if L3_137961 then
    L4_137962 = L2_137960:get(L3_137961)
    if not L4_137962:can_start(A1_137959, A1_137959.exec_time) then
      A0_137958.throw("short_offer can not start")
    end
  else
    L4_137962 = L2_137960:get_random(A1_137959, A1_137959.exec_time)
    if not L4_137962 then
      A0_137958.throw("not found short_offer for start")
    end
    L3_137961 = L4_137962:get_name()
  end
  if L4_137962:need_parameter() then
    if not A0_137958.args.item_id then
      local L10_137968 = A0_137958.args.item_id, L4_137962:generate_item_id(A1_137959, A1_137959.exec_time)
      L10_137968 = L4_137962:generate_item_id(A1_137959, A1_137959.exec_time)
    end
    if not L2_137949.items.by_id[L10_137968] then
    end
    L5_137963.item_id = L10_137968
  end
  L10_137968 = L4_137962.start
  L10_137968(L4_137962, A1_137959, L5_137963)
  L10_137968 = A1_137959.emmit_event
  local L7_137965 = A1_137959, {
    name = "start_short_offer",
    offer_name = L3_137961
  }
  L10_137968(L7_137965, {
    name = "start_short_offer",
    offer_name = L3_137961
  })
  local L8_137966 = {
    name = "start_short_offer",
    offer_name = L3_137961
  }
end

L3_137950.execute_impl = L4_137951
return L3_137950
