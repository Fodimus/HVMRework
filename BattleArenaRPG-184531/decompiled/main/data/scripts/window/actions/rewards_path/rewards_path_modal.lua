local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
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
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.iap"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.vip.vip_shop_modal"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.commands"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.time"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.rewards_fill"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.season_battle.reward_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.notification_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "client.utils"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "model.defs"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "utils.animation"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = L1_1
L15_1 = L15_1(L16_1)
L15_1.name = "rewards_path_modal"

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/rewards_path/window.layout"
  A0_2.layout_pack = "ui/actions/rewards_path/pack.layout"
  A0_2._time = 0
  L1_2 = {}
  A0_2._blocks = L1_2
end

L15_1._init = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_action
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = L2_1.instance
    L2_2 = L1_2.model
    L2_2 = L2_2.actions
    L2_2 = L2_2.rewards_path
    L3_2 = L2_2
    L2_2 = L2_2.get_info
    L5_2 = L1_2
    L4_2 = L1_2.server_time
    L4_2, L5_2 = L4_2(L5_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    L3_2 = L10_1
    L4_2 = A0_2.root
    L5_2 = "rewards_path"
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.sb_popup = L3_2
    L4_2 = A0_2
    L3_2 = A0_2.draw_path
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.scroll_to_current_reward
    L3_2(L4_2)
  end
end

L15_1.on_show = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L15_1.baseclass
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
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L2_2 = A0_2.lock_close
      if not L2_2 then
        L3_2 = A0_2
        L2_2 = A0_2.close
        L2_2(L3_2)
      end
    end
  end
end

L15_1.update = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.rewards_path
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
    L4_2 = L2_1.instance
    L4_2 = L4_2.model
    L4_2 = L4_2.actions
    L4_2 = L4_2.rewards_path
    L5_2 = L4_2
    L4_2 = L4_2.is_completed
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L4_2 = A0_2.root
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "timer"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = L8_1.timediff_tostring
      L6_2 = L3_2
      L5_2 = L5_2(L6_2)
      L4_2.caption = L5_2
      L4_2 = true
      return L4_2
  end
  else
    L4_2 = false
    return L4_2
  end
end

L15_1.check_action = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.destroyAllChilds
  L2_2(L3_2)
  L2_2 = {}
  A0_2._blocks = L2_2
  L2_2 = L2_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.rewards_path
  L4_2 = L3_2
  L3_2 = L3_2.get_road
  L3_2 = L3_2(L4_2)
  L4_2 = 30
  L5_2 = 150
  L6_2 = 220
  L7_2 = 2
  L8_2 = #L3_2
  A0_2.road_length = L8_2
  L8_2 = ipairs
  L9_2 = L3_2 or L9_2
  if not L3_2 then
    L9_2 = {}
  end
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L14_2 = L1_2
    L13_2 = L1_2.createWidget
    L15_2 = "Widget"
    L16_2 = "PanelEmpty"
    L17_2 = MyGUI
    L17_2 = L17_2.IntCoord
    L18_2 = L4_2
    L19_2 = 0
    L20_2 = L5_2
    L21_2 = L6_2
    L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
    L18_2 = MyGUI
    L18_2 = L18_2.Align
    L18_2 = L18_2()
    L19_2 = "block_"
    L20_2 = L11_2
    L19_2 = L19_2 .. L20_2
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    L14_2 = MyGUI
    L14_2 = L14_2.LayoutManager
    L14_2 = L14_2.getInstancePtr
    L14_2 = L14_2()
    L15_2 = L14_2
    L14_2 = L14_2.loadLayout
    L16_2 = A0_2.layout_pack
    L17_2 = ""
    L18_2 = L13_2
    L14_2(L15_2, L16_2, L17_2, L18_2)
    L14_2 = {}
    L14_2.widget = L13_2
    L14_2.node_def = L12_2
    L14_2.index = L11_2
    L15_2 = table
    L15_2 = L15_2.insert
    L16_2 = A0_2._blocks
    L17_2 = L14_2
    L15_2(L16_2, L17_2)
    L16_2 = A0_2
    L15_2 = A0_2.setup_block
    L17_2 = L14_2
    L15_2(L16_2, L17_2)
    L15_2 = L4_2 + L5_2
    L4_2 = L15_2 + L7_2
  end
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = L4_2
  L10_2 = L1_2.canvasSize
  L10_2 = L10_2.height
  L8_2 = L8_2(L9_2, L10_2)
  L1_2.canvasSize = L8_2
  L9_2 = A0_2
  L8_2 = A0_2.update_blocks_state
  L8_2(L9_2)
end

L15_1.draw_path = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A1_2.widget
  L3_2 = A1_2.node_def
  L5_2 = L2_2
  L4_2 = L2_2.findWidget
  L6_2 = "title"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L5_2 = L5_2["rewards_path.step"]
  L6_2 = " "
  L7_2 = A1_2.index
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2.caption = L5_2
  L4_2 = A1_2.index
  L5_2 = A0_2.road_length
  if L4_2 ~= L5_2 then
    L5_2 = L2_2
    L4_2 = L2_2.findWidget
    L6_2 = "arrow_icon"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = application
    L5_2 = L5_2.resources
    L6_2 = L5_2
    L5_2 = L5_2.GetDelayedImage
    L7_2 = "gamedata/art/actions/reward_path_arrow.nxi"
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.image = L5_2
  end
  L4_2 = L3_2.rewards
  L4_2 = #L4_2
  L5_2 = L3_2.donate_id
  if L5_2 then
    L6_2 = L2_2
    L5_2 = L2_2.findWidget
    L7_2 = "rewards_panel"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L5_2 = ipairs
    L6_2 = L3_2.rewards
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L11_2 = L2_2
      L10_2 = L2_2.findWidget
      L12_2 = "reward_donate_"
      L13_2 = L8_2
      L12_2 = L12_2 .. L13_2
      L10_2 = L10_2(L11_2, L12_2)
      L10_2.visible = true
      L11_2 = L3_1.setup_button_click
      L12_2 = L10_2
      
      function L13_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.show_reward_popup
        L2_3 = L9_2
        L3_3 = L10_2
        L0_3(L1_3, L2_3, L3_3)
      end
      
      L11_2(L12_2, L13_2)
      L11_2 = L9_1.prepear_reward_data
      L12_2 = L9_2
      L11_2 = L11_2(L12_2)
      L12_2 = L11_2.type
      L13_2 = L7_1.extra_reward_type
      L13_2 = L13_2.titan_fragment_rnd
      L12_2 = L12_2 == L13_2
      L13_2 = L9_1.fill_event_reward
      L14_2 = L10_2
      L15_2 = L11_2
      L16_2 = {}
      L16_2.TextAlign = "HCenter Bottom"
      L16_2.hide_tick = true
      L16_2.no_drop = L12_2
      L16_2.is_mini = true
      L13_2(L14_2, L15_2, L16_2)
      L13_2 = L13_1
      L14_2 = L13_2
      L13_2 = L13_2.get_titan_with_stone
      L15_2 = L11_2.id
      L13_2 = L13_2(L14_2, L15_2)
      if not L13_2 then
        L13_2 = L13_1
        L14_2 = L13_2
        L13_2 = L13_2.get_hero_with_stone
        L15_2 = L11_2.id
        L13_2 = L13_2(L14_2, L15_2)
        if not L13_2 then
          L13_2 = L13_1
          L14_2 = L13_2
          L13_2 = L13_2.get_pet_with_stone
          L15_2 = L11_2.id
          L13_2 = L13_2(L14_2, L15_2)
          if not L13_2 then
            goto lbl_91
          end
        end
      end
      L14_2 = A0_2
      L13_2 = A0_2.fill_anim
      L15_2 = L2_2
      L16_2 = L9_2
      L13_2(L14_2, L15_2, L16_2)
      ::lbl_91::
    end
  else
    L6_2 = L2_2
    L5_2 = L2_2.findWidget
    L7_2 = "rewards_panel_donate"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L5_2 = ipairs
    L6_2 = L3_2.rewards
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L11_2 = L2_2
      L10_2 = L2_2.findWidget
      L12_2 = "reward_"
      L13_2 = L8_2
      L12_2 = L12_2 .. L13_2
      L10_2 = L10_2(L11_2, L12_2)
      if L8_2 == 2 and L4_2 == 2 then
        L12_2 = L2_2
        L11_2 = L2_2.findWidget
        L13_2 = "reward_2_solo"
        L11_2 = L11_2(L12_2, L13_2)
        L10_2 = L11_2
      end
      L10_2.visible = true
      L11_2 = L3_1.setup_button_click
      L12_2 = L10_2
      
      function L13_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.show_reward_popup
        L2_3 = L9_2
        L3_3 = L10_2
        L0_3(L1_3, L2_3, L3_3)
      end
      
      L11_2(L12_2, L13_2)
      L11_2 = L9_1.prepear_reward_data
      L12_2 = L9_2
      L11_2 = L11_2(L12_2)
      L12_2 = L11_2.type
      L13_2 = L7_1.extra_reward_type
      L13_2 = L13_2.titan_fragment_rnd
      L12_2 = L12_2 == L13_2
      L13_2 = L9_1.fill_event_reward
      L14_2 = L10_2
      L15_2 = L11_2
      L16_2 = {}
      L16_2.TextAlign = "HCenter Bottom"
      L16_2.hide_tick = true
      L16_2.no_drop = L12_2
      L13_2(L14_2, L15_2, L16_2)
    end
  end
  L6_2 = L2_2
  L5_2 = L2_2.findWidget
  L7_2 = "action_btn"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_1.setup_button_click
  L7_2 = L5_2
  
  function L8_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_action_btn_click
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L6_2(L7_2, L8_2)
end

L15_1.setup_block = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L2_1.instance
  L2_2 = ipairs
  L3_2 = A0_2._blocks
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.widget
    L8_2 = L1_2.model
    L8_2 = L8_2.actions
    L8_2 = L8_2.rewards_path
    L9_2 = L8_2
    L8_2 = L8_2.get_reward_state
    L10_2 = L6_2.node_def
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L7_2
    L9_2 = L7_2.findWidget
    L11_2 = "action_btn"
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L7_2
    L10_2 = L7_2.findWidget
    L12_2 = "lock"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = application
    L11_2 = L11_2.resources
    L12_2 = L11_2
    L11_2 = L11_2.GetDelayedImage
    L13_2 = "gamedata/art/actions/reward_path_lock.nxi"
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.image = L11_2
    L10_2 = L6_2.node_def
    L10_2 = L10_2.donate_id
    if L10_2 then
      L11_2 = L7_2
      L10_2 = L7_2.findWidget
      L12_2 = "background"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = application
      L11_2 = L11_2.resources
      L12_2 = L11_2
      L11_2 = L11_2.GetDelayedImage
      L13_2 = "gamedata/art/actions/reward_path_purple_back.nxi"
      L11_2 = L11_2(L12_2, L13_2)
      L10_2.image = L11_2
      L11_2 = L7_2
      L10_2 = L7_2.findWidget
      L12_2 = "glow"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = application
      L11_2 = L11_2.resources
      L12_2 = L11_2
      L11_2 = L11_2.GetDelayedImage
      L13_2 = "gamedata/art/actions/glow_with_stars_purple.nxi"
      L11_2 = L11_2(L12_2, L13_2)
      L10_2.image = L11_2
      L10_2 = L13_1.donate
      L10_2 = L10_2.by_id
      L11_2 = L6_2.node_def
      L11_2 = L11_2.donate_id
      L10_2 = L10_2[L11_2]
      L12_2 = L7_2
      L11_2 = L7_2.findWidget
      L13_2 = "vip_text"
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L0_1.format
      L13_2 = {}
      L14_2 = TRSTR
      L14_2 = L14_2["vip_shop.base_gems_format"]
      L15_2 = L10_2.vip_points
      L13_2.points = L15_2
      L13_2[1] = L14_2
      L12_2 = L12_2(L13_2)
      L11_2.caption = L12_2
    else
      L11_2 = L7_2
      L10_2 = L7_2.findWidget
      L12_2 = "background"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = application
      L11_2 = L11_2.resources
      L12_2 = L11_2
      L11_2 = L11_2.GetDelayedImage
      L13_2 = "gamedata/art/actions/reward_path_blue_back.nxi"
      L11_2 = L11_2(L12_2, L13_2)
      L10_2.image = L11_2
      L11_2 = L7_2
      L10_2 = L7_2.findWidget
      L12_2 = "glow"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = application
      L11_2 = L11_2.resources
      L12_2 = L11_2
      L11_2 = L11_2.GetDelayedImage
      L13_2 = "gamedata/art/actions/glow_with_stars_blue.nxi"
      L11_2 = L11_2(L12_2, L13_2)
      L10_2.image = L11_2
    end
    L11_2 = L7_2
    L10_2 = L7_2.findWidget
    L12_2 = "title"
    L10_2 = L10_2(L11_2, L12_2)
    L10_2.textColour = "#FFFFFF"
    if L8_2 == "completed" then
      L9_2.visible = false
      L11_2 = L7_2
      L10_2 = L7_2.findWidget
      L12_2 = "vip_text"
      L10_2 = L10_2(L11_2, L12_2)
      L10_2.visible = false
      L11_2 = L7_2
      L10_2 = L7_2.findWidget
      L12_2 = "lock"
      L10_2 = L10_2(L11_2, L12_2)
      L10_2.visible = false
      L11_2 = L7_2
      L10_2 = L7_2.findWidget
      L12_2 = "taken_text"
      L10_2 = L10_2(L11_2, L12_2)
      L10_2.visible = true
      L11_2 = L7_2
      L10_2 = L7_2.findWidget
      L12_2 = "glow"
      L10_2 = L10_2(L11_2, L12_2)
      L10_2.visible = false
      L11_2 = L7_2
      L10_2 = L7_2.findWidget
      L12_2 = "completed_tick"
      L10_2 = L10_2(L11_2, L12_2)
      L10_2.visible = true
      L10_2 = L6_2.node_def
      L10_2 = L10_2.donate_id
      if L10_2 then
        L11_2 = L7_2
        L10_2 = L7_2.findWidget
        L12_2 = "pack_frame"
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = L10_2
        L10_2 = L10_2.changeWidgetSkin
        L12_2 = "frame_yellow_no_glow"
        L10_2(L11_2, L12_2)
      else
        L11_2 = L7_2
        L10_2 = L7_2.findWidget
        L12_2 = "pack_frame"
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = L10_2
        L10_2 = L10_2.changeWidgetSkin
        L12_2 = "frame_blue_no_glow"
        L10_2(L11_2, L12_2)
      end
      L11_2 = L7_2
      L10_2 = L7_2.findWidget
      L12_2 = "pack_frame"
      L10_2 = L10_2(L11_2, L12_2)
      L10_2.colour = "#C4C4C4"
      L11_2 = L7_2
      L10_2 = L7_2.findWidget
      L12_2 = "background"
      L10_2 = L10_2(L11_2, L12_2)
      L10_2.colour = "#C4C4C4"
      L11_2 = L7_2
      L10_2 = L7_2.findWidget
      L12_2 = "arrow_icon"
      L10_2 = L10_2(L11_2, L12_2)
      L10_2.colour = "#C4C4C4"
      L11_2 = L7_2
      L10_2 = L7_2.findWidget
      L12_2 = "title"
      L10_2 = L10_2(L11_2, L12_2)
      L10_2.textColour = "#C4C4C4"
    else
      L9_2.visible = true
      if L8_2 == "locked" then
        L11_2 = L7_2
        L10_2 = L7_2.findWidget
        L12_2 = "lock"
        L10_2 = L10_2(L11_2, L12_2)
        L10_2.visible = true
      else
        L11_2 = L7_2
        L10_2 = L7_2.findWidget
        L12_2 = "lock"
        L10_2 = L10_2(L11_2, L12_2)
        L10_2.visible = false
      end
      L10_2 = L6_2.node_def
      L10_2 = L10_2.donate_id
      if L10_2 then
        L9_2.stateSelected = false
        L10_2 = L13_1.donate
        L10_2 = L10_2.by_id
        L11_2 = L6_2.node_def
        L11_2 = L11_2.donate_id
        L10_2 = L10_2[L11_2]
        if L8_2 == "active" then
          L12_2 = L7_2
          L11_2 = L7_2.findWidget
          L13_2 = "action_btn"
          L11_2 = L11_2(L12_2, L13_2)
          L12_2 = L11_2
          L11_2 = L11_2.changeWidgetSkin
          L13_2 = "nx_common_animated_gold_button"
          L11_2(L12_2, L13_2)
          L12_2 = L7_2
          L11_2 = L7_2.findWidget
          L13_2 = "pack_frame"
          L11_2 = L11_2(L12_2, L13_2)
          L12_2 = L11_2
          L11_2 = L11_2.changeWidgetSkin
          L13_2 = "frame_yellow_glow"
          L11_2(L12_2, L13_2)
        else
          L12_2 = L7_2
          L11_2 = L7_2.findWidget
          L13_2 = "pack_frame"
          L11_2 = L11_2(L12_2, L13_2)
          L12_2 = L11_2
          L11_2 = L11_2.changeWidgetSkin
          L13_2 = "frame_yellow_no_glow"
          L11_2(L12_2, L13_2)
        end
        L11_2 = L4_1
        L12_2 = L11_2
        L11_2 = L11_2.get_localized_price
        L13_2 = L10_2
        L11_2 = L11_2(L12_2, L13_2)
        L9_2.caption = L11_2
      else
        L9_2.stateSelected = true
        if L8_2 == "active" then
          L11_2 = L7_2
          L10_2 = L7_2.findWidget
          L12_2 = "pack_frame"
          L10_2 = L10_2(L11_2, L12_2)
          L11_2 = L10_2
          L10_2 = L10_2.changeWidgetSkin
          L12_2 = "frame_blue_glow"
          L10_2(L11_2, L12_2)
          L11_2 = L7_2
          L10_2 = L7_2.findWidget
          L12_2 = "action_btn"
          L10_2 = L10_2(L11_2, L12_2)
          L11_2 = L10_2
          L10_2 = L10_2.changeWidgetSkin
          L12_2 = "nx_common_animated_green_button"
          L10_2(L11_2, L12_2)
          L10_2 = TRSTR
          L10_2 = L10_2["rewards_path.get"]
          L9_2.caption = L10_2
        else
          L10_2 = TRSTR
          L10_2 = L10_2["rewards_path.free"]
          L9_2.caption = L10_2
        end
      end
    end
  end
end

L15_1.update_blocks_state = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L2_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.rewards_path
  L6_2 = L4_2
  L5_2 = L4_2.get_reward_state
  L7_2 = A1_2.node_def
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 == "locked" then
    L7_2 = A0_2
    L6_2 = A0_2.show_poppup
    L8_2 = A1_2.widget
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "action_btn"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = TRSTR
    L9_2 = L9_2["action.rewards_road.locked_hint"]
    L6_2(L7_2, L8_2, L9_2)
    return
  end
  if L5_2 == "active" then
    L7_2 = A0_2
    L6_2 = A0_2.start_thread
    
    function L8_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
      L0_3 = A1_2.node_def
      L0_3 = L0_3.donate_id
      if L0_3 then
        L0_3 = L4_2
        L1_3 = L0_3
        L0_3 = L0_3.check_reward_donate
        L2_3 = A1_2.node_def
        L3_3 = L3_2
        L0_3 = L0_3(L1_3, L2_3, L3_3)
        if not L0_3 then
          L0_3 = L5_1.purchas_item_select
          L1_3 = A1_2.node_def
          L1_3 = L1_3.donate
          L2_3 = A0_2
          L3_3 = A1_2.widget
          L4_3 = true
          L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3)
          if not L0_3 then
            return
          end
        end
      end
      L0_3 = L6_1.rewards_path_collect_reward
      L1_3 = {}
      L0_3 = L0_3(L1_3)
      L1_3 = L2_1.instance
      L2_3 = L1_3
      L1_3 = L1_3.execute_drop
      L3_3 = L0_3
      L1_3 = L1_3(L2_3, L3_3)
      if L1_3 then
        L2_3 = L12_1.stat_rewards
        L3_3 = L0_3.rewards
        L4_3 = {}
        L5_3 = "rewards_path"
        L4_3[1] = L5_3
        L5_3 = {}
        L5_3.mechanics = "rewards_path"
        L2_3(L3_3, L4_3, L5_3)
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.drop_collected_rewards
        L4_3 = A1_2
        L5_3 = L1_3
        L6_3 = L0_3
        L2_3(L3_3, L4_3, L5_3, L6_3)
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.update_blocks_state
        L2_3(L3_3)
      end
    end
    
    L6_2(L7_2, L8_2)
  end
