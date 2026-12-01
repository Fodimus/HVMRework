local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.anim.money_get"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.time"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.modal_base"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.tab_bar"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.notification_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.guild.manage.guild_info_controller"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.busy_indicator"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L4_1
L11_1 = L11_1(L12_1)
L11_1.name = "guild_battle_pass_modal"

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L11_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/guild/battle_pass/battle_pass_modal.layout"
  L3_2 = L9_1
  L4_2 = A0_2
  L5_2 = L1_1.instance
  L5_2 = L5_2.guild
  L5_2 = L5_2.id
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.guild_info_controller = L3_2
  L3_2 = {}
  L4_2 = require
  L5_2 = "window.guild.battle_pass.tab_quests"
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L3_2.quests = L4_2
  L4_2 = require
  L5_2 = "window.guild.battle_pass.tab_rewards"
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L3_2.rewards = L4_2
  L4_2 = require
  L5_2 = "window.guild.battle_pass.tab_top"
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L3_2.top = L4_2
  A0_2.tabs = L3_2
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = "quests"
  end
  A0_2.page_to_activate = L3_2
  L3_2 = A0_2.tabs
  L4_2 = A0_2.page_to_activate
  L3_2 = L3_2[L4_2]
  A0_2.active_tab = L3_2
  A0_2.show_skin_id = A2_2
  A0_2.time = 0
end

L11_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L1_1.instance
  L1_2 = L1_2.guild
  L3_2 = L1_2
  L2_2 = L1_2.is_valid
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L1_2
    L2_2 = L1_2.is_joined
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_18
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
  do return end
  ::lbl_18::
  L2_2 = A0_2.guild_info_controller
  L3_2 = L2_2
  L2_2 = L2_2.load_cached
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "page"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.page_container = L2_2
  L2_2 = L5_1
  L3_2 = A0_2
  L4_2 = "tabs_panel"
  L5_2 = A0_2.tabs
  L6_2 = A0_2.page_to_activate
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2.tab_bar = L2_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L6_1
  L5_2 = L2_2
  L4_2 = L2_2.loadLayout
  L6_2 = "ui/season_battle/simple_popup.layout"
  L7_2 = ""
  L8_2 = A0_2.root
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L5_2 = {}
  L5_2.resizable = true
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.timer_popup = L3_2
  L3_2 = L6_1
  L5_2 = L2_2
  L4_2 = L2_2.loadLayout
  L6_2 = "ui/season_battle/titled_popup.layout"
  L7_2 = ""
  L8_2 = A0_2.root
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L5_2 = {}
  L5_2.resizable = true
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.battle_pass_popup = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.update_content
  L3_2(L4_2)
end

L11_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.update_notifications
  L1_2(L2_2)
  L1_2 = A0_2.active_tab
  if L1_2 then
    L1_2 = A0_2.active_tab
    L1_2 = L1_2.update_content
    if L1_2 then
      L1_2 = A0_2.active_tab
      L2_2 = L1_2
      L1_2 = L1_2.update_content
      L1_2(L2_2)
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_time
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.pass_panel_update
  L1_2(L2_2)
end

