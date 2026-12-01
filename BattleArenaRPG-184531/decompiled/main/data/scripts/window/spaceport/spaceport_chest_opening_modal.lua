local L0_288963 = require, "utils.common"
local L0_288963, L1_288964 = L0_288963("utils.common"), "utils.common"
L1_288964 = require
local L1_288964, L2_288965 = L1_288964("model.commands"), "model.commands"
L2_288965 = require
local L2_288965, L3_288966 = L2_288965("model.defs"), "model.defs"
L3_288966 = require
local L3_288966, L4_288967 = L3_288966("model.constants"), "model.constants"
L4_288967 = require
local L4_288967, L5_288968 = L4_288967("client.context"), "client.context"
L5_288968 = require
local L5_288968, L6_288969 = L5_288968("ui.message_box"), "ui.message_box"
L6_288969 = require
local L6_288969, L7_288970 = L6_288969("ui.alpha_fade"), "ui.alpha_fade"
L7_288970 = require
local L7_288970, L8_288971 = L7_288970("utils.time"), "utils.time"
L8_288971 = require
local L8_288971, L9_288972 = L8_288971("ui.hero_cell"), "ui.hero_cell"
L9_288972 = require
local L9_288972, L10_288973 = L9_288972("ui.rewards_fill"), "ui.rewards_fill"
L10_288973 = require
local L10_288973, L11_288974 = L10_288973("ui.string"), "ui.string"
L11_288974 = require
L11_288974 = L11_288974("window.chest.chest_opening_base_modal")
local L12_288975 = L0_288963.class, L11_288974
local L12_288975, L13_288976 = L12_288975(L11_288974), L11_288974
L12_288975.name = "spaceport_chest_opening"

function L13_288976(A0_288977, ...)
  local L1_288978, L2_288979, L3_288980
  L1_288978 = L12_288975.baseclass
  L1_288978 = L1_288978._init
  L2_288979 = A0_288977
  L3_288980 = ...
  L1_288978(L2_288979, L3_288980)
  A0_288977.layout = "ui/chests/currency_opening_window.layout"
end

L12_288975._init = L13_288976

function L13_288976(A0_288981, ...)
  local L4_288985 = A0_288981.root.findWidget
  local L2_288983 = A0_288981.root, "header"
  local L4_288985, L3_288984 = L4_288985(L2_288983, "header"), "header"
  L2_288983 = {
    L3_288984,
    L4_288985.absolutePosition.top + 90
  }
  L3_288984 = L4_288985.absolutePosition
  L3_288984 = L3_288984.left
  L3_288984 = L3_288984 + 282
  A0_288981.chest_pos = L2_288983
  L2_288983 = L12_288975.baseclass
  L2_288983 = L2_288983.prepare_gui
  L3_288984 = A0_288981
  L2_288983(L3_288984, ...)
end

L12_288975.prepare_gui = L13_288976

function L13_288976(A0_288986)
  local L1_288987
  L1_288987 = {}
  L1_288987.gold = "add_gold_label_button"
  L1_288987.gems = "add_crystals_label_button"
  L1_288987.spaceport_coins = "currency_label_root"
  A0_288986.money_widgets = L1_288987
end

L12_288975.prepare_money_widgets = L13_288976
return L12_288975
