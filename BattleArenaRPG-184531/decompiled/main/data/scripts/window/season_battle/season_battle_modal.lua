local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.iap"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.time"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.item_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.modal_base"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.tab_bar"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.resource_label"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.anim.icon"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.anim.money_get"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.notification_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.vip.vip_shop_modal"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L5_1
L13_1 = L13_1(L14_1)
L13_1.name = "season_battle_modal"
L14_1 = L0_1.class
L14_1 = L14_1()

function L15_1(A0_2, A1_2)
  A0_2.value = A1_2
  A0_2.total = A1_2
end

L14_1._init = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = math
  L2_2 = L2_2.max
  L3_2 = A0_2.value
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = A0_2.total
  L5_2 = A1_2 * L5_2
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2 - L4_2
  L4_2 = 0
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.value = L2_2
end

L14_1.accept = L15_1
L15_1 = L0_1.class
L16_1 = L8_1
L15_1 = L15_1(L16_1)

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = {}
  A0_2._lockers = L2_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "drop_target_season_progress"
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = A1_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "progress"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._progress_bar = L2_2
end

L15_1._init = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A0_2._lockers
  L3_2[A2_2] = A2_2
end

L15_1.start_drop = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._lockers
  L2_2[A1_2] = nil
  L3_2 = A0_2
  L2_2 = A0_2.update_value
  L2_2(L3_2)
end

