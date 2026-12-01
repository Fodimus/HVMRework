local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.iap"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.vip.vip_shop_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.commands"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.time"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.string"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.rewards_fill"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.rewards_info_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.season_battle.reward_popup"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "client.utils"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.notification_popup"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.busy_indicator"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "model.constants"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "utils.animation"
L17_1 = L17_1(L18_1)
L18_1 = L1_1.class
L19_1 = L2_1
L18_1 = L18_1(L19_1)
L18_1.name = "newbie_packs_modal_v1"

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2._time = 1
  L1_2 = {}
  A0_2.pack_timers = L1_2
  L1_2 = L4_1.create_delayed_container
  L2_2 = {}
  L3_2 = {}
  L4_2 = 0
  L5_2 = 0
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.pos = L3_2
  L1_2 = L1_2(L2_2)
  A0_2.npc_container = L1_2
  L1_2 = A0_2.npc_container
  L2_2 = L1_2
  L1_2 = L1_2.GetTransformModificator
  L1_2 = L1_2(L2_2)
  L1_2.Scale = 0.5
  L2_2 = L4_1.create_delayed_container
  L3_2 = {}
  L4_2 = {}
  L5_2 = 0
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.pos = L4_2
  L2_2 = L2_2(L3_2)
  A0_2.pack_anim_container = L2_2
  L2_2 = {}
  A0_2._skeleton = L2_2
  A0_2._action_name = "newbie_packs"
end