end

L15_1.on_action_btn_click = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A1_2.node_def
  L4_2 = L4_2.donate_id
  if L4_2 then
    L4_2 = A1_2.widget
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "rewards_panel_donate"
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      goto lbl_15
    end
  end
  L4_2 = A1_2.widget
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "rewards_panel"
  L4_2 = L4_2(L5_2, L6_2)
  ::lbl_15::
  L5_2 = ipairs
  L6_2 = A1_2.node_def
  L6_2 = L6_2.rewards
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.type
    L11_2 = L7_1.extra_reward_type
    L11_2 = L11_2.none
    if L10_2 == L11_2 then
      L10_2 = L9_2.tag
      if L10_2 ~= "" then
        L10_2 = A3_2.chests
        if L10_2 then
          L10_2 = L2_1.instance
          L10_2 = L10_2.checkers_queue
          L11_2 = L10_2
          L10_2 = L10_2.lock
          L10_2(L11_2)
          L10_2 = {}
          L10_2.scale = 0.3
          L11_2 = {}
          L12_2 = L4_2.absolutePosition
          L12_2 = L12_2.left
          L13_2 = L4_2.absolutePosition
          L13_2 = L13_2.top
          L11_2[1] = L12_2
          L11_2[2] = L13_2
          L10_2.chest_pos = L11_2
          L11_2 = L9_2.tag
          L10_2.type = L11_2
          L10_2.resource_name = ""
          L11_2 = L2_1.instance
          L11_2 = L11_2.model
          L11_2 = L11_2.user
          L11_2 = L11_2.pvp_arena
          L11_2 = L11_2.league
          L10_2.league = L11_2
          L11_2 = require
          L12_2 = "window.season_battle.battle_pass_chest_opening_modal"
          L11_2 = L11_2(L12_2)
          L12_2 = L11_2
          L13_2 = L10_2
          L14_2 = {}
          L15_2 = A3_2.chests
          L15_2 = L15_2[1]
          L15_2 = L15_2.rewards
          L14_2[1] = L15_2
          L15_2 = A2_2
          L12_2 = L12_2(L13_2, L14_2, L15_2)
          L14_2 = L12_2
          L13_2 = L12_2.show
          L13_2(L14_2)
          L14_2 = L12_2
          L13_2 = L12_2.wait_close
          L13_2(L14_2)
          L13_2 = L2_1.instance
          L13_2 = L13_2.checkers_queue
          L14_2 = L13_2
          L13_2 = L13_2.unlock
          L13_2(L14_2)
      end
    end
    else
      L10_2 = L9_2.type
      L11_2 = L7_1.extra_reward_type
      L11_2 = L11_2.legend_soul_stone_rnd
      if L10_2 == L11_2 then
        L10_2 = require
        L11_2 = "window.collection.collection_chest_opening_modal"
        L10_2 = L10_2(L11_2)
        L11_2 = L10_2
        L12_2 = {}
        L13_2 = {}
        L13_2.type = "legend"
        L13_2.scale = 0.3
        L12_2[1] = L13_2
        L13_2 = {}
        L14_2 = A3_2.rewards
        L13_2[1] = L14_2
        L14_2 = A2_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L12_2 = L11_2
        L11_2 = L11_2.show
        L11_2(L12_2)
      else
        L10_2 = L9_2.type
        L11_2 = L7_1.extra_reward_type
        L11_2 = L11_2.rune_rnd
        if L10_2 == L11_2 then
          L10_2 = A3_2.drop_rune_rnd
          if L10_2 then
            L10_2 = A3_2.drop_rune_rnd
            L10_2 = #L10_2
            if 0 < L10_2 then
              L10_2 = require
              L11_2 = "window.rune.random_rune_modal"
              L10_2 = L10_2(L11_2)
              L11_2 = L10_2
              L12_2 = A3_2.drop_rune_rnd
              L13_2 = A2_2
              L11_2 = L11_2(L12_2, L13_2)
              L13_2 = L11_2
              L12_2 = L11_2.show
              L12_2(L13_2)
            end
          end
        else
          L10_2 = L9_2.type
          L11_2 = L7_1.extra_reward_type
          L11_2 = L11_2.titan_fragment_rnd
          if L10_2 == L11_2 then
            L10_2 = A3_2.drop_titan_fragment_rnd
            if L10_2 then
              L10_2 = {}
              L10_2.scale = 0.3
              L11_2 = L2_1.instance
              L11_2 = L11_2.model
              L11_2 = L11_2.user
              L11_2 = L11_2.pvp_arena
              L11_2 = L11_2.league
              L10_2.league = L11_2
              L10_2.type = "titans_advanced"
              L11_2 = require
              L12_2 = "window.titans.chest_opening_modal"
              L11_2 = L11_2(L12_2)
              L12_2 = L11_2
              L13_2 = L10_2
              L14_2 = {}
              L15_2 = A3_2.drop_titan_fragment_rnd
              L14_2[1] = L15_2
              L15_2 = A2_2
              L12_2 = L12_2(L13_2, L14_2, L15_2)
              L14_2 = L12_2
              L13_2 = L12_2.show
              L13_2(L14_2)
            end
          end
        end
      end
    end
  end
  L5_2 = L3_1.drop_rewards
  L6_2 = L4_2
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
  L6_2 = A2_2
  L5_2 = A2_2.free
  L5_2(L6_2)
