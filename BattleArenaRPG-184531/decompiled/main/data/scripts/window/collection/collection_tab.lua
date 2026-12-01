local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.animation"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.commands"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.notification_popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.anim.money_get"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.season_battle.reward_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.anim.money_get"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = require
L15_1 = "ui.tab_page_base"
L14_1, L15_1 = L14_1(L15_1)
L13_1 = L13_1(L14_1, L15_1)
L13_1.name = "collection"

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/collection/collection_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
end

L13_1._init = L14_1

function L14_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "window_content"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L1_2 = A0_2.window
  L1_2 = L1_2.thread
  A0_2.thread = L1_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2, L4_2, L5_2, L6_2, L7_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  L1_2 = A0_2.root
  L2_2 = A0_2.container
  L2_2 = L2_2.size
  L1_2.size = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.scroll = L1_2
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.collection
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.current_season
  A0_2.season = L2_2
  L2_2 = L11_1
  L3_2 = A0_2.root
  L4_2 = "collection"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.sb_popup = L2_2
  L2_2 = L9_1
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/common/baloon_title.layout"
  L6_2 = ""
  L7_2 = A0_2.root
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L4_2 = {}
  L4_2.resizable = true
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.popup = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
end

L13_1.on_show = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = A0_2.items
  L1_2 = #L1_2
  return L1_2
end

L13_1.getItemsCount = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.items
  L3_2 = A1_2 + 1
  L2_2 = L2_2[L3_2]
  return L2_2
end

L13_1.getItemData = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/collection/collection_cell.layout"
  L6_2 = ""
  L7_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  if not L3_2 then
    L4_2 = nil
    return L4_2
  end
  L4_2 = L3_2[1]
  return L4_2
end

