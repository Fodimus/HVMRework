local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.scene_with_transition"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.resource_drop_label"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "map.dungeon_map"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.context"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.scene_manager"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.message_box"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.constants"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.drop_target"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.shop.shop_currency_modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.chest.coins_chests_modal"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "scenes.dungeon_battle_scene"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.dungeon.top_modal"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "utils.animation"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.dungeon.rewards_panel"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "client.utils"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "window.campaign.chest_opening_modal"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "utils.time"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "ui.actions"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "window.heroes_info.heroes_info_modal"
L22_1 = L22_1(L23_1)
L23_1 = require
L24_1 = "window.inventory.modal"
L23_1 = L23_1(L24_1)
L24_1 = require
L25_1 = "platform.social"
L24_1 = L24_1(L25_1)
L25_1 = L0_1.class
L26_1 = L1_1
L25_1 = L25_1(L26_1)
L25_1.name = "DungeonScene"
L25_1.is_static_scene = true
L26_1 = L14_1.stat_ressources
L25_1.stat_ressources = L26_1
L26_1 = L14_1.get_stat_data
L25_1.get_stat_data = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L25_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L2_2.name = "ui/dungeon/dungeon_scene.layout"
  L2_2.fullscreen = true
  L3_2 = {}
  L4_2 = {}
  L4_2.container = "_Main"
  L4_2.layout = "ui/common/scene_back_close.layout"
  L5_2 = {}
  L5_2.container = "_Main"
  L5_2.layout = "ui/common/scene_chat_heroes.layout"
  L6_2 = {}
  L6_2.container = "_Main"
  L6_2.layout = "ui/dungeon/dungeon_rewards_panel.layout"
  L7_2 = {}
  L7_2.container = "_Main"
  L7_2.layout = "ui/common/scene_hidden_collection_icon.layout"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L2_2.subitems = L3_2
  A0_2.layout = L2_2
  A0_2.time = 0
end

L25_1._init = L26_1

function L26_1(A0_2)
  local L1_2
  L1_2 = L4_1
  return L1_2()
end

L25_1.create_map = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "quests"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "drop_target_chat"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L25_1.hide_subitems_bnt = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L6_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.dungeon
  L4_2 = L2_2
  L3_2 = L2_2.get_level
  L3_2 = L3_2(L4_2)
  if A1_2 then
    L3_2 = L3_2 - 1
  end
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "level_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L5_2 = L5_2["dungeon.level"]
  L6_2 = " "
  L7_2 = L3_2
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2.caption = L5_2
end

L25_1.update_level = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L25_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2 or L2_2
  if A1_2 then
    L2_2 = A1_2.level_up
  end
  A0_2._level_up = L2_2
  L2_2 = L11_1
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "drop_target_heroes"
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2.drop_target_heroes = L2_2
  L2_2 = L11_1
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "drop_target_items"
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2.drop_target_items = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.hide_subitems_bnt
  L2_2(L3_2)
  if A1_2 then
    L2_2 = A1_2.map
    if L2_2 then
      goto lbl_33
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.create_map
  L2_2 = L2_2(L3_2)
  ::lbl_33::
  A0_2.map = L2_2
  L2_2 = A0_2.map
  L2_2.delegate = A0_2
  L2_2 = A0_2.map
  L3_2 = A0_2.root_container
  L2_2.root_container = L3_2
  L2_2 = A0_2.root_thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A0_2.map
  L4_2 = L4_2.thread
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.present
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L2_1.setup_mouse_handling
  L3_2 = A0_2.gui
  L4_2 = A0_2.map
  L2_2(L3_2, L4_2)
  L2_2 = L21_1.create_notification_helper
  L3_2 = A0_2.gui
  L4_2 = {}
  L5_2 = "heroes"
  L6_2 = "items"
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._btns_notification = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.setup_resources
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_level
  L4_2 = A0_2._level_up
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.create_rewards_panel
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_new
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_notification
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.do_map_anim
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_info_panel
  L2_2(L3_2)
end

L25_1.present = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root_thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_portal
    L0_3(L1_3)
  end
  
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._level_up
  if L1_2 then
    L1_2 = A0_2.root_thread
    L2_2 = L1_2
    L1_2 = L1_2.AddThread
    
    function L3_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_level
      L0_3(L1_3)
    end
    
    L1_2(L2_2, L3_2)
  end
end

L25_1.do_map_anim = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L3_1
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "add_dungeon_coins_label_button"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.dungeon_coins_label = L1_2
end

