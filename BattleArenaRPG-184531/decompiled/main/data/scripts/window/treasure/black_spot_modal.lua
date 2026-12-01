local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.animation"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.actions"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.treasure.rewards_controller"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.widgets.scroll_h"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.message_box"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L1_1
L13_1 = L13_1(L14_1)
L13_1.name = "black_spot_modal"
L13_1.parent_visible = true

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/treasure/black_spot_window.layout"
  A0_2._time = 0
end

L13_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1
  L3_2 = L2_2
  L2_2 = L2_2.get_treasure_season
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.treasure
  A0_2._model = L3_2
  if L2_2 then
    L3_2 = A0_2._model
    L3_2 = L3_2.state
    L3_2 = L3_2.season
    if L2_2 == L3_2 then
      L3_2 = A0_2._model
      L4_2 = L3_2
      L3_2 = L3_2.get_season_def
      L3_2 = L3_2(L4_2)
      L4_2 = L3_2.reskin
      A0_2._reskin = L4_2
      L4_2 = L3_2.reskin_icon
      A0_2._reskin_icon = L4_2
      L4_2 = L3_2.reskin_text
      A0_2._reskin_text = L4_2
      L4_2 = L3_2.unit_skelet
      A0_2._unit_skelet = L4_2
      L4_2 = L3_2.black_spot_skelet
      A0_2._black_spot_skelet = L4_2
  end
  else
    A0_2.accepted = true
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
    return
  end
  L3_2 = L5_1
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/common/baloon_title.layout"
  L7_2 = ""
  L8_2 = A0_2.root
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L3_2 = L3_2(L4_2)
  A0_2.popup = L3_2
  L3_2 = L11_1
  L4_2 = {}
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "rewards_scroll_list"
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.scroll = L5_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "left_arrow"
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.left = L5_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "right_arrow"
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.right = L5_2
  L4_2.step = 20
  L3_2 = L3_2(L4_2)
  A0_2._scroll_widget = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.setup_window
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_window
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.check_action
  L3_2(L4_2)
end

L13_1.on_show = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.treasure
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.end_at
  if L3_2 then
    L3_2 = L2_2.end_at
    L3_2 = L2_2.end_at
    L3_2 = L1_2 < L3_2 and L3_2
  end
  if L3_2 and 0 < L3_2 then
  else
    A0_2._need_close = true
  end
end

L13_1.check_action = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  if A0_2 then
    L4_2 = L3_1
    L5_2 = L4_2
    L4_2 = L4_2.get_animations_info
    L6_2 = A0_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      goto lbl_10
    end
  end
  L4_2 = nil
  ::lbl_10::
  if L4_2 then
    L5_2 = L8_1.get_skelet_fly_tr
    L6_2 = A0_2
    L5_2 = L5_2(L6_2)
    L6_2 = L5_2 * 90
    L7_2 = L6_1.create_delayed_container
    L8_2 = {}
    L9_2 = {}
    L10_2 = 0
    L11_2 = -50
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L8_2.pos = L9_2
    L7_2 = L7_2(L8_2)
    L9_2 = L7_2
    L8_2 = L7_2.GetTransformModificator
    L8_2 = L8_2(L9_2)
    L9_2 = Sandbox
    L9_2 = L9_2.Vector2f
    L10_2 = A1_2.width
    L10_2 = -L10_2
    L10_2 = L10_2 * 0.5
    L11_2 = A1_2.height
    L11_2 = L11_2 * 0.85
    L11_2 = L11_2 + L6_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.Translate = L9_2
    L9_2 = L7_1.load_skeleton_animation
    L10_2 = {}
    L10_2.skelet = A0_2
    L10_2.shared = true
    L11_2 = L4_2.scale
    L11_2 = L11_2 * A3_2
    L10_2.scale = L11_2
    L9_2 = L9_2(L10_2)
    L10_2 = A1_2.Thread
    L11_2 = L10_2
    L10_2 = L10_2.AddThread
    L12_2 = L9_2.controller
    L10_2(L11_2, L12_2)
    L10_2 = L9_2.controller
    L11_2 = L10_2
    L10_2 = L10_2.StartAnimation
    L12_2 = A2_2 or L12_2
    if not A2_2 then
      L12_2 = "Idle"
    end
    L13_2 = 0
    L10_2(L11_2, L12_2, L13_2)
    L11_2 = L7_2
    L10_2 = L7_2.AddObject
    L12_2 = L9_2.container
    L10_2(L11_2, L12_2)
    A1_2.object = L7_2
  end
end

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L14_1
  L2_2 = A0_2._black_spot_skelet
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "black_spot"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = "atk"
  L5_2 = 1
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = L14_1
  L2_2 = A0_2._unit_skelet
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "anim"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = "Idle"
  L5_2 = 1.75
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "info_lable"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L3_2 = "treasure.black_spot.info_"
  L4_2 = A0_2._reskin_text
  L3_2 = L3_2 .. L4_2
  L2_2 = L2_2[L3_2]
  L1_2.caption = L2_2
  L2_2 = L10_1
  L3_2 = A0_2
  L4_2 = {}
  L4_2.is_small = true
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.rewards_controller = L2_2
  L2_2 = A0_2.rewards_controller
  L2_2._window = A0_2
  L2_2 = A0_2.rewards_controller
  L3_2 = L2_2
  L2_2 = L2_2.fill_rewards
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "rewards_scroll_list"
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2)
end