L13_1.createWidget = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "rewards"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L4_2 = L4_2["collection.rewards"]
  L3_2.caption = L4_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "title"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L5_2 = "collection."
  L6_2 = A2_2.id
  L7_2 = ".name"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2 = L4_2[L5_2]
  L3_2.caption = L4_2
  L3_2 = L2_1.collection_cards
  L3_2 = L3_2.by_collection_id
  L4_2 = A2_2.id
  L3_2 = L3_2[L4_2]
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "card_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L1_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.collection
  L6_2 = 0
  L8_2 = L4_2
  L7_2 = L4_2.destroyAllChilds
  L7_2(L8_2)
  L7_2 = ipairs
  L8_2 = L3_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = L5_2
    L12_2 = L5_2.is_new_collection_card
    L14_2 = L11_2.id
    L15_2 = 0
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = L1_1.instance
    L13_2 = L13_2.model
    L13_2 = L13_2.collection
    L14_2 = L13_2
    L13_2 = L13_2.get_card_count
    L15_2 = L11_2.id
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = MyGUI
    L14_2 = L14_2.LayoutManager
    L14_2 = L14_2.getInstancePtr
    L14_2 = L14_2()
    L15_2 = L14_2
    L14_2 = L14_2.loadLayout
    L16_2 = "ui/collection/collection_item.layout"
    L17_2 = ""
    L18_2 = L4_2
    L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    L14_2 = L14_2[1]
    L15_2 = {}
    L16_2 = L6_2
    L17_2 = 0
    L15_2[1] = L16_2
    L15_2[2] = L17_2
    L14_2.position = L15_2
    L16_2 = L14_2
    L15_2 = L14_2.findWidget
    L17_2 = "icon"
    L15_2 = L15_2(L16_2, L17_2)
    L17_2 = L14_2
    L16_2 = L14_2.findWidget
    L18_2 = "frame"
    L16_2 = L16_2(L17_2, L18_2)
    L18_2 = L14_2
    L17_2 = L14_2.findWidget
    L19_2 = "tag"
    L17_2 = L17_2(L18_2, L19_2)
    L19_2 = L14_2
    L18_2 = L14_2.findWidget
    L20_2 = "counter"
    L18_2 = L18_2(L19_2, L20_2)
    if 0 < L13_2 or L13_2 == 0 and not L12_2 then
      L19_2 = L6_1.get_collection_card_image
      L20_2 = L11_2.id
      L19_2 = L19_2(L20_2)
      L15_2.image = L19_2
      L19_2 = L6_1.get_collection_reskin_image
      L20_2 = "frame"
      L21_2 = A0_2.season
      L21_2 = L21_2.card_reskin
      L19_2 = L19_2(L20_2, L21_2)
      L16_2.image = L19_2
      L19_2 = "x"
      L20_2 = L13_2
      L19_2 = L19_2 .. L20_2
      L18_2.caption = L19_2
      L19_2 = 0 < L13_2
      L18_2.visible = L19_2
      if L13_2 == 0 then
        L19_2 = shaders
        L19_2 = L19_2.grayscaled
        L15_2.shader = L19_2
        L15_2.colour = "#555555"
        L19_2 = shaders
        L19_2 = L19_2.grayscaled
        L16_2.shader = L19_2
        L16_2.colour = "#555555"
      end
    else
      L19_2 = L6_1.get_collection_reskin_image
      L20_2 = "back"
      L21_2 = A0_2.season
      L21_2 = L21_2.card_reskin
      L19_2 = L19_2(L20_2, L21_2)
      L16_2.image = L19_2
      L19_2 = application
      L19_2 = L19_2.resources
      L20_2 = L19_2
      L19_2 = L19_2.GetDelayedImage
      L21_2 = "gamedata/art/collection/tags/"
      L22_2 = A2_2.tag
      L23_2 = ".nxi"
      L21_2 = L21_2 .. L22_2 .. L23_2
      L19_2 = L19_2(L20_2, L21_2)
      L17_2.image = L19_2
      L18_2.visible = false
    end
    L19_2 = L6_1.setup_button_click
    L20_2 = L14_2
    
    function L21_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2.popup
      L1_3 = L0_3
      L0_3 = L0_3.show_on_widget
      L2_3 = L14_2
      L3_3 = TRSTR
      L3_3 = L3_3["collection.card_find.hint"]
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L19_2(L20_2, L21_2)
    L19_2 = L6_2 + 45
    L6_2 = L19_2 + 15
  end
  L8_2 = A0_2
  L7_2 = A0_2.fill_chest
  L9_2 = A1_2
  L10_2 = A2_2.id
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = A0_2
  L7_2 = A0_2.fill_reward
  L9_2 = A1_2
  L10_2 = A2_2.id
  L7_2(L8_2, L9_2, L10_2)
end

L13_1.updateWidget = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = L1_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.collection
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "chest_scene"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = Sandbox
  L5_2 = L5_2.Container
  L5_2 = L5_2()
  L7_2 = L5_2
  L6_2 = L5_2.GetTransformModificator
  L6_2 = L6_2(L7_2)
  L7_2 = Sandbox
  L7_2 = L7_2.Vector2f
  L8_2 = L4_2.width
  L8_2 = L8_2 * 0.5
  L9_2 = L4_2.height
  L9_2 = L9_2 * 0.75
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.Translate = L7_2
  L7_2 = A0_2.season
  L7_2 = L7_2.chest_reskin
  if not L7_2 then
    L7_2 = "common"
  end
  L8_2 = L3_1.load_skeleton_animation
  L9_2 = {}
  L9_2.scale = 0.4
  L10_2 = "/images/animations/collection_chest_"
  L11_2 = L7_2
  L12_2 = ".nxa"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L9_2.skelet = L10_2
  L8_2 = L8_2(L9_2)
  L4_2.object = L5_2
  L10_2 = L5_2
  L9_2 = L5_2.AddObject
  L11_2 = L8_2.container
  L9_2(L10_2, L11_2)
  L9_2 = A0_2.thread
  L10_2 = L9_2
  L9_2 = L9_2.AddThread
  L11_2 = L8_2.controller
  L9_2(L10_2, L11_2)
  L9_2 = L8_2.controller
  L10_2 = L9_2
  L9_2 = L9_2.StartAnimation
  L12_2 = L3_2
  L11_2 = L3_2.is_ready
  L13_2 = A2_2
  L11_2 = L11_2(L12_2, L13_2)
  if L11_2 then
    L11_2 = "chest_ready"
    if L11_2 then
      goto lbl_53
    end
  end
  L11_2 = "static"
  ::lbl_53::
  L12_2 = 0
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = L6_1.setup_button_click
  L10_2 = L4_2
  
  function L11_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.click_chest_reward
    L2_3 = L4_2
    L3_3 = A2_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L9_2(L10_2, L11_2)