end

L15_1.drop_collected_rewards = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
end

L15_1.drop_rewards = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L11_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/notification_popup.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L5_2 = {}
    L5_2.resizable = true
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.popup = L3_2
  end
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L15_1.show_poppup = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = {}
  L4_2 = A1_2.type
  L3_2.reward_type = L4_2
  L4_2 = A1_2.type
  L5_2 = L7_1.extra_reward_type
  L5_2 = L5_2.none
  L4_2 = L4_2 ~= L5_2 and L4_2
  L3_2.amount = L4_2
  L4_2 = A1_2.tag
  L3_2.chest_type = L4_2
  L4_2 = A1_2.tag
  L3_2.chest = L4_2
  L4_2 = A1_2.tag
  L3_2.reward_tag = L4_2
  L4_2 = A1_2.id
  L3_2.reward_id = L4_2
  L4_2 = A0_2.sb_popup
  L5_2 = L4_2
  L4_2 = L4_2.update_info
  L6_2 = L10_1.get_reward_info
  L7_2 = L3_2
  L6_2, L7_2 = L6_2(L7_2)
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A0_2.sb_popup
  L4_2 = L4_2.root
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

L15_1.show_reward_popup = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.lock_close
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
  end
end

L15_1.on_close_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L2_2 = L2_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.rewards_path
  L5_2 = nil
  L6_2 = ipairs
  L7_2 = A0_2._blocks
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L4_2
    L11_2 = L4_2.get_reward_state
    L13_2 = L10_2.node_def
    L14_2 = L3_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    if L11_2 ~= "completed" then
      L5_2 = L10_2
      break
    end
  end
  if not L5_2 then
    L6_2 = A0_2._blocks
    L6_2 = #L6_2
    if 0 < L6_2 then
      L6_2 = A0_2._blocks
      L7_2 = A0_2._blocks
      L7_2 = #L7_2
      L5_2 = L6_2[L7_2]
    end
  end
  if not L5_2 then
    return
  end
  L6_2 = L5_2.widget
  L7_2 = L6_2.left
  L8_2 = L6_2.width
  L8_2 = L8_2 / 2
  L7_2 = L7_2 + L8_2
  L8_2 = L1_2.width
  L8_2 = L8_2 + 20
  L8_2 = L8_2 / 2
  L9_2 = L7_2 - L8_2
  L10_2 = math
  L10_2 = L10_2.max
  L11_2 = 0
  L12_2 = L1_2.canvasSize
  L12_2 = L12_2.width
  L13_2 = L1_2.width
  L12_2 = L12_2 - L13_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = math
  L11_2 = L11_2.max
  L12_2 = 0
  L13_2 = math
  L13_2 = L13_2.min
  L14_2 = L9_2
  L15_2 = L10_2
  L13_2, L14_2, L15_2 = L13_2(L14_2, L15_2)
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
  L12_2 = MyGUI
  L12_2 = L12_2.IntPoint
  L13_2 = -L11_2
  L14_2 = 0
  L12_2 = L12_2(L13_2, L14_2)
  L1_2.scrollPos = L12_2
