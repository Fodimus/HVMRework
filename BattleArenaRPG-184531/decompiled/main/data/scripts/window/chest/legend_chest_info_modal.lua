local L0_232276 = require, "utils.common"
local L0_232276, L1_232277 = L0_232276("utils.common"), "utils.common"
L1_232277 = require
local L1_232277, L2_232278 = L1_232277("client.utils"), "client.utils"
L2_232278 = require
L2_232278 = L2_232278("window.chest.chest_info_modal")
local L3_232279 = L0_232276.class, L2_232278
local L3_232279, L4_232280 = L3_232279(L2_232278), L2_232278
L3_232279.name = "legend_chest_info_modal"

function L4_232280(A0_232281, A1_232282, A2_232283)
  A0_232281.def = assert(A1_232282)
  local L3_232284 = L3_232279.baseclass._init, A0_232281
  local L4_232285 = A0_232281, A1_232282
  local L5_232286 = A1_232282, A2_232283
  L3_232284(L4_232285, L5_232286, A2_232283)
  local L6_232287 = A2_232283
end

L3_232279._init = L4_232280

function L4_232280(A0_232288)
  local L1_232289 = L3_232279.baseclass.on_show, A0_232288
  L1_232289(A0_232288)
  L1_232289 = L1_232277.get_legend_hero_color
  L1_232289 = L1_232289()
  local L2_232290 = A0_232288.root.findWidget, A0_232288.root, "chest_name"
  L2_232290 = L2_232290(A0_232288.root, "chest_name")
  local L3_232291 = L1_232289, TRSTR
  local L6_232294 = TRSTR, "chest.", A0_232288.chest_def.type, ".name"
  local L7_232295 = "chest." .. A0_232288.chest_def.type .. ".name"
  L6_232294 = L6_232294[L7_232295]
  L7_232295 = "#ffffff"
  L3_232291 = L3_232291 .. L6_232294 .. L7_232295
  L2_232290.caption = L3_232291
end

L3_232279.on_show = L4_232280
return L3_232279
