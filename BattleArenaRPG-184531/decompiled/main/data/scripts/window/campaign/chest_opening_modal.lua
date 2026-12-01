local L0_228903 = require, "utils.common"
local L0_228903, L1_228904 = L0_228903("utils.common"), "utils.common"
L1_228904 = require
local L1_228904, L2_228905 = L1_228904("ui.scene_manager"), "ui.scene_manager"
L2_228905 = require
local L2_228905, L3_228906 = L2_228905("model.defs"), "model.defs"
L3_228906 = require
local L3_228906, L4_228907 = L3_228906("model.constants"), "model.constants"
L4_228907 = require
local L4_228907, L5_228908 = L4_228907("client.context"), "client.context"
L5_228908 = require
local L5_228908, L6_228909 = L5_228908("ui.message_box"), "ui.message_box"
L6_228909 = require
local L6_228909, L7_228910 = L6_228909("ui.alpha_fade"), "ui.alpha_fade"
L7_228910 = require
local L7_228910, L8_228911 = L7_228910("utils.time"), "utils.time"
L8_228911 = require
local L8_228911, L9_228912 = L8_228911("ui.hero_cell"), "ui.hero_cell"
L9_228912 = require
local L9_228912, L10_228913 = L9_228912("ui.rewards_fill"), "ui.rewards_fill"
L10_228913 = require
local L10_228913, L11_228914 = L10_228913("ui.string"), "ui.string"
L11_228914 = require
local L11_228914, L12_228915 = L11_228914("ui.anim.money_get"), "ui.anim.money_get"
L12_228915 = require
local L12_228915, L13_228916 = L12_228915("ui.utils"), "ui.utils"
L13_228916 = require
L13_228916 = L13_228916("window.chest.chest_opening_base_modal")
local L14_228917 = L0_228903.class, L13_228916
local L14_228917, L15_228918 = L14_228917(L13_228916), L13_228916
L14_228917.name = "campaign_chest_opening"

function L15_228918(A0_228919, ...)
  local L1_228920, L2_228921, L3_228922
  L1_228920 = L14_228917.baseclass
  L1_228920 = L1_228920._init
  L2_228921 = A0_228919
  L3_228922 = ...
  L1_228920(L2_228921, L3_228922)
  A0_228919.layout = "ui/chests/currency_opening_window.layout"
end

L14_228917._init = L15_228918

function L15_228918(A0_228923, ...)
  local L4_228927 = A0_228923.root.findWidget
  local L2_228925 = A0_228923.root, "header"
  local L4_228927, L3_228926 = L4_228927(L2_228925, "header"), "header"
  L2_228925 = {
    L3_228926,
    L4_228927.absolutePosition.top + 90
  }
  L3_228926 = L4_228927.absolutePosition
  L3_228926 = L3_228926.left
  L3_228926 = L3_228926 + 282
  A0_228923.chest_pos = L2_228925
  L2_228925 = L14_228917.baseclass
  L2_228925 = L2_228925.prepare_gui
  L3_228926 = A0_228923
  L2_228925(L3_228926, ...)
end

L14_228917.prepare_gui = L15_228918

function L15_228918(A0_228928)
  A0_228928.money_widgets = {
    gold = "add_gold_label_button",
    gems = "add_crystals_label_button"
  }
  local L1_228929, L2_228930 = A0_228928.root.findWidget, A0_228928.root, "currency_label_root"
  local L1_228929, L3_228931 = L1_228929(L2_228930, "currency_label_root"), "currency_label_root"
  L1_228929.visible = false
end

L14_228917.prepare_money_widgets = L15_228918
return L14_228917
