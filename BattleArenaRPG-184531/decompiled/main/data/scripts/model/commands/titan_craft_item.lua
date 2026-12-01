local L0_138889, L5_138894 = require, "utils.common"
L0_138889 = L0_138889(L5_138894)
L5_138894 = require
local L5_138894, L2_138891 = L5_138894("model.commands.base"), "model.commands.base"
L2_138891 = require
L2_138891 = L2_138891("model.defs")
local L3_138892 = L0_138889.class, L5_138894
local L3_138892, L4_138893 = L3_138892(L5_138894), L5_138894
L4_138893 = {}
L4_138893.item_id = {type = "number"}
L4_138893.count = {type = "number", optional = true}
L3_138892.arguments_def = L4_138893

function L4_138893(A0_138895, A1_138896)
  local L3_138897 = L3_138892.baseclass._init, A0_138895, "titan_craft_item"
  local L4_138898 = A0_138895, "titan_craft_item", A1_138896
  L3_138897(L4_138898, "titan_craft_item", A1_138896)
  local L5_138899 = "titan_craft_item"
end

L3_138892._init = L4_138893

function L4_138893(A0_138900, A1_138901)
  local L2_138902, L3_138903
  L2_138902 = A0_138900.args
  L2_138902 = L2_138902.item_id
  L3_138903 = A0_138900.args
  L3_138903 = L3_138903.count
  L3_138903 = L3_138903 or 1
  local L5_138904 = L3_138892.craft, A1_138901, L2_138902
  local L6_138905 = A1_138901, L2_138902, L3_138903
  local L7_138906 = L2_138902, L3_138903, A0_138900
  L5_138904(L6_138905, L7_138906, L3_138903, A0_138900)
  local L8_138907 = L3_138903
end

L3_138892.execute_impl = L4_138893

function L4_138893(A0_138908, A1_138909, A2_138910, A3_138911)
  local L4_138912
  L4_138912 = L2_138891.titans_items
  local L4_138912, L8_138916 = L4_138912.by_id, nil
  L4_138912 = L4_138912[A1_138909]
  L8_138916 = A0_138908.ds
  L8_138916 = L8_138916.inventory
  L8_138916 = L8_138916.get_titan_craft_item_for_fragment
  local L6_138914 = L8_138916, L4_138912.fragment_id
  local L8_138916, L7_138915 = L8_138916(L6_138914, L4_138912.fragment_id), L4_138912.fragment_id
  L6_138914 = L8_138916.info
  L6_138914 = L6_138914.need_fragments
  L6_138914 = L6_138914 * A2_138910
  L7_138915 = L8_138916.info
  L7_138915 = L7_138915.price
  L7_138915 = L7_138915 * L8_138916.info.need_fragments
  if L7_138915 * A2_138910 > A0_138908.ds.user:get_resource_value("gold", A0_138908.exec_time) then
  end
  local L9_138917, L10_138918 = L7_138915 * A2_138910, A0_138908.ds.inventory.add_titans_item, A0_138908.ds.inventory, A1_138909
  local L11_138919 = A0_138908.ds.inventory, A1_138909, A2_138910
  local L12_138920 = A1_138909, A2_138910, A3_138911
  L10_138918(L11_138919, L12_138920, A2_138910, A3_138911)
  local L13_138921 = A2_138910
  L10_138918 = {}
  L11_138919 = L4_138912.fragment_id
  L10_138918.fragment_id = L11_138919
  L10_138918.fragment_amount = L6_138914
  L10_138918.id = A1_138909
  L10_138918.amount = A2_138910
  L10_138918.price = L9_138917
  A3_138911.craft_data = L10_138918
end

L3_138892.craft = L4_138893
return L3_138892