L15_1.end_drop = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  if A1_2 then
    L4_2 = A1_2
    L3_2 = A1_2.accept
    L5_2 = A2_2
    L3_2(L4_2, L5_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_value
  L3_2(L4_2)
  L3_2 = L15_1.baseclass
  L3_2 = L3_2.animate
  L4_2 = A0_2
  L3_2(L4_2)
end

L15_1.animate = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.season_battle
  L1_2 = L1_2.state
  L1_2 = L1_2.progress
  L2_2 = pairs
  L3_2 = A0_2._lockers
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.value
    L1_2 = L1_2 - L7_2
  end
  if L1_2 < 0 then
    L1_2 = 0
  end
  L3_2 = A0_2
  L2_2 = A0_2.set_value
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._progress_bar
  L3_2 = L1_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.season_battle
  L4_2 = L3_2
  L3_2 = L3_2.get_show_progress
  L3_2 = L3_2(L4_2)
  L2_2.progressRange = L3_2
  L2_2 = A0_2._progress_bar
  L2_2.progressPosition = L1_2
end

L15_1.update_value = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = math
  L2_2 = L2_2.floot
  L3_2 = A0_2._count
  L3_2 = A1_2 * L3_2
  return L2_2(L3_2)
end

L15_1.get_locked = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/season_battle/season_battle_modal.layout"
  L2_2 = {}
  L3_2 = require
  L4_2 = "window.season_battle.tab_quests"
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.quests = L3_2
  L3_2 = require
  L4_2 = "window.season_battle.tab_rewards"
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.rewards = L3_2
  L3_2 = require
  L4_2 = "window.season_battle.tab_perks"
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.perks = L3_2
  A0_2.tabs = L2_2
  L2_2 = A1_2 or L2_2
  if not A1_2 then
    L2_2 = "quests"
  end
  A0_2.page_to_activate = L2_2
  L2_2 = A0_2.tabs
  L3_2 = A0_2.page_to_activate
  L2_2 = L2_2[L3_2]
  A0_2.active_tab = L2_2
  A0_2.time = 0
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.season_battle
  L3_2 = L2_2
  L2_2 = L2_2.get_battle_pass_donate_def
  L2_2 = L2_2(L3_2)
  A0_2.season_levels_def = L2_2
end

L13_1._init = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "page"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.page_container = L1_2
  L1_2 = L7_1
  L2_2 = A0_2
  L3_2 = "tabs_panel"
  L4_2 = A0_2.tabs
  L5_2 = A0_2.page_to_activate
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  A0_2.tab_bar = L1_2
  L1_2 = MyGUI
  L1_2 = L1_2.LayoutManager
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L11_1
  L4_2 = L1_2
  L3_2 = L1_2.loadLayout
  L5_2 = "ui/season_battle/simple_popup.layout"
  L6_2 = ""
  L7_2 = A0_2.root
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L4_2 = {}
  L4_2.resizable = true
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.timer_popup = L2_2
  L2_2 = L11_1
  L4_2 = L1_2
  L3_2 = L1_2.loadLayout
  L5_2 = "ui/season_battle/titled_popup.layout"
  L6_2 = ""
  L7_2 = A0_2.root
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L4_2 = {}
  L4_2.resizable = true
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.battle_pass_popup = L2_2
  L2_2 = L15_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  A0_2.progress_label = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_content
  L2_2(L3_2)
end

L13_1.on_show = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.active_tab
  if L1_2 then
    L1_2 = A0_2.active_tab
    L2_2 = L1_2
    L1_2 = L1_2.update_content
    L1_2(L2_2)
  end
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.update_notifications
  L1_2(L2_2)
  L1_2 = A0_2.progress_label
  L2_2 = L1_2
  L1_2 = L1_2.update_value
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_time
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.pass_panel_update
  L1_2(L2_2)
end

L13_1.update_content = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.active_tab
  if L1_2 then
    L1_2 = A0_2.active_tab
    L1_2 = L1_2.last_pass_reward_anim
    if L1_2 then
      L1_2 = A0_2.active_tab
      L2_2 = L1_2
      L1_2 = L1_2.last_pass_reward_anim
      L1_2(L2_2)
    end
  end
end

L13_1.last_pass_reward_anim = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "sale_root"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "sale_item"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "item_animation"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.object
  if not L4_2 then
    L4_2 = L4_1.fill_season_offer_item
    L5_2 = L2_2
    L4_2(L5_2)
    L4_2 = require
    L5_2 = "utils.animation"
    L4_2 = L4_2(L5_2)
    L5_2 = Sandbox
    L5_2 = L5_2.ContainerBlend
    L5_2 = L5_2()
    L7_2 = L5_2
    L6_2 = L5_2.GetTransformModificator
    L6_2 = L6_2(L7_2)
    L7_2 = L3_2.width
    L8_2 = L3_2.height
    L9_2 = Sandbox
    L9_2 = L9_2.Vector2f
    L10_2 = L7_2 * 0.5
    L11_2 = L8_2 * 0.5
    L9_2 = L9_2(L10_2, L11_2)
    L6_2.Translate = L9_2
    L9_2 = L4_2.load_skeleton_animation
    L10_2 = {}
    L10_2.skelet = "/images/animations/item_back.nxa"
    L10_2.scale = 0.23
    L9_2 = L9_2(L10_2)
    L10_2 = A0_2.thread
    L11_2 = L10_2
    L10_2 = L10_2.AddThread
    L12_2 = L9_2.controller
    L10_2(L11_2, L12_2)
    L10_2 = L9_2.controller
    L11_2 = L10_2
    L10_2 = L10_2.StartAnimation
    L12_2 = "Loop"
    L13_2 = true
    L10_2(L11_2, L12_2, L13_2)
    L3_2.object = L5_2
    L11_2 = L5_2
    L10_2 = L5_2.AddObject
    L12_2 = L9_2.container
    L10_2(L11_2, L12_2)
  end
end

L13_1.fill_sale_item = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.season_battle
  L4_2 = L2_2
  L3_2 = L2_2.get_my_pass_level
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L5_2 = A0_2
    L4_2 = A0_2.need_show_payment
    L4_2 = L4_2(L5_2)
  end
  L6_2 = L2_2
  L5_2 = L2_2.get_next_pass_level
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "battle_pass_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "battle_top_text"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "battle_pass_icon"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = images
  L9_2 = L9_2.icons
  L9_2 = L9_2.season_battle
  L10_2 = L3_2
  L11_2 = "_pass"
  L10_2 = L10_2 .. L11_2
  L9_2 = L9_2[L10_2]
  L8_2.image = L9_2
  L9_2 = L2_2.offer
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "sale_root"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L9_2
  L11_2 = L9_2.is_active
  L11_2 = L11_2(L12_2)
  L10_2.visible = L11_2
  if L11_2 then
    L13_2 = A0_2
    L12_2 = A0_2.fill_sale_item
    L12_2(L13_2)
  end
  if not L4_2 or not L5_2 then
    L6_2.visible = false
    L7_2.visible = true
  else
    L6_2.visible = true
    L7_2.visible = false
    if L11_2 then
      L12_2 = "season_battle.battle_pass_description_offer"
      if L12_2 then
        goto lbl_59
      end
    end
    L12_2 = "season_battle.battle_pass_description"
    ::lbl_59::
    L14_2 = L6_2
    L13_2 = L6_2.findWidget
    L15_2 = "battle_pass_descr"
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = L0_1.format
    L15_2 = {}
    L16_2 = TRSTR
    L16_2 = L16_2[L12_2]
    L17_2 = TRSTR
    L18_2 = "season_battle."
    L19_2 = L5_2
    L18_2 = L18_2 .. L19_2
    L17_2 = L17_2[L18_2]
    L15_2.pass = L17_2
    L18_2 = L9_2
    L17_2 = L9_2.get_bonus
    L17_2 = L17_2(L18_2)
    L15_2.bonus = L17_2
    L15_2[1] = L16_2
    L14_2 = L14_2(L15_2)
    L13_2.caption = L14_2
    L14_2 = L6_2
    L13_2 = L6_2.findWidget
    L15_2 = "purchase_battle_pass"
    L13_2 = L13_2(L14_2, L15_2)
    L15_2 = L13_2
    L14_2 = L13_2.findWidget
    L16_2 = "purchase_battle_pass_label"
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = TRSTR
    L15_2 = L15_2["season_battle.open"]
    L14_2.caption = L15_2
    L15_2 = L13_2
    L14_2 = L13_2.findWidget
    L16_2 = "icon_container"
    L14_2 = L14_2(L15_2, L16_2)
    L16_2 = L14_2
    L15_2 = L14_2.destroyAllChilds
    L15_2(L16_2)
    L16_2 = L14_2
    L15_2 = L14_2.createWidget
    L17_2 = "ImageWidget"
    L18_2 = "ng_common_image_keep_aspect"
    L19_2 = {}
    L20_2 = 0
    L21_2 = 0
    L22_2 = 34
    L23_2 = 22
    L19_2[1] = L20_2
    L19_2[2] = L21_2
    L19_2[3] = L22_2
    L19_2[4] = L23_2
    L20_2 = MyGUI
    L20_2 = L20_2.Align
    L20_2, L21_2, L22_2, L23_2 = L20_2()
    L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
    L16_2 = images
    L16_2 = L16_2.icons
    L16_2 = L16_2.season_battle
    L17_2 = L5_2
    L18_2 = "_pass"
    L17_2 = L17_2 .. L18_2
    L16_2 = L16_2[L17_2]
    L15_2.image = L16_2
    L15_2.inheritsPick = true
  end
end

L13_1.pass_panel_update = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.season_battle
  L3_2 = L1_2
  L2_2 = L1_2.has_battle_pass
  L4_2 = "golden"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = true
    return L2_2
  end
  L3_2 = L1_2
  L2_2 = L1_2.get_next_pass_level
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L1_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.season_rewards
  L4_2 = L3_2
  L3_2 = L3_2.can_buy_pass
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  return L3_2
end

L13_1.need_show_payment = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.active_tab
  if L1_2 then
    L1_2 = A0_2.active_tab
    L1_2 = L1_2.on_show_modal
    if L1_2 then
      L1_2 = A0_2.active_tab
      L2_2 = L1_2
      L1_2 = L1_2.on_show_modal
      L1_2(L2_2)
    end
  end
end

L13_1.on_show_modal = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L13_1.on_window_close_pressed = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.on_close
  L1_2(L2_2)
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L13_1.on_close = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A0_2.page_container
  A1_2.container = L3_2
  A0_2.active_tab = A1_2
  L3_2 = true
  return L3_2
end

L13_1.on_tab_change = L16_1

function L16_1(A0_2)
  local L1_2
end

L13_1.on_tab_changed = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.active_tab
  if L2_2 then
    L2_2 = A0_2.active_tab
    L2_2 = L2_2.update
    if L2_2 then
      L2_2 = A0_2.active_tab
      L3_2 = L2_2
      L2_2 = L2_2.update
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if 1 < L2_2 then
    L2_2 = A0_2.time
    L2_2 = L2_2 - 1
    A0_2.time = L2_2
    L2_2 = A0_2.tab_bar
    L3_2 = L2_2
    L2_2 = L2_2.update_notifications
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_time
    L2_2(L3_2)
  end
end

L13_1.update = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "time_left"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.season_battle
  L4_2 = L3_2
  L3_2 = L3_2.get_season_info
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2.end_at
    if L4_2 then
      goto lbl_17
    end
  end
  L1_2.caption = "---"
  do return end
  ::lbl_17::
  L4_2 = L3_1.timediff_tostring
  L5_2 = L3_2.end_at
  L7_2 = L2_2
  L6_2 = L2_2.server_time
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 - L6_2
  L4_2 = L4_2(L5_2)
  L1_2.caption = L4_2
end

L13_1.update_time = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.season_battle
  L2_2 = L1_2
  L1_2 = L1_2.get_next_pass_level
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = L1_1.instance
    L0_3 = L0_3.model
    L0_3 = L0_3.season_rewards
    L1_3 = L0_3
    L0_3 = L0_3.can_buy_pass
    L2_3 = L1_2
    L0_3 = L0_3(L1_3, L2_3)
    if L0_3 then
      L1_3 = require
      L2_3 = "window.choose_pass.choose_battle_pass_modal"
      L1_3 = L1_3(L2_3)
      L2_3 = L1_2
      L1_3 = L1_3(L2_3)
      L3_3 = L1_3
      L2_3 = L1_3.show
      L2_3(L3_3)
      L3_3 = L1_3
      L2_3 = L1_3.wait_close
      L2_3(L3_3)
      L2_3 = L1_3.accepted
      if L2_3 then
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.anim_buy_battle_pass
        L2_3(L3_3)
        L2_3 = L1_3.drop_progress
        if L2_3 then
          L2_3 = L6_1.absolute_center
          L3_3 = L1_3.drop_progress
          L3_3 = L3_3.origin
          L2_3 = L2_3(L3_3)
          L3_3 = A0_2
          L4_3 = L3_3
          L3_3 = L3_3.drop_progress
          L5_3 = L2_3
          L6_3 = L1_3.drop_progress
          L6_3 = L6_3.progress
          L3_3(L4_3, L5_3, L6_3)
        end
      end
    end
  end
  
  L2_2(L3_2, L4_2)
end

L13_1.purchase_battle_pass = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.purchase_battle_pass
  L1_2(L2_2)
end

L13_1.on_purchase_battle_pass_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2
end

L13_1.update_progress = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L10_1.create_fireworks
  L4_2 = {}
  L4_2.start_pos = A1_2
  L5_2 = images
  L5_2 = L5_2.icons
  L5_2 = L5_2.currency
  L5_2 = L5_2.season_progress
  L4_2.icon = L5_2
  L4_2.modal = A0_2
  L5_2 = A0_2.progress_label
  L4_2.to_label = L5_2
  L5_2 = L14_1
  L6_2 = A2_2
  L5_2 = L5_2(L6_2)
  L4_2.locker = L5_2
  L4_2.count = A2_2
  L4_2.skip_sound = true
  
  function L5_2()
    local L0_3, L1_3
  end
  
  L4_2.on_end = L5_2
  L4_2.popup_colour = "#9999ff"
  L3_2(L4_2)
  L3_2 = A0_2.progress_label
  L4_2 = L3_2
  L3_2 = L3_2.update_value
  L3_2(L4_2)
end

L13_1.drop_progress = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if not A1_2 then
    return
  end
  L2_2 = L6_1.widget_to_drop
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "drop_target_perks"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = L3_2.absoluteLeft
  L6_2 = L3_2.width
  L6_2 = L6_2 * 0.5
  L5_2 = L5_2 + L6_2
  L6_2 = L3_2.absoluteTop
  L7_2 = L3_2.height
  L7_2 = L7_2 * 0.5
  L6_2 = L6_2 + L7_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L9_1.pulse_widget
    L1_3 = L3_2
    L2_3 = nil
    L3_3 = 1.2
    L4_3 = 1
    L5_3 = nil
    L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3, L5_3)
    L0_3.Loop = false
  end
  
  L6_2 = L10_1.play
  L7_2 = {}
  L7_2.modal = A0_2
  L8_2 = L2_2.image
  L7_2.icon = L8_2
  L8_2 = L2_2.from
  L7_2.start_pos = L8_2
  L7_2.end_pos = L4_2
  L7_2.time = 0.8
  L7_2.hide_time = 0.2
  L8_2 = L2_2.image_scale
  L8_2 = L8_2 * 0.5
  L7_2.end_scale = L8_2
  L8_2 = {}
  L9_2 = 0
  L10_2 = -50
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.delta = L8_2
  L7_2.on_end = L5_2
  L6_2(L7_2)
