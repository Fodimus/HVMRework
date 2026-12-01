local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.time"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.modal_base"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.anim.counter"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.rewards_fill"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.rewards_info_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.season_battle.reward_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.actions.twiste_choose.fortune_rewards_modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "model.random"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "utils.animation"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = L6_1
L15_1 = L15_1(L16_1)
L15_1.name = "twiste_choose_modal"
L16_1 = 15
L17_1 = 0.94
L18_1 = {}
L18_1.x = 0.98
L18_1.y = 0.96
L19_1 = {}
L19_1.halloween = 2
L19_1.black_friday = 2
L19_1.christmas = 3
L19_1.lunar = 3

function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/twiste_choose/twiste_choose_window.layout"
  A0_2.action_name = "twiste_choose"
  A0_2.time = 0
  A0_2.use_multy = false
end

L15_1._init = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = A0_2.action_name
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.action = L3_2
  L3_2 = A0_2.action
  L3_2 = L3_2.def
  L3_2 = L3_2.reskin
  if not L3_2 then
    L3_2 = "common"
  end
  A0_2._reskin = L3_2
  L3_2 = L11_1
  L4_2 = A0_2.root
  L5_2 = "none"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.reward_popup = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "title"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L5_2 = "twiste_choose.title."
  L6_2 = A0_2._reskin
  L5_2 = L5_2 .. L6_2
  L4_2 = L4_2[L5_2]
  L3_2.caption = L4_2
  L4_2 = A0_2._reskin
  if L4_2 == "lunar" then
    L4_2 = {}
    L5_2 = 167
    L6_2 = 20
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L3_2.position = L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.setup_bg
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.fill_top_panel
  L4_2(L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "spin_bnt"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "icon"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = images
  L6_2 = L6_2.icons
  L6_2 = L6_2.currency
  L7_2 = "twiste_tickets_"
  L8_2 = A0_2._reskin
  L7_2 = L7_2 .. L8_2
  L6_2 = L6_2[L7_2]
  L5_2.image = L6_2
  L7_2 = L1_2
  L6_2 = L1_2.get_user_profile_data
  L8_2 = "twiste_choose_multy"
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L6_2 = false
  end
  L8_2 = A0_2
  L7_2 = A0_2.setup_checkbox
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L8_2 = A0_2
  L7_2 = A0_2.setup_fortune
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.update_packs_btn
  L7_2(L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "packs_btn"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L5_1.setup_button_click
  L9_2 = L7_2
  
  function L10_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_packs_bnt_MouseButtonClick
    L0_3(L1_3)
  end
  
  L8_2(L9_2, L10_2)
end

L15_1.on_show = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = A0_2.action_name
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.action = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.update_packs_btn
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_tickets_panel
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_spin_bnt
  L3_2(L4_2)
  L3_2 = ipairs
  L4_2 = A0_2._rewards_data
  if not L4_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.setup_item_state
    L10_2 = L7_2.layout
    L11_2 = L6_2
    L8_2(L9_2, L10_2, L11_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_main_reward
  L3_2(L4_2)
end

L15_1.on_show_modal = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "background"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = "shared/gamedata/art/actions/twiste_choose/back_"
  L3_2 = A0_2._reskin
  L2_2 = L2_2 .. L3_2
  L3_2 = application
  L3_2 = L3_2.background_file
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L1_2.background = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "bg_frame"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/actions/twiste_choose/back_frame_"
  L7_2 = A0_2._reskin
  L8_2 = ".nxi"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.image = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "bg_frame_top"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = application
  L5_2 = L5_2.resources
  L6_2 = L5_2
  L5_2 = L5_2.GetDelayedImage
  L7_2 = "gamedata/art/actions/twiste_choose/back_frame_top_"
  L8_2 = A0_2._reskin
  L9_2 = ".nxi"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.image = L5_2
end

L15_1.setup_bg = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "top_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._reskin
  L2_2 = L19_1[L2_2]
  if not L2_2 then
    L2_2 = 1
  end
  L1_2.multistate = L2_2
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "ticket_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/actions/twiste_choose/ticket_1_"
  L7_2 = A0_2._reskin
  L8_2 = ".nxi"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.image = L4_2
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = images
  L4_2 = L4_2.icons
  L4_2 = L4_2.currency
  L5_2 = "twiste_tickets_"
  L6_2 = A0_2._reskin
  L5_2 = L5_2 .. L6_2
  L4_2 = L4_2[L5_2]
  L3_2.image = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.update_tickets_panel
  L4_2(L5_2)
end

L15_1.fill_top_panel = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_tickets
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "top_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "tickets_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "stroke_tickets_panel"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2._reskin
  L6_2 = L19_1[L6_2]
  if not L6_2 then
    L6_2 = 1
  end
  L4_2.multistate = L6_2
  L5_2.multistate = L6_2
  L7_2 = A0_2._counter
  if not L7_2 then
    L7_2 = L8_1
    L8_2 = {}
    L10_2 = L4_2
    L9_2 = L4_2.findWidget
    L11_2 = "lb"
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.object = L9_2
    L8_2.value = 0
    L8_2.window = A0_2
    L7_2 = L7_2(L8_2)
    A0_2._counter = L7_2
    L7_2 = A0_2._counter
    L8_2 = L7_2
    L7_2 = L7_2.set_target
    L9_2 = L3_2
    L7_2(L8_2, L9_2)
    L7_2 = A0_2._counter
    L8_2 = L7_2
    L7_2 = L7_2.force
    L7_2(L8_2)
  else
    L7_2 = A0_2._counter
    L8_2 = L7_2
    L7_2 = L7_2.set_target
    L9_2 = L3_2
    L7_2(L8_2, L9_2)
  end
end

L15_1.update_tickets_panel = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = require
  L3_2 = "window.actions.twiste_choose.modal_packs"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L15_1.on_packs_bnt_MouseButtonClick = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L2_2 = A0_2.action_name
  L1_2 = L1_2[L2_2]
  return L1_2
end

L15_1.get_action_model = L20_1

function L20_1(A0_2)
  local L1_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.twiste_choose
  return L1_2
end

L15_1.get_model = L20_1
L20_1 = {}
L20_1.black_friday = "halloween"
L20_1.lunar = "christmas"

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = A0_2._reskin
  L1_2 = L20_1[L1_2]
  if not L1_2 then
    L1_2 = A0_2._reskin
  end
  L2_2 = {}
  L3_2 = {}
  L4_2 = {}
  L5_2 = 0
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.pos = L4_2
  L4_2 = "twiste_fortune_item_"
  L5_2 = L1_2
  L6_2 = ".layout"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2.layout = L4_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = 63
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.pos = L5_2
  L5_2 = {}
  L6_2 = 48
  L7_2 = 44
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.size = L5_2
  L5_2 = "twiste_fortune_item_"
  L6_2 = L1_2
  L7_2 = ".layout"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2.layout = L5_2
  L5_2 = {}
  L6_2 = {}
  L7_2 = 113
  L8_2 = 0
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.pos = L6_2
  L6_2 = {}
  L7_2 = 68
  L8_2 = 44
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.size = L6_2
  L6_2 = "twiste_fortune_item_"
  L7_2 = L1_2
  L8_2 = ".layout"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2.layout = L6_2
  L6_2 = {}
  L7_2 = {}
  L8_2 = 183
  L9_2 = 0
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.pos = L7_2
  L7_2 = {}
  L8_2 = 48
  L9_2 = 44
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.size = L7_2
  L7_2 = "twiste_fortune_item_"
  L8_2 = L1_2
  L9_2 = ".layout"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L6_2.layout = L7_2
  L7_2 = {}
  L8_2 = {}
  L9_2 = 233
  L10_2 = 0
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.pos = L8_2
  L8_2 = "twiste_fortune_item_"
  L9_2 = L1_2
  L10_2 = ".layout"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2.layout = L8_2
  L8_2 = {}
  L9_2 = {}
  L10_2 = 233
  L11_2 = 46
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.pos = L9_2
  L9_2 = "twiste_fortune_item_"
  L10_2 = L1_2
  L11_2 = ".layout"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L8_2.layout = L9_2
  L9_2 = {}
  L10_2 = {}
  L11_2 = 233
  L12_2 = 92
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.pos = L10_2
  L10_2 = "twiste_fortune_item_"
  L11_2 = L1_2
  L12_2 = ".layout"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L9_2.layout = L10_2
  L10_2 = {}
  L11_2 = {}
  L12_2 = 233
  L13_2 = 138
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.pos = L11_2
  L11_2 = "twiste_fortune_item_"
  L12_2 = L1_2
  L13_2 = ".layout"
  L11_2 = L11_2 .. L12_2 .. L13_2
  L10_2.layout = L11_2
  L11_2 = {}
  L12_2 = {}
  L13_2 = 183
  L14_2 = 138
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L11_2.pos = L12_2
  L12_2 = {}
  L13_2 = 48
  L14_2 = 44
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L11_2.size = L12_2
  L12_2 = "twiste_fortune_item_"
  L13_2 = L1_2
  L14_2 = ".layout"
  L12_2 = L12_2 .. L13_2 .. L14_2
  L11_2.layout = L12_2
  L12_2 = {}
  L13_2 = {}
  L14_2 = 113
  L15_2 = 138
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L12_2.pos = L13_2
  L13_2 = {}
  L14_2 = 68
  L15_2 = 44
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L12_2.size = L13_2
  L13_2 = "twiste_fortune_item_"
  L14_2 = L1_2
  L15_2 = ".layout"
  L13_2 = L13_2 .. L14_2 .. L15_2
  L12_2.layout = L13_2
  L13_2 = {}
  L14_2 = {}
  L15_2 = 63
  L16_2 = 138
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L13_2.pos = L14_2
  L14_2 = {}
  L15_2 = 48
  L16_2 = 44
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L13_2.size = L14_2
  L14_2 = "twiste_fortune_item_"
  L15_2 = L1_2
  L16_2 = ".layout"
  L14_2 = L14_2 .. L15_2 .. L16_2
  L13_2.layout = L14_2
  L14_2 = {}
  L15_2 = {}
  L16_2 = 0
  L17_2 = 138
  L15_2[1] = L16_2
  L15_2[2] = L17_2
  L14_2.pos = L15_2
  L15_2 = "twiste_fortune_item_"
  L16_2 = L1_2
  L17_2 = ".layout"
  L15_2 = L15_2 .. L16_2 .. L17_2
  L14_2.layout = L15_2
  L15_2 = {}
  L16_2 = {}
  L17_2 = 0
  L18_2 = 92
  L16_2[1] = L17_2
  L16_2[2] = L18_2
  L15_2.pos = L16_2
  L16_2 = "twiste_fortune_item_"
  L17_2 = L1_2
  L18_2 = ".layout"
  L16_2 = L16_2 .. L17_2 .. L18_2
  L15_2.layout = L16_2
  L16_2 = {}
  L17_2 = {}
  L18_2 = 0
  L19_2 = 46
  L17_2[1] = L18_2
  L17_2[2] = L19_2
  L16_2.pos = L17_2
  L17_2 = "twiste_fortune_item_"
  L18_2 = L1_2
  L19_2 = ".layout"
  L17_2 = L17_2 .. L18_2 .. L19_2
  L16_2.layout = L17_2
  L17_2 = {}
  L18_2 = {}
  L19_2 = 63
  L20_2 = 46
  L18_2[1] = L19_2
  L18_2[2] = L20_2
  L17_2.pos = L18_2
  L18_2 = "twiste_fortune_main_item_"
  L19_2 = L1_2
  L20_2 = ".layout"
  L18_2 = L18_2 .. L19_2 .. L20_2
  L17_2.layout = L18_2
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L2_2[4] = L6_2
  L2_2[5] = L7_2
  L2_2[6] = L8_2
  L2_2[7] = L9_2
  L2_2[8] = L10_2
  L2_2[9] = L11_2
  L2_2[10] = L12_2
  L2_2[11] = L13_2
  L2_2[12] = L14_2
  L2_2[13] = L15_2
  L2_2[14] = L16_2
  L2_2[15] = L17_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "fortune_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._reskin
  L4_2 = L19_1[L4_2]
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.multistate = L4_2
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "container"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_model
  L6_2 = L6_2(L7_2)
  L8_2 = L6_2
  L7_2 = L6_2.get_fortune_show_rewards
  L7_2, L8_2 = L7_2(L8_2)
  L9_2 = {}
  A0_2._rewards_data = L9_2
  L9_2 = ipairs
  L10_2 = L2_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = MyGUI
    L14_2 = L14_2.LayoutManager
    L14_2 = L14_2.getInstancePtr
    L14_2 = L14_2()
    L15_2 = L14_2
    L14_2 = L14_2.loadLayout
    L16_2 = "ui/actions/twiste_choose/"
    L17_2 = L13_2.layout
    L16_2 = L16_2 .. L17_2
    L17_2 = ""
    L18_2 = L5_2
    L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    L14_2 = L14_2[1]
    L15_2 = MyGUI
    L15_2 = L15_2.IntPoint
    L16_2 = L13_2.pos
    L16_2 = L16_2[1]
    L17_2 = L13_2.pos
    L17_2 = L17_2[2]
    L15_2 = L15_2(L16_2, L17_2)
    L14_2.position = L15_2
    L15_2 = L13_2.size
    if L15_2 then
      L15_2 = MyGUI
      L15_2 = L15_2.IntSize
      L16_2 = L13_2.size
      L16_2 = L16_2[1]
      L17_2 = L13_2.size
      L17_2 = L17_2[2]
      L15_2 = L15_2(L16_2, L17_2)
      L14_2.size = L15_2
      L15_2 = math
      L15_2 = L15_2.floor
      L16_2 = L13_2.size
      L16_2 = L16_2[1]
      L16_2 = L16_2 * 0.5
      L15_2 = L15_2(L16_2)
      L16_2 = math
      L16_2 = L16_2.floor
      L17_2 = L13_2.size
      L17_2 = L17_2[2]
      L17_2 = L17_2 * 0.5
      L16_2 = L16_2(L17_2)
      L17_2 = L15_2
      L18_2 = " "
      L19_2 = L16_2
      L17_2 = L17_2 .. L18_2 .. L19_2
      L19_2 = L14_2
      L18_2 = L14_2.setProperty
      L20_2 = "Origin"
      L21_2 = L17_2
      L18_2(L19_2, L20_2, L21_2)
    end
    L15_2 = A0_2._rewards_data
    L16_2 = {}
    L16_2.layout = L14_2
    L15_2[L12_2] = L16_2
    L16_2 = A0_2
    L15_2 = A0_2.setup_item_state
    L17_2 = L14_2
    L18_2 = L12_2
    L15_2(L16_2, L17_2, L18_2)
  end
  L9_2 = ipairs
  L10_2 = L7_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = A0_2._rewards_data
    L14_2 = L14_2[L12_2]
    L15_2 = L14_2.layout
    L14_2.reward = L13_2
    L17_2 = A0_2
    L16_2 = A0_2.fill_reward
    L18_2 = L15_2
    L19_2 = L13_2
    L20_2 = true
    L21_2 = false
    L16_2(L17_2, L18_2, L19_2, L20_2, L21_2)
  end
  L9_2 = A0_2._rewards_data
  L10_2 = L16_1
  L9_2 = L9_2[L10_2]
  L9_2 = L9_2.layout
  L10_2 = A0_2._rewards_data
  L11_2 = L16_1
  L10_2 = L10_2[L11_2]
  L10_2.reward = L8_2
  L11_2 = A0_2
  L10_2 = A0_2.fill_reward
  L12_2 = L9_2
  L13_2 = L8_2
  L14_2 = false
  L15_2 = false
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  L10_2 = A0_2._rewards_data
  L11_2 = L16_1
  L10_2 = L10_2[L11_2]
  L10_2 = L10_2.layout
  L12_2 = L10_2
  L11_2 = L10_2.findWidget
  L13_2 = "itme_glow"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = application
  L12_2 = L12_2.resources
  L13_2 = L12_2
  L12_2 = L12_2.GetDelayedImage
  L14_2 = "gamedata/art/actions/twiste_choose/ef_yellow_glow.nxi"
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.image = L12_2
  L13_2 = A0_2
  L12_2 = A0_2.update_spin_bnt
  L12_2(L13_2)
  L13_2 = A0_2
  L12_2 = A0_2.update_main_reward
  L12_2(L13_2)
end

L15_1.setup_fortune = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = L9_1.prepear_reward_data
  L6_2 = A2_2
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.chest_type
  if L6_2 then
    L6_2 = L5_2.amount
    if L6_2 == 1 then
      L5_2.amount = nil
    end
  end
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "reward_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L9_1.fill_event_reward
  L8_2 = L6_2
  L9_2 = L5_2
  L10_2 = {}
  L10_2.is_small = A3_2
  L10_2.disabled = A4_2
  L10_2.TextAlign = "HCenter Bottom"
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = A1_2
  L7_2 = A1_2.eventMouseButtonClick
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_reward_click
    L2_3 = A1_2
    L3_3 = L5_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L7_2(L8_2, L9_2)
end

L15_1.fill_reward = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "normal_root"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "active_root"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = false
  L3_2.visible = true
  L5_2 = L4_2.Color
  L5_2.Alpha = 0
  L5_2 = L3_2.Color
  L5_2.Alpha = 1
  L5_2 = L16_1
  if A2_2 == L5_2 then
    L5_2 = A1_2.Transform
    L6_2 = L18_1.x
    L5_2.ScaleX = L6_2
    L5_2 = A1_2.Transform
    L6_2 = L18_1.y
    L5_2.ScaleY = L6_2
  else
    L5_2 = A1_2.Transform
    L6_2 = L17_1
    L5_2.Scale = L6_2
  end
end

L15_1.setup_item_state = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2._rewards_data
  L2_2 = L16_1
  L1_2 = L1_2[L2_2]
  L1_2 = L1_2.layout
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.main_fortune_reward_is_taken
  L3_2 = L3_2(L4_2)
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "lable"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L1_2
  L5_2 = L1_2.findWidget
  L7_2 = "tick"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = L3_2
  if not L3_2 then
    L6_2 = L3_1.action_settings
    L6_2 = L6_2.twiste_fortune_unic
    L7_2 = L2_2.fortune
    L7_2 = L7_2.full_rotation
    L6_2 = L6_2 - L7_2
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["twiste_choose.wnd.main_reward_lable"]
    L8_2.count = L6_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L4_2.caption = L7_2
  else
    L6_2 = TRSTR
    L6_2 = L6_2["daily_chests.got"]
    L4_2.caption = L6_2
    L7_2 = L1_2
    L6_2 = L1_2.findWidget
    L8_2 = "itme_glow"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = false
  end
end

L15_1.update_main_reward = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._animate_scroll_thread
  if L3_2 then
    return
  end
  L3_2 = L10_1.get_reward_info
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2.title
    if L4_2 then
      L4_2 = A0_2.reward_popup
      L5_2 = L4_2
      L4_2 = L4_2.update_info
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
      L4_2 = A0_2.reward_popup
      L4_2 = L4_2.root
      L5_2 = L4_2
      L4_2 = L4_2.show_on_widget
      L6_2 = A1_2
      L4_2(L5_2, L6_2)
    end
  end
end

L15_1.on_reward_click = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L1_1.instance
  if A1_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_model
    L3_2 = L3_2(L4_2)
    L5_2 = L2_2
    L4_2 = L2_2.server_time
    L4_2 = L4_2(L5_2)
    L6_2 = L3_2
    L5_2 = L3_2.get_spin_price
    L7_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2)
    L7_2 = L3_2
    L6_2 = L3_2.get_tickets
    L8_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2)
    A1_2 = L5_2 <= L6_2
  end
  A0_2.use_multy = A1_2
  L4_2 = L2_2
  L3_2 = L2_2.set_user_profile_data
  L5_2 = "twiste_choose_multy"
  L6_2 = A1_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "checkbox"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.findSkinWidget
  L5_2 = "selector"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.use_multy
  L3_2.visible = L4_2
  L4_2 = A0_2.use_multy
  if L4_2 then
    L4_2 = "#ffffff"
    if L4_2 then
      goto lbl_39
    end
  end
  L4_2 = "#969696"
  ::lbl_39::
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "checkbox_lb"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.setProperty
  L8_2 = "TextColour"
  L9_2 = L4_2
  L6_2(L7_2, L8_2, L9_2)
end

L15_1.setup_checkbox = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_spin_price
  L5_2 = A0_2.use_multy
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L1_2
  L4_2 = L1_2.get_tickets
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "spin_bnt"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_2 <= L4_2
  L5_2.stateSelected = L6_2
  if L3_2 > L4_2 then
    L6_2 = L7_1.colors
    L6_2 = L6_2.insufficient
    if L6_2 then
      goto lbl_28
    end
  end
  L6_2 = ""
  ::lbl_28::
  L8_2 = L5_2
  L7_2 = L5_2.findWidget
  L9_2 = "lb"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L5_2
  L8_2 = L5_2.findWidget
  L10_2 = "icon"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.spin_data
  if L9_2 then
    L5_2.enabled = false
    L8_2.visible = false
    L9_2 = TRSTR
    L9_2 = L9_2["twiste_choose.wnd.spin_on"]
    L7_2.caption = L9_2
    L9_2 = L5_1.center_widgets_in_container_h
    L10_2 = L5_2
    L11_2 = {}
    L12_2 = L7_2
    L11_2[1] = L12_2
    L12_2 = 0
    L9_2(L10_2, L11_2, L12_2)
  else
    L5_2.enabled = true
    L8_2.visible = true
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["twiste_choose.wnd.spin_bnt"]
    L12_2 = L6_2
    L13_2 = L3_2
    L14_2 = "#ffffff"
    L12_2 = L12_2 .. L13_2 .. L14_2
    L10_2.price = L12_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L7_2.caption = L9_2
    L9_2 = L5_1.center_widgets_in_container_h
    L10_2 = L5_2
    L11_2 = {}
    L12_2 = L7_2
    L13_2 = L8_2
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L12_2 = 0
    L9_2(L10_2, L11_2, L12_2)
  end
end

L15_1.update_spin_bnt = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "timer_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "timer_lb"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.action
  L6_2 = L5_2.active
  if not L6_2 then
    L6_2 = TRSTR
    L6_2 = L6_2["clanwar.wnd.timer_complete"]
    L2_2.caption = L6_2
    A0_2.need_close = true
    return
  end
  if L5_2 then
    L6_2 = L5_2.end_at
    if L6_2 then
      goto lbl_26
    end
  end
  L6_2 = 0
  ::lbl_26::
  L7_2 = L6_2 or L7_2
  if not L6_2 then
    L7_2 = 0
  end
  L7_2 = L7_2 - L4_2
  if L7_2 < 0 then
    L7_2 = 0
    A0_2.need_close = true
  end
  L8_2 = L4_1.timediff_tostring
  L9_2 = L7_2
  L8_2 = L8_2(L9_2)
  L2_2.caption = L8_2
end

L15_1.update_timer = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["twiste_choose.fortune_ticket.name"]
  L2_2.title = L3_2
  L2_2.color = "#ffffff"
  L3_2 = TRSTR
  L3_2 = L3_2["twiste_choose.fortune_ticket.descr"]
  L2_2.description = L3_2
  L3_2 = A0_2.reward_popup
  L4_2 = L3_2
  L3_2 = L3_2.update_info
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.reward_popup
  L3_2 = L3_2.root
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L15_1.on_tickets_panel_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "normal_root"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.findWidget
  L7_2 = "active_root"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_2.Color
  L7_2 = L5_2.Color
  L5_2.visible = true
  L7_2.Alpha = 0
  if A3_2 then
    L8_2 = L18_1
    if L8_2 then
      goto lbl_21
    end
  end
  L8_2 = {}
  L9_2 = L17_1
  L8_2.x = L9_2
  L9_2 = L17_1
  L8_2.y = L9_2
  ::lbl_21::
  L9_2 = Sandbox
  L9_2 = L9_2.ControllerScaleX
  L10_2 = A0_2.Transform
  L9_2 = L9_2(L10_2)
  L10_2 = Sandbox
  L10_2 = L10_2.ControllerScaleY
  L11_2 = A0_2.Transform
  L10_2 = L10_2(L11_2)
  L11_2 = {}
  L12_2 = {}
  L13_2 = {}
  L14_2 = {}
  L15_2 = Sandbox
  L15_2 = L15_2.ControllerAlpha
  L16_2 = L6_2
  L15_2 = L15_2(L16_2)
  L14_2.Begin = 1
  L14_2.End = 0
  L14_2[1] = L15_2
  L15_2 = {}
  L16_2 = Sandbox
  L16_2 = L16_2.ControllerAlpha
  L17_2 = L7_2
  L16_2 = L16_2(L17_2)
  L15_2.Begin = 0
  L15_2.End = 1
  L15_2[1] = L16_2
  L16_2 = {}
  L17_2 = L9_2
  L18_2 = L8_2.x
  L16_2.Begin = L18_2
  L16_2.End = 1
  L16_2[1] = L17_2
  L17_2 = {}
  L18_2 = L10_2
  L19_2 = L8_2.y
  L17_2.Begin = L19_2
  L17_2.End = 1
  L17_2[1] = L18_2
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L13_2[3] = L16_2
  L13_2[4] = L17_2
  L12_2.time = A1_2
  L12_2[1] = L13_2
  L11_2[1] = L12_2
  if not A2_2 then
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L11_2
    L14_2 = {}
    L15_2 = {}
    L16_2 = {}
    L17_2 = Sandbox
    L17_2 = L17_2.ControllerAlpha
    L18_2 = L6_2
    L17_2 = L17_2(L18_2)
    L16_2.Begin = 0
    L16_2.End = 1
    L16_2[1] = L17_2
    L17_2 = {}
    L18_2 = Sandbox
    L18_2 = L18_2.ControllerAlpha
    L19_2 = L7_2
    L18_2 = L18_2(L19_2)
    L17_2.Begin = 1
    L17_2.End = 0
    L17_2[1] = L18_2
    L18_2 = {}
    L19_2 = L9_2
    L18_2.Begin = 1
    L20_2 = L8_2.x
    L18_2.End = L20_2
    L18_2[1] = L19_2
    L19_2 = {}
    L20_2 = L10_2
    L19_2.Begin = 1
    L21_2 = L8_2.y
    L19_2.End = L21_2
    L19_2[1] = L20_2
    L15_2[1] = L16_2
    L15_2[2] = L17_2
    L15_2[3] = L18_2
    L15_2[4] = L19_2
    L14_2.time = A1_2
    
    function L16_2()
      local L0_3, L1_3
      L5_2.visible = false
    end
    
    L14_2.on_end = L16_2
    L14_2[1] = L15_2
    L12_2(L13_2, L14_2)
  end
  L12_2 = L14_1.build_sequency
  L13_2 = L11_2
  L12_2 = L12_2(L13_2)
  L14_2 = L12_2
  L13_2 = L12_2.Start
  L13_2(L14_2)
  L13_2 = A0_2.Thread
  L14_2 = L13_2
  L13_2 = L13_2.AddThread
  L15_2 = L12_2
  L13_2(L14_2, L15_2)
end

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L2_2 = A0_2.update_spin_bnt
  L2_2(L3_2)
  L2_2 = A1_2.stateSelected
  if L2_2 then
    L2_2 = L1_1.instance
    L3_2 = L2_1.twiste_choose_fortune_roll
    L4_2 = {}
    L5_2 = A0_2.use_multy
    L4_2.multy = L5_2
    L3_2 = L3_2(L4_2)
    L5_2 = L2_2
    L4_2 = L2_2.execute_drop
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L6_2 = A0_2
      L5_2 = A0_2.get_model
      L5_2 = L5_2(L6_2)
      L7_2 = L5_2
      L6_2 = L5_2.get_tickets
      L6_2 = L6_2(L7_2)
      L7_2 = application
      L7_2 = L7_2.stat
      L8_2 = L7_2
      L7_2 = L7_2.spent
      L9_2 = {}
      L9_2.currency = "twiste_tickets"
      L10_2 = L3_2.currency_price
      if not L10_2 then
        L10_2 = 0
      end
      L9_2.amount = L10_2
      L9_2.mechanics = "twiste_choose"
      L9_2.value = L6_2
      L7_2(L8_2, L9_2)
      L7_2 = pairs
      L8_2 = L3_2.stat_rewards
      if not L8_2 then
        L8_2 = {}
      end
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L12_2 = L7_1.stat_rewards
        L13_2 = L11_2
        L14_2 = {}
        L14_2.mechanics = "twiste_choose"
        L14_2.k1 = L10_2
        L12_2(L13_2, L14_2)
      end
      L7_2 = Sandbox
      L7_2 = L7_2.LuaThread
      
      function L8_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3, L26_3
        L0_3 = ui_event_sound
        L1_3 = "fortune_start"
        L0_3(L1_3)
        L0_3 = L1_1.instance
        L0_3 = L0_3.checkers_queue
        L1_3 = L0_3
        L0_3 = L0_3.lock
        L0_3(L1_3)
        L0_3 = {}
        L1_3 = L3_2
        L0_3.cmd = L1_3
        L1_3 = L4_2
        L0_3.drop = L1_3
        A0_2.spin_data = L0_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.update_spin_bnt
        L0_3(L1_3)
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.update_tickets_panel
        L0_3(L1_3)
        L0_3 = L13_1
        L1_3 = L2_2.exec_time
        L0_3 = L0_3(L1_3)
        L1_3 = L0_1.pause
        L2_3 = 0.2
        L1_3(L2_3)
        L1_3 = nil
        L2_3 = nil
        L3_3 = nil
        L4_3 = ipairs
        L5_3 = L3_2.fortune_rewards
        if not L5_3 then
          L5_3 = {}
        end
        L4_3, L5_3, L6_3 = L4_3(L5_3)
        for L7_3, L8_3 in L4_3, L5_3, L6_3 do
          L9_3 = L3_1.twiste_fortune_rewards
          L9_3 = L9_3.by_num
          L9_3 = L9_3[L8_3]
          if not L9_3 then
            L3_3 = true
            break
          end
          L10_3 = L9_3.quality
          if L10_3 == 3 then
            L1_3 = L8_3
          else
            L10_3 = L9_3.quality
            if L10_3 == 2 then
              L2_3 = L8_3
            end
          end
        end
        if not L3_3 then
          L4_3 = A0_2._rewards_data
          L4_3 = L4_3[1]
          if L4_3 then
            L4_3 = L3_2.fortune_rewards
            L4_3 = L4_3[1]
            if L1_3 then
              L6_3 = L0_3
              L5_3 = L0_3.random
              L7_3 = 10
              L8_3 = 14
              L5_3 = L5_3(L6_3, L7_3, L8_3)
              L4_3 = L5_3
            elseif L2_3 then
              L4_3 = L2_3
            end
            if L4_3 then
              L5_3 = 2
              L6_3 = 0.08
              L7_3 = L16_1
              L7_3 = L7_3 - 1
              L8_3 = L4_3 - 3
              if L8_3 < 0 then
                L9_3 = L7_3 * L5_3
                L8_3 = L9_3 + L8_3
                L5_3 = L5_3 + 1
              else
                L8_3 = L7_3 + L8_3
              end
              L9_3 = 0
              L10_3 = 1
              L11_3 = L5_3
              L12_3 = 1
              for L13_3 = L10_3, L11_3, L12_3 do
                if not L3_3 then
                  L14_3 = ipairs
                  L15_3 = A0_2._rewards_data
                  L14_3, L15_3, L16_3 = L14_3(L15_3)
                  for L17_3, L18_3 in L14_3, L15_3, L16_3 do
                    L19_3 = L16_1
                    if L17_3 ~= L19_3 then
                      L9_3 = L9_3 + 1
                      L19_3 = L18_3.layout
                      if L19_3 then
                        L19_3 = L18_3.reward
                        if L19_3 then
                          goto lbl_108
                        end
                      end
                      L3_3 = true
                      do break end
                      ::lbl_108::
                      L19_3 = L18_3.layout
                      L20_3 = L13_3 == L5_3
                      if L8_3 <= L9_3 then
                        L6_3 = L6_3 + 0.04
                      end
                      if L20_3 then
                        L21_3 = ui_event_sound
                        L22_3 = "fortune_win"
                        L21_3(L22_3)
                        if L1_3 then
                          L21_3 = A0_2._rewards_data
                          L22_3 = L16_1
                          L21_3 = L21_3[L22_3]
                          L22_3 = L21_1
                          L23_3 = L21_3.layout
                          L24_3 = L6_3
                          L25_3 = true
                          L26_3 = true
                          L22_3(L23_3, L24_3, L25_3, L26_3)
                          break
                        end
                        L21_3 = L21_1
                        L22_3 = L19_3
                        L23_3 = L6_3
                        L24_3 = true
                        L21_3(L22_3, L23_3, L24_3)
                        break
                      else
                        L21_3 = ui_event_sound
                        L22_3 = "fortune_spin"
                        L21_3(L22_3)
                        L21_3 = L21_1
                        L22_3 = L19_3
                        L23_3 = L6_3
                        L21_3(L22_3, L23_3)
                      end
                      L21_3 = L0_1.pause
                      L22_3 = L6_3
                      L21_3(L22_3)
                    end
                  end
                end
              end
            end
            L5_3 = L0_1.pause
            L6_3 = 0.5
            L5_3(L6_3)
          end
        end
        A0_2._animate_scroll_thread = nil
        L4_3 = A0_2
        L5_3 = L4_3
        L4_3 = L4_3.show_fortune_rewards_modal
        L4_3(L5_3)
        A0_2.spin_data = nil
        L4_3 = A0_2
        L5_3 = L4_3
        L4_3 = L4_3.update_spin_bnt
        L4_3(L5_3)
        L4_3 = L1_1.instance
        L4_3 = L4_3.checkers_queue
        L5_3 = L4_3
        L4_3 = L4_3.unlock
        L4_3(L5_3)
      end
      
      L7_2 = L7_2(L8_2)
      A0_2._animate_scroll_thread = L7_2
    end
  else
    L3_2 = A0_2
    L2_2 = A0_2.on_packs_bnt_MouseButtonClick
    L2_2(L3_2)
  end
end

L15_1.on_spin_bnt_MouseButtonClick = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.reward_popup
  if L1_2 then
    L1_2 = A0_2.reward_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.spin_data
  if L1_2 then
    L1_2 = L12_1
    L2_2 = A0_2.spin_data
    L3_2 = A0_2._reskin
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L1_2
    L1_2 = L1_2.show
    L1_2(L2_2)
  end
end

L15_1.show_fortune_rewards_modal = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "packs_btn"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "notification"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.twiste_choose
  L6_2 = L4_2
  L5_2 = L4_2.free_ticket_ready
  L8_2 = L3_2
  L7_2 = L3_2.server_time
  L7_2, L8_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L2_2.visible = L5_2
  L5_2 = L2_2.visible
  if not L5_2 then
    L6_2 = L4_2
    L5_2 = L4_2.next_free_ticket_at
    L5_2 = L5_2(L6_2)
    L7_2 = L3_2
    L6_2 = L3_2.server_time
    L6_2 = L6_2(L7_2)
    L5_2 = L5_2 - L6_2
    A0_2.free_ticket_time = L5_2
  else
    A0_2.free_ticket_time = nil
  end
end

L15_1.update_packs_btn = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._animate_scroll_thread
  if L2_2 then
    L2_2 = A0_2._animate_scroll_thread
    L3_2 = L2_2
    L2_2 = L2_2.Update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.time
  L2_2 = L2_2 - A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if L2_2 <= 0 then
    L3_2 = A0_2
    L2_2 = A0_2.update_timer
    L2_2(L3_2)
    L2_2 = A0_2.free_ticket_time
    if L2_2 then
      L2_2 = A0_2.free_ticket_time
      L2_2 = L2_2 - 1
      A0_2.free_ticket_time = L2_2
      L2_2 = A0_2.free_ticket_time
      if L2_2 < 0 then
        L3_2 = A0_2
        L2_2 = A0_2.update_packs_btn
        L2_2(L3_2)
      end
    end
  end
end

L15_1.update = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.use_multy
  L4_2 = A0_2
  L3_2 = A0_2.setup_checkbox
  L5_2 = A0_2.use_multy
  L5_2 = not L5_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_spin_bnt
  L3_2(L4_2)
  if not L2_2 then
    L3_2 = A0_2.use_multy
    if not L3_2 then
      L3_2 = {}
      L4_2 = TRSTR
      L4_2 = L4_2["twiste_choose.need_more_ticket"]
      L3_2.title = L4_2
      L3_2.color = "#ffffff"
      L4_2 = A0_2.reward_popup
      L5_2 = L4_2
      L4_2 = L4_2.update_info
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
      L4_2 = A0_2.reward_popup
      L4_2 = L4_2.root
      L5_2 = L4_2
      L4_2 = L4_2.show_on_widget
      L6_2 = A1_2
      L4_2(L5_2, L6_2)
    end
  end
end

L15_1.on_checkbox_MouseButtonClick = L22_1

function L22_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L15_1.on_close_MouseButtonClick = L22_1

function L22_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.reward_popup
  if L1_2 then
    L1_2 = A0_2.reward_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.show_fortune_rewards_modal
  L1_2(L2_2)
  L1_2 = A0_2.spin_data
  if L1_2 then
    L1_2 = L1_1.instance
    L1_2 = L1_2.checkers_queue
    L2_2 = L1_2
    L1_2 = L1_2.unlock
    L1_2(L2_2)
  end
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L15_1.on_close = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_packs_btn
  L2_2(L3_2)
end

L15_1.process_events = L22_1
return L15_1