end

L13_1.fill_chest = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = L1_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.collection
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "reward_container"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L4_2
  L6_2 = L4_2.is_donate_taken
  L8_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L4_2
  L7_2 = L4_2.is_donate_reward_avail
  L9_2 = A2_2
  L10_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = {}
  L8_2.name = "/images/animations/legend_item_back.nxa"
  L8_2.scale = 0.4
  L8_2.need_pulse = L7_2
  L9_2 = not L7_2
  L8_2.no_bliss = L9_2
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "reward_animation"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.object = nil
  L10_2 = A0_2.window
  L10_2 = L10_2.add_anim
  L11_2 = L5_2
  L12_2 = L8_2
  L10_2(L11_2, L12_2)
  L11_2 = L4_2
  L10_2 = L4_2.get_collection_donate_reward
  L12_2 = L3_2
  L13_2 = A2_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  if not L10_2 then
    return
  end
  L11_2 = {}
  L12_2 = L4_1.drop_type
  L12_2 = L12_2._tostring
  L13_2 = L10_2.drop_type
  L12_2 = L12_2[L13_2]
  L11_2.type = L12_2
  L12_2 = L10_2.drop_type
  L11_2.drop_type = L12_2
  L12_2 = L10_2.reward_id
  L11_2.id = L12_2
  L12_2 = L10_2.reward_amount
  L11_2.amount = L12_2
  L12_2 = L10_2.reward_variants
  L11_2.variants = L12_2
  L12_2 = L10_2.reward_tag
  L11_2.tag = L12_2
  L13_2 = A1_2
  L12_2 = A1_2.findWidget
  L14_2 = "reward"
  L12_2 = L12_2(L13_2, L14_2)
  L14_2 = L12_2
  L13_2 = L12_2.destroyAllChilds
  L13_2(L14_2)
  L13_2 = L5_1.fill_collection_reward
  L14_2 = L12_2
  L15_2 = L11_2
  L16_2 = {}
  L16_2.disabled = L6_2
  L17_2 = A0_2.season
  L17_2 = L17_2.pass_reskin
  L16_2.reskin = L17_2
  L17_2 = A0_2.season
  L17_2 = L17_2.card_reskin
  L16_2.card_reskin = L17_2
  L16_2.is_donate = true
  L13_2 = L13_2(L14_2, L15_2, L16_2)
  if L13_2 then
    L15_2 = L13_2
    L14_2 = L13_2.findWidget
    L16_2 = "reward"
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = L6_1.setup_button_click
    L16_2 = L14_2
    
    function L17_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.click_donate_reward
      L2_3 = A1_2
      L3_3 = L14_2
      L4_3 = A2_2
      L5_3 = L11_2
      L0_3(L1_3, L2_3, L3_3, L4_3, L5_3)
    end
    
    L15_2(L16_2, L17_2)
  end
  L15_2 = A1_2
  L14_2 = A1_2.findWidget
  L16_2 = "notification"
  L14_2 = L14_2(L15_2, L16_2)
  if L14_2 then
    L16_2 = L4_2
    L15_2 = L4_2.is_donate_reward_avail
    L17_2 = A2_2
    L18_2 = L3_2
    L15_2 = L15_2(L16_2, L17_2, L18_2)
    if not L15_2 then
      L16_2 = L4_2
      L15_2 = L4_2.is_ready
      L17_2 = A2_2
      L15_2 = L15_2(L16_2, L17_2)
    end
    L14_2.visible = L15_2
  end