end

L13_1.drop_perk = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if not A1_2 then
    return
  end
  L2_2 = L6_1.widget_to_drop
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "icon_container"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = L3_2.absoluteLeft
  L6_2 = L3_2.width
  L6_2 = L6_2 * 0.5
  L5_2 = L5_2 + L6_2
  L6_2 = L3_2.absoluteTop
  L7_2 = L3_2.height
  L7_2 = L7_2 * 0.5
  L6_2 = L6_2 + L7_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L6_2 = A0_2
  L5_2 = A0_2.need_show_payment
  L5_2 = L5_2(L6_2)
  L6_2 = L10_1.play
  L7_2 = {}
  L7_2.modal = A0_2
  L8_2 = L2_2.image
  L7_2.icon = L8_2
  L8_2 = L2_2.from
  L7_2.start_pos = L8_2
  L7_2.end_pos = L4_2
  L7_2.time = 1.5
  L7_2.hide_time = 0
  L8_2 = L2_2.image_scale
  L8_2 = L8_2 * 0.5
  L7_2.end_scale = L8_2
  L8_2 = {}
  L9_2 = 0
  L10_2 = -50
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.delta = L8_2
  
  function L8_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.pass_panel_update
    L2_3 = L5_2
    L0_3(L1_3, L2_3)
    L0_3 = A0_2.progress_label
    L1_3 = L0_3
    L0_3 = L0_3.update_value
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.last_pass_reward_anim
    L0_3(L1_3)
  end
  
  L7_2.on_end = L8_2
  L6_2(L7_2)