L11_1.update_content = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L4_2 = A0_2
    L3_2 = A0_2.need_show_payment
    L3_2 = L3_2(L4_2)
  end
  L5_2 = L2_2
  L4_2 = L2_2.get_next_pass_level
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "top_panel"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "battle_pass_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L5_2
  L7_2 = L5_2.findWidget
  L9_2 = "battle_top_text"
  L7_2 = L7_2(L8_2, L9_2)
  if not L3_2 or not L4_2 then
    L6_2.visible = false
    L7_2.visible = true
  else
    L6_2.visible = true
    L7_2.visible = false
    L9_2 = L6_2
    L8_2 = L6_2.findWidget
    L10_2 = "battle_pass_descr"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["season_battle.battle_pass_description"]
    L12_2 = TRSTR
    L13_2 = "guild_bp."
    L14_2 = L4_2
    L13_2 = L13_2 .. L14_2
    L12_2 = L12_2[L13_2]
    L10_2.pass = L12_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L8_2.caption = L9_2
    L10_2 = L6_2
    L9_2 = L6_2.findWidget
    L11_2 = "purchase_battle_pass"
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L9_2
    L10_2 = L9_2.findWidget
    L12_2 = "purchase_battle_pass_label"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = TRSTR
    L11_2 = L11_2["season_battle.open"]
    L10_2.caption = L11_2
    L11_2 = L9_2
    L10_2 = L9_2.findWidget
    L12_2 = "icon_container"
    L10_2 = L10_2(L11_2, L12_2)
    L12_2 = L10_2
    L11_2 = L10_2.destroyAllChilds
    L11_2(L12_2)
    L11_2 = images
    L11_2 = L11_2.guild_battle_pass
    L12_2 = L4_2
    L13_2 = "_pass"
    L12_2 = L12_2 .. L13_2
    L11_2 = L11_2[L12_2]
    L12_2 = L11_2.Width
    L13_2 = L11_2.Height
    L14_2 = L13_2 / L12_2
    L15_2 = 34
    L16_2 = 34 * L14_2
    L17_2 = L10_2.height
    if L16_2 > L17_2 then
      L16_2 = L10_2.height
      L15_2 = L16_2 / L14_2
    end
    L17_2 = L10_2.width
    L17_2 = L17_2 - L15_2
    L17_2 = L17_2 / 2
    L18_2 = L10_2.height
    L18_2 = L18_2 - L16_2
    L18_2 = L18_2 / 2
    if L17_2 < 0 then
      L17_2 = 0
    end
    if L18_2 < 0 then
      L18_2 = 0
    end
    L20_2 = L10_2
    L19_2 = L10_2.createWidget
    L21_2 = "ImageWidget"
    L22_2 = "ng_common_image_keep_aspect_centered"
    L23_2 = {}
    L24_2 = L17_2
    L25_2 = L18_2
    L26_2 = L15_2
    L27_2 = L16_2
    L23_2[1] = L24_2
    L23_2[2] = L25_2
    L23_2[3] = L26_2
    L23_2[4] = L27_2
    L24_2 = MyGUI
    L24_2 = L24_2.Align
    L24_2, L25_2, L26_2, L27_2 = L24_2()
    L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)
    L19_2.image = L11_2
    L19_2.inheritsPick = true
  end
end

L11_1.pass_panel_update = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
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
  L3_2 = L3_2.guild_battle_pass
  L4_2 = L3_2
  L3_2 = L3_2.pass_is_unlocked
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  return L3_2
end

L11_1.need_show_payment = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.guild_info_controller
  L2_2 = L1_2
  L1_2 = L1_2.update_guild_info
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

L11_1.on_show_modal = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.guild_info_controller
  L2_2 = L1_2
  L1_2 = L1_2.on_close
  L1_2(L2_2)
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.on_close
  L1_2(L2_2)
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.on_close = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.page_container
  A1_2.container = L3_2
  A0_2.active_tab = A1_2
  L4_2 = A0_2
  L3_2 = A0_2.change_gui
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = true
  return L3_2
end

L11_1.on_tab_change = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.guild_info_controller
  L2_2 = L1_2
  L1_2 = L1_2.update_guild_info
  L1_2(L2_2)
end

L11_1.on_tab_changed = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.need_close
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.close
    L2_2(L3_2)
  end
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
  end
end

L11_1.update = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "window.guild.battle_pass.rewards_list_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L11_1.on_info_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.guild_battle_pass
  return L1_2
end

L11_1.get_model = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_season_def
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "time_left"
  L3_2 = L3_2(L4_2, L5_2)
  if L2_2 then
    L4_2 = L2_2.to
    if L4_2 then
      goto lbl_16
    end
  end
  L3_2.caption = "---"
  do return end
  ::lbl_16::
  L4_2 = L1_1.instance
  L5_2 = L2_2.to
  L7_2 = L4_2
  L6_2 = L4_2.server_time
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 - L6_2
  if L5_2 < 0 then
    L5_2 = 0
    A0_2.need_close = true
  end
  L6_2 = L3_1.timediff_tostring
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L3_2.caption = L6_2
end

L11_1.update_time = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.purchase_battle_pass
  L1_2(L2_2)
end

