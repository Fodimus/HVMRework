local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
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
L4_1 = "ui.anim.money_get"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.notification_popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.commands"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.time"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.resource_drop_label"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.actions.bingo_titans.quest_item"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "client.utils"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.actions"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.rewards_fill"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "model.constants"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.actions.bingo_titans.bingo_line_box"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "utils.animation"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "ui.rewards_info_popup"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "window.actions.bingo_titans.box_reward_popup"
L19_1 = L19_1(L20_1)
L20_1 = L0_1.class
L21_1 = L1_1
L20_1 = L20_1(L21_1)
L20_1.name = "bingo_titans_modal"
L21_1 = 50
L22_1 = 49
L23_1 = 4
L24_1 = 4
L25_1 = 4

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L20_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/bingo_titans/bingo_titans_modal.layout"
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.bingo_titans
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.reskin
  A0_2._reskin = L3_2
  A0_2.time = 0
  L3_2 = {}
  A0_2.items = L3_2
  L3_2 = {}
  A0_2.grid_widgets = L3_2
  L3_2 = {}
  A0_2.line_boxes = L3_2
end

L20_1._init = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L20_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_and_set_action
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_time
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "background_bingo"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = "shared/gamedata/art/actions/bingo_titans/"
  L3_2 = A0_2._reskin
  L4_2 = "/bingo_titans_bg"
  L2_2 = L2_2 .. L3_2 .. L4_2
  L3_2 = application
  L3_2 = L3_2.background_file
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L1_2.background = L3_2
  L3_2 = L2_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.set_icons
  L5_2(L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "chest_lvl_bg"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = "gamedata/art/bingo_titans/bingo_chest_level.nxi"
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.image = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "chest_stand"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = "gamedata/art/bingo_titans/chest_stand.nxi"
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.image = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "chest_title_shadow"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = "gamedata/art/bingo_titans/bingo_chest_shadow.nxi"
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.image = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "chest_descr_shadow"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = "gamedata/art/bingo_titans/bingo_chest_shadow.nxi"
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.image = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "attack_panel"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "icon"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.setUserString
  L9_2 = "icon"
  L10_2 = "icons.currency.bingo_skip"
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = L10_1
  L8_2 = L5_2
  L9_2 = A0_2
  L7_2 = L7_2(L8_2, L9_2)
  A0_2.bingo_skip_label = L7_2
  L7_2 = L13_1.configure_bingo_skip_label
  L8_2 = A0_2.bingo_skip_label
  L7_2(L8_2)
  A0_2.wait_quests = 0
  L8_2 = A0_2
  L7_2 = A0_2.fill_quest_data
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.update_quest_grid
  L7_2(L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "pass_button"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2
  L7_2 = L7_2.eventMouseButtonClick
  
  function L9_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_trophy_road_panel_MouseButtonClick
    L0_3(L1_3)
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "chest_info"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2
  L7_2 = L7_2.eventMouseButtonClick
  
  function L9_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_chest_info_window
    L0_3(L1_3)
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "chest_button"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2
  L7_2 = L7_2.eventMouseButtonClick
  
  function L9_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L3_2.model
    L1_3 = L1_3.actions
    L1_3 = L1_3.bingo_titans
    L2_3 = L1_3
    L1_3 = L1_3.has_advance_donate_pass
    L3_3 = L4_2
    L1_3 = L1_3(L2_3, L3_3)
    if not L1_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_pass_window
      L1_3(L2_3)
    else
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_chest_info_window
      L1_3(L2_3)
    end
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "skip_button"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2
  L7_2 = L7_2.eventMouseButtonClick
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = A0_2.picked_quest
    if L0_3 then
      L0_3 = A0_2.picked_quest
      L0_3 = L0_3.item
      L1_3 = L0_3
      L0_3 = L0_3.get_model
      L0_3 = L0_3(L1_3)
      L2_3 = L0_3
      L1_3 = L0_3.get_info
      L3_3 = L4_2
      L1_3 = L1_3(L2_3, L3_3)
      L2_3 = L1_3.difficulty
      L3_3 = L3_2.model
      L3_3 = L3_3.user
      L4_3 = L3_3
      L3_3 = L3_3.get_bingo_skip_info
      L5_3 = L3_2.exec_time
      L3_3 = L3_3(L4_3, L5_3)
      L4_3 = L3_2.model
      L4_3 = L4_3.actions
      L4_3 = L4_3.bingo_titans
      L5_3 = L4_3
      L4_3 = L4_3.get_difficulty_price
      L6_3 = L2_3
      L4_3 = L4_3(L5_3, L6_3)
      L5_3 = L3_3.current
      if L4_3 <= L5_3 then
        L5_3 = L8_1.skip_bingo_quest
        L6_3 = {}
        L7_3 = L1_3.id
        L6_3.quest_id = L7_3
        L6_3.difficulty = L2_3
        L5_3 = L5_3(L6_3)
        L6_3 = L3_2
        L7_3 = L6_3
        L6_3 = L6_3.execute
        L8_3 = L5_3
        L6_3 = L6_3(L7_3, L8_3)
        if L6_3 then
          L6_3 = A0_2
          L7_3 = L6_3
          L6_3 = L6_3.on_item_take_click
          L8_3 = A0_2.picked_quest
          L8_3 = L8_3.item
          L9_3 = A0_2.picked_quest
          L9_3 = L9_3.id
          L6_3(L7_3, L8_3, L9_3)
          A0_2.picked_quest = nil
        end
      else
        L5_3 = require
        L6_3 = "window.actions.bingo_titans.not_enough_skips_modal"
        L5_3 = L5_3(L6_3)
        L6_3 = A0_2._reskin
        L7_3 = L4_3
        L5_3 = L5_3(L6_3, L7_3)
        L7_3 = L5_3
        L6_3 = L5_3.show
        L6_3(L7_3)
      end
    end
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "take_button"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2
  L7_2 = L7_2.eventMouseButtonClick
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2.picked_quest
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_item_take_click
      L2_3 = A0_2.picked_quest
      L2_3 = L2_3.item
      L3_3 = A0_2.picked_quest
      L3_3 = L3_3.id
      L0_3(L1_3, L2_3, L3_3)
      A0_2.picked_quest = nil
    end
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "switch"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2
  L7_2 = L7_2.eventMouseButtonClick
  
  function L9_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_refresh_quest_click
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "attack_panel"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2
  L7_2 = L7_2.eventMouseButtonClick
  
  function L9_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.show_popup
    L3_3 = A0_3
    L4_3 = TRSTR
    L4_3 = L4_3["bingo_titans.skip_quest"]
    L5_3 = "\n"
    L6_3 = TRSTR
    L6_3 = L6_3["bingo_titans.skip_usage"]
    L4_3 = L4_3 .. L5_3 .. L6_3
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = L19_1
  L8_2 = A0_2.root
  L7_2 = L7_2(L8_2)
  A0_2.reward_tooltip = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.setup_trophy_road_panel
  L7_2(L8_2)
end

L20_1.on_show = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.bingo_titans
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = "locked"
  L5_2 = "common"
  L7_2 = L2_2
  L6_2 = L2_2.has_advance_donate_pass
  L8_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L4_2 = "normal"
    L5_2 = "advanced"
    L6_2 = "purple_glow.nxa"
    L7_2 = L17_1.load_skeleton_animation
    L8_2 = {}
    L8_2.scale = 0.2
    L9_2 = "/images/animations/"
    L10_2 = L6_2
    L9_2 = L9_2 .. L10_2
    L8_2.skelet = L9_2
    L8_2.shared = true
    L7_2 = L7_2(L8_2)
    L8_2 = A0_2.thread
    L9_2 = L8_2
    L8_2 = L8_2.AddThread
    L10_2 = L7_2.controller
    L8_2(L9_2, L10_2)
    L8_2 = Sandbox
    L8_2 = L8_2.Container
    L8_2 = L8_2()
    L9_2 = L7_2.controller
    L10_2 = L9_2
    L9_2 = L9_2.StartAnimation
    L11_2 = "Start"
    L12_2 = 0
    L9_2(L10_2, L11_2, L12_2)
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "anim_scene_w"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.object = L8_2
    L10_2 = L8_2
    L9_2 = L8_2.AddObject
    L11_2 = L7_2.container
    L9_2(L10_2, L11_2)
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "chest_name"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.textColour = "#ffcd32"
  else
    L7_2 = L2_2
    L6_2 = L2_2.has_donate_pass
    L8_2 = L3_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L4_2 = "normal"
      L5_2 = "gold"
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "chest_name"
      L6_2 = L6_2(L7_2, L8_2)
      L6_2.textColour = "#ffcd32"
    else
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "chest_name"
      L6_2 = L6_2(L7_2, L8_2)
      L6_2.textColour = "#b2b2b2"
    end
  end
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "pass_frame"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2
  L6_2 = L6_2.findSkinWidget
  L8_2 = "icon"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = application
  L7_2 = L7_2.resources
  L8_2 = L7_2
  L7_2 = L7_2.GetDelayedImage
  L9_2 = "gamedata/art/bingo_titans/"
  L10_2 = A0_2._reskin
  L11_2 = "/icon_"
  L12_2 = L5_2
  L13_2 = ".nxi"
  L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.image = L7_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "chest_icon"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = application
  L7_2 = L7_2.resources
  L8_2 = L7_2
  L7_2 = L7_2.GetDelayedImage
  L9_2 = "gamedata/art/bingo_titans/bingo_chest_"
  L10_2 = L4_2
  L11_2 = ".nxi"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.image = L7_2
end

L20_1.set_icons = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "bingo_titans"
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.end_at
  if L3_2 then
    L3_2 = L2_2.end_at
    L3_2 = L2_2.end_at
    L3_2 = L1_2 < L3_2 and L3_2
  end
  L4_2 = L2_2.active
  if L4_2 and L3_2 and 0 < L3_2 then
    A0_2._action = L2_2
    L4_2 = true
    return L4_2
  else
    L4_2 = false
    return L4_2
  end
end

L20_1.check_and_set_action = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.bingo_titans_quests
  L3_2 = L2_2
  L2_2 = L2_2.get_visible_quests
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  A0_2.items = L3_2
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    if 12 < L6_2 then
      break
    end
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2.items
    L10_2 = L11_1
    L11_2 = A0_2
    L12_2 = L7_2
    L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
    L8_2(L9_2, L10_2, L11_2, L12_2)
  end
end

L20_1.fill_quest_data = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L3_2 = L2_1.instance
  if A1_2 then
    L4_2 = pairs
    L5_2 = A0_2.items
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      if L8_2 == A1_2 then
        L10_2 = L8_2
        L9_2 = L8_2.get_model
        L9_2 = L9_2(L10_2)
        L11_2 = L9_2
        L10_2 = L9_2.is_taken
        L10_2 = L10_2(L11_2)
        if L10_2 then
          L11_2 = L8_2
          L10_2 = L8_2.get_popup_text
          L12_2 = A2_2
          L10_2 = L10_2(L11_2, L12_2)
          L12_2 = A0_2
          L11_2 = A0_2.show_popup
          L13_2 = A2_2
          L14_2 = L10_2
          L11_2(L12_2, L13_2, L14_2)
          return
        else
          L10_2 = A0_2.picked_quest
          if L10_2 then
            L10_2 = A0_2.picked_quest
            L10_2 = L10_2.item
            L10_2.picked = false
            L10_2 = A0_2.grid_widgets
            L11_2 = A0_2.picked_quest
            L11_2 = L11_2.id
            L10_2 = L10_2[L11_2]
            L11_2 = A0_2.picked_quest
            L11_2 = L11_2.item
            L12_2 = L11_2
            L11_2 = L11_2.adjust_bg
            L13_2 = L10_2
            L11_2(L12_2, L13_2)
          else
            L10_2 = {}
            A0_2.picked_quest = L10_2
          end
          L10_2 = A0_2.picked_quest
          L10_2.item = A1_2
          L10_2 = A0_2.picked_quest
          L10_2.id = L7_2
        end
      end
    end
  else
    L4_2 = A0_2.picked_quest
    if not L4_2 then
      L4_2 = {}
      A0_2.picked_quest = L4_2
      L4_2 = ipairs
      L5_2 = A0_2.items
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L10_2 = L8_2
        L9_2 = L8_2.get_model
        L9_2 = L9_2(L10_2)
        L10_2 = A0_2.picked_quest
        L10_2.item = L8_2
        L10_2 = A0_2.picked_quest
        L10_2.id = L7_2
        L11_2 = L9_2
        L10_2 = L9_2.is_taken
        L10_2 = L10_2(L11_2)
        if not L10_2 then
          break
        end
      end
    end
  end
  L4_2 = L3_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.bingo_titans
  L5_2 = A0_2.picked_quest
  L5_2 = L5_2.item
  L6_2 = L5_2
  L5_2 = L5_2.get_model
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.picked_quest
  L6_2 = L6_2.item
  L6_2.picked = true
  L6_2 = A2_2
  if not L6_2 then
    L7_2 = A0_2.grid_widgets
    L8_2 = A0_2.picked_quest
    L8_2 = L8_2.id
    L6_2 = L7_2[L8_2]
  end
  L7_2 = A0_2.picked_quest
  L7_2 = L7_2.item
  L8_2 = L7_2
  L7_2 = L7_2.adjust_bg
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L8_2 = L3_2
  L7_2 = L3_2.server_time
  L7_2 = L7_2(L8_2)
  L9_2 = L5_2
  L8_2 = L5_2.get_info
  L10_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "descr"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L0_1.format
  L11_2 = {}
  L12_2 = TRSTR
  L13_2 = "bingo_titans_quest."
  L14_2 = L8_2.id
  L15_2 = ".descr"
  L13_2 = L13_2 .. L14_2 .. L15_2
  L12_2 = L12_2[L13_2]
  L13_2 = L5_1.int_to_string
  L14_2 = L8_2.progress_target
  L13_2 = L13_2(L14_2)
  L11_2.count = L13_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L9_2.caption = L10_2
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "quest_image"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.findSkinWidget
  L12_2 = "icon"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = application
  L11_2 = L11_2.resources
  L12_2 = L11_2
  L11_2 = L11_2.GetDelayedImage
  L13_2 = "gamedata/art/"
  L14_2 = L8_2.icon
  L13_2 = L13_2 .. L14_2
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.image = L11_2
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "quest_progress"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L8_2.progress_target
  L12_2 = L8_2.progress
  if 1000 < L11_2 then
    L13_2 = math
    L13_2 = L13_2.min
    L14_2 = 1
    L15_2 = L12_2 / L11_2
    L13_2 = L13_2(L14_2, L15_2)
    L13_2 = L13_2 * 1000
    L11_2 = 1000
    L14_2 = L13_2 % 1
    L12_2 = L13_2 - L14_2
  end
  L13_2 = A0_2.root
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "quest_progress"
  L13_2 = L13_2(L14_2, L15_2)
  L13_2.progressRange = L11_2
  L13_2 = A0_2.root
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "quest_progress"
  L13_2 = L13_2(L14_2, L15_2)
  L13_2.progressPosition = L12_2
  if L11_2 <= L12_2 then
    L12_2 = L11_2
    L10_2.progressPosition = L11_2
    L14_2 = L5_2
    L13_2 = L5_2.is_taken
    L13_2 = L13_2(L14_2)
    if L13_2 then
      L13_2 = A0_2.root
      L14_2 = L13_2
      L13_2 = L13_2.findWidget
      L15_2 = "take_gray_button"
      L13_2 = L13_2(L14_2, L15_2)
      L13_2.visible = true
      L13_2 = A0_2.root
      L14_2 = L13_2
      L13_2 = L13_2.findWidget
      L15_2 = "take_button"
      L13_2 = L13_2(L14_2, L15_2)
      L13_2.visible = false
    else
      L13_2 = A0_2.root
      L14_2 = L13_2
      L13_2 = L13_2.findWidget
      L15_2 = "take_button"
      L13_2 = L13_2(L14_2, L15_2)
      L13_2.visible = true
      L13_2 = A0_2.root
      L14_2 = L13_2
      L13_2 = L13_2.findWidget
      L15_2 = "take_gray_button"
      L13_2 = L13_2(L14_2, L15_2)
      L13_2.visible = false
    end
    L13_2 = A0_2.root
    L14_2 = L13_2
    L13_2 = L13_2.findWidget
    L15_2 = "skip_button"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = false
    L13_2 = A0_2.root
    L14_2 = L13_2
    L13_2 = L13_2.findWidget
    L15_2 = "switch"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = false
    L13_2 = A0_2.root
    L14_2 = L13_2
    L13_2 = L13_2.findWidget
    L15_2 = "quest_progress"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.colour = "#67e600"
    L14_2 = L10_2
    L13_2 = L10_2.findWidget
    L15_2 = "progress_label"
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = TRSTR
    L14_2 = L14_2["quest.taken"]
    L13_2.caption = L14_2
  else
    L13_2 = A0_2.root
    L14_2 = L13_2
    L13_2 = L13_2.findWidget
    L15_2 = "take_button"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = false
    L13_2 = A0_2.root
    L14_2 = L13_2
    L13_2 = L13_2.findWidget
    L15_2 = "take_gray_button"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = false
    L13_2 = A0_2.root
    L14_2 = L13_2
    L13_2 = L13_2.findWidget
    L15_2 = "skip_button"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = true
    L13_2 = L8_2.difficulty
    L14_2 = A0_2.root
    L15_2 = L14_2
    L14_2 = L14_2.findWidget
    L16_2 = "skip_button"
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = L0_1.format
    L16_2 = {}
    L17_2 = TRSTR
    L17_2 = L17_2["bingo_titans.skip_for"]
    L19_2 = L4_2
    L18_2 = L4_2.get_difficulty_price
    L20_2 = L13_2
    L18_2 = L18_2(L19_2, L20_2)
    L16_2.count = L18_2
    L18_2 = TRSTR
    L18_2 = L18_2.icon_bingo_skip
    L16_2.icon = L18_2
    L16_2[1] = L17_2
    L15_2 = L15_2(L16_2)
    L14_2.caption = L15_2
    L14_2 = A0_2.root
    L15_2 = L14_2
    L14_2 = L14_2.findWidget
    L16_2 = "switch"
    L14_2 = L14_2(L15_2, L16_2)
    L14_2.visible = true
    L14_2 = A0_2.root
    L15_2 = L14_2
    L14_2 = L14_2.findWidget
    L16_2 = "quest_progress"
    L14_2 = L14_2(L15_2, L16_2)
    L14_2.colour = "#2DBFE4"
    L15_2 = L10_2
    L14_2 = L10_2.findWidget
    L16_2 = "progress_label"
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = L5_1.int_to_string
    L16_2 = L8_2.progress
    L15_2 = L15_2(L16_2)
    L16_2 = "/"
    L17_2 = L5_1.int_to_string
    L18_2 = L8_2.progress_target
    L17_2 = L17_2(L18_2)
    L15_2 = L15_2 .. L16_2 .. L17_2
    L14_2.caption = L15_2
  end
  L13_2 = A0_2.root
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "rewards_container"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = ipairs
  L15_2 = L8_2.rewards
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L19_2 = L15_1.reward_type
    L19_2 = L19_2._tostring
    L20_2 = L18_2.type
    L19_2 = L19_2[L20_2]
    L20_2 = nil
    L21_2 = nil
    if L19_2 == "none" then
      L19_2 = "bingo_progress"
      L20_2 = "bingo_progress"
      L22_2 = application
      L22_2 = L22_2.resources
      L23_2 = L22_2
      L22_2 = L22_2.GetDelayedImage
      L24_2 = "gamedata/art/bingo_titans/bingo_titans_progress.nxi"
      L22_2 = L22_2(L23_2, L24_2)
      L21_2 = L22_2
    else
      L22_2 = L14_1.get_reward_icon
      L23_2 = L18_2.type
      L22_2 = L22_2(L23_2)
      L20_2 = L22_2
      L22_2 = application
      L22_2 = L22_2.resources
      L23_2 = L22_2
      L22_2 = L22_2.GetDelayedImage
      L24_2 = "gamedata/art/bingo_titans/titans_coins_big.nxi"
      L22_2 = L22_2(L23_2, L24_2)
      L21_2 = L22_2
    end
    L23_2 = L13_2
    L22_2 = L13_2.findWidget
    L24_2 = "reward"
    L25_2 = L17_2
    L24_2 = L24_2 .. L25_2
    L22_2 = L22_2(L23_2, L24_2)
    L22_2.image = L21_2
    L24_2 = L22_2
    L23_2 = L22_2.findWidget
    L25_2 = "amount"
    L26_2 = L17_2
    L25_2 = L25_2 .. L26_2
    L23_2 = L23_2(L24_2, L25_2)
    L25_2 = L4_2
    L24_2 = L4_2.has_donate_pass
    L26_2 = L7_2
    L24_2 = L24_2(L25_2, L26_2)
    if L24_2 then
      L24_2 = "#67e600"
      if L24_2 then
        goto lbl_320
      end
    end
    L24_2 = "#FFFFFF"
    ::lbl_320::
    L25_2 = L24_2
    L26_2 = "x"
    L27_2 = L18_2.amount
    L25_2 = L25_2 .. L26_2 .. L27_2
    L23_2.caption = L25_2
    L26_2 = L23_2
    L25_2 = L23_2.setUserString
    L27_2 = "dnt_destroy"
    L28_2 = true
    L25_2(L26_2, L27_2, L28_2)
    L26_2 = L22_2
    L25_2 = L22_2.setUserString
    L27_2 = "create_fireworks"
    L28_2 = L20_2
    L25_2(L26_2, L27_2, L28_2)
    L26_2 = L22_2
    L25_2 = L22_2.setUserString
    L27_2 = "item_amount"
    L28_2 = L18_2.amount
    L25_2(L26_2, L27_2, L28_2)
    L26_2 = L22_2
    L25_2 = L22_2.setUserString
    L27_2 = "dnt_destroy"
    L28_2 = true
    L25_2(L26_2, L27_2, L28_2)
    L26_2 = L22_2
    L25_2 = L22_2.eventMouseButtonClick
    
    function L27_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L1_3 = {}
      L2_3 = L19_2
      L1_3.string_type = L2_3
      L2_3 = L18_1.get_reward_info
      L3_3 = L1_3
      L2_3 = L2_3(L3_3)
      L3_3 = L19_2
      if L3_3 == "bingo_progress" then
        L3_3 = TRSTR
        L3_3 = L3_3["bingo_titans.progress_name"]
        if L3_3 then
          goto lbl_15
        end
      end
      L3_3 = L2_3.title
      ::lbl_15::
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.show_popup
      L6_3 = A0_3
      L7_3 = L3_3
      L4_3(L5_3, L6_3, L7_3)
    end
    
    L25_2(L26_2, L27_2)
  end
  L15_2 = L4_2
  L14_2 = L4_2.is_board_complete
  L14_2 = L14_2(L15_2)
  if L14_2 then
    L15_2 = A0_2
    L14_2 = A0_2.on_board_complete
    L16_2 = L3_2
    L14_2(L15_2, L16_2)
  end
end

L20_1.fill_quest_info_panel = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.bingo_titans
  L3_2 = L2_2.bingo_chest_level
  L4_2 = L2_2.last_chest_level
  if L3_2 == L4_2 then
    L3_2 = L2_2.lvl_over_max
    if L3_2 == 0 then
      L4_2 = A0_2
      L3_2 = A0_2.refresh_board
      L5_2 = A1_2
      L3_2(L4_2, L5_2)
  end
  else
    L4_2 = A0_2
    L3_2 = A0_2.start_thread
    
    function L5_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3, L26_3, L27_3
      L0_3 = A1_2.model
      L0_3 = L0_3.actions
      L0_3 = L0_3.bingo_titans
      L1_3 = L0_3
      L0_3 = L0_3.check_for_bingo
      L2_3 = A1_2
      L0_3 = L0_3(L1_3, L2_3)
      L1_3 = L8_1.take_multiple_lines
      L2_3 = {}
      L1_3 = L1_3(L2_3)
      L2_3 = A1_2
      L3_3 = L2_3
      L2_3 = L2_3.execute_drop
      L4_3 = L1_3
      L2_3 = L2_3(L3_3, L4_3)
      if L2_3 then
        L3_3 = 1
        L4_3 = ipairs
        L5_3 = L0_3
        L4_3, L5_3, L6_3 = L4_3(L5_3)
        for L7_3, L8_3 in L4_3, L5_3, L6_3 do
          L9_3 = pairs
          L10_3 = A0_2.line_boxes
          L9_3, L10_3, L11_3 = L9_3(L10_3)
          for L12_3, L13_3 in L9_3, L10_3, L11_3 do
            L14_3 = L8_3.id
            L15_3 = L13_3.line_id
            if L14_3 == L15_3 then
              L15_3 = L13_3
              L14_3 = L13_3.update_visuals
              L16_3 = true
              L17_3 = true
              L14_3(L15_3, L16_3, L17_3)
              L14_3 = L13_3.widget
              L15_3 = 0
              L16_3 = {}
              L17_3 = L3_3
              L18_3 = L8_3.rewards
              L18_3 = #L18_3
              L18_3 = L3_3 + L18_3
              L18_3 = L18_3 - 1
              L19_3 = 1
              for L20_3 = L17_3, L18_3, L19_3 do
                L15_3 = L15_3 + 1
                L21_3 = L1_3.rewards
                L21_3 = L21_3[L20_3]
                L22_3 = table
                L22_3 = L22_3.insert
                L23_3 = L16_3
                L24_3 = L21_3
                L22_3(L23_3, L24_3)
                if L21_3 then
                  L22_3 = {}
                  L23_3 = L21_3.type
                  L22_3.type = L23_3
                  L23_3 = L21_3.id
                  L22_3.id = L23_3
                  L23_3 = L21_3.amount
                  L22_3.amount = L23_3
                  L23_3 = L21_3.type
                  L22_3.drop_type = L23_3
                  L23_3 = L15_1.extra_reward_type
                  L23_3 = L23_3._tostring
                  L24_3 = L21_3.type
                  L23_3 = L23_3[L24_3]
                  L22_3.string_type = L23_3
                  L24_3 = L14_3
                  L23_3 = L14_3.findWidget
                  L25_3 = "reward_"
                  L26_3 = L15_3
                  L25_3 = L25_3 .. L26_3
                  L23_3 = L23_3(L24_3, L25_3)
                  L23_3.visible = true
                  L23_3 = L14_1.fill_event_reward
                  L25_3 = L14_3
                  L24_3 = L14_3.findWidget
                  L26_3 = "reward_"
                  L27_3 = L15_3
                  L26_3 = L26_3 .. L27_3
                  L24_3 = L24_3(L25_3, L26_3)
                  L25_3 = L22_3
                  L26_3 = {}
                  L26_3.is_mini_24 = true
                  L23_3(L24_3, L25_3, L26_3)
                  L23_3 = L7_1.drop_rewards_widget
                  L25_3 = L14_3
                  L24_3 = L14_3.findWidget
                  L26_3 = "reward_"
                  L27_3 = L15_3
                  L26_3 = L26_3 .. L27_3
                  L24_3 = L24_3(L25_3, L26_3)
                  L25_3 = L2_3
                  L23_3(L24_3, L25_3)
                  L24_3 = L14_3
                  L23_3 = L14_3.findWidget
                  L25_3 = "reward_"
                  L26_3 = L15_3
                  L25_3 = L25_3 .. L26_3
                  L23_3 = L23_3(L24_3, L25_3)
                  L23_3.visible = false
                end
              end
              L17_3 = {}
              L17_3.mechanics = "bingo_titans_line"
              L18_3 = L12_1.stat_rewards
              L19_3 = L16_3
              L20_3 = L17_3
              L18_3(L19_3, L20_3)
              L18_3 = L8_3.rewards
              L18_3 = #L18_3
              L3_3 = L3_3 + L18_3
              break
            end
          end
        end
      end
      L3_3 = require
      L4_3 = "window.actions.bingo_titans.dont_miss_chest_modal"
      L3_3 = L3_3(L4_3)
      L4_3 = A0_2._reskin
      L3_3 = L3_3(L4_3)
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.lock
      L4_3(L5_3)
      L5_3 = L3_3
      L4_3 = L3_3.show
      L4_3(L5_3)
      L5_3 = L3_3
      L4_3 = L3_3.wait_close
      L4_3(L5_3)
      L4_3 = L3_3.need_refresh
      if L4_3 then
        L4_3 = A0_2
        L5_3 = L4_3
        L4_3 = L4_3.refresh_board
        L6_3 = A1_2
        L4_3(L5_3, L6_3)
      else
        L4_3 = L3_3.full_close
        if L4_3 then
          L4_3 = A0_2
          L5_3 = L4_3
          L4_3 = L4_3.close
          L4_3(L5_3)
        end
      end
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.unlock
      L4_3(L5_3)
    end
    
    L3_2(L4_2, L5_2)
  end
end

L20_1.on_board_complete = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L8_1.refresh_bingo_board
  L3_2 = {}
  L2_2 = L2_2(L3_2)
  L4_2 = A1_2
  L3_2 = A1_2.execute
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  A0_2.picked_quest = nil
  L4_2 = A0_2
  L3_2 = A0_2.clear_boxes
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.fill_quest_data
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_quest_grid
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.set_icons
  L3_2(L4_2)
end

L20_1.refresh_board = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2.line_boxes
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.widget
    L7_2 = L6_2
    L6_2 = L6_2.destroyAllChilds
    L6_2(L7_2)
    L5_2.widget = nil
  end
  L1_2 = {}
  A0_2.line_boxes = L1_2
end

L20_1.clear_boxes = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "grid_container"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L25_1
  L4_2 = L21_1
  L3_2 = L3_2 * L4_2
  L4_2 = L25_1
  L4_2 = L4_2 - 1
  L5_2 = L23_1
  L4_2 = L4_2 * L5_2
  L3_2 = L3_2 + L4_2
  L4_2 = L2_2.width
  L4_2 = L4_2 - L3_2
  L4_2 = L4_2 * 0.5
  L5_2 = L22_1
  L5_2 = 20 + L5_2
  L6_2 = 1
  L7_2 = 12
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = A0_2.items
    L10_2 = L10_2[L9_2]
    L11_2 = A0_2.grid_widgets
    L11_2 = L11_2[L9_2]
    if not L11_2 and L10_2 then
      L13_2 = L10_2
      L12_2 = L10_2.createWidget
      L14_2 = L2_2
      L15_2 = L9_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L11_2 = L12_2
      L12_2 = A0_2.grid_widgets
      L12_2[L9_2] = L11_2
    end
    if L11_2 then
      if L10_2 then
        L11_2.visible = true
        L12_2 = L9_2 - 1
        L13_2 = L25_1
        L13_2 = L12_2 % L13_2
        L14_2 = math
        L14_2 = L14_2.floor
        L15_2 = L25_1
        L15_2 = L12_2 / L15_2
        L14_2 = L14_2(L15_2)
        L15_2 = L21_1
        L16_2 = L23_1
        L15_2 = L15_2 + L16_2
        L15_2 = L13_2 * L15_2
        L15_2 = L4_2 + L15_2
        L16_2 = L22_1
        L17_2 = L24_1
        L16_2 = L16_2 + L17_2
        L16_2 = L14_2 * L16_2
        L16_2 = L5_2 + L16_2
        L17_2 = MyGUI
        L17_2 = L17_2.IntPoint
        L18_2 = L15_2
        L19_2 = L16_2
        L17_2 = L17_2(L18_2, L19_2)
        L11_2.position = L17_2
        L18_2 = L10_2
        L17_2 = L10_2.updateWidget
        L19_2 = L11_2
        L17_2(L18_2, L19_2)
        L18_2 = L11_2
        L17_2 = L11_2.findWidget
        L19_2 = "cell_area"
        L17_2 = L17_2(L18_2, L19_2)
        L18_2 = L17_2
        L17_2 = L17_2.eventMouseButtonClick
        
        function L19_2(A0_3)
          local L1_3, L2_3, L3_3, L4_3
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.item_click
          L3_3 = L10_2
          L4_3 = L9_2
          L1_3(L2_3, L3_3, L4_3)
        end
        
        L17_2(L18_2, L19_2)
      else
        L11_2.visible = false
      end
    end
  end
  if not A1_2 then
    L7_2 = A0_2
    L6_2 = A0_2.update_line_boxes
    L8_2 = L2_2
    L9_2 = L4_2
    L10_2 = L5_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.fill_quest_info_panel
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.update_chest_progress
  L6_2(L7_2)
end

L20_1.update_quest_grid = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "progress_chest"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.bingo_titans
  L2_2 = L2_2.bingo_chest_progress
  L3_2 = L6_1.bingo_titans_settings
  L3_2 = L3_2.grid_size
  L1_2.progressRange = L3_2
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.bingo_titans
  L5_2 = L4_2
  L4_2 = L4_2.get_bingo_chest_level
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2 + 1
  L6_2 = L6_1.bingo_titans_settings
  L6_2 = L6_2.chest_level_max
  if L5_2 >= L6_2 then
    L1_2.progressPosition = L3_2
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "chest_level"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L6_1.bingo_titans_settings
    L6_2 = L6_2.chest_level_max
    L5_2.caption = L6_2
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "chest_progress_label"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = TRSTR
    L6_2 = L6_2.MAX
    L5_2.caption = L6_2
  else
    L1_2.progressPosition = L2_2
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "chest_level"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L4_2 + 1
    L5_2.caption = L6_2
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "chest_progress_label"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = math
    L6_2 = L6_2.ceil
    L7_2 = L2_2
    L6_2 = L6_2(L7_2)
    L7_2 = "/"
    L8_2 = L3_2
    L6_2 = L6_2 .. L7_2 .. L8_2
    L5_2.caption = L6_2
  end
end

L20_1.update_chest_progress = L26_1

function L26_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L4_2 = 3
  L5_2 = 4
  L6_2 = L2_1.instance
  L7_2 = L6_2.model
  L7_2 = L7_2.actions
  L7_2 = L7_2.bingo_titans
  L8_2 = L7_2
  L7_2 = L7_2.check_for_bingo
  L9_2 = L6_2
  L7_2, L8_2 = L7_2(L8_2, L9_2)
  
  function L9_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L4_3 = A0_2.line_boxes
    L4_3 = L4_3[A1_3]
    if not L4_3 then
      L5_3 = L16_1
      L6_3 = A0_2
      L7_3 = A1_3
      L5_3 = L5_3(L6_3, L7_3)
      L4_3 = L5_3
      L4_3.type = A0_3
      L5_3 = A0_2._reskin
      L4_3._reskin = L5_3
      L6_3 = L4_3
      L5_3 = L4_3.createWidget
      L7_3 = A1_2
      L5_3 = L5_3(L6_3, L7_3)
      L6_3 = A0_2.line_boxes
      L6_3[A1_3] = L4_3
      L4_3.widget = L5_3
    end
    L5_3 = L4_3.widget
    L6_3 = MyGUI
    L6_3 = L6_3.IntPoint
    L7_3 = A2_3
    L8_3 = A3_3
    L6_3 = L6_3(L7_3, L8_3)
    L5_3.position = L6_3
    L4_3.line_id = A1_3
    L5_3 = L4_3.widget
    L6_3 = L5_3
    L5_3 = L5_3.findWidget
    L7_3 = "main_button"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L5_3
    L5_3 = L5_3.eventMouseButtonClick
    
    function L7_3()
      local L0_4, L1_4, L2_4
      L0_4 = A0_2
      L1_4 = L0_4
      L0_4 = L0_4.on_line_box_click
      L2_4 = L4_3
      L0_4(L1_4, L2_4)
    end
    
    L5_3(L6_3, L7_3)
    L5_3 = A0_2
    L6_3 = L5_3
    L5_3 = L5_3.check_box_collection
    L7_3 = L4_3
    L8_3 = L7_2
    L9_3 = L8_2
    L5_3, L6_3 = L5_3(L6_3, L7_3, L8_3, L9_3)
    L7_3 = false
    L8_3 = false
    if L5_3 then
      L9_3 = L7_1.create_legend_animation
      L10_3 = L4_3.widget
      L11_3 = A0_2.thread
      L12_3 = {}
      L12_3.scale = 0.3
      L9_3(L10_3, L11_3, L12_3)
      L8_3 = true
    elseif L6_3 then
      L7_3 = true
      L8_3 = true
    end
    L10_3 = L4_3
    L9_3 = L4_3.update_visuals
    L11_3 = L7_3
    L12_3 = L8_3
    L9_3(L10_3, L11_3, L12_3)
  end
  
  L10_2 = 1
  L11_2 = 1
  L12_2 = L4_2
  L13_2 = 1
  for L14_2 = L11_2, L12_2, L13_2 do
    L15_2 = L21_1
    L15_2 = L15_2 + 2
    L15_2 = L5_2 * L15_2
    L15_2 = A2_2 + L15_2
    L16_2 = L14_2 - 1
    L17_2 = L22_1
    L18_2 = L24_1
    L17_2 = L17_2 + L18_2
    L16_2 = L16_2 * L17_2
    L16_2 = A3_2 + L16_2
    L17_2 = L9_2
    L18_2 = "horizontal"
    L19_2 = L10_2
    L20_2 = L15_2
    L21_2 = L16_2
    L17_2(L18_2, L19_2, L20_2, L21_2)
    L10_2 = L10_2 + 1
  end
  L11_2 = 1
  L12_2 = L5_2
  L13_2 = 1
  for L14_2 = L11_2, L12_2, L13_2 do
    L15_2 = L14_2 - 1
    L16_2 = L21_1
    L17_2 = L23_1
    L16_2 = L16_2 + L17_2
    L15_2 = L15_2 * L16_2
    L15_2 = A2_2 + L15_2
    L16_2 = L22_1
    L16_2 = L16_2 + 2
    L16_2 = A3_2 - L16_2
    L17_2 = L9_2
    L18_2 = "vertical"
    L19_2 = L10_2
    L20_2 = L15_2
    L21_2 = L16_2
    L17_2(L18_2, L19_2, L20_2, L21_2)
    L10_2 = L10_2 + 1
  end
end

L20_1.update_line_boxes = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.check_box_collection
  L4_2 = A1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_1.instance
  if L2_2 then
    L6_2 = A0_2
    L5_2 = A0_2.try_take_line
    L7_2 = A1_2
    L5_2(L6_2, L7_2)
  elseif L3_2 then
    L5_2 = "#67e600"
    L6_2 = TRSTR
    L6_2 = L6_2["season_battle.reward_taken"]
    L5_2 = L5_2 .. L6_2
    L7_2 = A0_2
    L6_2 = A0_2.show_popup
    L8_2 = A1_2.widget
    L9_2 = L5_2
    L6_2(L7_2, L8_2, L9_2)
  else
    L5_2 = L2_1.instance
    L5_2 = L5_2.model
    L5_2 = L5_2.bingo_combinations
    L7_2 = L5_2
    L6_2 = L5_2.get
    L8_2 = A1_2.line_id
    L6_2 = L6_2(L7_2, L8_2)
    if not L6_2 then
      return
    end
    L8_2 = L6_2
    L7_2 = L6_2.get_rewards
    L10_2 = L4_2
    L9_2 = L4_2.server_time
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
    if L7_2 then
      L8_2 = #L7_2
      if 0 < L8_2 then
        L8_2 = A0_2.reward_tooltip
        L9_2 = L8_2
        L8_2 = L8_2.show
        L10_2 = A1_2.widget
        L11_2 = L7_2
        L8_2(L9_2, L10_2, L11_2)
      end
    end
  end
end

L20_1.on_line_box_click = L26_1

function L26_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.line_id
  if not L4_2 then
    return
  end
  L4_2 = L2_1.instance
  L5_2 = false
  L6_2 = false
  L7_2 = L4_2.model
  L7_2 = L7_2.bingo_combinations
  L9_2 = L7_2
  L8_2 = L7_2.get
  L10_2 = A1_2.line_id
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A2_2
  L10_2 = A3_2
  if not L9_2 or not L10_2 then
    L11_2 = L4_2.model
    L11_2 = L11_2.actions
    L11_2 = L11_2.bingo_titans
    L12_2 = L11_2
    L11_2 = L11_2.check_for_bingo
    L13_2 = L4_2
    L11_2, L12_2 = L11_2(L12_2, L13_2)
    L10_2 = L12_2
    L9_2 = L11_2
  end
  L11_2 = ipairs
  L12_2 = L9_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L8_2.id
    L17_2 = L15_2.id
    if L16_2 == L17_2 then
      L5_2 = true
      break
    end
  end
  if not L5_2 then
    L11_2 = ipairs
    L12_2 = L10_2
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L16_2 = L8_2.id
      L17_2 = L15_2.id
      if L16_2 == L17_2 then
        L6_2 = true
        break
      end
    end
  end
  L11_2 = L5_2
  L12_2 = L6_2
  return L11_2, L12_2
end

L20_1.check_box_collection = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.grid_widgets
  L3_2 = L3_2[A2_2]
  if not L3_2 or not A1_2 then
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.fill_quest_info_panel
  L6_2 = A1_2
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
end

L20_1.item_click = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.grid_widgets
  L3_2 = L3_2[A2_2]
  if not L3_2 or not A1_2 then
    return
  end
  L5_2 = A1_2
  L4_2 = A1_2.get_model
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.try_take_quest
  L7_2 = L3_2
  L8_2 = L4_2
  L9_2 = A1_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L20_1.on_item_take_click = L26_1

function L26_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = L2_1.instance
  L6_2 = A2_2
  L5_2 = A2_2.get_info
  L8_2 = L4_2
  L7_2 = L4_2.server_time
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L6_2 = L8_1.take_bingo_quest
  L7_2 = {}
  L8_2 = L5_2.id
  L7_2.id = L8_2
  L6_2 = L6_2(L7_2)
  L8_2 = L4_2
  L7_2 = L4_2.execute_drop
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = {}
    L8_2.mechanics = "bingo_titans_complete"
    L9_2 = L5_2.id
    L8_2.k1 = L9_2
    L9_2 = L5_2.difficulty
    L8_2.k2 = L9_2
    L9_2 = L12_1.stat_rewards
    L10_2 = L6_2.rewards
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
    L9_2 = L6_2.bingo_titans_road_progress
    if L9_2 then
      L9_2 = L6_2.bingo_titans_road_progress
      if 0 < L9_2 then
        L10_2 = A0_2
        L9_2 = A0_2.show_progress_drop
        L11_2 = L6_2.bingo_titans_road_progress
        L12_2 = A1_2
        L9_2(L10_2, L11_2, L12_2)
      end
    end
    L9_2 = L7_1.drop_rewards
    L10_2 = A0_2.root
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = "rewards_container"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L7_2
    L9_2(L10_2, L11_2)
    L10_2 = L7_2
    L9_2 = L7_2.free
    L9_2(L10_2)
    L10_2 = A3_2
    L9_2 = A3_2.anim_update
    L11_2 = A1_2
    L9_2(L10_2, L11_2)
    L9_2 = A0_2._anim_thread
    if not L9_2 then
      L9_2 = Sandbox
      L9_2 = L9_2.LuaThread
      
      function L10_2()
        local L0_3, L1_3
        while true do
          L0_3 = A0_2.wait_quests
          if not (0 < L0_3) then
            break
          end
          L0_3 = coroutine
          L0_3 = L0_3.yield
          L1_3 = 0.2
          L0_3(L1_3)
        end
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.update_quest_grid
        L0_3(L1_3)
        A0_2._anim_thread = nil
      end
      
      L9_2 = L9_2(L10_2)
      A0_2._anim_thread = L9_2
      L9_2 = A0_2.thread
      L10_2 = L9_2
      L9_2 = L9_2.AddThread
      L11_2 = A0_2._anim_thread
      L9_2(L10_2, L11_2)
    end
    L10_2 = A0_2
    L9_2 = A0_2.setup_trophy_road_panel
    L9_2(L10_2)
  end
end

L20_1.try_take_quest = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.line_id
  L3_2 = A1_2.widget
  L4_2 = L2_1.instance
  L6_2 = A0_2
  L5_2 = A0_2.start_thread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L0_3 = L8_1.take_bingo_line
    L1_3 = {}
    L2_3 = L2_2
    L1_3.id = L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = L4_2
    L2_3 = L1_3
    L1_3 = L1_3.execute_drop
    L3_3 = L0_3
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = {}
    L2_3.mechanics = "bingo_titans_line"
    L3_3 = L12_1.stat_rewards
    L4_3 = L0_3.rewards
    L5_3 = L2_3
    L3_3(L4_3, L5_3)
    if L1_3 then
      L3_3 = A1_2
      L4_3 = L3_3
      L3_3 = L3_3.update_visuals
      L5_3 = true
      L6_3 = true
      L3_3(L4_3, L5_3, L6_3)
      L3_3 = ipairs
      L4_3 = L0_3.rewards
      L3_3, L4_3, L5_3 = L3_3(L4_3)
      for L6_3, L7_3 in L3_3, L4_3, L5_3 do
        L8_3 = {}
        L9_3 = L7_3.type
        L8_3.type = L9_3
        L9_3 = L7_3.id
        L8_3.id = L9_3
        L9_3 = L7_3.amount
        L8_3.amount = L9_3
        L9_3 = L7_3.type
        L8_3.drop_type = L9_3
        L9_3 = L15_1.extra_reward_type
        L9_3 = L9_3._tostring
        L10_3 = L7_3.type
        L9_3 = L9_3[L10_3]
        L8_3.string_type = L9_3
        L9_3 = L3_2
        L10_3 = L9_3
        L9_3 = L9_3.findWidget
        L11_3 = "reward_"
        L12_3 = L6_3
        L11_3 = L11_3 .. L12_3
        L9_3 = L9_3(L10_3, L11_3)
        L9_3.visible = true
        L9_3 = L14_1.fill_event_reward
        L10_3 = L3_2
        L11_3 = L10_3
        L10_3 = L10_3.findWidget
        L12_3 = "reward_"
        L13_3 = L6_3
        L12_3 = L12_3 .. L13_3
        L10_3 = L10_3(L11_3, L12_3)
        L11_3 = L8_3
        L12_3 = {}
        L12_3.is_mini_24 = true
        L9_3(L10_3, L11_3, L12_3)
        L9_3 = L7_1.drop_rewards_widget
        L10_3 = L3_2
        L11_3 = L10_3
        L10_3 = L10_3.findWidget
        L12_3 = "reward_"
        L13_3 = L6_3
        L12_3 = L12_3 .. L13_3
        L10_3 = L10_3(L11_3, L12_3)
        L11_3 = L1_3
        L9_3(L10_3, L11_3)
        L9_3 = L3_2
        L10_3 = L9_3
        L9_3 = L9_3.findWidget
        L11_3 = "reward_"
        L12_3 = L6_3
        L11_3 = L11_3 .. L12_3
        L9_3 = L9_3(L10_3, L11_3)
        L9_3.visible = false
      end
    end
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.fill_quest_data
    L3_3(L4_3)
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.update_quest_grid
    L5_3 = true
    L3_3(L4_3, L5_3)
  end
  
  L5_2(L6_2, L7_2)
end

L20_1.try_take_line = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.bingo_skip_label
  if L1_2 then
    L1_2 = A0_2.bingo_skip_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2._anim_thread
  if L1_2 then
    L1_2 = A0_2.thread
    if L1_2 then
      L1_2 = A0_2.thread
      L2_2 = L1_2
      L1_2 = L1_2.RemoveThread
      L3_2 = A0_2._anim_thread
      L1_2(L2_2, L3_2)
    end
    L1_2 = A0_2._anim_thread
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2._anim_thread = nil
  end
  L1_2 = A0_2.reward_tooltip
  if L1_2 then
    L1_2 = A0_2.reward_tooltip
    L2_2 = L1_2
    L1_2 = L1_2.hide
    L1_2(L2_2)
  end
  L1_2 = L20_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L20_1.on_close = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L20_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 - A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if L2_2 <= 0 then
    L2_2 = A0_2.time
    L2_2 = L2_2 + 1
    A0_2.time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_time
    L2_2(L3_2)
  end
  L2_2 = A0_2.need_close
  if L2_2 then
    L2_2 = A0_2._lock_close
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.close
      L2_2(L3_2)
    end
  end
end

L20_1.update = L26_1

function L26_1(A0_2)
  local L1_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.bingo_titans
  return L1_2
end

L20_1.get_model = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L2_2 = A0_2._action
  if L2_2 then
    L2_2 = A0_2._action
    L2_2 = L2_2.end_at
    if L2_2 then
      goto lbl_10
    end
  end
  L2_2 = 0
  ::lbl_10::
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L3_2 = L2_2 - L3_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "timer"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L9_1.timediff_tostring
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = L3_2 <= 0
  A0_2.need_close = L4_2
end

L20_1.update_time = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.drop_progress
  L6_2 = A2_2
  L5_2 = A2_2.findWidget
  L7_2 = "reward_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A1_2
  L7_2 = "bingo_progress"
  L8_2 = "#ca4afa"
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L20_1.show_progress_drop = L26_1

function L26_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = A1_2
  if not L5_2 then
    return
  end
  L6_2 = images
  L6_2 = L6_2.icons
  L6_2 = L6_2.currency
  L6_2 = L6_2[A3_2]
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "full_progress"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L9_2 = L7_2.absoluteLeft
  L10_2 = L7_2.width
  L10_2 = L10_2 * 0.5
  L9_2 = L9_2 + L10_2
  L10_2 = L7_2.absoluteTop
  L11_2 = L7_2.height
  L11_2 = L11_2 * 0.5
  L10_2 = L10_2 + L11_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = L7_1.absolute_center
  L10_2 = L5_2
  L9_2 = L9_2(L10_2)
  L10_2 = L3_1.create_fireworks
  L11_2 = {}
  L12_2 = {}
  L13_2 = L9_2[1]
  L14_2 = L9_2[2]
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L11_2.start_pos = L12_2
  L11_2.end_pos = L8_2
  L11_2.icon = L6_2
  L11_2.modal = A0_2
  L11_2.count = A2_2
  L11_2.skip_sound = true
  
  function L12_2()
    local L0_3, L1_3
  end
  
  L11_2.on_end = L12_2
  L12_2 = A4_2 or L12_2
  if not A4_2 then
    L12_2 = "#ca4afa"
  end
  L11_2.popup_colour = L12_2
  L10_2(L11_2)
end

L20_1.drop_progress = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L20_1.on_close_MouseButtonClick = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L4_1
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
  end
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L20_1.show_popup = L26_1

function L26_1(A0_2)
  local L1_2
  A0_2._lock_close = true
end

L20_1.lock = L26_1

function L26_1(A0_2)
  local L1_2
  A0_2._lock_close = nil
end

L20_1.unlock = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.lock
    L0_3(L1_3)
    L0_3 = require
    L1_3 = "window.choose_pass.choose_bingo_titans_pass"
    L0_3 = L0_3(L1_3)
    L0_3 = L0_3()
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.set_icons
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.fill_quest_data
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.update_quest_grid
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.unlock
    L1_3(L2_3)
  end
  
  L1_2(L2_2, L3_2)
end

L20_1.show_pass_window = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = require
    L1_3 = "window.actions.bingo_titans.bingo_chest_info_modal"
    L0_3 = L0_3(L1_3)
    L1_3 = L0_3
    L2_3 = A0_2._reskin
    L1_3 = L1_3(L2_3)
    L3_3 = L1_3
    L2_3 = L1_3.show
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.wait_close
    L2_3(L3_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.fill_quest_data
    L2_3(L3_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.update_quest_grid
    L2_3(L3_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.set_icons
    L2_3(L3_3)
  end
  
  L1_2(L2_2, L3_2)
end

L20_1.show_chest_info_window = L26_1

function L26_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "rewards_container"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L7_1.drop_rewards
    L8_2 = L6_2
    L9_2 = A2_2
    L7_2(L8_2, L9_2)
  end
end

L20_1.drop_rewards = L26_1

function L26_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._animate_scroll_thread
  if not L1_2 then
    L1_2 = A0_2._on_execute_drop
    if not L1_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.bingo_titans
  L3_2 = L2_2
  L2_2 = L2_2.get_paid_reset_price
  L4_2 = L1_2
  L5_2 = L1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L0_3 = require
    L1_3 = "window.actions.bingo_titans.replace_quest_modal"
    L0_3 = L0_3(L1_3)
    L1_3 = L2_2
    L0_3 = L0_3(L1_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.bought
    if L1_3 then
      L1_3 = A0_2.picked_quest
      L1_3 = L1_3.item
      L2_3 = L1_3
      L1_3 = L1_3.get_model
      L1_3 = L1_3(L2_3)
      L2_3 = A0_2.picked_quest
      L2_3 = L2_3.id
      L4_3 = L1_3
      L3_3 = L1_3.get_info
      L5_3 = L1_2.exec_time
      L3_3 = L3_3(L4_3, L5_3)
      L4_3 = L8_1.replace_bingo_quest
      L5_3 = {}
      L6_3 = L3_3.id
      L5_3.old_quest_id = L6_3
      L4_3 = L4_3(L5_3)
      L5_3 = L1_2
      L6_3 = L5_3
      L5_3 = L5_3.execute
      L7_3 = L4_3
      L5_3 = L5_3(L6_3, L7_3)
      if L5_3 then
        L5_3 = A0_2
        L6_3 = L5_3
        L5_3 = L5_3.fill_quest_data
        L5_3(L6_3)
        L5_3 = pairs
        L6_3 = A0_2.items
        L5_3, L6_3, L7_3 = L5_3(L6_3)
        for L8_3, L9_3 in L5_3, L6_3, L7_3 do
          if L8_3 == L2_3 then
            L10_3 = A0_2.picked_quest
            L10_3.item = L9_3
          end
        end
        L5_3 = A0_2
        L6_3 = L5_3
        L5_3 = L5_3.update_quest_grid
        L5_3(L6_3)
      end
    end
  end
  
  L3_2(L4_2, L5_2)
end

L20_1.on_refresh_quest_click = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2._animate_road_thread
  if L1_2 then
    A0_2._animate_road_thread = nil
  end
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.bingo_titans
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "trophy_road_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "bingo_titans_progress"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = application
  L5_2 = L5_2.resources
  L6_2 = L5_2
  L5_2 = L5_2.GetDelayedImage
  L7_2 = "gamedata/art/bingo_titans/bingo_titans_progress.nxi"
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.image = L5_2
  L5_2 = L1_2
  L4_2 = L1_2.is_active
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L3_2.visible = true
    L5_2 = L1_2
    L4_2 = L1_2.get_trophy_next_reward
    L6_2 = L2_2
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L7_2 = L1_2
      L6_2 = L1_2.get_current_progress
      L6_2 = L6_2(L7_2)
      L7_2 = L5_2 or L7_2
      if not L5_2 then
        L7_2 = 0
      end
      L8_2 = L4_2.progress_target
      L10_2 = A0_2
      L9_2 = A0_2.fill_trophy_progress
      L11_2 = L6_2
      L12_2 = L7_2
      L13_2 = L8_2
      L9_2(L10_2, L11_2, L12_2, L13_2)
      L10_2 = L3_2
      L9_2 = L3_2.findWidget
      L11_2 = "red_dot"
      L9_2 = L9_2(L10_2, L11_2)
      L11_2 = L1_2
      L10_2 = L1_2.has_avail_trophy_reward
      L12_2 = L2_2
      L10_2 = L10_2(L11_2, L12_2)
      L9_2.visible = L10_2
      L9_2 = {}
      L9_2.progress = L6_2
      L9_2.start = L7_2
      L9_2.finish = L8_2
      A0_2.trophy_road_cache = L9_2
    end
  else
    L3_2.visible = false
  end
end

L20_1.setup_trophy_road_panel = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.lock
    L0_3(L1_3)
    L0_3 = require
    L1_3 = "window.actions.bingo_titans.trophy_road_modal"
    L0_3 = L0_3(L1_3)
    L0_3 = L0_3()
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.setup_trophy_road_panel
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.set_icons
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.fill_quest_data
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.update_quest_grid
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.unlock
    L1_3(L2_3)
  end
  
  L2_2(L3_2, L4_2)
end

L20_1.on_trophy_road_panel_MouseButtonClick = L26_1

function L26_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A3_2 - A2_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "full_progress"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.progressRange = L4_2
  L6_2 = A1_2 - A2_2
  L5_2.progressPosition = L6_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "progress_label"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = math
  L7_2 = L7_2.ceil
  L8_2 = A1_2
  L7_2 = L7_2(L8_2)
  L8_2 = "/"
  L9_2 = A3_2
  L7_2 = L7_2 .. L8_2 .. L9_2
  L6_2.caption = L7_2
end

L20_1.fill_trophy_progress = L26_1
return L20_1