end

L13_1.drop_battle_pass_unlock = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "purchase_battle_pass"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "icon_container"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.getChildAt
  L4_2 = 0
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = L6_1.widget_to_drop
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "battle_pass_icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = L4_2.absoluteLeft
  L7_2 = L3_2.image
  L7_2 = L7_2.Width
  L7_2 = L7_2 * 0.5
  L6_2 = L6_2 + L7_2
  L7_2 = L4_2.absoluteTop
  L8_2 = L3_2.image
  L8_2 = L8_2.Height
  L8_2 = L8_2 * 0.5
  L7_2 = L7_2 + L8_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = L10_1.play
  L7_2 = {}
  L7_2.modal = A0_2
  L8_2 = L3_2.image
  L7_2.icon = L8_2
  L8_2 = L3_2.from
  L7_2.start_pos = L8_2
  L7_2.end_pos = L5_2
  L7_2.time = 0.8
  L7_2.hide_time = 0
  L8_2 = L3_2.image_scale
  L8_2 = L8_2 * 0.5
  L7_2.end_scale = L8_2
  L8_2 = {}
  L9_2 = 0
  L10_2 = -50
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.delta = L8_2
  
  function L8_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_content
    L0_3(L1_3)
  end
  
  L7_2.on_end = L8_2
  L6_2(L7_2)