L11_1.on_purchase_battle_pass_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.guild_battle_pass
  L2_2 = L1_2
  L1_2 = L1_2.get_next_pass_level
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3
    L0_3 = require
    L1_3 = "window.choose_pass.choose_guild_battle_pass_modal"
    L0_3 = L0_3(L1_3)
    L1_3 = L1_2
    L0_3 = L0_3(L1_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.accepted
    if L1_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.update_content
      L1_3(L2_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L11_1.purchase_battle_pass = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = ipairs
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.type
    L9_2 = L8_1.reward_type
    L9_2 = L9_2.personal_progress
    if L8_2 == L9_2 then
      L9_2 = A0_2
      L8_2 = A0_2.drop_progress
      L11_2 = A2_2
      L10_2 = A2_2.findWidget
      L12_2 = "rewards_container"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L7_2.amount
      L12_2 = "personal_progress"
      L13_2 = "#ff8a17"
      L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
    else
      L8_2 = L7_2.type
      L9_2 = L8_1.reward_type
      L9_2 = L9_2.guild_progress
      if L8_2 == L9_2 then
        L9_2 = A0_2
        L8_2 = A0_2.drop_progress
        L11_2 = A2_2
        L10_2 = A2_2.findWidget
        L12_2 = "rewards_container"
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = L7_2.amount
        L12_2 = "guild_progress"
        L13_2 = "#ca4afa"
        L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
      end
    end
  end
end

L11_1.show_progress_drop = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L5_2 = A1_2 or nil
  if A1_2 then
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = A3_2
    L5_2 = L5_2(L6_2, L7_2)
  end
  if not L5_2 then
    return
  end
  L6_2 = images
  L6_2 = L6_2.icons
  L6_2 = L6_2.currency
  L6_2 = L6_2[A3_2]
  L7_2 = L1_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.guild_battle_pass
  L9_2 = L7_2
  L8_2 = L7_2.get_modifier
  L10_2 = A3_2
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L10_2 = L7_2
    L9_2 = L7_2.apply_modifier
    L11_2 = A2_2
    L12_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    A2_2 = L9_2
  end
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "drop_target_rewards"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = {}
  L11_2 = L9_2.absoluteLeft
  L12_2 = L9_2.width
  L12_2 = L12_2 * 0.5
  L11_2 = L11_2 + L12_2
  L12_2 = L9_2.absoluteTop
  L13_2 = L9_2.height
  L13_2 = L13_2 * 0.5
  L12_2 = L12_2 + L13_2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L11_2 = L7_1.absolute_center
  L12_2 = L5_2
  L11_2 = L11_2(L12_2)
  L12_2 = L2_1.create_fireworks
  L13_2 = {}
  L14_2 = {}
  L15_2 = L11_2[1]
  L16_2 = L11_2[2]
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L13_2.start_pos = L14_2
  L13_2.end_pos = L10_2
  L13_2.icon = L6_2
  L13_2.modal = A0_2
  L13_2.count = A2_2
  L13_2.skip_sound = true
  
  function L14_2()
    local L0_3, L1_3
  end
  
  L13_2.on_end = L14_2
  L14_2 = A4_2 or L14_2
  if not A4_2 then
    L14_2 = "#ca4afa"
  end
  L13_2.popup_colour = L14_2
  L12_2(L13_2)
end

L11_1.drop_progress = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2 or nil
  if A1_2 then
    L2_2 = A1_2.tab_name
    L2_2 = L2_2 == "rewards"
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "quests_bg"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "rewards_bg"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = not L2_2
  L3_2.visible = L5_2
  L4_2.visible = L2_2
end

L11_1.change_gui = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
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

L11_1.process_events = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L10_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "busy"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2.busy = L1_2
  L1_2 = A0_2.active_tab
  if L1_2 then
    L1_2 = A0_2.active_tab
    L1_2 = L1_2.root
    L1_2.visible = false
  end
  L1_2 = A0_2.busy
  if L1_2 then
    L1_2 = A0_2.busy
    L2_2 = L1_2
    L1_2 = L1_2.show
    L1_2(L2_2)
  end
  L1_2 = false
  return L1_2
end

L11_1.on_start_loading = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.active_tab
  if L1_2 then
    L1_2 = A0_2.active_tab
    L1_2 = L1_2.root
    L1_2.visible = true
  end
  L1_2 = A0_2.busy
  if L1_2 then
    L1_2 = A0_2.busy
    L2_2 = L1_2
    L1_2 = L1_2.hide
    L1_2(L2_2)
  end
end

L11_1.on_finish_loading = L12_1

function L12_1(A0_2, A1_2)
end

L11_1.fill_guild_info = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2.guild_info_controller
  L1_2 = L1_2.guild
  return L1_2
end

L11_1.get_guild = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if not A1_2 then
    return
  end
  L2_2 = L7_1.widget_to_drop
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
  L6_2 = L2_1.play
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
  end
  
  L7_2.on_end = L8_2
  L6_2(L7_2)
end

L11_1.drop_battle_pass_unlock = L12_1
return L11_1