L18_1._init = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_action_info
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.preload_art
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_caption
  L1_2(L2_2)
  L1_2 = L3_1.instance
  L2_2 = L12_1
  L3_2 = A0_2.root
  L4_2 = "none"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.reward_popup = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.check_action
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L1_2
    L2_2 = L1_2.set_user_profile_data
    L4_2 = A0_2._action_name
    L5_2 = "_view"
    L4_2 = L4_2 .. L5_2
    L5_2 = A0_2.action_info
    L5_2 = L5_2.start_at
    L2_2(L3_2, L4_2, L5_2)
    L3_2 = A0_2
    L2_2 = A0_2.set_bg
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.fill_data
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.activate_pack
    L4_2 = 1
    L2_2(L3_2, L4_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.close
    L2_2(L3_2)
  end
end

L18_1.on_show = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L3_2 = A0_2._action_name
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_info
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.action_info = L3_2
  L3_2 = {}
  L4_2 = "NPC_1"
  L5_2 = "NPC_2"
  L6_2 = "NPC_3"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  A0_2.npc_list = L3_2
end

L18_1.update_action_info = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L18_1.baseclass
  L2_2 = L2_2.on_show_modal
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_action_info
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.check_action
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.update_packs
    L2_2(L3_2)
  end
end

L18_1.on_show_modal = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L18_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.process_load_resources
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
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L2_2 = A0_2._lock_to_close
      if not L2_2 then
        L3_2 = A0_2
        L2_2 = A0_2.close
        L2_2(L3_2)
      end
    end
    L2_2 = pairs
    L3_2 = A0_2.pack_timers
    if not L3_2 then
      L3_2 = {}
    end
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L6_2.time
      L8_2 = L3_1.instance
      L9_2 = L8_2
      L8_2 = L8_2.server_time
      L8_2 = L8_2(L9_2)
      L7_2 = L7_2 - L8_2
      if 0 < L7_2 then
        L8_2 = L6_2.widget
        L9_2 = L1_1.format
        L10_2 = {}
        L11_2 = TRSTR
        L11_2 = L11_2["newbie_packs.wnd.day_timer"]
        L12_2 = L8_1.timediff_tostring
        L13_2 = L7_2
        L12_2 = L12_2(L13_2)
        L10_2.timer = L12_2
        L10_2[1] = L11_2
        L9_2 = L9_2(L10_2)
        L8_2.caption = L9_2
      else
        L8_2 = L6_2.widget
        L9_2 = "#24D540"
        L10_2 = TRSTR
        L10_2 = L10_2["newbie_packs.wnd.rewards_descr"]
        L9_2 = L9_2 .. L10_2
        L8_2.caption = L9_2
        L9_2 = A0_2
        L8_2 = A0_2.update_packs
        L8_2(L9_2)
      end
    end
  end
end

L18_1.update = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.action_info
  if L1_2 then
    L1_2 = L3_1.instance
    L2_2 = L1_2
    L1_2 = L1_2.server_time
    L1_2 = L1_2(L2_2)
    L2_2 = A0_2.action_info
    L2_2 = L2_2.end_at
    if not L2_2 then
      L2_2 = 0
    end
    L2_2 = L2_2 - L1_2
    if 0 < L2_2 then
      L3_2 = A0_2.root
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "timer"
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = L8_1.timediff_tostring
      L5_2 = L2_2
      L4_2 = L4_2(L5_2)
      L3_2.caption = L4_2
      L3_2 = true
      return L3_2
    else
      L3_2 = A0_2.root
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "timer"
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = TRSTR
      L4_2 = L4_2["vip_shop.month.timer"]
      L3_2.caption = L4_2
    end
  end
end

L18_1.check_action = L19_1

function L19_1(A0_2)
  local L1_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.newbie_packs_offers
  return L1_2
end

L18_1.get_packs_model = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  A0_2.offers = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "packs_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = ipairs
  L3_2 = L0_1.newbie_packs
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.fill_pack_data
    L9_2 = L1_2
    L10_2 = L5_2
    L11_2 = L6_2
    L12_2 = L5_2
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.fill_gui
  L2_2(L3_2)
end

L18_1.fill_data = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = MyGUI
  L5_2 = L5_2.LayoutManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.loadLayout
  L7_2 = A0_2.tabs_layout
  L8_2 = ""
  L9_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = 0
  L8_2 = A4_2 - 1
  L9_2 = L5_2.height
  L9_2 = L9_2 + 2
  L8_2 = L8_2 * L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.position = L6_2
  L7_2 = L5_2
  L6_2 = L5_2.eventMouseButtonClick
  
  function L8_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.activate_pack
    L2_3 = A2_2
    L0_3(L1_3, L2_3)
  end
  
  L6_2(L7_2, L8_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "multistate"
  L6_2 = L6_2(L7_2, L8_2)
  if A2_2 == 2 then
    L8_2 = L6_2
    L7_2 = L6_2.changeWidgetSkin
    L9_2 = "tab_pink_av2"
    L7_2(L8_2, L9_2)
  elseif A2_2 == 3 then
    L8_2 = L6_2
    L7_2 = L6_2.changeWidgetSkin
    L9_2 = "tab_yellow_av2"
    L7_2(L8_2, L9_2)
  end
  L8_2 = A0_2
  L7_2 = A0_2.get_packs_model
  L7_2 = L7_2(L8_2)
  L8_2 = A3_2.id
  L8_2 = L7_2[L8_2]
  L10_2 = L8_2
  L9_2 = L8_2.get_days_rewards
  L9_2 = L9_2(L10_2)
  L10_2 = table
  L10_2 = L10_2.insert
  L11_2 = A0_2.offers
  L12_2 = {}
  L12_2.select_widget = L5_2
  L12_2.def = A3_2
  L13_2 = L0_1.donate
  L13_2 = L13_2.by_id
  L14_2 = A3_2.id
  L13_2 = L13_2[L14_2]
  L12_2.donate_def = L13_2
  L12_2.model = L8_2
  L12_2.days = L9_2
  L10_2(L11_2, L12_2)
  L11_2 = A0_2
  L10_2 = A0_2.deactivate_pack
  L12_2 = A2_2
  L10_2(L11_2, L12_2)
end

L18_1.fill_pack_data = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L3_2 = "newbie_pack_big_v1.layout"
  L4_2 = "newbie_pack_left_v1.layout"
  L5_2 = "newbie_pack_right_v1.layout"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L3_2 = L2_2[A1_2]
  return L3_2
end

L18_1.get_pack_layout = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = {}
  A0_2._widgets = L1_2
  L1_2 = ipairs
  L2_2 = A0_2.offers
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = ipairs
    L7_2 = L5_2.days
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = A0_2._widgets
      L11_2 = L11_2[L9_2]
      if not L11_2 then
        L11_2 = A0_2.root
        L12_2 = L11_2
        L11_2 = L11_2.findWidget
        L13_2 = "day_root_"
        L14_2 = L9_2
        L13_2 = L13_2 .. L14_2
        L11_2 = L11_2(L12_2, L13_2)
        L13_2 = A0_2
        L12_2 = A0_2.get_pack_layout
        L14_2 = L9_2
        L12_2 = L12_2(L13_2, L14_2)
        L13_2 = MyGUI
        L13_2 = L13_2.LayoutManager
        L13_2 = L13_2.getInstancePtr
        L13_2 = L13_2()
        L14_2 = L13_2
        L13_2 = L13_2.loadLayout
        L15_2 = "ui/actions/"
        L16_2 = L12_2
        L15_2 = L15_2 .. L16_2
        L16_2 = ""
        L17_2 = L11_2
        L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
        L13_2 = L13_2[1]
        L14_2 = A0_2._widgets
        L14_2[L9_2] = L13_2
        L13_2.visible = false
        L14_2 = L4_1.setup_button_click
        L15_2 = L11_2
        
        function L16_2(A0_3)
          local L1_3, L2_3, L3_3, L4_3
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.on_root_click
          L3_3 = A0_3
          L4_3 = L9_2
          L1_3(L2_3, L3_3, L4_3)
        end
        
        L14_2(L15_2, L16_2)
        L15_2 = L11_2
        L14_2 = L11_2.findWidget
        L16_2 = "info"
        L14_2 = L14_2(L15_2, L16_2)
        if L14_2 then
          L15_2 = L4_1.setup_button_click
          L16_2 = L14_2
          
          function L17_2(A0_3)
            local L1_3, L2_3, L3_3
            L1_3 = A0_2
            L2_3 = L1_3
            L1_3 = L1_3.on_info_click
            L3_3 = A0_3
            L1_3(L2_3, L3_3)
          end
          
          L15_2(L16_2, L17_2)
        end
      end
    end
  end
end

L18_1.fill_gui = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  A0_2.pack_timers = L1_2
  L1_2 = pairs
  L2_2 = A0_2._widgets
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L5_2.visible = false
  end
  L1_2 = A0_2.offers
  L2_2 = A0_2.active_pack
  L1_2 = L1_2[L2_2]
  L2_2 = ipairs
  L3_2 = L1_2.days
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2._widgets
    L7_2 = L7_2[L5_2]
    if L7_2 then
      L9_2 = A0_2
      L8_2 = A0_2.update_pack_layout
      L10_2 = L7_2
      L11_2 = L6_2
      L12_2 = L1_2
      L13_2 = L5_2
      L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.fill_donate_info
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_npc
  L2_2(L3_2)
  L2_2 = ipairs
  L3_2 = A0_2.offers
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.model
    L8_2 = L7_2
    L7_2 = L7_2.is_unlocked
    L7_2 = L7_2(L8_2)
    L8_2 = L6_2.select_widget
    L8_2.visible = L7_2
  end
end

L18_1.update_packs = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = {}
  L2_2[4013] = 1
  L2_2[4014] = 2
  L2_2[4015] = 3
  L3_2 = L2_2[A1_2]
  return L3_2
end

L18_1.get_panel_multistate = L19_1

function L19_1(A0_2, A1_2)
end

L18_1.update_multistate_bg = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2
  L5_2 = L3_1.instance
  L7_2 = L5_2
  L6_2 = L5_2.server_time
  L6_2 = L6_2(L7_2)
  L7_2 = A3_2.model
  L8_2 = L7_2
  L7_2 = L7_2.is_solded
  L7_2 = L7_2(L8_2)
  L8_2 = A3_2.model
  L9_2 = L8_2
  L8_2 = L8_2.is_taken
  L10_2 = A4_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A3_2.model
  L10_2 = L9_2
  L9_2 = L9_2.day_available
  L11_2 = A4_2
  L12_2 = L6_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = A3_2.model
  L11_2 = L10_2
  L10_2 = L10_2.get_unlock_time
  L12_2 = A4_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L10_2 - L6_2
  L12_2 = L7_2 or L12_2
  L12_2 = L7_2 and not L8_2 and L11_2 <= 86400
  L13_2 = 1
  L14_2 = nil
  if L7_2 then
    if L8_2 then
      L13_2 = 1
      L14_2 = true
    elseif L9_2 then
      L13_2 = 3
    else
      if not L12_2 then
        goto lbl_67
      end
      if A4_2 == 3 then
        L15_2 = A3_2.model
        L16_2 = L15_2
        L15_2 = L15_2.is_taken
        L17_2 = A4_2 - 1
        L15_2 = L15_2(L16_2, L17_2)
        L14_2 = not L15_2
        if not L15_2 then
          L16_2 = 1
          if L16_2 then
            goto lbl_57
            L13_2 = L16_2 or L13_2
          end
        end
        L13_2 = 2
        ::lbl_57::
      else
        L13_2 = 2
      end
    end
  else
    L14_2 = not L9_2
    if L9_2 then
      L15_2 = 3
      if L15_2 then
        goto lbl_67
        L13_2 = L15_2 or L13_2
      end
    end
    L13_2 = 1
  end
  ::lbl_67::
  L16_2 = A0_2
  L15_2 = A0_2.get_panel_multistate
  L17_2 = A3_2.donate_def
  L17_2 = L17_2.id
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = 1
  L17_2 = 3
  L18_2 = 1
  for L19_2 = L16_2, L17_2, L18_2 do
    L21_2 = A1_2
    L20_2 = A1_2.findWidget
    L22_2 = "multistate_"
    L23_2 = L19_2
    L22_2 = L22_2 .. L23_2
    L20_2 = L20_2(L21_2, L22_2)
    if L20_2 then
      L21_2 = L19_2 == L15_2
      L20_2.visible = L21_2
      L20_2.multistate = L13_2
      L22_2 = A0_2
      L21_2 = A0_2.update_multistate_bg
      L23_2 = L20_2
      L24_2 = L13_2
      L21_2(L22_2, L23_2, L24_2)
    end
  end
  A1_2.visible = true
  L17_2 = A1_2
  L16_2 = A1_2.findWidget
  L18_2 = "rewards_base"
  L16_2 = L16_2(L17_2, L18_2)
  L18_2 = L16_2
  L17_2 = L16_2.findWidget
  L19_2 = "day_caption"
  L17_2 = L17_2(L18_2, L19_2)
  L18_2 = L1_1.format
  L19_2 = {}
  L20_2 = TRSTR
  L20_2 = L20_2.action_days_counter
  L19_2.day = A4_2
  L19_2[1] = L20_2
  L18_2 = L18_2(L19_2)
  L17_2.caption = L18_2
  L18_2 = L16_2
  L17_2 = L16_2.findWidget
  L19_2 = "check"
  L17_2 = L17_2(L18_2, L19_2)
  L17_2.visible = L8_2
  L19_2 = L16_2
  L18_2 = L16_2.findWidget
  L20_2 = "lock"
  L18_2 = L18_2(L19_2, L20_2)
  L18_2.visible = false
  L20_2 = L16_2
  L19_2 = L16_2.findWidget
  L21_2 = "day_state"
  L19_2 = L19_2(L20_2, L21_2)
  if L8_2 then
    L20_2 = "#969696"
    L21_2 = TRSTR
    L21_2 = L21_2["newbie_packs.wnd.taken"]
    L20_2 = L20_2 .. L21_2
    L19_2.caption = L20_2
  elseif L9_2 then
    if L7_2 then
      L20_2 = "#24D540"
      L21_2 = TRSTR
      L21_2 = L21_2["newbie_packs.wnd.rewards_descr"]
      L20_2 = L20_2 .. L21_2
      L19_2.caption = L20_2
    else
      L20_2 = "#24D540"
      L21_2 = TRSTR
      L21_2 = L21_2["newbie_packs.wnd.ready_rewards_descr"]
      L20_2 = L20_2 .. L21_2
      L19_2.caption = L20_2
    end
  elseif L12_2 then
    L20_2 = L1_1.format
    L21_2 = {}
    L22_2 = TRSTR
    L22_2 = L22_2["newbie_packs.wnd.day_timer"]
    L23_2 = L8_1.timediff_tostring
    L24_2 = L11_2
    L23_2 = L23_2(L24_2)
    L21_2.timer = L23_2
    L21_2[1] = L22_2
    L20_2 = L20_2(L21_2)
    L19_2.caption = L20_2
    L20_2 = A0_2.pack_timers
    L21_2 = {}
    L21_2.widget = L19_2
    L21_2.time = L10_2
    L20_2[A4_2] = L21_2
  else
    L19_2.caption = ""
    L20_2 = A0_2.pack_timers
    L20_2[A4_2] = nil
    L18_2.visible = L7_2
  end
  L21_2 = L16_2
  L20_2 = L16_2.findWidget
  L22_2 = "rewards_container"
  L20_2 = L20_2(L21_2, L22_2)
  L21_2 = {}
  L23_2 = L20_2
  L22_2 = L20_2.destroyAllChilds
  L22_2(L23_2)
  L22_2 = ipairs
  L23_2 = A2_2
  L22_2, L23_2, L24_2 = L22_2(L23_2)
  for L25_2, L26_2 in L22_2, L23_2, L24_2 do
    if A4_2 == 1 and L25_2 == 1 then
      L28_2 = A0_2
      L27_2 = A0_2.fill_scene_anim
      L29_2 = A1_2
      L30_2 = L26_2
      L31_2 = L14_2
      L27_2(L28_2, L29_2, L30_2, L31_2)
      L27_2 = A0_2._show_soul_stone
      if L27_2 then
        L28_2 = A0_2
        L27_2 = A0_2.fill_reward_widget
        L29_2 = L20_2
        L30_2 = L26_2
        L31_2 = L14_2
        L32_2 = L21_2
        L27_2(L28_2, L29_2, L30_2, L31_2, L32_2)
      end
    else
      L28_2 = A0_2
      L27_2 = A0_2.fill_reward_widget
      L29_2 = L20_2
      L30_2 = L26_2
      L31_2 = L14_2
      L32_2 = L21_2
      L27_2(L28_2, L29_2, L30_2, L31_2, L32_2)
    end
  end
  L22_2 = L20_2.width
  L23_2 = #L21_2
  L23_2 = 40 * L23_2
  L22_2 = L22_2 - L23_2
  L23_2 = math
  L23_2 = L23_2.floor
  L24_2 = #L21_2
  L24_2 = L24_2 - 1
  L24_2 = L22_2 / L24_2
  L23_2 = L23_2(L24_2)
  L24_2 = L4_1.center_widgets_in_container_h
  L25_2 = L20_2
  L26_2 = L21_2
  L27_2 = math
  L27_2 = L27_2.min
  L28_2 = L23_2
  L29_2 = 6
  L27_2 = L27_2(L28_2, L29_2)
  L28_2 = nil
  L24_2(L25_2, L26_2, L27_2, L28_2)
end

L18_1.update_pack_layout = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = MyGUI
  L5_2 = L5_2.LayoutManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.loadLayout
  L7_2 = "ui/treasure/reward_empty.layout"
  L8_2 = ""
  L9_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  L6_2 = L10_1.prepear_reward_data
  L7_2 = A2_2
  L8_2 = true
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L10_1.fill_event_reward
  L8_2 = L5_2
  L9_2 = L6_2
  L10_2 = {}
  L10_2.is_small = true
  L10_2.TextAlign = "HCenter Bottom"
  L10_2.shader_disabled = A3_2
  L11_2 = L6_2.string_type
  L11_2 = L11_2 == "titan_fragment_rnd"
  L10_2.no_drop = L11_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = table
  L7_2 = L7_2.insert
  L8_2 = A4_2
  L9_2 = L5_2
  L7_2(L8_2, L9_2)
  L7_2 = L4_1.setup_button_click
  L8_2 = L5_2
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L11_1.get_reward_info
    L1_3 = L6_2
    L0_3 = L0_3(L1_3)
    if L0_3 then
      L1_3 = L0_3.title
      if L1_3 then
        L1_3 = A0_2.reward_popup
        L2_3 = L1_3
        L1_3 = L1_3.update_info
        L3_3 = L0_3
        L1_3(L2_3, L3_3)
        L1_3 = A0_2.reward_popup
        L1_3 = L1_3.root
        L2_3 = L1_3
        L1_3 = L1_3.show_on_widget
        L3_3 = L5_2
        L1_3(L2_3, L3_3)
      end
    end
  end
  
  L7_2(L8_2, L9_2)
end

L18_1.fill_reward_widget = L19_1
L19_1 = {}
L19_1[1] = "blue_glow"
L19_1[2] = "pink_glow"
L19_1[3] = "yellow_glow"
L20_1 = {}
L21_1 = {}
L22_1 = -10
L23_1 = 0
L21_1[1] = L22_1
L21_1[2] = L23_1
L20_1.HeroBard = L21_1
L21_1 = {}
L22_1 = -10
L23_1 = 0
L21_1[1] = L22_1
L21_1[2] = L23_1
L20_1.HeroBard_epic_19 = L21_1
L21_1 = {}
L22_1 = -10
L23_1 = 0
L21_1[1] = L22_1
L21_1[2] = L23_1
L20_1.PetBard = L21_1
L21_1 = {}
L22_1 = -10
L23_1 = 0
L21_1[1] = L22_1
L21_1[2] = L23_1
L20_1.PetCat = L21_1
L21_1 = {}
L22_1 = -7
L23_1 = 0
L21_1[1] = L22_1
L21_1[2] = L23_1
L20_1.PetEye = L21_1
L21_1 = {}
L22_1 = -10
L23_1 = 0
L21_1[1] = L22_1
L21_1[2] = L23_1
L20_1.HeroNeptune = L21_1
L21_1 = {}
L22_1 = -10
L23_1 = 0
L21_1[1] = L22_1
L21_1[2] = L23_1
L20_1.HeroNeptune_epic_2 = L21_1
L21_1 = {}
L22_1 = -4
L23_1 = 7
L21_1[1] = L22_1
L21_1[2] = L23_1
L20_1.PetSkull = L21_1
L21_1 = {}
L22_1 = -8
L23_1 = 10
L21_1[1] = L22_1
L21_1[2] = L23_1
L20_1.PetBlackCat = L21_1
L21_1 = {}
L22_1 = -8
L23_1 = 0
L21_1[1] = L22_1
L21_1[2] = L23_1
L20_1.HeroSurvivor_epic_2 = L21_1
L21_1 = {}
L22_1 = -8
L23_1 = 0
L21_1[1] = L22_1
L21_1[2] = L23_1
L20_1.HeroSurvivor_epic_5 = L21_1
L21_1 = {}
L22_1 = -4
L23_1 = 5
L21_1[1] = L22_1
L21_1[2] = L23_1
L20_1.PetPenguin = L21_1
L21_1 = {}
L22_1 = 0
L23_1 = -3
L21_1[1] = L22_1
L21_1[2] = L23_1
L20_1.TitanSnowGolem = L21_1
L21_1 = {}
L22_1 = 0
L23_1 = 26
L21_1[1] = L22_1
L21_1[2] = L23_1
L20_1.HeroSeraph_epic_4 = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "scene"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = A0_2.pack_anim_container
    L6_2 = L5_2
    L5_2 = L5_2.Clear
    L5_2(L6_2)
    L5_2 = A0_2.pack_anim_container
    L4_2.object = L5_2
    L5_2 = A0_2.pack_anim_container
    L6_2 = L5_2
    L5_2 = L5_2.GetTransformModificator
    L5_2 = L5_2(L6_2)
    L6_2 = Sandbox
    L6_2 = L6_2.Vector2f
    L7_2 = L4_2.width
    L7_2 = L7_2 * 0.5
    L8_2 = L4_2.height
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.Translate = L6_2
    L6_2 = A0_2.pack_anim_container
    if A3_2 then
      L7_2 = Sandbox
      L7_2 = L7_2.Color
      L8_2 = "#969696"
      L7_2 = L7_2(L8_2)
      if L7_2 then
        goto lbl_34
      end
    end
    L7_2 = Sandbox
    L7_2 = L7_2.Color
    L8_2 = "#ffffff"
    L7_2 = L7_2(L8_2)
    ::lbl_34::
    L6_2.Color = L7_2
    L6_2 = 0.9
    L7_2 = A0_2.active_pack
    if not L7_2 then
      L7_2 = 1
    end
    L8_2 = A0_2._skeleton
    L8_2 = L8_2[L7_2]
    if not L8_2 then
      L8_2 = A0_2._skeleton
      L9_2 = {}
      L8_2[L7_2] = L9_2
      if not A3_2 then
        L8_2 = application
        L8_2 = L8_2.resources
        L9_2 = L8_2
        L8_2 = L8_2.GetDelayedImage
        L10_2 = "gamedata/art/newbie_packs/"
        L11_2 = L19_1[L7_2]
        L12_2 = ".nxi"
        L10_2 = L10_2 .. L11_2 .. L12_2
        L8_2 = L8_2(L9_2, L10_2)
        L9_2 = L1_1.new
        L10_2 = {}
        L11_2 = Sandbox
        L11_2 = L11_2.Sprite
        L11_2 = L11_2()
        L10_2.Image = L8_2
        L10_2[1] = L11_2
        L9_2 = L9_2(L10_2)
        L10_2 = L4_1.create_delayed_container
        L11_2 = {}
        L12_2 = {}
        L13_2 = 0
        L14_2 = 0
        L12_2[1] = L13_2
        L12_2[2] = L14_2
        L11_2.pos = L12_2
        L10_2 = L10_2(L11_2)
        L12_2 = L10_2
        L11_2 = L10_2.AddObject
        L13_2 = L9_2
        L11_2(L12_2, L13_2)
        L12_2 = L10_2
        L11_2 = L10_2.GetTransformModificator
        L11_2 = L11_2(L12_2)
        L11_2.Scale = 0.4
        L12_2 = Sandbox
        L12_2 = L12_2.Vector2f
        L13_2 = L4_2.width
        L13_2 = -L13_2
        L13_2 = L13_2 * 0.5
        L13_2 = L13_2 - 10
        L14_2 = L4_2.height
        L14_2 = -L14_2
        L12_2 = L12_2(L13_2, L14_2)
        L11_2.Translate = L12_2
        L12_2 = A0_2.pack_anim_container
        L13_2 = L12_2
        L12_2 = L12_2.AddObject
        L14_2 = L10_2
        L12_2(L13_2, L14_2)
        L12_2 = A0_2._skeleton
        L12_2 = L12_2[L7_2]
        L12_2.glow = L10_2
      end
      L8_2 = nil
      L9_2 = nil
      L10_2 = nil
      L11_2 = A2_2.type
      L12_2 = L16_1.reward_type
      L12_2 = L12_2.item
      if L11_2 == L12_2 then
        L11_2 = L0_1
        L12_2 = L11_2
        L11_2 = L11_2.get_hero_with_stone
        L13_2 = A2_2.id
        L11_2 = L11_2(L12_2, L13_2)
        L12_2 = L0_1
        L13_2 = L12_2
        L12_2 = L12_2.get_pet_with_stone
        L14_2 = A2_2.id
        L12_2 = L12_2(L13_2, L14_2)
        L13_2 = L0_1
        L14_2 = L13_2
        L13_2 = L13_2.get_titan_with_stone
        L15_2 = A2_2.id
        L13_2 = L13_2(L14_2, L15_2)
        L9_2 = L11_2 or L9_2
        if not L11_2 then
          L9_2 = L12_2
        end
        if L9_2 then
          L14_2 = L9_2.action_scale
          L6_2 = L14_2 or L6_2
          if not L14_2 then
          end
        elseif L13_2 then
          L9_2 = L13_2
          L6_2 = 0.65
        end
        if L9_2 then
          L14_2 = L9_2.skelet
          if L14_2 then
            goto lbl_133
            L8_2 = L14_2 or L8_2
          end
        end
        L8_2 = nil
        ::lbl_133::
      else
        L11_2 = A2_2.type
        L12_2 = L16_1.reward_type
        L12_2 = L12_2.skin
        if L11_2 == L12_2 then
          L11_2 = L0_1.skins
          L11_2 = L11_2.by_id
          L12_2 = A2_2.id
          L10_2 = L11_2[L12_2]
          L8_2 = L10_2.skelet
          L11_2 = L10_2.hero
          if L11_2 then
            L11_2 = L10_2.hero
            L11_2 = L11_2.action_scale
            if L11_2 then
              L11_2 = L10_2.hero
              L6_2 = L11_2.action_scale
            end
          end
        end
      end
      if L8_2 then
        L11_2 = L0_1
        L12_2 = L11_2
        L11_2 = L11_2.get_animations_info
        L13_2 = L8_2
        L11_2 = L11_2(L12_2, L13_2)
        L12_2 = L17_1.load_skeleton_animation
        L13_2 = {}
        L13_2.skelet = L8_2
        L13_2.shared = true
        L14_2 = L11_2.scale
        L14_2 = L14_2 * L6_2
        L13_2.scale = L14_2
        L12_2 = L12_2(L13_2)
        L13_2 = L20_1[L8_2]
        if L13_2 then
          L14_2 = L12_2.container
          L15_2 = L14_2
          L14_2 = L14_2.GetTransformModificator
          L14_2 = L14_2(L15_2)
          L15_2 = Sandbox
          L15_2 = L15_2.Vector2f
          L16_2 = L13_2[1]
          L17_2 = L13_2[2]
          L15_2 = L15_2(L16_2, L17_2)
          L14_2.Translate = L15_2
        end
        L14_2 = A0_2.thread
        L15_2 = L14_2
        L14_2 = L14_2.AddThread
        L16_2 = L12_2.controller
        L14_2(L15_2, L16_2)
        L14_2 = L12_2.controller
        L15_2 = L14_2
        L14_2 = L14_2.StartAnimation
        L16_2 = "Idle"
        L17_2 = 0
        L14_2(L15_2, L16_2, L17_2)
        L14_2 = A0_2.pack_anim_container
        L15_2 = L14_2
        L14_2 = L14_2.AddObject
        L16_2 = L12_2.container
        L14_2(L15_2, L16_2)
        L14_2 = A0_2._skeleton
        L14_2 = L14_2[L7_2]
        L14_2.unit = L12_2
        L14_2 = A0_2._skeleton
        L14_2 = L14_2[L7_2]
        L14_2.unit_def = L9_2
        L14_2 = A0_2._skeleton
        L14_2 = L14_2[L7_2]
        L14_2.skin_def = L10_2
        L15_2 = A0_2
        L14_2 = A0_2.fill_anim_description
        L16_2 = A1_2
        L17_2 = A0_2._skeleton
        L17_2 = L17_2[L7_2]
        L14_2(L15_2, L16_2, L17_2)
      end
    else
      L8_2 = A0_2._skeleton
      L8_2 = L8_2[L7_2]
      L8_2 = L8_2.unit
      if not A3_2 then
        L9_2 = A0_2._skeleton
        L9_2 = L9_2[L7_2]
        L9_2 = L9_2.glow
        L10_2 = A0_2.pack_anim_container
        L11_2 = L10_2
        L10_2 = L10_2.AddObject
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      end
      L9_2 = A0_2.pack_anim_container
      L10_2 = L9_2
      L9_2 = L9_2.AddObject
      L11_2 = L8_2.container
      L9_2(L10_2, L11_2)
      L10_2 = A0_2
      L9_2 = A0_2.fill_anim_description
      L11_2 = A1_2
      L12_2 = A0_2._skeleton
      L12_2 = L12_2[L7_2]
      L9_2(L10_2, L11_2, L12_2)
    end
  end
end

L18_1.fill_scene_anim = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A2_2.unit_def
  L4_2 = A2_2.skin_def
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "scene_descr"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.caption = ""
  if L4_2 then
    L6_2 = L13_1.get_skin_name
    L7_2 = L4_2.id
    L6_2 = L6_2(L7_2)
    L7_2 = L13_1.skin_type_to_color
    L8_2 = L4_2.type
    L7_2 = L7_2(L8_2)
    L8_2 = L16_1.skin_types
    L8_2 = L8_2._tostring
    L9_2 = L4_2.type
    L8_2 = L8_2[L9_2]
    L9_2 = L7_2
    L10_2 = TRSTR
    L11_2 = "hero_skin."
    L12_2 = L8_2
    L13_2 = "_skin"
    L11_2 = L11_2 .. L12_2 .. L13_2
    L10_2 = L10_2[L11_2]
    L11_2 = "\n"
    L12_2 = L6_2
    L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
    L5_2.caption = L9_2
  elseif L3_2 then
    L6_2 = ""
    L7_2 = 1
    L8_2 = 3
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L11_2 = L3_2.initial_stars
      if L10_2 <= L11_2 then
        L11_2 = ""
        if L11_2 then
          goto lbl_45
        end
      end
      L11_2 = "#969696"
      ::lbl_45::
      L12_2 = L6_2
      L13_2 = L11_2
      L14_2 = TRSTR
      L14_2 = L14_2.icon_star
      L6_2 = L12_2 .. L13_2 .. L14_2
    end
    L7_2 = L13_1.get_unit_name
    L8_2 = L3_2.id
    L7_2 = L7_2(L8_2)
    L8_2 = "\n"
    L9_2 = L6_2
    L7_2 = L7_2 .. L8_2 .. L9_2
    L5_2.caption = L7_2
  end
end

L18_1.fill_anim_description = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  if not A1_2 then
    return
  end
  L2_2 = A0_2.active_pack
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.deactivate_pack
    L4_2 = A0_2.active_pack
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.offers
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2.select_widget
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "multistate"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.multistate = 1
  A0_2.active_pack = A1_2
  L5_2 = A0_2
  L4_2 = A0_2.fill_select_btn
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_packs
  L4_2(L5_2)
end

L18_1.activate_pack = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.offers
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2.select_widget
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "multistate"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.multistate = 2
  A0_2.active_pack = nil
  L5_2 = A0_2
  L4_2 = A0_2.fill_select_btn
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
end

L18_1.deactivate_pack = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.offers
  L2_2 = L2_2[A1_2]
  L3_2 = L3_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L2_2.model
  L6_2 = L5_2
  L5_2 = L5_2.have_rewards
  L7_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L8_2 = ""
  if L7_2 then
    L9_2 = TRSTR
    L8_2 = L9_2["newbie_packs.wnd.taken"]
  else
    L9_2 = L5_1
    L10_2 = L9_2
    L9_2 = L9_2.get_localized_price
    L11_2 = L2_2.donate_def
    L9_2 = L9_2(L10_2, L11_2)
    L8_2 = L9_2
  end
  L9_2 = L2_2.select_widget
  L10_2 = A0_2.active_pack
  if L10_2 then
    L10_2 = A0_2.active_pack
    L10_2 = L10_2 == A1_2
  end
  if L10_2 then
    L11_2 = "#ffffff"
    if L11_2 then
      goto lbl_36
    end
  end
  L11_2 = "#969696"
  ::lbl_36::
  L13_2 = L9_2
  L12_2 = L9_2.findWidget
  L14_2 = "pack_name"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L11_2
  L14_2 = L8_2
  L13_2 = L13_2 .. L14_2
  L12_2.caption = L13_2
  L13_2 = L9_2
  L12_2 = L9_2.findWidget
  L14_2 = "check"
  L12_2 = L12_2(L13_2, L14_2)
  L12_2.visible = L7_2
  L14_2 = L9_2
  L13_2 = L9_2.findWidget
  L15_2 = "notification"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L6_2 or L14_2
  if L6_2 then
    L14_2 = L6_2[1]
  end
  L15_2 = not L14_2
  L15_2 = not L15_2
  L13_2.visible = L15_2
end

L18_1.fill_select_btn = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = A0_2.offers
  L2_2 = A0_2.active_pack
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    return
  end
  L2_2 = L3_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L1_2.model
  L5_2 = L4_2
  L4_2 = L4_2.is_solded
  L4_2 = L4_2(L5_2)
  L5_2 = L1_2.model
  L6_2 = L5_2
  L5_2 = L5_2.is_unlocked
  L5_2 = L5_2(L6_2)
  L6_2 = L1_2.model
  L7_2 = L6_2
  L6_2 = L6_2.have_rewards
  L8_2 = L3_2
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "donate_container"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L1_2.donate_def
  L10_2 = L5_1
  L11_2 = L10_2
  L10_2 = L10_2.get_localized_price
  L12_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L8_2
  L11_2 = L8_2.findWidget
  L13_2 = "buy"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L1_1.format
  L13_2 = {}
  L14_2 = TRSTR
  L14_2 = L14_2["newbie_packs.wnd.purchase_caption"]
  L13_2.price = L10_2
  L13_2[1] = L14_2
  L12_2 = L12_2(L13_2)
  L11_2.caption = L12_2
  L13_2 = L8_2
  L12_2 = L8_2.findWidget
  L14_2 = "take"
  L12_2 = L12_2(L13_2, L14_2)
  L12_2.enabled = true
  L14_2 = L8_2
  L13_2 = L8_2.findWidget
  L15_2 = "bought_caption"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L9_1.int_to_string
  L15_2 = L9_2.vip_points
  if not L15_2 then
    L15_2 = L9_2.gems
  end
  L14_2 = L14_2(L15_2)
  L16_2 = L8_2
  L15_2 = L8_2.findWidget
  L17_2 = "vip_points_tb"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L1_1.format
  L17_2 = {}
  L18_2 = TRSTR
  L18_2 = L18_2["vip_shop.base_gems_format"]
  L17_2.points = L14_2
  L17_2[1] = L18_2
  L16_2 = L16_2(L17_2)
  L15_2.caption = L16_2
  if L5_2 then
    if not L4_2 then
      L11_2.visible = true
      L13_2.visible = false
      L12_2.visible = false
    else
      L11_2.visible = false
      if L6_2 then
        L12_2.visible = true
        L13_2.visible = false
        L15_2 = L7_2[1]
        L15_2 = not L15_2
        L15_2 = not L15_2
        L12_2.enabled = L15_2
      else
        L12_2.visible = false
        L13_2.visible = true
      end
    end
  else
    L12_2.visible = false
    L11_2.visible = false
  end
  L16_2 = L8_2
  L15_2 = L8_2.findWidget
  L17_2 = "vip_points_tb"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L11_2.visible
  L15_2.visible = L16_2
  L16_2 = A0_2
  L15_2 = A0_2.fill_hot_lable
  L17_2 = L9_2
  L15_2(L16_2, L17_2)
end

L18_1.fill_donate_info = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2._skeleton
  L4_2 = A0_2.active_pack
  L3_2 = L3_2[L4_2]
  if not L3_2 then
    return
  end
  if A2_2 == 1 then
    L4_2 = L3_2.unit
    L4_2 = L4_2.controller
    L6_2 = L4_2
    L5_2 = L4_2.HasAnimation
    L7_2 = "ult"
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.StartAnimation
      L7_2 = "ult"
      L8_2 = 1
      L5_2(L6_2, L7_2, L8_2)
    else
      L6_2 = L4_2
      L5_2 = L4_2.StartAnimation
      L7_2 = "atk"
      L8_2 = 1
      L5_2(L6_2, L7_2, L8_2)
    end
    L6_2 = L4_2
    L5_2 = L4_2.AddAnimation
    L7_2 = "Idle"
    L8_2 = 0
    L5_2(L6_2, L7_2, L8_2)
  end
end

L18_1.on_root_click = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.update_action_info
  L1_2(L2_2)
  L1_2 = A0_2.action_info
  L1_2 = L1_2.active
  if not L1_2 then
    return
  end
  L1_2 = A0_2.offers
  L2_2 = A0_2.active_pack
  L1_2 = L1_2[L2_2]
  if L1_2 then
    L2_2 = L1_2.model
    L3_2 = L2_2
    L2_2 = L2_2.is_available
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_21
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_packs
  L2_2(L3_2)
  do return end
  ::lbl_21::
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L1_2.donate_def
    A0_2._lock_to_close = true
    L1_3 = L6_1.purchas_item_select
    L2_3 = L0_3
    L3_3 = A0_2
    L4_3 = A0_2.root
    L5_3 = true
    L1_3(L2_3, L3_3, L4_3, L5_3)
    A0_2._lock_to_close = nil
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.update_action_info
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.update_packs
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.activate_pack
    L3_3 = A0_2.active_pack
    L1_3(L2_3, L3_3)
  end
  
  L2_2(L3_2, L4_2)
end

L18_1.on_buy_click = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L3_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.actions
  L6_2 = A0_2._action_name
  L5_2 = L5_2[L6_2]
  L7_2 = L5_2
  L6_2 = L5_2.get_info
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  A0_2.action_info = L6_2
  L6_2 = A0_2.action_info
  L6_2 = L6_2.active
  if not L6_2 then
    return
  end
  L6_2 = A0_2.offers
  L7_2 = A0_2.active_pack
  L6_2 = L6_2[L7_2]
  L7_2 = L6_2.model
  L8_2 = L7_2
  L7_2 = L7_2.is_solded
  L7_2 = L7_2(L8_2)
  if not L7_2 then
    L8_2 = A0_2
    L7_2 = A0_2.update_packs
    L7_2(L8_2)
    return
  end
  L7_2 = L6_2.model
  L8_2 = L7_2
  L7_2 = L7_2.have_rewards
  L9_2 = L4_2
  L7_2, L8_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L9_2 = L8_2[1]
    if L9_2 then
      goto lbl_42
    end
  end
  if not A2_2 then
    L10_2 = A0_2
    L9_2 = A0_2.update_packs
    L9_2(L10_2)
  end
  do return end
  ::lbl_42::
  L10_2 = A0_2
  L9_2 = A0_2.do_take_pack_rewards
  L11_2 = L6_2
  L12_2 = A1_2
  L9_2(L10_2, L11_2, L12_2)
end

L18_1.on_take_click = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L7_1.take_newbie_pack_rewards
  L4_2 = {}
  L5_2 = A1_2.def
  L5_2 = L5_2.id
  L4_2.offer_id = L5_2
  L4_2.day = A2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.execute_drop
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = {}
    L5_2.mechanics = "newbie_pack"
    L6_2 = A1_2.def
    L6_2 = L6_2.id
    L5_2.k1 = L6_2
    L6_2 = table
    L6_2 = L6_2.concat
    L7_2 = L3_2.days_taken
    L8_2 = ";"
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.k2 = L6_2
    L6_2 = L13_1.stat_rewards
    L7_2 = L3_2.rewards
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
    L7_2 = A0_2
    L6_2 = A0_2.drop_day_rewards
    L8_2 = L4_2
    L9_2 = L3_2.days_taken
    L10_2 = L3_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
    L7_2 = A0_2
    L6_2 = A0_2.update_packs
    L6_2(L7_2)
    L7_2 = A0_2
    L6_2 = A0_2.activate_pack
    L8_2 = A0_2.active_pack
    L6_2(L7_2, L8_2)
  end
end

L18_1.do_take_pack_rewards = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = ipairs
  L5_2 = A2_2 or L5_2
  if not A2_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2._widgets
    L9_2 = L9_2[L8_2]
    if L9_2 then
      L11_2 = L9_2
      L10_2 = L9_2.findWidget
      L12_2 = "rewards_container"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L4_1.drop_rewards
      L12_2 = L10_2
      L13_2 = A1_2
      L11_2(L12_2, L13_2)
    end
  end
  if A3_2 then
    L4_2 = A3_2.drop_titan_fragment_rnd
    if L4_2 then
      L4_2 = L3_1.instance
      L5_2 = {}
      L5_2.scale = 0.3
      L6_2 = L4_2.model
      L6_2 = L6_2.user
      L7_2 = L6_2
      L6_2 = L6_2.get_chest_level
      L8_2 = L4_2
      L6_2 = L6_2(L7_2, L8_2)
      L5_2.league = L6_2
      L5_2.type = "titans_advanced"
      L5_2.items_drop = "items"
      L6_2 = require
      L7_2 = "window.titans.chest_opening_modal"
      L6_2 = L6_2(L7_2)
      L7_2 = L6_2
      L8_2 = L5_2
      L9_2 = {}
      L10_2 = A3_2.drop_titan_fragment_rnd
      L9_2[1] = L10_2
      L10_2 = A1_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L9_2 = L7_2
      L8_2 = L7_2.show
      L8_2(L9_2)
    end
  end
end

L18_1.drop_day_rewards = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L6_2 = A0_2.offers
  L7_2 = A0_2.active_pack
  L6_2 = L6_2[L7_2]
  L7_2 = L6_2.model
  L8_2 = L7_2
  L7_2 = L7_2.get_days_taken
  L7_2 = L7_2(L8_2)
  L9_2 = A0_2
  L8_2 = A0_2.drop_day_rewards
  L10_2 = A2_2
  L11_2 = L7_2
  L12_2 = A5_2
  L8_2(L9_2, L10_2, L11_2, L12_2)
end

L18_1.drop_rewards = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_buy_click
  L1_2(L2_2)
end

L18_1.on_buy_MouseButtonClick = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.on_take_click
  L3_2 = nil
  L4_2 = true
  L1_2(L2_2, L3_2, L4_2)
end

L18_1.on_take_MouseButtonClick = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L18_1.on_close_MouseButtonClick = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "bg_top_caption"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = application
    L2_2 = L2_2.resources
    L3_2 = L2_2
    L2_2 = L2_2.GetDelayedImage
    L4_2 = "gamedata/art/newbie_packs/Header_back.nxi"
    L2_2 = L2_2(L3_2, L4_2)
    L1_2.image = L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.load_npc
  L2_2(L3_2)
end

L18_1.set_bg = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "npc"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.npc_container
  L1_2.object = L2_2
  L2_2 = L15_1
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "busy"
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  A0_2.busy = L2_2
  L2_2 = nx
  L2_2 = L2_2.DelayedImageWidget
  if L2_2 then
    L2_2 = require
    L3_2 = "battle.resources_loader"
    L2_2 = L2_2(L3_2)
    L3_2 = {}
    L3_2.preload_delayed = true
    L3_2.delegate = nil
    L4_2 = L2_2
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    L5_2 = ipairs
    L6_2 = A0_2.npc_list
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L11_2 = L4_2
      L10_2 = L4_2.add_image
      L12_2 = "gamedata/art/newbie_packs/"
      L13_2 = L9_2
      L14_2 = ".nxi"
      L12_2 = L12_2 .. L13_2 .. L14_2
      L10_2(L11_2, L12_2)
    end
    L6_2 = L4_2
    L5_2 = L4_2.start_iterate_loader
    L5_2(L6_2)
    A0_2._resources_loader = L4_2
  end
end

L18_1.preload_art = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.active_pack
  if not L1_2 then
    L1_2 = 1
  end
  L2_2 = A0_2.loaded_idx
  if L1_2 == L2_2 then
    return
  end
  A0_2.loaded_idx = L1_2
  L2_2 = A0_2._loading_thread
  if L2_2 then
    return
  end
  L2_2 = Sandbox
  L2_2 = L2_2.LuaThread
  
  function L3_2()
    local L0_3, L1_3
    L0_3 = A0_2.busy
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    while true do
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.resources_loaded
      L0_3 = L0_3(L1_3)
      if L0_3 then
        break
      end
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L0_3()
    end
    L0_3 = A0_2.busy
    L1_3 = L0_3
    L0_3 = L0_3.hide
    L0_3(L1_3)
    A0_2._loading_thread = nil
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.draw_npc
    L0_3(L1_3)
  end
  
  L2_2 = L2_2(L3_2)
  A0_2._loading_thread = L2_2
  L2_2 = A0_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A0_2._loading_thread
  L2_2(L3_2, L4_2)
end

L18_1.load_npc = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.active_pack
  if not L1_2 then
    L1_2 = 1
  end
  L2_2 = A0_2.npc_list
  L2_2 = L2_2[L1_2]
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/newbie_packs/"
  L6_2 = L2_2
  L7_2 = ".nxi"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_1.new
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.Sprite
  L6_2 = L6_2()
  L5_2.Image = L3_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.npc_container
  L6_2 = L5_2
  L5_2 = L5_2.Clear
  L5_2(L6_2)
  L5_2 = A0_2.npc_container
  L6_2 = L5_2
  L5_2 = L5_2.AddObject
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.npc_container
  L6_2 = L5_2
  L5_2 = L5_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "npc"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2.absolutePosition
  L7_2 = L7_2.top
  L8_2 = L6_2.height
  L7_2 = L7_2 + L8_2
  L8_2 = application
  L8_2 = L8_2.size
  L8_2 = L8_2.height
  if L7_2 < L8_2 then
    L9_2 = L8_2 - L7_2
    L5_2.TranslateY = L9_2
  else
    L5_2.TranslateY = 0
  end
end

L18_1.draw_npc = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = A0_2._resources_loader
  L1_2 = not L1_2
  return L1_2
end

L18_1.resources_loaded = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._resources_loader
  if L2_2 then
    L2_2 = A0_2._resources_loader
    L3_2 = L2_2
    L2_2 = L2_2.process
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      A0_2._resources_loader = nil
    end
  end
end

L18_1.process_load_resources = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.reward_popup
  if L1_2 then
    L1_2 = A0_2.reward_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.busy
  if L1_2 then
    L1_2 = A0_2.busy
    L2_2 = L1_2
    L1_2 = L1_2.hide
    L1_2(L2_2)
  end
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L18_1.on_close = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
  if not L3_2 then
    L3_2 = L14_1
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
    A0_2.notification_popup = L3_2
  end
  L3_2 = A0_2.notification_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "rewards_container"
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = A1_2
  end
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L18_1.show_popup = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2._skeleton
  L3_2 = A0_2.active_pack
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = ""
    L4_2 = L2_2.unit_def
    if L4_2 then
      L4_2 = L13_1.get_unit_name
      L5_2 = L2_2.unit_def
      L5_2 = L5_2.id
      L4_2 = L4_2(L5_2)
      L3_2 = L4_2
      L4_2 = L2_2.unit_def
      L4_2 = L4_2.unit_type
      L5_2 = L16_1.unit_type
      L5_2 = L5_2.pet
      if L4_2 == L5_2 then
        L4_2 = L3_2
        L5_2 = "\n"
        L6_2 = TRSTR
        L6_2 = L6_2["unit_type.pet.name"]
        L3_2 = L4_2 .. L5_2 .. L6_2
      end
      L4_2 = ipairs
      L5_2 = L2_2.unit_def
      L5_2 = L5_2.tags
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        if L8_2 ~= "doctor" then
          L9_2 = L13_1.get_tag_icon
          L10_2 = L8_2
          L9_2 = L9_2(L10_2)
          L10_2 = " "
          L11_2 = TRSTR
          L12_2 = "hero.tags."
          L13_2 = L8_2
          L12_2 = L12_2 .. L13_2
          L11_2 = L11_2[L12_2]
          L9_2 = L9_2 .. L10_2 .. L11_2
          L10_2 = L3_2
          L11_2 = "\n"
          L12_2 = L9_2
          L3_2 = L10_2 .. L11_2 .. L12_2
        end
      end
      L4_2 = L3_2
      L5_2 = "\n"
      L6_2 = L13_1.get_hero_descr
      L7_2 = L2_2.unit_def
      L7_2 = L7_2.id
      L8_2 = true
      L6_2 = L6_2(L7_2, L8_2)
      L3_2 = L4_2 .. L5_2 .. L6_2
    else
      L4_2 = L2_2.skin_def
      if L4_2 then
        L4_2 = L13_1.skin_type_to_color
        L5_2 = L2_2.skin_def
        L5_2 = L5_2.type
        L4_2 = L4_2(L5_2)
        L5_2 = L16_1.skin_types
        L5_2 = L5_2._tostring
        L6_2 = L2_2.skin_def
        L6_2 = L6_2.type
        L5_2 = L5_2[L6_2]
        L6_2 = L4_2
        L7_2 = TRSTR
        L8_2 = "hero_skin."
        L9_2 = L5_2
        L10_2 = "_skin"
        L8_2 = L8_2 .. L9_2 .. L10_2
        L7_2 = L7_2[L8_2]
        L3_2 = L6_2 .. L7_2
        L6_2 = L3_2
        L7_2 = "\n"
        L8_2 = L13_1.get_skin_full_descr
        L9_2 = L2_2.skin_def
        L9_2 = L9_2.id
        L8_2 = L8_2(L9_2)
        L3_2 = L6_2 .. L7_2 .. L8_2
      end
    end
    L5_2 = A0_2
    L4_2 = A0_2.show_popup
    L6_2 = A1_2
    L7_2 = L3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L18_1.on_info_click = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "bg_top_caption"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "wnd_title"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "wnd_description"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = math
  L4_2 = L4_2.min
  L5_2 = L2_2.textSize
  L5_2 = L5_2.width
  L6_2 = 290
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2.width
  if L4_2 < L5_2 then
    L5_2 = MyGUI
    L5_2 = L5_2.IntSize
    L6_2 = L4_2
    L7_2 = L2_2.height
    L5_2 = L5_2(L6_2, L7_2)
    L2_2.size = L5_2
    L5_2 = L1_2.width
    L6_2 = L2_2.width
    L5_2 = L5_2 - L6_2
    L5_2 = L5_2 * 0.5
    L6_2 = MyGUI
    L6_2 = L6_2.IntPoint
    L7_2 = L5_2
    L8_2 = L2_2.top
    L6_2 = L6_2(L7_2, L8_2)
    L2_2.position = L6_2
  end
  L5_2 = math
  L5_2 = L5_2.min
  L6_2 = L3_2.textSize
  L6_2 = L6_2.width
  L7_2 = 290
  L5_2 = L5_2(L6_2, L7_2)
  L4_2 = L5_2
  L5_2 = L3_2.width
  if L4_2 < L5_2 then
    L5_2 = MyGUI
    L5_2 = L5_2.IntSize
    L6_2 = L4_2
    L7_2 = L3_2.height
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.size = L5_2
    L5_2 = L1_2.width
    L6_2 = L3_2.width
    L5_2 = L5_2 - L6_2
    L5_2 = L5_2 * 0.5
    L6_2 = MyGUI
    L6_2 = L6_2.IntPoint
    L7_2 = L5_2
    L8_2 = L3_2.top
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.position = L6_2
  end
end

L18_1.fill_caption = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hot_scene"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "wnd_title"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "wnd_description"
  L4_2 = L4_2(L5_2, L6_2)
  if L2_2 then
    L5_2 = Sandbox
    L5_2 = L5_2.Container
    L5_2 = L5_2()
    L6_2 = L1_1.new
    L7_2 = {}
    L8_2 = Sandbox
    L8_2 = L8_2.SpriteBox
    L8_2 = L8_2()
    L9_2 = images
    L9_2 = L9_2.icons
    L9_2 = L9_2.badge_for_sale_big
    L7_2.Image = L9_2
    L9_2 = {}
    L10_2 = 0
    L11_2 = 0
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L7_2.Pos = L9_2
    L9_2 = {}
    L10_2 = L2_2.width
    L11_2 = L2_2.height
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L7_2.Size = L9_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L8_2 = L5_2
    L7_2 = L5_2.AddObject
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
    L2_2.object = L5_2
    L8_2 = L5_2
    L7_2 = L5_2.GetTransformModificator
    L7_2 = L7_2(L8_2)
    L8_2 = 1
    L9_2 = -1 * L8_2
    L7_2.ScaleX = L9_2
    L9_2 = L2_2.width
    L9_2 = L8_2 * L9_2
    L7_2.TranslateX = L9_2
    L9_2 = L3_2.absolutePosition
    L9_2 = L9_2.left
    L10_2 = L3_2.width
    L9_2 = L9_2 + L10_2
    L10_2 = L4_2.absolutePosition
    L10_2 = L10_2.left
    L11_2 = L4_2.width
    L10_2 = L10_2 + L11_2
    if L9_2 < L10_2 then
      L9_2 = L10_2
    end
    L11_2 = A0_2.root
    L12_2 = L11_2
    L11_2 = L11_2.findWidget
    L13_2 = "close"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L11_2.absolutePosition
    L12_2 = L12_2.left
    L12_2 = L12_2 - 65
    L13_2 = A0_2.root
    L14_2 = L13_2
    L13_2 = L13_2.findWidget
    L15_2 = "packs_container"
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = L13_2.absolutePosition
    L14_2 = L14_2.left
    L14_2 = L14_2 - 30
    if L9_2 > L12_2 then
      L9_2 = L12_2
    elseif L14_2 > L9_2 then
      L9_2 = L14_2
    end
    L15_2 = MyGUI
    L15_2 = L15_2.IntPoint
    L16_2 = L9_2
    L17_2 = L2_2.top
    L15_2 = L15_2(L16_2, L17_2)
    L2_2.position = L15_2
    L15_2 = A1_2.sale
    if L15_2 then
      L16_2 = L2_2
      L15_2 = L2_2.findWidget
      L17_2 = "hot_lb"
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = A1_2.sale
      L16_2 = L16_2 * 100
      L17_2 = L16_2
      L18_2 = "%"
      L17_2 = L17_2 .. L18_2
      L15_2.caption = L17_2
    else
      L2_2.visible = false
    end
  end
end

L18_1.fill_hot_lable = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_caption
  L1_2(L2_2)
  L1_2 = A0_2.offers
  L2_2 = A0_2.active_pack
  L1_2 = L1_2[L2_2]
  if L1_2 then
    L2_2 = L1_2.donate_def
    L4_2 = A0_2
    L3_2 = A0_2.fill_hot_lable
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end
end

L18_1.on_screen_resize = L21_1
return L18_1