L25_1.setup_resources = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L25_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.update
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
    L2_2 = A0_2.update_new
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_notification
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_reset_timer
    L2_2(L3_2)
  end
  L2_2 = A0_2.rewards_panel
  if L2_2 then
    L2_2 = A0_2.rewards_panel
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L25_1.update = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._btns_notification
  if L1_2 then
    L1_2 = A0_2._btns_notification
    L2_2 = L1_2
    L1_2 = L1_2.setup
    L1_2(L2_2)
  end
end

L25_1.update_new = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "shop"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "notification"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.is_shop_updated
  L2_2 = L2_2(L3_2)
  L1_2.visible = L2_2
  L1_2 = A0_2._btns_notification
  if L1_2 then
    L1_2 = A0_2._btns_notification
    L2_2 = L1_2
    L1_2 = L1_2.on_update
    L1_2(L2_2)
  end
end

L25_1.update_notification = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L25_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_new
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_info_panel
  L2_2(L3_2)
end

L25_1.process_events = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L6_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L6_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.shop_dungeon
  L4_2 = L2_2
  L3_2 = L2_2.need_refresh
  L5_2 = L1_2
  return L3_2(L4_2, L5_2)
end

L25_1.is_shop_updated = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.dungeon_coins_label
  if L1_2 then
    L1_2 = A0_2.dungeon_coins_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.rewards_panel
  if L1_2 then
    L1_2 = A0_2.rewards_panel
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.discard
  L1_2(L2_2)
  L1_2 = L25_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L25_1.discard = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_add_dungeon_coins_MouseButtonClick
  L1_2(L2_2)
end

L25_1.on_add_dungeon_coins_label_button_MouseButtonClick = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = L13_1
  L2_2 = "dungeon_coins"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L25_1.on_add_dungeon_coins_MouseButtonClick = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L15_1
  L1_2 = L1_2()
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L25_1.on_top_MouseButtonClick = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L12_1
  L2_2 = "dungeon"
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L25_1.on_shop_MouseButtonClick = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._battle_start_thread
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.close_scene_to_main
  L1_2(L2_2)
end

L25_1.try_close_scene = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.try_close_scene
  L1_2(L2_2)
end

L25_1.on_close_MouseButtonClick = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.try_close_scene
  L1_2(L2_2)
end

L25_1.on_back_MouseButtonClick = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = L25_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.map
  if L1_2 then
    L1_2 = A0_2.map
    L2_2 = L1_2
    L1_2 = L1_2.on_resize
    L1_2(L2_2)
  end
end

L25_1.on_screen_resize = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._battle_start_thread
  if L1_2 then
    return
  end
  L1_2 = Sandbox
  L1_2 = L1_2.LuaThread
  
  function L2_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L0_3 = L6_1.instance
    L1_3 = require
    L2_3 = "window.dungeon.battle_start_dungeon_modal"
    L1_3 = L1_3(L2_3)
    L2_3 = L1_3
    L2_3 = L2_3()
    L4_3 = L2_3
    L3_3 = L2_3.show
    L3_3(L4_3)
    L4_3 = L2_3
    L3_3 = L2_3.wait_close
    L3_3(L4_3)
    L3_3 = L2_3.accepted
    if not L3_3 then
      A0_2._battle_start_thread = nil
      return
    end
    L3_3 = require
    L4_3 = "window.dungeon.select_attack_heroes_modal"
    L3_3 = L3_3(L4_3)
    L4_3 = L3_3
    L4_3 = L4_3()
    L6_3 = L4_3
    L5_3 = L4_3.show
    L5_3(L6_3)
    L6_3 = L4_3
    L5_3 = L4_3.wait_close
    L5_3(L6_3)
    L5_3 = L4_3.accepted
    if not L5_3 then
      A0_2._battle_start_thread = nil
      return
    end
    L6_3 = L4_3
    L5_3 = L4_3.get_selected_list
    L5_3 = L5_3(L6_3)
    L6_3 = {}
    L6_3.heroes = L5_3
    L7_3 = L5_1.start_dungeon_battle
    L8_3 = L6_3
    L7_3 = L7_3(L8_3)
    L9_3 = L0_3
    L8_3 = L0_3.execute
    L10_3 = L7_3
    L8_3 = L8_3(L9_3, L10_3)
    if L8_3 then
      L8_3 = L25_1.send_start_stat
      L9_3 = L7_3
      L8_3(L9_3)
      L8_3 = L4_3.auto_battle
      if L8_3 then
        L8_3 = A0_2
        L9_3 = L8_3
        L8_3 = L8_3.hide_info_panel
        L8_3(L9_3)
        L8_3 = A0_2.map
        L9_3 = L8_3
        L8_3 = L8_3.update_command
        L8_3(L9_3)
        L8_3 = A0_2.map
        L9_3 = L8_3
        L8_3 = L8_3.run_in_portal
        L8_3(L9_3)
        L8_3 = A0_2
        L9_3 = L8_3
        L8_3 = L8_3.play_auto_battle
        L10_3 = {}
        L10_3.heroes = L5_3
        L8_3(L9_3, L10_3)
      else
        L8_3 = L24_1.send_gameplay_event
        if L8_3 then
          L8_3 = L24_1.send_gameplay_event
          L9_3 = "start"
          L8_3(L9_3)
        end
        L8_3 = L7_1
        L9_3 = L8_3
        L8_3 = L8_3.present
        L10_3 = L14_1.name
        L11_3 = {}
        L11_3.heroes = L5_3
        L8_3(L9_3, L10_3, L11_3)
      end
    end
    A0_2._battle_start_thread = nil
  end
  
  L1_2 = L1_2(L2_2)
  A0_2._battle_start_thread = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  L3_2 = A0_2._battle_start_thread
  L1_2(L2_2, L3_2)