end

L13_1.fill_reward = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.collection
  L2_2 = L1_2
  L1_2 = L1_2.get_collections
  L3_2 = L1_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2, L4_2 = L3_2(L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2.items = L1_2
  L1_2 = A0_2.scroll
  L1_2.delegate = A0_2
end

L13_1.fill_data = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L13_1.on_show_modal = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.collection
  L3_2 = L2_2
  L2_2 = L2_2.has_collection_rewards
  L4_2 = L1_2
  return L2_2(L3_2, L4_2)
end

L13_1.get_need_notification = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L1_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.collection
  L5_2 = L3_2
  L4_2 = L3_2.is_ready
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = A0_2.locked
    if L4_2 then
      return
    end
    A0_2.locked = true
    L4_2 = A0_2.thread
    L5_2 = L4_2
    L4_2 = L4_2.AddThread
    
    function L6_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
      L0_3 = L8_1.collection_complete
      L1_3 = {}
      L2_3 = A2_2
      L1_3.collection_id = L2_3
      L0_3 = L0_3(L1_3)
      L1_3 = L1_1.instance
      L2_3 = L1_3
      L1_3 = L1_3.execute_drop
      L3_3 = L0_3
      L1_3 = L1_3(L2_3, L3_3)
      if L1_3 then
        L2_3 = application
        L2_3 = L2_3.stat
        L3_3 = L2_3
        L2_3 = L2_3.send_event
        L4_3 = "collection_complete"
        L5_3 = {}
        L6_3 = "collection"
        L7_3 = tostring
        L8_3 = A2_2
        L7_3 = L7_3(L8_3)
        L5_3.k1 = L7_3
        L5_3[1] = L6_3
        L2_3(L3_3, L4_3, L5_3)
        L2_3 = L0_3.chest
        L3_3 = L1_1.instance
        L4_3 = L3_3.model
        L4_3 = L4_3.user
        L4_3 = L4_3.pvp_arena
        L5_3 = L4_3
        L4_3 = L4_3.get_current_league_level
        L7_3 = L3_3
        L6_3 = L3_3.server_time
        L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3 = L6_3(L7_3)
        L4_3, L5_3 = L4_3(L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3)
        L6_3 = {}
        L6_3.mechanics = "collection_chest"
        L7_3 = L2_3.type
        L6_3.k1 = L7_3
        L6_3.k2 = L5_3
        L7_3 = L3_3.model
        L7_3 = L7_3.user
        L8_3 = L7_3
        L7_3 = L7_3.get_vip_level
        L7_3 = L7_3(L8_3)
        L6_3.k3 = L7_3
        L7_3 = L7_1.stat_rewards
        L8_3 = L0_3.rewards
        L9_3 = L6_3
        L10_3 = {}
        L10_3.mechanics = "collection_chest"
        L7_3(L8_3, L9_3, L10_3)
        L7_3 = {}
        L8_3 = A1_2.absolutePosition
        L8_3 = L8_3.left
        L9_3 = A1_2.width
        L9_3 = L9_3 / 2
        L8_3 = L8_3 + L9_3
        L9_3 = A1_2.absolutePosition
        L9_3 = L9_3.top
        L10_3 = A1_2.height
        L10_3 = L10_3 / 2
        L9_3 = L9_3 + L10_3
        L7_3[1] = L8_3
        L7_3[2] = L9_3
        L8_3 = require
        L9_3 = "window.collection.collection_chest_opening_modal"
        L8_3 = L8_3(L9_3)
        L9_3 = L8_3
        L10_3 = {}
        L11_3 = {}
        L12_3 = L2_3.type
        L11_3.type = L12_3
        L12_3 = L2_3.level
        L11_3.league = L12_3
        L11_3.chest_pos = L7_3
        L11_3.scale = 0.3
        L10_3[1] = L11_3
        L11_3 = {}
        L12_3 = L0_3.rewards
        L11_3[1] = L12_3
        L12_3 = L1_3
        L9_3 = L9_3(L10_3, L11_3, L12_3)
        L11_3 = L9_3
        L10_3 = L9_3.show
        L10_3(L11_3)
        L11_3 = L9_3
        L10_3 = L9_3.wait_close
        L10_3(L11_3)
        A0_2.locked = false
        L10_3 = A0_2
        L11_3 = L10_3
        L10_3 = L10_3.show_fly_popups
        L12_3 = {}
        L13_3 = "#eb9d0e+1"
        L14_3 = TRSTR
        L14_3 = L14_3["collection.progress_hint"]
        L13_3 = L13_3 .. L14_3
        L12_3[1] = L13_3
        L13_3 = A0_2.window
        L13_3 = L13_3.root
        L14_3 = L13_3
        L13_3 = L13_3.findWidget
        L15_3 = "progress"
        L13_3, L14_3, L15_3 = L13_3(L14_3, L15_3)
        L10_3(L11_3, L12_3, L13_3, L14_3, L15_3)
      end
      A0_2.locked = false
    end
    
    L4_2(L5_2, L6_2)
  else
    L4_2 = require
    L5_2 = "window.collection.collection_chest_info_modal"
    L4_2 = L4_2(L5_2)
    L4_2 = L4_2()
    L6_2 = L4_2
    L5_2 = L4_2.show
    L5_2(L6_2)
  end
end

L13_1.click_chest_reward = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L5_2 = L1_1.instance
  L7_2 = L5_2
  L6_2 = L5_2.server_time
  L6_2 = L6_2(L7_2)
  L7_2 = L5_2.model
  L7_2 = L7_2.collection
  L9_2 = L7_2
  L8_2 = L7_2.is_donate_reward_avail
  L10_2 = A3_2
  L11_2 = L6_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  if L8_2 then
    L8_2 = L8_1.collection_take_reward
    L9_2 = {}
    L9_2.collection_id = A3_2
    L8_2 = L8_2(L9_2)
    L10_2 = L5_2
    L9_2 = L5_2.execute_drop
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L10_2 = L5_2.model
      L10_2 = L10_2.user
      L10_2 = L10_2.pvp_arena
      L11_2 = L10_2
      L10_2 = L10_2.get_current_league_level
      L12_2 = L6_2
      L10_2, L11_2 = L10_2(L11_2, L12_2)
      L12_2 = {}
      L12_2.mechanics = "collection"
      L12_2.k2 = L11_2
      L13_2 = L5_2.model
      L13_2 = L13_2.user
      L14_2 = L13_2
      L13_2 = L13_2.get_vip_level
      L13_2 = L13_2(L14_2)
      L12_2.k3 = L13_2
      L13_2 = L7_1.stat_rewards
      L14_2 = L8_2.rewards
      L15_2 = L12_2
      L16_2 = {}
      L16_2.mechanics = "collection"
      L13_2(L14_2, L15_2, L16_2)
      L14_2 = L7_2
      L13_2 = L7_2.get_collection_donate_reward
      L15_2 = L6_2
      L16_2 = A3_2
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      L14_2 = L13_2.drop_type
      L15_2 = L4_1.drop_type
      L15_2 = L15_2.season_battle_progress
      if L14_2 == L15_2 then
        L15_2 = A0_2
        L14_2 = A0_2.drop_season_battle_progress
        L16_2 = A2_2
        L17_2 = L13_2.reward_amount
        L14_2(L15_2, L16_2, L17_2)
      else
        L14_2 = L13_2.drop_type
        L15_2 = L4_1.drop_type
        L15_2 = L15_2.legend_soul_stone
        if L14_2 == L15_2 then
          L14_2 = require
          L15_2 = "window.collection.collection_chest_opening_modal"
          L14_2 = L14_2(L15_2)
          L15_2 = L14_2
          L16_2 = {}
          L17_2 = {}
          L17_2.type = "legend"
          L17_2.scale = 0.3
          L16_2[1] = L17_2
          L17_2 = {}
          L18_2 = L8_2.rewards
          L17_2[1] = L18_2
          L18_2 = L9_2
          L15_2 = L15_2(L16_2, L17_2, L18_2)
          L17_2 = L15_2
          L16_2 = L15_2.show
          L16_2(L17_2)
        else
          L14_2 = L13_2.drop_type
          L15_2 = L4_1.drop_type
          L15_2 = L15_2.collection_item
          if L14_2 == L15_2 then
            L14_2 = require
            L15_2 = "window.collection.card_opening_modal"
            L14_2 = L14_2(L15_2)
            L15_2 = L14_2
            L16_2 = L8_2.rewards
            L17_2 = L9_2
            L15_2 = L15_2(L16_2, L17_2)
            L17_2 = L15_2
            L16_2 = L15_2.show
            L16_2(L17_2)
          else
            L14_2 = L13_2.drop_type
            L15_2 = L4_1.drop_type
            L15_2 = L15_2.rune_rnd
            if L14_2 == L15_2 then
              L14_2 = L8_2.drop_rune_rnd
              if L14_2 then
                L14_2 = L8_2.drop_rune_rnd
                L14_2 = #L14_2
                if 0 < L14_2 then
                  L14_2 = require
                  L15_2 = "window.rune.random_rune_modal"
                  L14_2 = L14_2(L15_2)
                  L15_2 = L14_2
                  L16_2 = L8_2.drop_rune_rnd
                  L17_2 = L9_2
                  L15_2 = L15_2(L16_2, L17_2)
                  L17_2 = L15_2
                  L16_2 = L15_2.show
                  L16_2(L17_2)
                end
              end
            else
              L14_2 = L6_1.drop_rewards
              L15_2 = A2_2
              L16_2 = L9_2
              L14_2(L15_2, L16_2)
            end
          end
        end
      end
      L15_2 = A0_2
      L14_2 = A0_2.fill_reward
      L16_2 = A1_2
      L17_2 = A3_2
      L14_2(L15_2, L16_2, L17_2)
    end
  else
    L9_2 = L7_2
    L8_2 = L7_2.has_donate_pass
    L10_2 = L6_2
    L8_2 = L8_2(L9_2, L10_2)
    if not L8_2 then
      L8_2 = require
      L9_2 = "window.choose_pass.choose_collection_pass_modal"
      L8_2 = L8_2(L9_2)
      L8_2 = L8_2()
      L10_2 = L8_2
      L9_2 = L8_2.show
      L9_2(L10_2)
    else
      L8_2 = nil
      L10_2 = L7_2
      L9_2 = L7_2.is_completed
      L11_2 = A3_2
      L9_2 = L9_2(L10_2, L11_2)
      if not L9_2 then
        L9_2 = TRSTR
        L8_2 = L9_2["collection.need_complete"]
      end
      L9_2 = A0_2.sb_popup
      L10_2 = L9_2
      L9_2 = L9_2.update_info
      L11_2 = L5_1.get_collection_reward_info
      L12_2 = A4_2
      L13_2 = L8_2
      L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L11_2(L12_2, L13_2)
      L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      L9_2 = A0_2.sb_popup
      L9_2 = L9_2.root
      L10_2 = L9_2
      L9_2 = L9_2.show_on_widget
      L11_2 = A2_2
      L9_2(L10_2, L11_2)
    end
  end
end

L13_1.click_donate_reward = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = nil
  L4_2 = nil
  L5_2 = require
  L6_2 = "ui.scene_manager"
  L5_2 = L5_2(L6_2)
  L6_2 = require
  L7_2 = "ui.drop_target"
  L6_2 = L6_2(L7_2)
  L7_2 = L5_2.current_scene
  L8_2 = L5_2.current_scene
  if L8_2 then
    L8_2 = L5_2.current_scene
    L8_2 = L8_2.gui
    if L8_2 then
      L8_2 = "drop_target_s_b"
      L9_2 = L5_2.current_scene
      L4_2 = L9_2[L8_2]
      if not L4_2 then
        L9_2 = L5_2.current_scene
        L9_2 = L9_2.gui
        L10_2 = L9_2
        L9_2 = L9_2.findWidget
        L11_2 = L8_2
        L9_2 = L9_2(L10_2, L11_2)
        if L9_2 then
          L10_2 = L6_2
          L11_2 = L9_2
          L10_2 = L10_2(L11_2)
          L4_2 = L10_2
          L10_2 = L5_2.current_scene
          L10_2[L8_2] = L4_2
          L10_2 = L5_2.current_scene
          L10_2 = L10_2._reset_on_discard
          L10_2[L8_2] = true
        end
      end
      L7_2 = L5_2.current_scene
    end
  end
  if not L4_2 then
    L8_2 = {}
    L9_2 = application
    L9_2 = L9_2.size
    L9_2 = L9_2.width
    L9_2 = L9_2 / 2
    L10_2 = application
    L10_2 = L10_2.size
    L10_2 = L10_2.height
    L10_2 = L10_2 + 50
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L3_2 = L8_2
  else
    L9_2 = L4_2
    L8_2 = L4_2.get_target_pos
    L8_2 = L8_2(L9_2)
    L3_2 = L8_2
    L9_2 = L4_2
    L8_2 = L4_2.start_drop
    L10_2 = L5_2.current_scene
    L8_2(L9_2, L10_2)
  end
  L8_2 = L10_1.create_fireworks
  L9_2 = {}
  L10_2 = L6_1.absolute_center
  L11_2 = A1_2
  L10_2 = L10_2(L11_2)
  L9_2.start_pos = L10_2
  L10_2 = images
  L10_2 = L10_2.icons
  L10_2 = L10_2.currency
  L10_2 = L10_2.season_progress
  L9_2.icon = L10_2
  L9_2.modal = L7_2
  L9_2.end_pos = L3_2
  L9_2.count = A2_2
  L9_2.skip_sound = true
  
  function L10_2()
    local L0_3, L1_3
    L0_3 = L4_2
    if L0_3 then
      L0_3 = L4_2
      L1_3 = L0_3
      L0_3 = L0_3.end_drop
      L0_3(L1_3)
    end
  end
  
  L9_2.on_end = L10_2
  L9_2.popup_colour = "#9999ff"
  L8_2(L9_2)
end

L13_1.drop_season_battle_progress = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = 0.5
  L4_2 = A0_2.window
  L5_2 = L4_2
  L4_2 = L4_2.get_effects_scene
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = A2_2.absolutePosition
  L6_2 = L6_2.left
  L7_2 = A2_2.size
  L7_2 = L7_2.width
  L7_2 = L7_2 / 2
  L6_2 = L6_2 + L7_2
  L7_2 = A2_2.absolutePosition
  L7_2 = L7_2.top
  L8_2 = A2_2.size
  L8_2 = L8_2.height
  L8_2 = L8_2 / 2
  L7_2 = L7_2 + L8_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = A0_2.thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L0_3 = ipairs
    L1_3 = A1_2
    L0_3, L1_3, L2_3 = L0_3(L1_3)
    for L3_3, L4_3 in L0_3, L1_3, L2_3 do
      L5_3 = L12_1.number_effect
      L6_3 = A0_2.thread
      L7_3 = L4_2
      L8_3 = nil
      L9_3 = L4_3
      L10_3 = L5_2
      L5_3(L6_3, L7_3, L8_3, L9_3, L10_3)
      L5_3 = L0_1.pause
      L6_3 = L3_2
      L5_3(L6_3)
    end
  end
  
  L6_2(L7_2, L8_2)
end

L13_1.show_fly_popups = L14_1
return L13_1