L13_1.setup_window = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "proceed_bnt"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.stateSelected = true
  L2_2 = L3_1.treasure_levels
  L2_2 = L2_2.by_id
  L3_2 = A0_2._model
  L3_2 = L3_2.state
  L3_2 = L3_2.level
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    return
  end
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.gems
  L4_2 = L2_2.price
  if L3_2 < L4_2 then
    L4_2 = L8_1.colors
    L4_2 = L4_2.insufficient
    if L4_2 then
      goto lbl_28
    end
  end
  L4_2 = ""
  ::lbl_28::
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["treasure.proceed_for_gems"]
  L8_2 = L4_2
  L9_2 = L2_2.price
  L10_2 = "#ffffff"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L6_2.gems = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L1_2.caption = L5_2
end

L13_1.update_window = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 + A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if 1 < L2_2 then
    L2_2 = A0_2._time
    L2_2 = L2_2 - 1
    A0_2._time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.check_action
    L2_2(L3_2)
  end
  L2_2 = A0_2._scroll_widget
  if L2_2 then
    L2_2 = A0_2._scroll_widget
    L3_2 = L2_2
    L2_2 = L2_2.update
    L2_2(L3_2)
  end
  L2_2 = A0_2._need_close
  if L2_2 then
    A0_2.accepted = true
    L3_2 = A0_2
    L2_2 = A0_2.close
    L2_2(L3_2)
  end
end

L13_1.update = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.is_cancel
  if L2_2 then
    return
  end
  L2_2 = L3_1.treasure_levels
  L2_2 = L2_2.by_id
  L3_2 = A0_2._model
  L3_2 = L3_2.state
  L3_2 = L3_2.level
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    return
  end
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.gems
  L4_2 = L2_2.price
  if L3_2 < L4_2 then
    L4_2 = L9_1.need_more_gems
    L5_2 = {}
    L6_2 = L2_2.price
    L5_2.cost = L6_2
    
    function L6_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update_window
      L0_3(L1_3)
    end
    
    L5_2.wait_callback = L6_2
    L4_2(L5_2)
    return
  end
  A1_2.stateSelected = false
  L5_2 = A0_2
  L4_2 = A0_2.try_proceed
  L4_2(L5_2)
end

L13_1.on_proceed_bnt_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.is_cancel
  if L1_2 then
    return
  end
  L1_2 = L4_1.treasure_level_proceed
  L2_2 = {}
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute_drop
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.force_commit
    L5_2 = false
    L3_2(L4_2, L5_2)
    L3_2 = {}
    L4_2 = "treasure"
    L5_2 = A0_2._model
    L5_2 = L5_2.state
    L5_2 = L5_2.level
    L3_2.k1 = L5_2
    L3_2[1] = L4_2
    L4_2 = application
    L4_2 = L4_2.stat
    L5_2 = L4_2
    L4_2 = L4_2.spent
    L6_2 = {}
    L6_2.mechanics = L3_2
    L6_2.currency = "gems"
    L7_2 = L1_2.currency_price
    L6_2.amount = L7_2
    L7_2 = L2_1.instance
    L7_2 = L7_2.model
    L7_2 = L7_2.user
    L7_2 = L7_2.resources
    L7_2 = L7_2.gems
    L6_2.value = L7_2
    L4_2(L5_2, L6_2)
    A0_2.accepted = true
    L5_2 = A0_2
    L4_2 = A0_2.close
    L4_2(L5_2)
  else
    A0_2.accepted = nil
  end
end

L13_1.try_proceed = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.accepted
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.try_cancel
    L1_2(L2_2)
  end
end

L13_1.on_close = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  A0_2.is_cancel = true
  L1_2 = A0_2._model
  L1_2 = L1_2.state
  L1_2 = L1_2.level
  L1_2 = L1_2 - 1
  L2_2 = L4_1.complete_treasure
  L3_2 = {}
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.execute_drop
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.force_commit
  L5_2 = false
  L3_2(L4_2, L5_2)
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = "battle_loss"
  L6_2 = {}
  L7_2 = "treasure"
  L6_2.count = L1_2
  L6_2[1] = L7_2
  L3_2(L4_2, L5_2, L6_2)
end

L13_1.try_cancel = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L12_1.show
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["treasure.black_spot.rewards"]
  L2_2.text = L3_2
  L3_2 = {}
  L3_2.red = true
  L4_2 = TRSTR
  L4_2 = L4_2["guild.leave"]
  L3_2.text = L4_2
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = L13_1.baseclass
    L0_3 = L0_3.on_window_close_pressed
    L1_3 = A0_2
    L0_3(L1_3)
  end
  
  L3_2.on = L4_2
  L2_2.ok = L3_2
  L3_2 = {}
  L3_2.red = false
  L4_2 = TRSTR
  L4_2 = L4_2.TO_BATTLE
  L3_2.text = L4_2
  L2_2.cancel = L3_2
  L1_2(L2_2)
end

L13_1.on_window_close_pressed = L15_1
return L13_1
