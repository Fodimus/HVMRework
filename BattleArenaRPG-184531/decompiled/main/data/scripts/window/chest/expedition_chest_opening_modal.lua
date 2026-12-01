local L0_232251 = require, "utils.common"
local L0_232251, L1_232252 = L0_232251("utils.common"), "utils.common"
L1_232252 = require
local L1_232252, L2_232253 = L1_232252("model.commands"), "model.commands"
L2_232253 = require
local L2_232253, L3_232254 = L2_232253("model.defs"), "model.defs"
L3_232254 = require
local L3_232254, L4_232255 = L3_232254("model.constants"), "model.constants"
L4_232255 = require
local L4_232255, L5_232256 = L4_232255("client.context"), "client.context"
L5_232256 = require
local L5_232256, L6_232257 = L5_232256("ui.message_box"), "ui.message_box"
L6_232257 = require
local L6_232257, L7_232258 = L6_232257("ui.alpha_fade"), "ui.alpha_fade"
L7_232258 = require
local L7_232258, L8_232259 = L7_232258("utils.time"), "utils.time"
L8_232259 = require
local L8_232259, L9_232260 = L8_232259("ui.hero_cell"), "ui.hero_cell"
L9_232260 = require
local L9_232260, L10_232261 = L9_232260("ui.rewards_fill"), "ui.rewards_fill"
L10_232261 = require
local L10_232261, L11_232262 = L10_232261("ui.string"), "ui.string"
L11_232262 = require
L11_232262 = L11_232262("window.chest.chest_opening_base_modal")
local L12_232263 = L0_232251.class, L11_232262
local L12_232263, L13_232264 = L12_232263(L11_232262), L11_232262
L12_232263.name = "pvp_chest_opening"

function L13_232264(A0_232265, ...)
  local L1_232266, L2_232267, L3_232268
  L1_232266 = L12_232263.baseclass
  L1_232266 = L1_232266._init
  L2_232267 = A0_232265
  L3_232268 = ...
  L1_232266(L2_232267, L3_232268)
  A0_232265.layout = "ui/chests/currency_opening_window.layout"
end

L12_232263._init = L13_232264

function L13_232264(A0_232269, ...)
  local L4_232273 = A0_232269.root.findWidget
  local L2_232271 = A0_232269.root, "header"
  local L4_232273, L3_232272 = L4_232273(L2_232271, "header"), "header"
  L2_232271 = {
    L3_232272,
    L4_232273.absolutePosition.top + 90
  }
  L3_232272 = L4_232273.absolutePosition
  L3_232272 = L3_232272.left
  L3_232272 = L3_232272 + 282
  A0_232269.chest_pos = L2_232271
  L2_232271 = L12_232263.baseclass
  L2_232271 = L2_232271.prepare_gui
  L3_232272 = A0_232269
  L2_232271(L3_232272, ...)
end

L12_232263.prepare_gui = L13_232264

function L13_232264(A0_232274)
  local L1_232275
  L1_232275 = {}
  L1_232275.gold = "add_gold_label_button"
  L1_232275.gems = "add_crystals_label_button"
  L1_232275.expedition_coins = "currency_label_root"
  A0_232274.money_widgets = L1_232275
end

L12_232263.prepare_money_widgets = L13_232264
return L12_232263
