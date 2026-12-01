local L0_128007, L4_128011 = require, "utils.common"
L0_128007 = L0_128007(L4_128011)
L4_128011 = require
L4_128011 = L4_128011("model.commands.base")
local L2_128009 = L0_128007.class, L4_128011
local L2_128009, L3_128010 = L2_128009(L4_128011), L4_128011
L3_128010 = {}
L3_128010.count = {type = "int"}
L3_128010.request_id = {type = "int"}
L2_128009.arguments_def = L3_128010

function L3_128010(A0_128012, A1_128013)
  local L3_128014 = L2_128009.baseclass._init, A0_128012, "ask_item_response"
  local L4_128015 = A0_128012, "ask_item_response", A1_128013
  L3_128014(L4_128015, "ask_item_response", A1_128013)
  local L5_128016 = "ask_item_response"
end

L2_128009._init = L3_128010

function L3_128010(A0_128017, A1_128018)
  local L2_128019, L3_128020
  L2_128019 = A1_128018.ds
  L2_128019 = L2_128019.item_requests
  L3_128020 = A0_128017.args
  L3_128020 = L3_128020.request_id
  L2_128019 = L2_128019[L3_128020]
  L3_128020 = L2_128019.item_id
  if L3_128020 ~= 0 then
    L3_128020 = L2_128019.count
    L3_128020 = L3_128020 - L2_128019.received
    local L4_128021 = math.min, A0_128017.args
    L4_128021 = L4_128021(A0_128017.args.count, L3_128020)
    A1_128018.ds.inventory:add_item(L2_128019.item_id, L4_128021, A0_128017)
    A1_128018.ds.item_requests:on_receive(A0_128017.args.request_id, L4_128021)
    local L9_128026 = A0_128017.emmit_stat_event
    local L11_128028 = A0_128017, "gain", {
      "alliance_member_present",
      type = "items",
      sub_type = "soul_stone",
      item = L2_128019.item_id,
      count = L4_128021,
      value = A1_128018.ds.inventory:get_items_count(L2_128019.item_id)
    }, "alliance_member_present", A1_128018.ds.inventory.get_items_count, A1_128018.ds.inventory, L2_128019.item_id
    local L12_128029 = "gain", {
      "alliance_member_present",
      type = "items",
      sub_type = "soul_stone",
      item = L2_128019.item_id,
      count = L4_128021,
      value = A1_128018.ds.inventory:get_items_count(L2_128019.item_id)
    }, "alliance_member_present", A1_128018.ds.inventory:get_items_count(L2_128019.item_id)
    L9_128026(L11_128028, L12_128029, {
      "alliance_member_present",
      type = "items",
      sub_type = "soul_stone",
      item = L2_128019.item_id,
      count = L4_128021,
      value = A1_128018.ds.inventory:get_items_count(L2_128019.item_id)
    })
    L11_128028 = A0_128017
    L9_128026 = A0_128017.emmit_quest_event
    L12_128029 = "event_receive_item"
    L9_128026(L11_128028, L12_128029, {count = L4_128021})
    local L8_128025 = {count = L4_128021}
  end
end

L2_128009.execute_impl = L3_128010
return L2_128009
