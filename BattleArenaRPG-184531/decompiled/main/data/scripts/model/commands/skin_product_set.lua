local L0_136893, L7_136900 = require, "utils.common"
L0_136893 = L0_136893(L7_136900)
L7_136900 = require
local L7_136900, L2_136895 = L7_136900("model.commands.base"), "model.commands.base"
L2_136895 = require
local L2_136895, L3_136896 = L2_136895("model.defs"), "model.defs"
L3_136896 = require
local L3_136896, L4_136897 = L3_136896("model.hero"), "model.hero"
L4_136897 = require
L4_136897 = L4_136897("model.constants")
local L5_136898 = L0_136893.class, L7_136900
local L5_136898, L6_136899 = L5_136898(L7_136900), L7_136900

function L6_136899(A0_136901, A1_136902)
  local L3_136903 = L5_136898.baseclass._init, A0_136901, "skin_product_set"
  local L4_136904 = A0_136901, "skin_product_set", A1_136902
  L3_136903(L4_136904, "skin_product_set", A1_136902)
  local L5_136905 = "skin_product_set"
end

L5_136898._init = L6_136899
L6_136899 = {}
L6_136899.donate_id = {type = "number"}
L6_136899.skin_id = {type = "number"}
L5_136898.arguments_def = L6_136899

function L6_136899(A0_136906, A1_136907)
  local L2_136908, L3_136909, L4_136910
  L2_136908 = A0_136906.args
  L2_136908 = L2_136908.donate_id
  L3_136909 = A0_136906.args
  L3_136909 = L3_136909.skin_id
  L4_136910 = L2_136895.skins
  L4_136910 = L4_136910.by_id
  L4_136910 = L4_136910[L3_136909]
  if not L4_136910 then
    local L5_136911 = A0_136906.throw, "skin def not exist"
    L5_136911("skin def not exist")
  end
  L5_136911 = L2_136895.donate
  L5_136911 = L5_136911.by_id
  L5_136911 = L5_136911[L2_136908]
  if not L5_136911 then
    A0_136906.throw("donate def not exist")
  end
  local L6_136912, L7_136913 = A1_136907.data_storage.set, A1_136907.data_storage, "user"
  local L8_136914 = "user", "skin_products"
  local L9_136915 = "skin_products", L2_136908
  local L10_136916 = L2_136908, L3_136909
  L6_136912(L7_136913, L8_136914, L9_136915, L10_136916, L3_136909)
  local L11_136917 = L3_136909
end

L5_136898.execute_impl = L6_136899
return L5_136898
