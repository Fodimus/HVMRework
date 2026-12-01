local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.notification_popup"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.commands"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.time"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.rewards_fill"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = require
L10_1 = "ui.modal_base"
L9_1, L10_1 = L9_1(L10_1)
L8_1 = L8_1(L9_1, L10_1)
L8_1.name = "rune_pack_free"

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/rune_pack/rune_pack_free.layout"
  A0_2.time = 0
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.rune_pack
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    return
  end
  A0_2.action_info = L3_2
  L4_2 = L1_1
  L5_2 = MyGUI
  L5_2 = L5_2.LayoutManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.loadLayout
  L7_2 = "ui/common/notification_popup.layout"
  L8_2 = ""
  L9_2 = A0_2.root
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  L6_2 = {}
  L6_2.resizable = true
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.popup = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "ornament"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = application
  L5_2 = L5_2.resources
  L6_2 = L5_2
  L5_2 = L5_2.GetDelayedImage
  L7_2 = "gamedata/art/actions/rune_pack_ornament_blue.nxi"
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.image = L5_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "glow"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = "gamedata/art/actions/rune_pack_glow_blue.nxi"
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.image = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.update_time
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.fill_rewards
  L6_2(L7_2)
end

L8_1.on_show = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.rune_pack
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.action_info = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.update_time
  L3_2(L4_2)
end

L8_1.on_show_modal = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "rewards_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.rune_pack
  L5_2 = L4_2
  L4_2 = L4_2.get_free_pack
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    A0_2.skip_reward = true
    L6_2 = A0_2
    L5_2 = A0_2.close
    L5_2(L6_2)
    return
  end
  L5_2 = ipairs
  L6_2 = L4_2.sale
  L6_2 = L6_2.variants
  L6_2 = L6_2.by_n_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.type
    L11_2 = L4_1.extra_reward_type
    L11_2 = L11_2.rune_rnd
    if L10_2 == L11_2 then
      L10_2 = {}
      L11_2 = L9_2.type
      L10_2.type = L11_2
      L11_2 = L9_2.amount
      L10_2.amount = L11_2
      L11_2 = tonumber
      L12_2 = L9_2.tag
      L11_2 = L11_2(L12_2)
      L10_2.quality = L11_2
      L11_2 = L6_1.fill_rune_rnd
      L12_2 = L1_2
      L13_2 = L10_2
      L14_2 = {}
      L15_2 = A0_2.popup
      L14_2.popup = L15_2
      L14_2.x = 15
      L14_2.y = 5
      L14_2.glare = true
      L11_2(L12_2, L13_2, L14_2)
    end
  end
end

L8_1.fill_rewards = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "timer_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "timer"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.action_info
  L3_2 = L3_2.end_at
  L4_2 = L2_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2 - L4_2
  if L3_2 < 0 then
    L3_2 = 0
    A0_2.need_close = true
  end
  L4_2 = L5_1.timediff_tostring
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L2_2.caption = L4_2
end

L8_1.update_time = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if 1 <= L2_2 then
    L2_2 = A0_2.time
    L2_2 = L2_2 - 1
    A0_2.time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_time
    L2_2(L3_2)
  end
  L2_2 = A0_2.need_close
  if L2_2 then
    A0_2.skip_reward = true
    L3_2 = A0_2
    L2_2 = A0_2.close
    L2_2(L3_2)
  end
end

L8_1.update = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L8_1.on_take_MouseButtonClick = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.try_take_reward
  L1_2(L2_2)
  L1_2 = A0_2.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L8_1.on_close = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.skip_reward
  if L1_2 then
    return
  end
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.rune_pack
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    return
  end
  L4_2 = L3_1.rune_pack_get_free_reward
  L5_2 = {}
  L4_2 = L4_2(L5_2)
  L6_2 = L1_2
  L5_2 = L1_2.execute_drop
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L7_1.stat_rewards
    L7_2 = L4_2.rewards
    L8_2 = "rune_pack"
    L9_2 = {}
    L9_2.mechanics = "rune_pack"
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = require
    L7_2 = "window.actions.rune_pack.rune_pack_wnd"
    L6_2 = L6_2(L7_2)
    L6_2 = L6_2()
    L8_2 = L6_2
    L7_2 = L6_2.show
    L7_2(L8_2)
    L7_2 = require
    L8_2 = "window.rune.random_rune_modal"
    L7_2 = L7_2(L8_2)
    L8_2 = L7_2
    L9_2 = L4_2.drop_rune_rnd
    L10_2 = L5_2
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L8_2
    L9_2 = L8_2.show
    L9_2(L10_2)
  end
end

L8_1.try_take_reward = L9_1
return L8_1
