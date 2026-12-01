local L0_305671 = require, "utils.common"
local L0_305671, L1_305672 = L0_305671("utils.common"), "utils.common"
L1_305672 = require
local L1_305672, L2_305673 = L1_305672("model.commands"), "model.commands"
L2_305673 = require
local L2_305673, L3_305674 = L2_305673("model.defs"), "model.defs"
L3_305674 = require
local L3_305674, L4_305675 = L3_305674("model.constants"), "model.constants"
L4_305675 = require
local L4_305675, L5_305676 = L4_305675("client.context"), "client.context"
L5_305676 = require
local L5_305676, L6_305677 = L5_305676("client.utils"), "client.utils"
L6_305677 = require
L6_305677 = L6_305677("window.chest.chest_opening_base_modal")
local L7_305678 = L0_305671.class, L6_305677
local L7_305678, L8_305679 = L7_305678(L6_305677), L6_305677
L7_305678.name = "vip_chest_opening"

function L8_305679(A0_305680, ...)
  local L1_305681, L2_305682, L3_305683
  L1_305681 = L7_305678.baseclass
  L1_305681 = L1_305681._init
  L2_305682 = A0_305680
  L3_305683 = ...
  L1_305681(L2_305682, L3_305683)
  A0_305680.layout = "ui/chests/currency_opening_window.layout"
end

L7_305678._init = L8_305679

function L8_305679(A0_305684, ...)
  local L1_305685 = A0_305684.root.findWidget, A0_305684.root, "header"
  L1_305685 = L1_305685(A0_305684.root, "header")
  A0_305684.chest_pos = {
    L1_305685.absolutePosition.left + 282,
    L1_305685.absolutePosition.top + 90
  }
  local L2_305686, L3_305687 = A0_305684.root.findWidget, A0_305684.root, "currency_label_root"
  local L2_305686, L4_305688 = L2_305686(L3_305687, "currency_label_root"), "currency_label_root"
  L2_305686.visible = false
  L2_305686 = L7_305678.baseclass
  L2_305686 = L2_305686.prepare_gui
  L3_305687 = A0_305684
  L4_305688 = ...
  L2_305686(L3_305687, L4_305688)
end

L7_305678.prepare_gui = L8_305679

function L8_305679(A0_305689)
  local L1_305690
  L1_305690 = {}
  L1_305690.gold = "add_gold_label_button"
  L1_305690.gems = "add_crystals_label_button"
  A0_305689.money_widgets = L1_305690
end

L7_305678.prepare_money_widgets = L8_305679
return L7_305678