end

L25_1.on_portal_clicked = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  A0_2._play_auto_battle = true
  L2_2 = require
  L3_2 = "battle.dungeon_headless_battle"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.start
  L4_2(L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.process
  L4_2(L5_2)
  L4_2 = L3_2.model
  L5_2 = L4_2
  L4_2 = L4_2.get_log
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L5_2.log = L4_2
  L6_2 = L4_2.result
  L5_2.result_code = L6_2
  L6_2 = L5_1.set_dungeon_battle_result
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L7_2 = L8_1.show
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["guild_expedition.finishing"]
  L8_2.text = L9_2
  L7_2 = L7_2(L8_2)
  L8_2 = L6_1.instance
  L10_2 = L8_2
  L9_2 = L8_2.exec_drop_sync_command
  L11_2 = L6_2
  L9_2, L10_2 = L9_2(L10_2, L11_2)
  L12_2 = L7_2
  L11_2 = L7_2.close
  L11_2(L12_2)
  if not L9_2 then
    L11_2 = L9_1.show
    L12_2 = {}
    L13_2 = TRSTR
    L13_2 = L13_2.ERROR
    L12_2.title = L13_2
    L13_2 = TRSTR
    L13_2 = L13_2["server.report_error"]
    L12_2.text = L13_2
    L11_2(L12_2)
    return
  end
  L11_2 = L25_1.stat_ressources
  L12_2 = L9_2
  L11_2(L12_2)
  L11_2 = false
  L12_2 = ipairs
  L13_2 = L4_2.heroes
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = L16_2.is_dead
    if L17_2 == true then
      L11_2 = true
      break
    end
  end
  L12_2 = L4_2.result
  if L12_2 then
    L12_2 = L4_2.result
    L13_2 = L10_1.battle_result_code
    L13_2 = L13_2.win
    if L12_2 == L13_2 and not L11_2 then
      L12_2 = {}
      L13_2 = L9_2.get_locker
      if L13_2 then
        L14_2 = L9_2
        L13_2 = L9_2.get_locker
        L15_2 = "exp"
        L13_2 = L13_2(L14_2, L15_2)
      end
      L14_2 = L9_2.get_locker
      if L14_2 then
        L15_2 = L9_2
        L14_2 = L9_2.get_locker
        L16_2 = "dungeon_coins"
        L14_2 = L14_2(L15_2, L16_2)
      end
      L15_2 = L13_2 or L15_2
      if L13_2 then
        L16_2 = L13_2
        L15_2 = L13_2.get_diff
        L15_2 = L15_2(L16_2)
      end
      L16_2 = L14_2 or L16_2
      if L14_2 then
        L17_2 = L14_2
        L16_2 = L14_2.get_diff
        L16_2 = L16_2(L17_2)
      end
      L17_2 = {}
      L18_2 = 150
      L19_2 = application
      L19_2 = L19_2.size
      L19_2 = L19_2.height
      L19_2 = L19_2 / 2
      L17_2[1] = L18_2
      L17_2[2] = L19_2
      if L15_2 and 0 < L15_2 then
        L18_2 = table
        L18_2 = L18_2.insert
        L19_2 = L12_2
        L20_2 = {}
        L20_2.locker = L13_2
        L20_2.start_pos = L17_2
        L20_2.count = L15_2
        L18_2(L19_2, L20_2)
        L19_2 = L9_2
        L18_2 = L9_2.remove_locker
        L20_2 = L13_2
        L18_2(L19_2, L20_2)
      end
      if L16_2 and 0 < L16_2 then
        L18_2 = table
        L18_2 = L18_2.insert
        L19_2 = L12_2
        L20_2 = {}
        L20_2.locker = L14_2
        L20_2.start_pos = L17_2
        L20_2.count = L16_2
        L18_2(L19_2, L20_2)
        L19_2 = L9_2
        L18_2 = L9_2.remove_locker
        L20_2 = L14_2
        L18_2(L19_2, L20_2)
      end
      L18_2 = L7_1
      L19_2 = L18_2
      L18_2 = L18_2.present
      L20_2 = "DungeonRewardScene"
      L21_2 = {}
      L21_2.drop_resources = L12_2
      L18_2(L19_2, L20_2, L21_2)
  end
  else
    L12_2 = {}
    L12_2.log = L4_2
    L13_2 = {}
    L12_2.result = L13_2
    L13_2 = L12_2.result
    L14_2 = L4_2.result
    L13_2.code = L14_2
    L13_2 = {}
    L15_2 = L8_2
    L14_2 = L8_2.get_user_name
    L14_2 = L14_2(L15_2)
    L13_2.name = L14_2
    L14_2 = L8_2.model
    L14_2 = L14_2.user
    L14_2 = L14_2.team
    L14_2 = L14_2.level
    L13_2.team_level = L14_2
    L14_2 = L8_2.avatar
    L13_2.avatar = L14_2
    L14_2 = L8_2.model
    L14_2 = L14_2.user
    L14_2 = L14_2.stats
    L14_2 = L14_2.vip_level
    L13_2.vip_level = L14_2
    L15_2 = L8_2
    L14_2 = L8_2.get_guild_name
    L14_2 = L14_2(L15_2)
    L13_2.squad_name = L14_2
    L12_2.player_data = L13_2
    L13_2 = L12_2.player_data
    L14_2 = L4_2.heroes
    L13_2.units = L14_2
    L12_2.drop = L9_2
    L13_2 = L6_2.full_hp
    L12_2.full_hp = L13_2
    L13_2 = L6_2.old_hp
    L12_2.old_hp = L13_2
    L13_2 = L6_2.new_hp
    L12_2.new_hp = L13_2
    L13_2 = require
    L14_2 = "window.dungeon.battle_end_modal"
    L13_2 = L13_2(L14_2)
    L14_2 = L13_2
    L15_2 = L12_2
    L14_2 = L14_2(L15_2)
    L16_2 = L14_2
    L15_2 = L14_2.show
    L15_2(L16_2)
    L16_2 = L14_2
    L15_2 = L14_2.wait_close
    L15_2(L16_2)
    A0_2._play_auto_battle = nil
    L16_2 = L14_2
    L15_2 = L14_2.get_drop_resources
    L15_2 = L15_2(L16_2)
    L16_2 = L12_2.result
    L16_2 = L16_2.code
    if L16_2 then
      L16_2 = L12_2.result
      L16_2 = L16_2.code
      L17_2 = L10_1.battle_result_code
      L17_2 = L17_2.win
      if L16_2 == L17_2 then
        L16_2 = L7_1
        L17_2 = L16_2
        L16_2 = L16_2.present
        L18_2 = "DungeonRewardScene"
        L19_2 = {}
        L19_2.drop_resources = L15_2
        L16_2(L17_2, L18_2, L19_2)
    end
    else
      L16_2 = A0_2.map
      L17_2 = L16_2
      L16_2 = L16_2.update_command
      L16_2(L17_2)
      L17_2 = A0_2
      L16_2 = A0_2.setup_info_panel
      L16_2(L17_2)
      L16_2 = pairs
      L17_2 = L15_2
      L16_2, L17_2, L18_2 = L16_2(L17_2)
      for L19_2, L20_2 in L16_2, L17_2, L18_2 do
        L22_2 = A0_2
        L21_2 = A0_2.drop_resource
        L23_2 = L20_2
        L21_2(L22_2, L23_2)
      end
    end
  end
end

L25_1.play_auto_battle = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.show_portal
  L1_2(L2_2)
end

L25_1.show_portal = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L0_1.pause
  L2_2 = 0.5
  L1_2(L2_2)
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "level_panel"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.isTypeOf
    L4_2 = "AnimatedWidget"
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L2_2 = 1.3
      L3_2 = 0.4
      L4_2 = 0.2
      L5_2 = {}
      L6_2 = L1_2.width
      L6_2 = L6_2 / 2
      L7_2 = L1_2.height
      L7_2 = L7_2 / 2
      L5_2[1] = L6_2
      L5_2[2] = L7_2
      L1_2.Origin = L5_2
      L6_2 = L16_1.build_sequency
      L7_2 = {}
      L7_2.processor = nil
      L8_2 = {}
      L9_2 = {}
      L10_2 = {}
      L11_2 = Sandbox
      L11_2 = L11_2.ControllerScale
      L12_2 = L1_2.Transform
      L11_2 = L11_2(L12_2)
      L12_2 = L1_2.Transform
      L12_2 = L12_2.Scale
      L10_2.Begin = L12_2
      L10_2.End = L2_2
      L10_2[1] = L11_2
      L9_2[1] = L10_2
      L8_2.time = L3_2
      
      function L10_2()
        local L0_3, L1_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.update_level
        L0_3(L1_3)
      end
      
      L8_2.on_end = L10_2
      L8_2[1] = L9_2
      L9_2 = {}
      L10_2 = {}
      L11_2 = {}
      L12_2 = Sandbox
      L12_2 = L12_2.ControllerScale
      L13_2 = L1_2.Transform
      L12_2 = L12_2(L13_2)
      L11_2.Begin = L2_2
      L11_2.End = L2_2
      L11_2[1] = L12_2
      L10_2[1] = L11_2
      L9_2.time = L4_2
      L9_2[1] = L10_2
      L10_2 = {}
      L11_2 = {}
      L12_2 = {}
      L13_2 = Sandbox
      L13_2 = L13_2.ControllerScale
      L14_2 = L1_2.Transform
      L13_2 = L13_2(L14_2)
      L12_2.Begin = L2_2
      L14_2 = L1_2.Transform
      L14_2 = L14_2.Scale
      L12_2.End = L14_2
      L12_2[1] = L13_2
      L11_2[1] = L12_2
      L10_2.time = L3_2
      L10_2[1] = L11_2
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      L7_2[3] = L10_2
      L6_2 = L6_2(L7_2)
      L7_2 = L1_2.Thread
      L8_2 = L7_2
      L7_2 = L7_2.AddThread
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
      L8_2 = L6_2
      L7_2 = L6_2.Start
      L7_2(L8_2)
    end
  end
end

L25_1.show_level = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.args
  L1_2 = L1_2.heroes
  L2_2 = application
  L2_2 = L2_2.stat
  L3_2 = L2_2
  L2_2 = L2_2.send_event
  L4_2 = "battle_start"
  L5_2 = L0_1.merge
  L6_2 = L25_1.get_stat_data
  L6_2 = L6_2()
  L7_2 = {}
  L8_2 = #L1_2
  L7_2.count = L8_2
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2, L7_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L2_2 = A0_2.spent_energy
  if L2_2 then
    L2_2 = A0_2.spent_energy
    if 0 < L2_2 then
      L2_2 = application
      L2_2 = L2_2.stat
      L3_2 = L2_2
      L2_2 = L2_2.spent
      L4_2 = {}
      L4_2.currency = "energy"
      L5_2 = A0_2.spent_energy
      L4_2.amount = L5_2
      L4_2.mechanics = "dungeon"
      L5_2 = L6_1.instance
      L5_2 = L5_2.model
      L5_2 = L5_2.user
      L5_2 = L5_2.resources
      L5_2 = L5_2.energy
      L4_2.value = L5_2
      L2_2(L3_2, L4_2)
    end
  end
end

L25_1.send_start_stat = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "reward_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L17_1
  L3_2 = L1_2
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.rewards_panel = L2_2
  L2_2 = A0_2.root_thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A0_2.rewards_panel
  L4_2 = L4_2.thread
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.rewards_panel
  L3_2 = L2_2
  L2_2 = L2_2.setup
  L2_2(L3_2)
end

L25_1.create_rewards_panel = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = {}
  L4_2 = A2_2.level
  L3_2.reward = L4_2
  L4_2 = L5_1.dungeon_take_progress_reward
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = L6_1.instance
  L7_2 = L5_2
  L6_2 = L5_2.execute_drop
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L5_2.model
    L7_2 = L7_2.dungeon
    L9_2 = L7_2
    L8_2 = L7_2.get_level
    L8_2 = L8_2(L9_2)
    L9_2 = {}
    L10_2 = "dungeon"
    L9_2.k1 = L8_2
    L11_2 = A2_2.level
    L9_2.k2 = L11_2
    L9_2[1] = L10_2
    L10_2 = L18_1.stat_rewards
    L11_2 = L4_2.rewards
    L12_2 = L9_2
    L13_2 = {}
    L13_2.mechanics = "dungeon"
    L10_2(L11_2, L12_2, L13_2)
    L11_2 = A1_2
    L10_2 = A1_2.findWidget
    L12_2 = "reward"
    L10_2 = L10_2(L11_2, L12_2)
    L12_2 = L10_2
    L11_2 = L10_2.findWidget
    L13_2 = "reward_container"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L2_1.drop_rewards
    L13_2 = L11_2
    L14_2 = L6_2
    L12_2(L13_2, L14_2)
    L13_2 = A0_2
    L12_2 = A0_2.start_thread
    
    function L14_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
      L0_3 = ipairs
      L1_3 = L4_2.chests
      L0_3, L1_3, L2_3 = L0_3(L1_3)
      for L3_3, L4_3 in L0_3, L1_3, L2_3 do
        L5_3 = L4_3.rewards
        L6_3 = L6_2
        L7_3 = L6_3
        L6_3 = L6_3.extract
        L8_3 = L5_3
        L6_3 = L6_3(L7_3, L8_3)
        L7_3 = {}
        L8_3 = L11_2.absolutePosition
        L8_3 = L8_3.left
        L9_3 = L11_2.width
        L9_3 = L9_3 / 2
        L8_3 = L8_3 + L9_3
        L9_3 = L11_2.absolutePosition
        L9_3 = L9_3.top
        L10_3 = L11_2.height
        L10_3 = L10_3 / 2
        L9_3 = L9_3 + L10_3
        L7_3[1] = L8_3
        L7_3[2] = L9_3
        L8_3 = L19_1
        L9_3 = {}
        L10_3 = L4_3.type
        L9_3.type = L10_3
        L10_3 = L4_3.level
        L9_3.league = L10_3
        L9_3.chest_pos = L7_3
        L9_3.scale = 0.3
        L10_3 = {}
        L11_3 = L5_3
        L10_3[1] = L11_3
        L11_3 = L6_3
        L8_3 = L8_3(L9_3, L10_3, L11_3)
        L10_3 = L8_3
        L9_3 = L8_3.show
        L9_3(L10_3)
        L10_3 = L8_3
        L9_3 = L8_3.wait_close
        L9_3(L10_3)
      end
      L0_3 = A0_2.rewards_panel
      L1_3 = L0_3
      L0_3 = L0_3.update_panel
      L2_3 = A1_2
      L3_3 = A2_2
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L12_2(L13_2, L14_2)
  end
end

L25_1.take_progress_reward = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root_thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3
    L0_3 = L22_1
    L0_3 = L0_3()
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = A0_2.map
    L2_3 = L1_3
    L1_3 = L1_3.update_command
    L1_3(L2_3)
  end
  
  L1_2(L2_2, L3_2)
end

L25_1.on_heroes_MouseButtonClick = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = L23_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L25_1.on_items_MouseButtonClick = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.rewards_panel
  if L2_2 then
    L2_2 = A0_2.rewards_panel
    L3_2 = L2_2
    L2_2 = L2_2.on_reward_panel_click
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L25_1.on_reward_panel_MouseButtonClick = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "heroes_info_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L25_1.hide_info_panel = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2._play_auto_battle
  if L1_2 then
    return
  end
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "heroes_info_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L6_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.dungeon_heroes
  L4_2 = L3_2
  L3_2 = L3_2.all_died
  L3_2 = L3_2(L4_2)
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "bnt_battle"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L1_2
  L5_2 = L1_2.findWidget
  L7_2 = "bnt_update"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L1_2
  L6_2 = L1_2.findWidget
  L8_2 = "heroes_info_title"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "heroes_info_label"
  L7_2 = L7_2(L8_2, L9_2)
  A0_2.next_reset = nil
  if L3_2 then
    L1_2.visible = true
    L8_2 = TRSTR
    L8_2 = L8_2["dungeon.info.all_die.title"]
    L6_2.caption = L8_2
    L9_2 = L2_2
    L8_2 = L2_2.server_time
    L8_2 = L8_2(L9_2)
    L9_2 = L20_1.day_start_time
    L10_2 = L8_2 + 86400
    L9_2 = L9_2(L10_2)
    A0_2.next_reset = L9_2
    L11_2 = A0_2
    L10_2 = A0_2.update_reset_timer
    L10_2(L11_2)
    L5_2.visible = true
    L4_2.visible = false
    L11_2 = A0_2
    L10_2 = A0_2.setup_reset_bnt_caption
    L12_2 = L5_2
    L10_2(L11_2, L12_2)
  else
    L8_2 = nil
    L9_2 = L2_2.model
    L9_2 = L9_2.dungeon
    L11_2 = L9_2
    L10_2 = L9_2.get_saved_squad
    L10_2 = L10_2(L11_2)
    if not L10_2 then
      L10_2 = {}
    end
    L11_2 = #L10_2
    L12_2 = 1
    L13_2 = -1
    for L14_2 = L11_2, L12_2, L13_2 do
      L15_2 = L10_2[L14_2]
      L16_2 = L2_2.model
      L16_2 = L16_2.dungeon_heroes
      L16_2 = L16_2[L15_2]
      L17_2 = L16_2
      L16_2 = L16_2.dump
      L16_2 = L16_2(L17_2)
      L17_2 = L16_2.is_dead
      if not L17_2 then
        L8_2 = true
        break
      end
    end
    if not L8_2 then
      L1_2.visible = true
      L6_2.caption = ""
      L11_2 = TRSTR
      L11_2 = L11_2["dungeon.info.command_die.text"]
      L7_2.caption = L11_2
      L5_2.visible = false
      L4_2.visible = true
    else
      L1_2.visible = false
    end
  end
end

L25_1.setup_info_panel = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = L6_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_vip_level_settings
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.dungeon
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = L3_2.max_dungeon_restart
  L8_2 = L4_2
  L7_2 = L4_2.get_reset_cost
  L9_2 = L5_2
  L7_2, L8_2 = L7_2(L8_2, L9_2)
  L9_2 = L2_2.model
  L9_2 = L9_2.user
  L9_2 = L9_2.resources
  L9_2 = L9_2.gems
  L10_2 = ""
  A1_2.stateSelected = true
  if L6_2 <= L8_2 then
    A1_2.stateSelected = false
  end
  if L7_2 > L9_2 then
    L11_2 = L18_1.colors
    L10_2 = L11_2.insufficient
  end
  L11_2 = L0_1.format
  L12_2 = {}
  L13_2 = TRSTR
  L13_2 = L13_2["shop.refresh_for"]
  L14_2 = L10_2
  L15_2 = L7_2
  L14_2 = L14_2 .. L15_2
  L12_2.price = L14_2
  L14_2 = "#ffffff"
  L15_2 = TRSTR
  L15_2 = L15_2.icon_gems
  L14_2 = L14_2 .. L15_2
  L12_2.currency = L14_2
  L12_2[1] = L13_2
  L11_2 = L11_2(L12_2)
  A1_2.caption = L11_2
end

L25_1.setup_reset_bnt_caption = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.next_reset
  if L1_2 then
    L1_2 = L6_1.instance
    L2_2 = A0_2.gui
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "heroes_info_panel"
    L2_2 = L2_2(L3_2, L4_2)
    L4_2 = L2_2
    L3_2 = L2_2.findWidget
    L5_2 = "heroes_info_label"
    L3_2 = L3_2(L4_2, L5_2)
    L5_2 = L1_2
    L4_2 = L1_2.server_time
    L4_2 = L4_2(L5_2)
    L5_2 = L1_2.model
    L5_2 = L5_2.user
    L5_2 = L5_2.stats
    L5_2 = L5_2.tz
    if not L5_2 then
      L5_2 = 0
    end
    L6_2 = A0_2.next_reset
    L6_2 = L6_2 - L4_2
    L6_2 = L6_2 - L5_2
    if L6_2 < 0 then
      L6_2 = 0
    end
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["dungeon.update_after"]
    L10_2 = "#0FE7FF"
    L11_2 = L20_1.timediff_tostring
    L12_2 = L6_2
    L11_2 = L11_2(L12_2)
    L12_2 = "#FFFFFF"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L8_2.time = L10_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L8_2 = TRSTR
    L8_2 = L8_2["dungeon.info.all_die.text"]
    L9_2 = "\n"
    L10_2 = L7_2
    L8_2 = L8_2 .. L9_2 .. L10_2
    L3_2.caption = L8_2
  end
end

L25_1.update_reset_timer = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.on_portal_clicked
  L2_2(L3_2)
end

L25_1.on_bnt_battle_MouseButtonClick = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = L6_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_vip_level_settings
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.dungeon
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = L3_2.max_dungeon_restart
  L8_2 = L4_2
  L7_2 = L4_2.get_reset_cost
  L9_2 = L5_2
  L7_2, L8_2 = L7_2(L8_2, L9_2)
  L9_2 = L2_2.model
  L9_2 = L9_2.user
  L9_2 = L9_2.resources
  L9_2 = L9_2.gems
  if not L7_2 then
    L10_2 = log
    L10_2 = L10_2.error
    L11_2 = "["
    L12_2 = A0_2.name
    L13_2 = "] not found price for try restart"
    L11_2 = L11_2 .. L12_2 .. L13_2
    L10_2(L11_2)
    return
  end
  if L7_2 > L9_2 then
    L10_2 = L21_1.need_more_gems
    L11_2 = {}
    L11_2.cost = L7_2
    
    function L12_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.setup_reset_bnt_caption
      L2_3 = A1_2
      L0_3(L1_3, L2_3)
    end
    
    L11_2.wait_callback = L12_2
    L10_2(L11_2)
    return
  elseif L6_2 <= L8_2 then
    L10_2 = require
    L11_2 = "window.dungeon.reset_window"
    L10_2 = L10_2(L11_2)
    L11_2 = L10_2.get_vip_level
    L12_2 = L8_2
    L11_2 = L11_2(L12_2)
    if L11_2 then
      L12_2 = L21_1.need_vip_level
      L13_2 = {}
      L14_2 = L0_1.format
      L15_2 = {}
      L16_2 = TRSTR
      L16_2 = L16_2["dungeon.alert.update_need_vip_level_format"]
      L15_2.level = L11_2
      L15_2[1] = L16_2
      L14_2 = L14_2(L15_2)
      L13_2.text = L14_2
      
      function L14_2()
        local L0_3, L1_3, L2_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.setup_reset_bnt_caption
        L2_3 = A1_2
        L0_3(L1_3, L2_3)
      end
      
      L13_2.wait_callback = L14_2
      L12_2(L13_2)
    else
      L12_2 = L9_1.show
      L13_2 = {}
      L14_2 = TRSTR
      L14_2 = L14_2["vip.no_more_attempts"]
      L13_2.text = L14_2
      L12_2(L13_2)
    end
    return
  else
    L10_2 = L5_1.reset_cooldown
    L11_2 = {}
    L11_2.type = "restart"
    L11_2.category = "dungeon"
    L10_2 = L10_2(L11_2)
    L11_2 = L6_1.instance
    L12_2 = L11_2
    L11_2 = L11_2.execute
    L13_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L11_2 = application
      L11_2 = L11_2.stat
      L12_2 = L11_2
      L11_2 = L11_2.spent
      L13_2 = {}
      L14_2 = L10_1.currency
      L14_2 = L14_2._tostring
      L15_2 = L10_2.currency
      L14_2 = L14_2[L15_2]
      L13_2.currency = L14_2
      L14_2 = L10_2.spent_currency
      L13_2.amount = L14_2
      L14_2 = {}
      L15_2 = "dungeon_restart"
      L14_2[1] = L15_2
      L13_2.mechanics = L14_2
      L14_2 = L6_1.instance
      L14_2 = L14_2.model
      L14_2 = L14_2.user
      L14_2 = L14_2.resources
      L15_2 = L10_1.currency
      L15_2 = L15_2._tostring
      L16_2 = L10_2.currency
      L15_2 = L15_2[L16_2]
      L14_2 = L14_2[L15_2]
      L13_2.value = L14_2
      L11_2(L12_2, L13_2)
      L11_2 = A0_2.map
      L12_2 = L11_2
      L11_2 = L11_2.update_command
      L11_2(L12_2)
    end
  end
end

L25_1.on_bnt_update_MouseButtonClick = L26_1
return L25_1