end

L15_1.scroll_to_current_reward = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = L13_1
  L4_2 = L3_2
  L3_2 = L3_2.get_titan_with_stone
  L5_2 = A2_2.id
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L13_1
  L5_2 = L4_2
  L4_2 = L4_2.get_hero_with_stone
  L6_2 = A2_2.id
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L13_1
  L6_2 = L5_2
  L5_2 = L5_2.get_pet_with_stone
  L7_2 = A2_2.id
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_2 or L6_2
  L6_2 = L4_2 or L6_2
  if not L3_2 and not L4_2 then
    L6_2 = L5_2
  end
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "unit_name"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = nil
  if L3_2 then
    L9_2 = L12_1.get_titan_name
    L10_2 = L6_2.id
    L9_2 = L9_2(L10_2)
    L7_2.caption = L9_2
    L10_2 = A1_2
    L9_2 = A1_2.findWidget
    L11_2 = "unit_animation_titan"
    L9_2 = L9_2(L10_2, L11_2)
    L8_2 = L9_2
  elseif L4_2 then
    L9_2 = L12_1.get_hero_name
    L10_2 = L6_2.id
    L9_2 = L9_2(L10_2)
    L7_2.caption = L9_2
    L10_2 = A1_2
    L9_2 = A1_2.findWidget
    L11_2 = "unit_animation_hero"
    L9_2 = L9_2(L10_2, L11_2)
    L8_2 = L9_2
  elseif L5_2 then
    L9_2 = L12_1.get_pet_name
    L10_2 = L6_2.id
    L9_2 = L9_2(L10_2)
    L7_2.caption = L9_2
    L10_2 = A1_2
    L9_2 = A1_2.findWidget
    L11_2 = "unit_animation_pet"
    L9_2 = L9_2(L10_2, L11_2)
    L8_2 = L9_2
  end
  L9_2 = L8_2.object
  if not L9_2 then
    L9_2 = L3_1.create_delayed_container
    L10_2 = {}
    L11_2 = {}
    L12_2 = 0
    L13_2 = 0
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L10_2.pos = L11_2
    L9_2 = L9_2(L10_2)
    L8_2.object = L9_2
  end
  L9_2 = L8_2.object
  L11_2 = L9_2
  L10_2 = L9_2.Clear
  L10_2(L11_2)
  L10_2 = L6_2.skelet
  L11_2 = L13_1
  L12_2 = L11_2
  L11_2 = L11_2.get_animations_info
  L13_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L14_1.load_skeleton_animation
  L13_2 = {}
  L13_2.skelet = L10_2
  L13_2.shared = true
  L14_2 = L11_2.scale
  L14_2 = L14_2 * 0.75
  L13_2.scale = L14_2
  L12_2 = L12_2(L13_2)
  L13_2 = L12_1.get_skelet_fly_tr
  L14_2 = L10_2
  L13_2 = L13_2(L14_2)
  L15_2 = L9_2
  L14_2 = L9_2.GetTransformModificator
  L14_2 = L14_2(L15_2)
  L15_2 = L8_2.width
  L16_2 = L8_2.height
  L17_2 = Sandbox
  L17_2 = L17_2.Vector2f
  L18_2 = L15_2 * 0.5
  L19_2 = L16_2 * 0.9
  L20_2 = L13_2 * L16_2
  L19_2 = L19_2 + L20_2
  L17_2 = L17_2(L18_2, L19_2)
  L14_2.Translate = L17_2
  L17_2 = A0_2.thread
  L18_2 = L17_2
  L17_2 = L17_2.AddThread
  L19_2 = L12_2.controller
  L17_2(L18_2, L19_2)
  L17_2 = L12_2.controller
  L18_2 = L17_2
  L17_2 = L17_2.StartAnimation
  L19_2 = "Idle"
  L20_2 = 0
  L17_2(L18_2, L19_2, L20_2)
  L18_2 = L9_2
  L17_2 = L9_2.AddObject
  L19_2 = L12_2.container
  L17_2(L18_2, L19_2)
end

L15_1.fill_anim = L16_1
return L15_1