end

L13_1.anim_buy_battle_pass = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.timer_popup
  L2_2 = L1_2
  L1_2 = L1_2.show_on_widget
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "timer_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L4_2 = L4_2["season_battle.remaining_time"]
  L1_2(L2_2, L3_2, L4_2)
end

L13_1.on_timer_panel_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.season_battle
  L2_2 = L1_2
  L1_2 = L1_2.has_battle_pass
  L3_2 = "golden"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.battle_pass_popup
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "title"
  L2_2 = L2_2(L3_2, L4_2)
  if L1_2 then
    L3_2 = "#f2db22"
    if L3_2 then
      goto lbl_17
    end
  end
  L3_2 = "#ffffff"
  ::lbl_17::
  L2_2.textColour = L3_2
  L2_2 = L1_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.season_battle
  L4_2 = L3_2
  L3_2 = L3_2.get_my_pass_level
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.battle_pass_popup
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "season_progress_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L10_2 = L10_2["season_battle.have_battle_pass"]
  L11_2 = TRSTR
  L12_2 = "season_battle.battle_"
  L13_2 = L3_2
  L12_2 = L12_2 .. L13_2
  L11_2 = L11_2[L12_2]
  L9_2.battle_pass = L11_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L7_2.title = L8_2
  L8_2 = TRSTR
  L8_2 = L8_2["season_battle.season_progress_description"]
  L7_2.description = L8_2
  L4_2(L5_2, L6_2, L7_2)
