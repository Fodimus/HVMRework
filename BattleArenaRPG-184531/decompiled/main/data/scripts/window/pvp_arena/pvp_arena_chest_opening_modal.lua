local L0_279326 = require, "utils.common"
local L0_279326, L1_279327 = L0_279326("utils.common"), "utils.common"
L1_279327 = require
local L1_279327, L2_279328 = L1_279327("client.context"), "client.context"
L2_279328 = require
L2_279328 = L2_279328("window.chest.chest_opening_base_modal")
local L3_279329 = L0_279326.class, L2_279328
local L3_279329, L4_279330 = L3_279329(L2_279328), L2_279328
L3_279329.name = "pvp_chest_opening"

function L4_279330(A0_279331, ...)
  local L1_279332, L2_279333, L3_279334
  L1_279332 = L3_279329.baseclass
  L1_279332 = L1_279332._init
  L2_279333 = A0_279331
  L3_279334 = ...
  L1_279332(L2_279333, L3_279334)
  A0_279331.layout = "ui/chests/currency_opening_window.layout"
end

L3_279329._init = L4_279330

function L4_279330(A0_279335, ...)
  local L4_279339 = A0_279335.root.findWidget
  local L2_279337 = A0_279335.root, "header"
  local L4_279339, L3_279338 = L4_279339(L2_279337, "header"), "header"
  L2_279337 = {
    L3_279338,
    L4_279339.absolutePosition.top + 90
  }
  L3_279338 = L4_279339.absolutePosition
  L3_279338 = L3_279338.left
  L3_279338 = L3_279338 + 282
  A0_279335.chest_pos = L2_279337
  L2_279337 = L3_279329.baseclass
  L2_279337 = L2_279337.prepare_gui
  L3_279338 = A0_279335
  L2_279337(L3_279338, ...)
end

L3_279329.prepare_gui = L4_279330

function L4_279330(A0_279340)
  local L1_279341
  L1_279341 = {}
  L1_279341.gold = "add_gold_label_button"
  L1_279341.gems = "add_crystals_label_button"
  L1_279341.arena_coins = "currency_label_root"
  A0_279340.money_widgets = L1_279341
end

L3_279329.prepare_money_widgets = L4_279330

function L4_279330(A0_279342)
  local L1_279343
  L1_279343 = L1_279327.instance
  L1_279343 = L1_279343.model
  L1_279343 = L1_279343.actions
  L1_279343 = L1_279343.first_donate_bonus
  local L2_279344 = L1_279327.instance:server_time()
  local L3_279345, L4_279346 = L1_279343.bonus_is_active, L1_279343, L2_279344
  do return L3_279345(L4_279346, L2_279344) end
  local L5_279347 = L2_279344
end

L3_279329.check_bonus = L4_279330
return L3_279329
