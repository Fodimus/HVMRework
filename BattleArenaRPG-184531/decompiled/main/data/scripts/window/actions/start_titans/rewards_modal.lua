local L0_220567 = require, "utils.common"
local L0_220567, L1_220568 = L0_220567("utils.common"), "utils.common"
L1_220568 = require
local L1_220568, L2_220569 = L1_220568("ui.modal_base"), "ui.modal_base"
L2_220569 = require
local L2_220569, L3_220570 = L2_220569("model.constants"), "model.constants"
L3_220570 = require
L3_220570 = L3_220570("window.treasure.rewards_modal")
local L4_220571 = L0_220567.class, L3_220570
local L4_220571, L5_220572 = L4_220571(L3_220570), L3_220570
L4_220571.name = "start_titans_rewards_modal"

function L5_220572(A0_220573, A1_220574, A2_220575)
  L1_220568._init(A0_220573)
  local L4_220576 = L1_220568._init
  A0_220573.layout = "ui/treasure/rewards_window.layout"
  A0_220573.current_pack = 1
  L4_220576 = {}
  A0_220573.packs = L4_220576
end

L4_220571._init = L5_220572

function L5_220572(A0_220577)
  L1_220568.on_show(A0_220577)
  local L1_220578, L2_220579 = A0_220577.root.findWidget, A0_220577.root, "background"
  L1_220578 = L1_220578(L2_220579, "background")
  L2_220579 = "shared/gamedata/art/treasure/rewards_back_default"
  local L3_220580 = application.background_file, L2_220579
  local L3_220580, L4_220581 = L3_220580(L2_220579), L2_220579
  L1_220578.background = L3_220580
end

L4_220571.on_show = L5_220572

function L5_220572(A0_220582, A1_220583, A2_220584, A3_220585)
  A0_220582.full_rewards = L0_220567.copy(A3_220585.titans_rewards)
  A0_220582.drop = A1_220583
  A0_220582.chests = A2_220584
  A0_220582:fill_packs()
  A0_220582.rewards = A0_220582.packs[A0_220582.current_pack]
  A0_220582:init_gui()
  local L5_220586 = A0_220582.init_gui
end

L4_220571.drop_rewards = L5_220572
return L4_220571