end

L13_1.on_season_progress_panel_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = require
  L3_2 = "window.season_battle.rewards_list_pass_level"
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L2_2.accepted
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.purchase_battle_pass
      L0_3(L1_3)
    end
  end
  
  L3_2(L4_2, L5_2)
end

L13_1.show_reward_wnd = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "[season_battle_modal]"
  L4_2 = "process_events"
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.active_tab
  if L2_2 then
    L2_2 = A0_2.active_tab
    L2_2 = L2_2.process_events
    if L2_2 then
      L2_2 = A0_2.active_tab
      L3_2 = L2_2
      L2_2 = L2_2.process_events
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
end

L13_1.process_events = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.active_tab
  if L2_2 then
    L2_2 = A0_2.active_tab
    L3_2 = L2_2
    L2_2 = L2_2.update_content
    L2_2(L3_2)
  end
  L2_2 = A0_2.tab_bar
  L3_2 = L2_2
  L2_2 = L2_2.update_notifications
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_time
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.pass_panel_update
  L2_2(L3_2)
  L2_2 = A0_2.progress_label
  if L2_2 and A1_2 and 0 < A1_2 then
    L2_2 = L14_1
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.progress_label
    L4_2 = L3_2
    L3_2 = L3_2.start_drop
    L5_2 = A0_2
    L6_2 = L2_2
    L3_2(L4_2, L5_2, L6_2)
    L4_2 = A0_2
    L3_2 = A0_2.start_thread
    
    function L5_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
      L0_3 = 10
      L1_3 = 0
      while L0_3 > L1_3 do
        L2_3 = A0_2.progress_label
        L3_3 = L2_3
        L2_3 = L2_3.animate
        L4_3 = L2_2
        L5_3 = 1 / L0_3
        L2_3(L3_3, L4_3, L5_3)
        L1_3 = L1_3 + 1
        L2_3 = coroutine
        L2_3 = L2_3.yield
        L2_3()
      end
      L2_3 = A0_2.progress_label
      L3_3 = L2_3
      L2_3 = L2_3.update_value
      L2_3(L3_3)
    end
    
    L3_2(L4_2, L5_2)
  end
end

L13_1.update_anim_content = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.season_battle
  L2_2 = L2_2.offer
  L4_2 = L2_2
  L3_2 = L2_2.is_active
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L0_1.format
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2["action.season_battle_offer.popup_info"]
    L7_2 = L2_2
    L6_2 = L2_2.get_bonus
    L6_2 = L6_2(L7_2)
    L4_2.amount = L6_2
    L4_2[1] = L5_2
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2.timer_popup
    L5_2 = L4_2
    L4_2 = L4_2.show_on_widget
    L6_2 = A1_2
    L7_2 = L3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L13_1.on_battle_pass_descr_MouseButtonClick = L16_1
return L13_1
