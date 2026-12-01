local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.time"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "map.spaceport_map"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.context"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.spaceport"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.message_box"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.scene_with_transition"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.scene_manager"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.utils"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.resource_drop_label"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.resource_label"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.anim.chest"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.actions"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "ui.notification_popup"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "window.spaceport.spaceport_level_modal"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "window.spaceport.spaceport_start_battle_modal"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "window.heroes_info.heroes_info_modal"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "window.spaceport.hero_choose_spaceport_modal"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "window.shop.shop_currency_modal"
L22_1 = L22_1(L23_1)
L23_1 = require
L24_1 = "window.rules_modal"
L23_1 = L23_1(L24_1)
L24_1 = require
L25_1 = "scenes.spaceport_battle_scene"
L24_1 = L24_1(L25_1)
L25_1 = require
L26_1 = "window.guild.guild_modal"
L25_1 = L25_1(L26_1)
L26_1 = require
L27_1 = "window.inventory.modal"
L26_1 = L26_1(L27_1)
L27_1 = require
L28_1 = "window.quests.quests_modal"
L27_1 = L27_1(L28_1)
L28_1 = require
L29_1 = "window.chest.coins_chests_modal"
L28_1 = L28_1(L29_1)
L29_1 = require
L30_1 = "window.spaceport.paid_reset_modal"
L29_1 = L29_1(L30_1)
L30_1 = require
L31_1 = "model.modifiers"
L30_1 = L30_1(L31_1)
L31_1 = require
L32_1 = "platform.social"
L31_1 = L31_1(L32_1)
L32_1 = L0_1.class
L33_1 = L9_1
L32_1 = L32_1(L33_1)
L32_1.name = "SpaceportScene"
L32_1.one_on_stack = true
L32_1.is_static_scene = true
L33_1 = 1
L34_1 = {}
L35_1 = "spaceport_addition_chance"
L34_1[1] = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L32_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerShader
  L2_2 = L2_2()
  A0_2.root_container = L2_2
  L2_2 = {}
  L2_2.name = "ui/spaceport/scene_gui.layout"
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
  L6_2.layout = "ui/common/scene_hidden_collection_icon.layout"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L2_2.subitems = L3_2
  A0_2.layout = L2_2
  L2_2 = {}
  L2_2.is_empty = true
  A0_2.scene_state = L2_2
  L2_2 = require
  L3_2 = "scenes.scene_popup"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.extend
  L3_2 = A0_2
  L4_2 = L32_1
  L2_2(L3_2, L4_2)
end

L32_1._init = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L6_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = pairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L2_2.model
    L9_2 = L9_2.actions
    L10_2 = L9_2
    L9_2 = L9_2.get
    L11_2 = L8_2
    L12_2 = L3_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = L9_2.active
    if L10_2 then
      L10_2 = "#FFFFFF+"
      L11_2 = L9_2.def
      L11_2 = L11_2.mul
      L10_2 = L10_2 .. L11_2
      L11_2 = true
      L12_2 = L9_2
      L13_2 = L10_2
      return L11_2, L12_2, L13_2
    end
  end
  L4_2 = false
  L5_2 = nil
  return L4_2, L5_2
end

L32_1.check_action_in_gui = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L32_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2._final_chest = nil
  L2_2 = L16_1.create_notification_helper
  L3_2 = A0_2.gui
  L4_2 = {}
  L5_2 = "heroes"
  L6_2 = "items"
  L7_2 = "chat"
  L8_2 = "quests"
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L4_2[4] = L8_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._btns_notification = L2_2
  L2_2 = L13_1
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "shop_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.spaceport_coins_label = L2_2
  L2_2 = L6_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.spaceport
  L3_2 = L2_2.level
  if L3_2 then
    L3_2 = L2_2.level
    if L3_2 ~= 0 then
      goto lbl_40
    end
  end
  L3_2 = A0_2.root_thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3
    L0_3 = A0_2.root_container
    L0_3.Shader = nil
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.create_and_load_map
    L0_3(L1_3)
  end
  
  L3_2(L4_2, L5_2)
  goto lbl_46
  ::lbl_40::
  L4_2 = A0_2
  L3_2 = A0_2.load_map
  L5_2 = nil
  L6_2 = true
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L2_2.level
  A0_2.level = L3_2
  ::lbl_46::
  A0_2.time = 0
  A0_2.spaceport_coins = nil
  L3_2 = L17_1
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
  L3_2 = L3_2(L4_2)
  A0_2.notification_popup = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.update_gui
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_new
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_chest
  L3_2(L4_2)
  L3_2 = A0_2.scene_state
  L3_2 = L3_2.is_empty
  if L3_2 then
    L3_2 = ui_event_sound
    L4_2 = "hydraulic_space_ship_hatch_04"
    L3_2(L4_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.process_battle_end_data
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.check_complete
  L3_2(L4_2)
  L3_2 = L6_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.set_user_profile_data
  L5_2 = "last_spaceport_view_time"
  L6_2 = L6_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.server_time
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L32_1.present = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if A1_2 then
    L2_2 = A1_2.chest
    if L2_2 then
      L2_2 = A0_2.map
      L3_2 = L2_2
      L2_2 = L2_2.get_chest
      L4_2 = A1_2.opponent_id
      L2_2 = L2_2(L3_2, L4_2)
      if L2_2 then
        L4_2 = L2_2
        L3_2 = L2_2.show_appearance
        L5_2 = {}
        
        function L6_2()
          local L0_3, L1_3
          L0_3 = L2_2
          A0_2.chest_appearance = L0_3
        end
        
        L5_2.on_start = L6_2
        L7_2 = A0_2
        L6_2 = A0_2.get_effects_scene
        L6_2 = L6_2(L7_2)
        L5_2.container = L6_2
        L6_2 = A1_2.chest
        L6_2 = L6_2.pos
        L5_2.pos = L6_2
        L6_2 = A1_2.chest
        L6_2 = L6_2.scale
        if not L6_2 then
          L6_2 = 0.4
        end
        L5_2.scale = L6_2
        
        function L6_2()
          local L0_3, L1_3
          A0_2.chest_appearance = nil
        end
        
        L5_2.on_end = L6_2
        L3_2(L4_2, L5_2)
      end
    end
  end
end

L32_1.process_battle_end_data = L35_1

function L35_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L1_2 = L1_2.spaceport
  L2_2 = L1_2
  L1_2 = L1_2.need_get_complete_reward
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = true
    return L1_2
  else
    L1_2 = L6_1.instance
    L1_2 = L1_2.model
    L1_2 = L1_2.user
    L1_2 = L1_2.spaceport
    L2_2 = L1_2
    L1_2 = L1_2.is_completed
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = A0_2.map
      L2_2 = L1_2
      L1_2 = L1_2.set_disabled
      L1_2(L2_2)
      L1_2 = A0_2.root_container
      L2_2 = shaders
      L2_2 = L2_2.grayscaled_s
      L1_2.Shader = L2_2
    end
  end
end

L32_1.check_complete = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.gui
  if not L1_2 then
    return
  end
  L1_2 = L6_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.spaceport
  L4_2 = L2_2
  L3_2 = L2_2.is_completed
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.can_not_fight_anymore
    L3_2 = L3_2(L4_2)
  end
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "reload"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2 = L5_2(L6_2)
  L7_2 = L2_2
  L6_2 = L2_2.get_lost_resets
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if 0 < L6_2 then
    if L3_2 then
      L8_2 = L4_2
      L7_2 = L4_2.changeWidgetSkin
      L9_2 = "nx_common_gold_button"
      L7_2(L8_2, L9_2)
    else
      L8_2 = L4_2
      L7_2 = L4_2.changeWidgetSkin
      L9_2 = "nx_common_green_button"
      L7_2(L8_2, L9_2)
    end
    L8_2 = L2_2
    L7_2 = L2_2.get_bonus_resets
    L7_2 = L7_2(L8_2)
    L8_2 = L6_2 - L7_2
    L9_2 = L30_1.has_modifier
    L10_2 = L1_2
    L11_2 = "spaceport_attempts"
    L12_2 = L5_2
    L9_2 = 0 < L7_2 or L9_2
    L10_2 = A0_2.gui
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = "tries_label"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L0_1.format
    L12_2 = {}
    if L9_2 then
      L13_2 = "#67EF54"
      L14_2 = TRSTR
      L14_2 = L14_2["spaceport.tries_left"]
      L13_2 = L13_2 .. L14_2
      if L13_2 then
        goto lbl_64
      end
    end
    L13_2 = TRSTR
    L13_2 = L13_2["spaceport.tries_left"]
    ::lbl_64::
    if 0 < L7_2 then
      L14_2 = L8_2
      L15_2 = "+"
      L16_2 = L7_2
      L14_2 = L14_2 .. L15_2 .. L16_2
      if L14_2 then
        goto lbl_73
      end
    end
    L14_2 = L6_2
    ::lbl_73::
    L12_2.count = L14_2
    L12_2[1] = L13_2
    L11_2 = L11_2(L12_2)
    L10_2.caption = L11_2
  else
    L8_2 = L4_2
    L7_2 = L4_2.changeWidgetSkin
    L9_2 = "nx_common_green_button"
    L7_2(L8_2, L9_2)
    L7_2 = L32_1
    L8_2 = L7_2
    L7_2 = L7_2.reload_caption
    L9_2 = A0_2.gui
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "tries_label"
    L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L9_2(L10_2, L11_2)
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  end
  L8_2 = A0_2
  L7_2 = A0_2.check_action_in_gui
  L9_2 = L34_1
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L10_2 = A0_2.gui
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = "notification_icon"
    L10_2 = L10_2(L11_2, L12_2)
    L10_2.visible = true
    L11_2 = L14_1
    L12_2 = A0_2.gui
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "notification_icon"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = A0_2
    L11_2 = L11_2(L12_2, L13_2)
    A0_2.notification_label = L11_2
    L11_2 = A0_2.notification_label
    L11_2.action = L8_2
    L11_2 = A0_2.notification_label
    L11_2 = L11_2._counter
    L12_2 = L11_2
    L11_2 = L11_2.set_caption
    L13_2 = L9_2
    L11_2(L12_2, L13_2)
  else
    L10_2 = A0_2.gui
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = "notification_icon"
    L10_2 = L10_2(L11_2, L12_2)
    L10_2.visible = false
  end
  L10_2 = TRSTR
  L10_2 = L10_2["spaceport.restart"]
  L4_2.caption = L10_2
end

L32_1.update_gui = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L6_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L6_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.spaceport
  L5_2 = L3_2
  L4_2 = L3_2.get_reload_timeout
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["spaceport.free_in_time"]
  L8_2 = L1_1.timediff_tostring
  L9_2 = L4_2
  L8_2 = L8_2(L9_2)
  L6_2.time = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  A1_2.caption = L5_2
end

L32_1.reload_caption = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L6_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L6_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.shop_spaceport
  L4_2 = L2_2
  L3_2 = L2_2.need_refresh
  L5_2 = L1_2
  return L3_2(L4_2, L5_2)
end

L32_1.is_shop_updated = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._btns_notification
  L2_2 = L1_2
  L1_2 = L1_2.setup
  L1_2(L2_2)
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
end

L32_1.update_new = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L32_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.map
  if L2_2 then
    L2_2 = A0_2.map
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  if 1 < L2_2 then
    L2_2 = L2_2 - 1
    L3_2 = A0_2._btns_notification
    L4_2 = L3_2
    L3_2 = L3_2.on_update
    L3_2(L4_2)
    L3_2 = A0_2.gui
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "shop"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "notification"
    L3_2 = L3_2(L4_2, L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.is_shop_updated
    L4_2 = L4_2(L5_2)
    L3_2.visible = L4_2
    L4_2 = A0_2
    L3_2 = A0_2.update_gui
    L3_2(L4_2)
  end
  A0_2.time = L2_2
end

L32_1.update = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L32_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_new
  L2_2(L3_2)
end

L32_1.process_events = L35_1

function L35_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2.root_container
  L4_2 = L3_2
  L3_2 = L3_2.Clear
  L3_2(L4_2)
  L3_2 = {}
  L4_2 = L6_1.instance
  L5_2 = L4_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.spaceport
  L6_2 = L4_2.model
  L6_2 = L6_2.spaceport_map
  L7_2 = L6_2
  L6_2 = L6_2.get_grid
  L6_2 = L6_2(L7_2)
  L3_2.grid = L6_2
  L6_2 = L5_2.level
  L3_2.level = L6_2
  L6_2 = L4_1.spaceport_levels
  L6_2 = L6_2.by_id
  L7_2 = L3_2.level
  L6_2 = L6_2[L7_2]
  L7_2 = L6_2.map_size
  L3_2.x_size = L7_2
  L8_2 = L3_1.spaceport_map_height
  L3_2.y_size = L8_2
  L3_2.width = L7_2
  L8_2 = L3_1.spaceport_map_height
  L3_2.height = L8_2
  L8_2 = L4_2.model
  L8_2 = L8_2.user
  L8_2 = L8_2.spaceport
  L8_2 = L8_2.map_offset
  if not L8_2 then
    L8_2 = 0
  end
  L3_2.x_offset = L8_2
  L8_2 = {}
  L3_2.opponents = L8_2
  L8_2 = ipairs
  L9_2 = L6_2.opponents
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = L3_2.opponents
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
  end
  L8_2 = A0_2
  
  function L9_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3
    L3_3 = L4_2.model
    L3_3 = L3_3.spaceport_map
    L4_3 = L3_3
    L3_3 = L3_3.check_state
    L5_3 = A1_3
    L6_3 = A2_3
    return L3_3(L4_3, L5_3, L6_3)
  end
  
  L3_2.check_state = L9_2
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = A1_2
    if L2_3 then
      L2_3 = false
      return L2_3
    end
    L2_3 = L4_2.model
    L2_3 = L2_3.spaceport_map
    L3_3 = L2_3
    L2_3 = L2_3.opponent_available
    L4_3 = A1_3
    L5_3 = A0_3.grid
    return L2_3(L3_3, L4_3, L5_3)
  end
  
  L3_2.opponent_available = L9_2
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L2_3 = A1_2
    if L2_3 then
      return
    end
    L2_3 = L4_2.model
    L2_3 = L2_3.spaceport_map
    if not A1_3 then
      L3_3 = false
      return L3_3
    end
    L3_3 = L8_2.chest_appearance
    if L3_3 then
      L3_3 = false
      return L3_3
    end
    L3_3 = L8_2
    L4_3 = L3_3
    L3_3 = L3_3.check_complete
    L3_3 = L3_3(L4_3)
    if L3_3 then
      return
    end
    L3_3 = L4_2.model
    L3_3 = L3_3.user
    L3_3 = L3_3.spaceport
    L4_3 = L3_3
    L3_3 = L3_3.is_completed
    L3_3 = L3_3(L4_3)
    if L3_3 then
      L3_3 = L8_2
      L4_3 = L3_3
      L3_3 = L3_3.can_free_restart
      L3_3 = L3_3(L4_3)
      if L3_3 then
        L3_3 = L8_1.show
        L4_3 = {}
        L5_3 = TRSTR
        L5_3 = L5_3["spaceport.completed_caption"]
        L4_3.caption = L5_3
        L5_3 = TRSTR
        L5_3 = L5_3["spaceport.completed_restart"]
        L4_3.text = L5_3
        L5_3 = {}
        L6_3 = TRSTR
        L6_3 = L6_3["spaceport.restart"]
        L5_3.text = L6_3
        
        function L6_3()
          local L0_4, L1_4
          L0_4 = L8_2
          L1_4 = L0_4
          L0_4 = L0_4.on_reload_MouseButtonClick
          L0_4(L1_4)
        end
        
        L5_3.on = L6_3
        L4_3.ok = L5_3
        L5_3 = {}
        L6_3 = TRSTR
        L6_3 = L6_3.CANCEL
        L5_3.text = L6_3
        L4_3.cancel = L5_3
        L3_3(L4_3)
      else
        L3_3 = L8_1.show
        L4_3 = {}
        L4_3.caption = ""
        L5_3 = TRSTR
        L5_3 = L5_3["spaceport.completed_caption"]
        L4_3.text = L5_3
        L3_3(L4_3)
      end
      return
    end
    if A1_3 == 0 then
      L3_3 = L8_2.map
      L4_3 = L3_3
      L3_3 = L3_3.set_keep_selection
      L5_3 = true
      L3_3(L4_3, L5_3)
      L3_3 = L5_2
      L4_3 = L3_3
      L3_3 = L3_3.get_conquered_count
      L3_3, L4_3 = L3_3(L4_3)
      L5_3 = L8_1.show
      L6_3 = {}
      L6_3.caption = ""
      L7_3 = L0_1.format
      L8_3 = {}
      L9_3 = TRSTR
      L9_3 = L9_3["spaceport.progress_format"]
      L8_3.stages = L4_3
      L8_3.current = L3_3
      L8_3[1] = L9_3
      L7_3 = L7_3(L8_3)
      L6_3.text = L7_3
      
      function L7_3()
        local L0_4, L1_4, L2_4
        L0_4 = L8_2.map
        L1_4 = L0_4
        L0_4 = L0_4.set_keep_selection
        L2_4 = false
        L0_4(L1_4, L2_4)
      end
      
      L6_3.on_close = L7_3
      L5_3(L6_3)
    end
    L4_3 = L2_3
    L3_3 = L2_3.check_state
    L5_3 = A1_3
    L6_3 = L3_1.hex_state
    L6_3 = L6_3.reward_ready
    L3_3 = L3_3(L4_3, L5_3, L6_3)
    if L3_3 then
      L3_3 = L8_2
      L4_3 = L3_3
      L3_3 = L3_3.start_open_chest
      L5_3 = A1_3
      L3_3(L4_3, L5_3)
      L3_3 = true
      return L3_3
    end
    L4_3 = A0_3
    L3_3 = A0_3.opponent_available
    L5_3 = A1_3
    L3_3 = L3_3(L4_3, L5_3)
    if not L3_3 then
      L3_3 = L8_2.map
      L4_3 = L3_3
      L3_3 = L3_3.set_keep_selection
      L5_3 = true
      L3_3(L4_3, L5_3)
      L3_3 = L8_1.show
      L4_3 = {}
      L4_3.caption = ""
      L5_3 = TRSTR
      L5_3 = L5_3["spaceport.opponent_not_available"]
      L4_3.text = L5_3
      
      function L5_3()
        local L0_4, L1_4, L2_4
        L0_4 = L8_2.map
        L1_4 = L0_4
        L0_4 = L0_4.set_keep_selection
        L2_4 = false
        L0_4(L1_4, L2_4)
      end
      
      L4_3.on_close = L5_3
      L3_3(L4_3)
      L3_3 = false
      return L3_3
    end
    L4_3 = L2_3
    L3_3 = L2_3.check_state
    L5_3 = A1_3
    L6_3 = L3_1.hex_state
    L6_3 = L6_3.not_conquered
    L3_3 = L3_3(L4_3, L5_3, L6_3)
    if L3_3 then
      L3_3 = L8_2
      L4_3 = L3_3
      L3_3 = L3_3.start_fight
      L5_3 = A1_3
      L3_3(L4_3, L5_3)
    end
  end
  
  L3_2.on_select_opponent = L9_2
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = L4_2.model
    L2_3 = L2_3.spaceport_map
    L3_3 = L2_3
    L2_3 = L2_3.get_cells
    L4_3 = A1_3
    return L2_3(L3_3, L4_3)
  end
  
  L3_2.get_cells = L9_2
  
  function L9_2(A0_3)
    local L1_3
    L1_3 = L8_2.chest_appearance
    L1_3 = not L1_3
    return L1_3
  end
  
  L3_2.allow_manual_scroll = L9_2
  L9_2 = false
  L10_2 = A0_2.map
  if not L10_2 then
    L10_2 = L5_1
    L11_2 = L3_2
    L10_2 = L10_2(L11_2)
    A0_2.map = L10_2
    L9_2 = true
    L10_2 = L3_2.grid
    L11_2 = L10_2
    L10_2 = L10_2.dump
    L10_2(L11_2)
  end
  L10_2 = A0_2.map
  L11_2 = A0_2.root_container
  L10_2.root_container = L11_2
  A0_2._map_delegate = L3_2
  L10_2 = A0_2.map
  L11_2 = L10_2
  L10_2 = L10_2.present
  L12_2 = A0_2.root_container
  L10_2(L11_2, L12_2)
  if L9_2 then
    L10_2 = A0_2.map
    L11_2 = L10_2
    L10_2 = L10_2.load
    L10_2(L11_2)
  else
    L10_2 = A0_2.map
    L11_2 = L10_2
    L10_2 = L10_2.update_delegate
    L12_2 = L3_2
    L13_2 = A2_2
    L10_2(L11_2, L12_2, L13_2)
  end
  L10_2 = L12_1.setup_mouse_handling
  L11_2 = A0_2.gui
  L12_2 = A0_2.map
  L10_2(L11_2, L12_2)
end

L32_1.load_map = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.level
  if not L1_2 then
    L1_2 = L33_1
  end
  A0_2.level = L1_2
  L2_2 = L2_1.generate_spaceport_map
  L3_2 = {}
  L3_2.level = L1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L6_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.execute
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = A0_2.map
    if L3_2 then
      L3_2 = A0_2.map
      L4_2 = L3_2
      L3_2 = L3_2.destroy
      L3_2(L4_2)
      A0_2.map = nil
    end
    L4_2 = A0_2
    L3_2 = A0_2.load_map
    L5_2 = true
    L3_2(L4_2, L5_2)
    L3_2 = L11_1.show
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2["spaceport.scan"]
    L4_2.text = L5_2
    L3_2 = L3_2(L4_2)
    L4_2 = L7_1.preload_opponents
    L5_2 = L6_1.instance
    L4_2(L5_2)
    L5_2 = L3_2
    L4_2 = L3_2.close
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.load_map
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.update_gui
    L4_2(L5_2)
    L4_2 = A0_2.map
    L5_2 = L4_2
    L4_2 = L4_2.highligt_zone
    L6_2 = 0
    L4_2(L5_2, L6_2)
    while true do
      L4_2 = A0_2.map
      L5_2 = L4_2
      L4_2 = L4_2.show_opp_zone
      L4_2 = L4_2(L5_2)
      if not L4_2 then
        break
      end
    end
    L5_2 = A0_2
    L4_2 = A0_2.update_gui
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.update_chest
    L4_2(L5_2)
  end
end

L32_1.create_and_load_map = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L6_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L6_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.spaceport
  L4_2 = L2_2
  L3_2 = L2_2.get_lost_resets
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = 0 < L3_2
  return L4_2
end

L32_1.can_free_restart = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = 1
  L3_2 = A1_2._map_delegate
  L3_2 = L3_2.opponents
  L3_2 = #L3_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L6_1.instance
    L6_2 = L6_2.model
    L6_2 = L6_2.spaceport_map
    L7_2 = L6_2
    L6_2 = L6_2.check_state
    L8_2 = L5_2
    L9_2 = L3_1.hex_state
    L9_2 = L9_2.reward_ready
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    if L6_2 then
      L6_2 = true
      return L6_2
    end
  end
end

L32_1.check_reward_ready = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L6_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L6_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.spaceport
  L4_2 = L2_2
  L3_2 = L2_2.get_lost_resets
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 <= 0 then
    L4_2 = L6_1.instance
    L4_2 = L4_2.model
    L4_2 = L4_2.user
    L5_2 = L4_2
    L4_2 = L4_2.get_vip_level_settings
    L4_2 = L4_2(L5_2)
    L5_2 = L4_2.max_spaceport_refreshes
    if L5_2 == 0 then
      L5_2 = ipairs
      L6_2 = L4_1.vip_levels
      L6_2 = L6_2.by_level_sorted
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = L9_2.max_spaceport_refreshes
        if 0 < L10_2 then
          L10_2 = L9_2.level
          level = L10_2
          break
        end
      end
      L5_2 = level
      if L5_2 then
        L5_2 = L16_1.need_vip_level
        L6_2 = {}
        L7_2 = L0_1.format
        L8_2 = {}
        L9_2 = TRSTR
        L9_2 = L9_2["chest_info.NOT_ENOUGH_VIP_format"]
        L10_2 = level
        L8_2.level = L10_2
        L8_2[1] = L9_2
        L7_2 = L7_2(L8_2)
        L6_2.text = L7_2
        L5_2(L6_2)
      end
    else
      L5_2 = L29_1
      L5_2 = L5_2()
      L6_2 = L5_2
      L5_2 = L5_2.show
      L5_2(L6_2)
    end
    return
  end
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "chest_cell"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.selected
  if not L5_2 then
    L5_2 = L32_1
    L6_2 = L5_2
    L5_2 = L5_2.check_reward_ready
    L7_2 = A0_2
    L5_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      goto lbl_84
    end
  end
  L5_2 = L8_1.show
  L6_2 = {}
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["spaceport.alert.get_rewards"]
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L6_2.text = L7_2
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2.YES
  L7_2.text = L8_2
  L6_2.ok = L7_2
  L5_2(L6_2)
  goto lbl_88
  ::lbl_84::
  L5_2 = A0_2.root_thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L18_1
    L0_3 = L0_3()
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.accepted
    if not L1_3 then
      return
    end
    L2_3 = L0_3
    L1_3 = L0_3.wait_close_animation
    L1_3(L2_3)
    L1_3 = nil
    
    function L2_3()
      local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4, L6_4
      L0_4 = A0_2._transition_origin
      L1_4 = A0_2
      L2_4 = L1_4
      L1_4 = L1_4.show_transition
      L3_4 = application
      L3_4 = L3_4.app
      L4_4 = L3_4
      L3_4 = L3_4.RenderScreen
      L3_4 = L3_4(L4_4)
      L4_4 = {}
      L5_4 = application
      L5_4 = L5_4.size
      L5_4 = L5_4.width
      L5_4 = L5_4 / 2
      L6_4 = application
      L6_4 = L6_4.size
      L6_4 = L6_4.height
      L6_4 = L6_4 / 2
      L4_4[1] = L5_4
      L4_4[2] = L6_4
      L1_4(L2_4, L3_4, L4_4)
      A0_2._transition_origin = L0_4
      L1_4 = L6_1.instance
      L2_4 = L1_4
      L1_4 = L1_4.execute
      L3_4 = L1_3
      L1_4 = L1_4(L2_4, L3_4)
      if L1_4 then
        L1_4 = A0_2.gui
        L2_4 = L1_4
        L1_4 = L1_4.findWidget
        L3_4 = "chest_cell"
        L1_4 = L1_4(L2_4, L3_4)
        L1_4.visible = false
        L1_4 = L0_3.level
        A0_2.level = L1_4
        L1_4 = A0_2.root_container
        L1_4.Shader = nil
        L1_4 = A0_2
        L2_4 = L1_4
        L1_4 = L1_4.create_and_load_map
        L1_4(L2_4)
      end
    end
    
    L3_3 = L2_1.reset_cooldown
    L4_3 = {}
    L4_3.type = "restart"
    L4_3.category = "spaceport"
    L3_3 = L3_3(L4_3)
    L1_3 = L3_3
    L3_3 = L2_3
    L3_3()
  end
  
  L5_2(L6_2, L7_2)
  ::lbl_88::
end

L32_1.on_reload_MouseButtonClick = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.set_keep_selection
  L4_2 = true
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3
    L0_3 = L11_1.show
    L1_3 = {}
    L2_3 = TRSTR
    L2_3 = L2_3["arena.search"]
    L1_3.text = L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = L6_1.instance
    L1_3 = L1_3.model
    L1_3 = L1_3.user
    L1_3 = L1_3.spaceport
    L2_3 = L4_1.spaceport_levels
    L2_3 = L2_3.by_id
    L3_3 = L1_3.level
    L2_3 = L2_3[L3_3]
    L3_3 = {}
    L4_3 = A1_2
    L3_3.opponent_idx = L4_3
    L4_3 = L7_1.get_opponent
    L5_3 = L6_1.instance
    L6_3 = A1_2
    L7_3 = L1_3.level
    L4_3, L5_3 = L4_3(L5_3, L6_3, L7_3)
    L7_3 = L0_3
    L6_3 = L0_3.close
    L6_3(L7_3)
    if L4_3 then
      L6_3 = A1_2
      L7_3 = L2_3.opponents
      L7_3 = #L7_3
      L3_3.opponent = L5_3
      L3_3.opponent_position = L6_3
      L3_3.opponent_count = L7_3
      L8_3 = true
      while L8_3 do
        L8_3 = false
        L9_3 = L19_1
        L10_3 = L3_3
        L9_3 = L9_3(L10_3)
        L11_3 = L9_3
        L10_3 = L9_3.show
        L10_3(L11_3)
        L11_3 = L9_3
        L10_3 = L9_3.wait_close
        L10_3(L11_3)
        L10_3 = L9_3.accepted
        if L10_3 then
          L10_3 = L21_1
          L11_3 = {}
          L12_3 = L9_3.enemies
          L11_3.enemies = L12_3
          L11_3.opponent_position = L6_3
          L11_3.opponent_count = L7_3
          L10_3 = L10_3(L11_3)
          L12_3 = L10_3
          L11_3 = L10_3.show
          L11_3(L12_3)
          L12_3 = L10_3
          L11_3 = L10_3.wait_close
          L11_3(L12_3)
          L11_3 = L10_3.accepted
          if L11_3 then
            L12_3 = L10_3
            L11_3 = L10_3.get_selected_list
            L11_3 = L11_3(L12_3)
            L12_3 = L2_1.start_spaceport_battle
            L13_3 = {}
            L13_3.heroes = L11_3
            L14_3 = A1_2
            L13_3.opponent_idx = L14_3
            L12_3 = L12_3(L13_3)
            L13_3 = L6_1.instance
            L14_3 = L13_3
            L13_3 = L13_3.execute
            L15_3 = L12_3
            L13_3 = L13_3(L14_3, L15_3)
            if L13_3 then
              L13_3 = L24_1.send_start_stat
              L14_3 = L12_3
              L13_3(L14_3)
              L13_3 = L10_3.auto_battle
              if L13_3 then
                L13_3 = A0_2
                L14_3 = L13_3
                L13_3 = L13_3.play_auto_battle
                L15_3 = {}
                L16_3 = A1_2
                L15_3.opponent_id = L16_3
                L15_3.heroes = L11_3
                L16_3 = L9_3.enemies
                L15_3.enemies = L16_3
                L13_3(L14_3, L15_3)
              else
                L13_3 = L31_1.send_gameplay_event
                if L13_3 then
                  L13_3 = L31_1.send_gameplay_event
                  L14_3 = "start"
                  L13_3(L14_3)
                end
                L13_3 = A0_2.map
                L14_3 = L13_3
                L13_3 = L13_3.get_background
                L15_3 = A1_2
                L13_3 = L13_3(L14_3, L15_3)
                L14_3 = L10_1
                L15_3 = L14_3
                L14_3 = L14_3.present
                L16_3 = L24_1.name
                L17_3 = {}
                L18_3 = A1_2
                L17_3.opponent_id = L18_3
                L17_3.heroes = L11_3
                L18_3 = L9_3.enemies
                L17_3.enemies = L18_3
                L17_3.background = L13_3
                L14_3(L15_3, L16_3, L17_3)
                L14_3 = A0_2.map
                L15_3 = L14_3
                L14_3 = L14_3.set_keep_selection
                L16_3 = false
                L14_3(L15_3, L16_3)
              end
              return
            else
              L13_3 = log
              L13_3 = L13_3.info
              L14_3 = "failed start pvp battle"
              L13_3(L14_3)
            end
          else
            L11_3 = L10_3.back_pressed
            if L11_3 then
              L8_3 = true
            end
          end
        end
      end
    else
    end
    L6_3 = A0_2.map
    L7_3 = L6_3
    L6_3 = L6_3.set_keep_selection
    L8_3 = false
    L6_3(L7_3, L8_3)
  end
  
  L2_2(L3_2, L4_2)
end

L32_1.start_fight = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L23_1
  L2_2 = TRSTR
  L2_2 = L2_2["info.spaceport_header"]
  L3_2 = TRSTR
  L3_2 = L3_2["info.spaceport"]
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L32_1.on_info_MouseButtonClick = L35_1

function L35_1(A0_2)
  local L1_2, L2_2
  L1_2 = L20_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L32_1.on_heroes_MouseButtonClick = L35_1

function L35_1(A0_2)
  local L1_2, L2_2
  L1_2 = L26_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L32_1.on_items_MouseButtonClick = L35_1

function L35_1(A0_2)
  local L1_2, L2_2
  L1_2 = L27_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L32_1.on_quests_MouseButtonClick = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L22_1
  L2_2 = "spaceport"
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L32_1.on_shop_MouseButtonClick = L35_1

function L35_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close_scene_to_main
  L1_2(L2_2)
end

L32_1.on_close_MouseButtonClick = L35_1

function L35_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close_scene_to_main
  L1_2(L2_2)
end

L32_1.on_back_MouseButtonClick = L35_1

function L35_1(A0_2)
  local L1_2, L2_2
  L1_2 = L32_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.map
  if L1_2 then
    L1_2 = A0_2.map
    L2_2 = L1_2
    L1_2 = L1_2.on_screen_resize
    L1_2(L2_2)
  end
end

L32_1.on_screen_resize = L35_1

function L35_1(A0_2)
  local L1_2
  L1_2 = L25_1.check_and_show_window
  L1_2()
end

L32_1.on_chat_MouseButtonClick = L35_1

function L35_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L6_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.set_user_profile_data
  L3_2 = "last_spaceport_view_time"
  L4_2 = L6_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2, L5_2 = L4_2(L5_2)
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = A0_2.scene_state
  L1_2.is_empty = false
  L1_2 = A0_2.map
  if L1_2 then
    L1_2 = A0_2.map
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.spaceport_coins_label
  if L1_2 then
    L1_2 = A0_2.spaceport_coins_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L32_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L32_1.discard = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.get_chest
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.open_spaceport_chest
  L4_2 = {}
  L4_2.opponent_idx = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = L6_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.execute_drop
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L5_2 = L3_2.chest
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = L3_2.rewards
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = {}
    L13_2 = L11_2
    L12_2[1] = L13_2
    L6_2[L10_2] = L12_2
  end
  L7_2 = require
  L8_2 = "window.spaceport.spaceport_chest_opening_modal"
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2.send_stat
  L9_2 = L3_2
  L10_2 = "spaceport_chest"
  L8_2(L9_2, L10_2)
  L9_2 = A0_2
  L8_2 = A0_2.start_thread
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.get_absolute_position
    L0_3 = L0_3(L1_3)
    L1_3 = L7_2
    L2_3 = {}
    L3_3 = L5_2.type
    L2_3.type = L3_3
    L3_3 = L5_2.size
    L2_3.size = L3_3
    L3_3 = L5_2.league
    L2_3.league = L3_3
    L2_3.chest_pos = L0_3
    L3_3 = L2_2
    L4_3 = L3_3
    L3_3 = L3_3.get_scale
    L3_3 = L3_3(L4_3)
    L2_3.scale = L3_3
    L3_3 = L6_2
    L4_3 = L4_2
    L1_3 = L1_3(L2_3, L3_3, L4_3)
    L2_3 = L2_2
    L3_3 = L2_3
    L2_3 = L2_3.destroy
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.show
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.wait_close
    L2_3(L3_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.update_gui
    L2_3(L3_3)
    L2_3 = A0_2.map
    L3_3 = L2_3
    L2_3 = L2_3.update_delegate
    L4_3 = A0_2._map_delegate
    L2_3(L3_3, L4_3)
    L2_3 = A0_2.map
    L3_3 = L2_3
    L2_3 = L2_3.highligt_zone
    L4_3 = A1_2
    L2_3(L3_3, L4_3)
    while true do
      L2_3 = A0_2.map
      L3_3 = L2_3
      L2_3 = L2_3.show_opp_zone
      L2_3 = L2_3(L3_3)
      if not L2_3 then
        break
      end
    end
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.update_chest
    L2_3(L3_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.check_complete
    L2_3(L3_3)
  end
  
  L8_2(L9_2, L10_2)
end

L32_1.start_open_chest = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L2_1.open_spaceport_chest
  L2_2 = {}
  L2_2.opponent_idx = 0
  L1_2 = L1_2(L2_2)
  L2_2 = L6_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute_drop
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = L1_2.chest
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L1_2.rewards
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = {}
    L11_2 = L9_2
    L10_2[1] = L11_2
    L4_2[L8_2] = L10_2
  end
  L5_2 = require
  L6_2 = "window.spaceport.spaceport_chest_opening_modal"
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.send_stat
  L7_2 = L1_2
  L8_2 = "spaceport_chest"
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.root_thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = A0_2.gui
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "chest"
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = L0_3.absolutePosition
    L2_3 = {}
    L3_3 = L0_3.width
    L3_3 = L3_3 / 2
    L4_3 = L0_3.height
    L4_3 = L4_3 * 0.75
    L2_3[1] = L3_3
    L2_3[2] = L4_3
    L3_3 = {}
    L4_3 = L1_3.left
    L5_3 = L2_3[1]
    L4_3 = L4_3 + L5_3
    L5_3 = L1_3.top
    L6_3 = L2_3[2]
    L5_3 = L5_3 + L6_3
    L3_3[1] = L4_3
    L3_3[2] = L5_3
    L4_3 = L5_2
    L5_3 = {}
    L6_3 = L4_1.spaceport_levels
    L6_3 = L6_3.by_id
    L7_3 = A0_2.level
    L6_3 = L6_3[L7_3]
    L6_3 = L6_3.final_chest_type_name
    L5_3.type = L6_3
    L6_3 = L3_2.size
    L5_3.size = L6_3
    L6_3 = L3_2.league
    L5_3.league = L6_3
    L5_3.chest_pos = L3_3
    L5_3.scale = 0.6
    L6_3 = L4_2
    L7_3 = L2_2
    L4_3 = L4_3(L5_3, L6_3, L7_3)
    L6_3 = L4_3
    L5_3 = L4_3.show
    L5_3(L6_3)
    L6_3 = L4_3
    L5_3 = L4_3.wait_close
    L5_3(L6_3)
    L5_3 = L16_1.mark_positive_review_case
    L6_3 = "spaceport_open_final_chest"
    L5_3(L6_3)
    L5_3 = A0_2
    L6_3 = L5_3
    L5_3 = L5_3.check_complete
    L5_3(L6_3)
    L5_3 = A0_2
    L6_3 = L5_3
    L5_3 = L5_3.update_chest
    L5_3(L6_3)
  end
  
  L6_2(L7_2, L8_2)
end

L32_1.take_chest = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "chest_cell"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.selected
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.take_chest
    L2_2(L3_2)
  else
    L2_2 = A0_2.notification_popup
    L3_2 = L2_2
    L2_2 = L2_2.show_on_widget
    L4_2 = L1_2
    L5_2 = TRSTR
    L5_2 = L5_2["spaceport.star_chest_need_winner_popup"]
    L2_2(L3_2, L4_2, L5_2)
    return
  end
end

L32_1.on_chest_button_MouseButtonClick = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "chest_cell"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L6_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.spaceport
  L4_2 = L4_1.spaceport_levels
  L4_2 = L4_2.by_id
  L5_2 = L3_2.level
  L4_2 = L4_2[L5_2]
  L6_2 = L3_2
  L5_2 = L3_2.get_final_chest
  L8_2 = L2_2
  L7_2 = L2_2.server_time
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L6_2 = L3_2.level
  if L6_2 < 1 then
    L1_2.visible = false
    return
  end
  L8_2 = L3_2
  L7_2 = L3_2.is_completed
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L1_2.visible = false
    L1_2.selected = false
    return
  else
    L1_2.visible = true
  end
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "chest_name"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L10_2 = L10_2["spaceport.level_text"]
  L9_2.level = L6_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L7_2.caption = L8_2
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "chest"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L1_2
  L8_2 = L1_2.findWidget
  L10_2 = "progress"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2._final_chest
  if not L9_2 then
    L9_2 = L15_1
    L9_2 = L9_2()
    A0_2._final_chest = L9_2
    L9_2 = A0_2._final_chest
    L10_2 = L9_2
    L9_2 = L9_2.load
    L11_2 = {}
    L12_2 = assert
    L13_2 = L5_2.type
    L12_2 = L12_2(L13_2)
    L11_2.type = L12_2
    L11_2.widget = L7_2
    L11_2.shadow = true
    L12_2 = {}
    L13_2 = L7_2.width
    L13_2 = L13_2 / 2
    L14_2 = L7_2.height
    L14_2 = L14_2 - 10
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L11_2.pos = L12_2
    L11_2.scale = 0.35
    L9_2(L10_2, L11_2)
  end
  L10_2 = L3_2
  L9_2 = L3_2.get_conquered_count
  L9_2, L10_2 = L9_2(L10_2)
  if L10_2 <= L9_2 then
    L8_2.visible = false
    L11_2 = A0_2._final_chest
    L12_2 = L11_2
    L11_2 = L11_2.play
    L13_2 = "chest_ready"
    L14_2 = true
    L11_2(L12_2, L13_2, L14_2)
    L12_2 = L1_2
    L11_2 = L1_2.findWidget
    L13_2 = "text"
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.visible = false
    L12_2 = L1_2
    L11_2 = L1_2.findWidget
    L13_2 = "chest_name"
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.visible = false
    L12_2 = L1_2
    L11_2 = L1_2.findWidget
    L13_2 = "get_label"
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.visible = true
    L1_2.selected = true
  else
    L8_2.visible = true
    L8_2.progressRange = L10_2
    L8_2.progressPosition = L9_2
    L12_2 = L8_2
    L11_2 = L8_2.findWidget
    L13_2 = "label"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = tostring
    L13_2 = L9_2
    L12_2 = L12_2(L13_2)
    L13_2 = "/"
    L14_2 = tostring
    L15_2 = L10_2
    L14_2 = L14_2(L15_2)
    L12_2 = L12_2 .. L13_2 .. L14_2
    L11_2.caption = L12_2
    L12_2 = L1_2
    L11_2 = L1_2.findWidget
    L13_2 = "get_label"
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.visible = false
    L1_2.selected = false
    L11_2 = A0_2._final_chest
    L12_2 = L11_2
    L11_2 = L11_2.play
    L13_2 = "static"
    L14_2 = true
    L11_2(L12_2, L13_2, L14_2)
    L12_2 = L1_2
    L11_2 = L1_2.findWidget
    L13_2 = "chest_name"
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.visible = true
    L12_2 = L1_2
    L11_2 = L1_2.findWidget
    L13_2 = "text"
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.visible = true
    L12_2 = L1_2
    L11_2 = L1_2.findWidget
    L13_2 = "text"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L0_1.format
    L13_2 = {}
    L14_2 = TRSTR
    L14_2 = L14_2["spaceport.final_chest_info"]
    L13_2.total_stages = L10_2
    L13_2[1] = L14_2
    L12_2 = L12_2(L13_2)
    L11_2.caption = L12_2
    L1_2.selected = false
  end
end

L32_1.update_chest = L35_1

function L35_1(A0_2)
  local L1_2, L2_2
  L1_2 = L28_1
  L2_2 = "spaceport_coins"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L32_1.on_shop_panel_MouseButtonClick = L35_1

function L35_1(A0_2)
  local L1_2, L2_2
  L1_2 = L28_1
  L2_2 = "spaceport_coins"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L32_1.on_add_coins_button_MouseButtonClick = L35_1

function L35_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.is_visible
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = A0_2.notification_popup
      L2_2 = L1_2
      L1_2 = L1_2.hide
      L1_2(L2_2)
      L1_2 = true
      return L1_2
    end
  end
  L1_2 = L32_1.baseclass
  L1_2 = L1_2.on_back_pressed
  L2_2 = A0_2
  return L1_2(L2_2)
end

L32_1.on_back_pressed = L35_1

function L35_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.map
  if L1_2 then
    L1_2 = A0_2.map
    L2_2 = L1_2
    L1_2 = L1_2.destroy
    L1_2(L2_2)
    A0_2.map = nil
  end
  L1_2 = L32_1.baseclass
  L1_2 = L1_2.destroy
  L2_2 = A0_2
  L1_2(L2_2)
end

L32_1.destroy = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L2_2 = require
  L3_2 = "battle.spaceport_headless_battle"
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
  L4_2 = L6_1.instance
  L5_2 = A1_2.opponent_id
  L6_2 = "set_spaceport_battle_result"
  L7_2 = L3_2.model
  L8_2 = L7_2
  L7_2 = L7_2.get_log
  L7_2 = L7_2(L8_2)
  L8_2 = {}
  L8_2.log = L7_2
  L8_2.opponent_idx = L5_2
  L9_2 = L7_2.result
  L8_2.result_code = L9_2
  L9_2 = L2_1[L6_2]
  L10_2 = L8_2
  L9_2 = L9_2(L10_2)
  L11_2 = L4_2
  L10_2 = L4_2.execute_drop
  L12_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2)
  if not L10_2 then
    L11_2 = L7_2.info
    L12_2 = "failed "
    L13_2 = L6_2
    L12_2 = L12_2 .. L13_2
    L11_2(L12_2)
    return
  end
  L11_2 = {}
  A1_2 = L11_2
  A1_2.log = L7_2
  L11_2 = A1_2.log
  L12_2 = assert
  L13_2 = L3_2.model
  L13_2 = L13_2.start_heroes
  L12_2 = L12_2(L13_2)
  L11_2.start_heroes = L12_2
  L11_2 = A1_2.log
  L12_2 = assert
  L13_2 = L3_2.model
  L13_2 = L13_2.start_enemies
  L12_2 = L12_2(L13_2)
  L11_2.start_enemies = L12_2
  L11_2 = {}
  A1_2.result = L11_2
  L11_2 = A1_2.result
  L12_2 = L7_2.result
  L11_2.code = L12_2
  L11_2 = A1_2.result
  L12_2 = L3_2.model
  L13_2 = L12_2
  L12_2 = L12_2.get_stars
  L12_2 = L12_2(L13_2)
  L11_2.stars = L12_2
  L11_2 = {}
  L11_2.is_opponent = false
  L13_2 = L4_2
  L12_2 = L4_2.get_user_name
  L12_2 = L12_2(L13_2)
  L11_2.name = L12_2
  L12_2 = L4_2.model
  L12_2 = L12_2.user
  L12_2 = L12_2.team
  L12_2 = L12_2.level
  L11_2.team_level = L12_2
  L12_2 = L6_1.instance
  L12_2 = L12_2.avatar
  L11_2.avatar = L12_2
  L12_2 = L4_2.model
  L12_2 = L12_2.user
  L12_2 = L12_2.stats
  L12_2 = L12_2.vip_level
  L11_2.vip_level = L12_2
  L13_2 = L4_2
  L12_2 = L4_2.get_guild_name
  L12_2 = L12_2(L13_2)
  L11_2.squad_name = L12_2
  L13_2 = L3_2
  L12_2 = L3_2.get_player_units
  L12_2 = L12_2(L13_2)
  L11_2.units = L12_2
  A1_2.player_data = L11_2
  L12_2 = require
  L13_2 = "model.spaceport_class"
  L12_2 = L12_2(L13_2)
  L13_2 = L12_2.fill_opponent_info
  L14_2 = L4_2
  L15_2 = L5_2
  L13_2 = L13_2(L14_2, L15_2)
  L15_2 = L3_2
  L14_2 = L3_2.get_enemy_units
  L14_2 = L14_2(L15_2)
  L13_2.units = L14_2
  A1_2.opponent_data = L13_2
  A1_2.opponent_id = L5_2
  L14_2 = L6_1.instance
  L14_2 = L14_2.model
  L14_2 = L14_2.user
  L14_2 = L14_2.spaceport
  L15_2 = L14_2
  L14_2 = L14_2.get_chest
  L16_2 = L5_2
  L17_2 = L6_1.instance
  L18_2 = L17_2
  L17_2 = L17_2.server_time
  L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L17_2(L18_2)
  L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
  A1_2.chest = L14_2
  L14_2 = A0_2.map
  L15_2 = L14_2
  L14_2 = L14_2.get_background
  L16_2 = L5_2
  L14_2 = L14_2(L15_2, L16_2)
  A1_2.battle_bg = L14_2
  L14_2 = L30_1.has_modifier
  L15_2 = L6_1.instance
  L16_2 = "spaceport_exp"
  L17_2 = L6_1.instance
  L18_2 = L17_2
  L17_2 = L17_2.server_time
  L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L17_2(L18_2)
  L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
  A1_2.exp_modifiers = L14_2
  L14_2 = require
  L15_2 = "window.spaceport.spaceport_battle_end_modal"
  L14_2 = L14_2(L15_2)
  L15_2 = L14_2
  L16_2 = A1_2
  L17_2 = L10_2
  L15_2 = L15_2(L16_2, L17_2)
  L17_2 = L15_2
  L16_2 = L15_2.show
  L16_2(L17_2)
  L17_2 = L15_2
  L16_2 = L15_2.wait_close
  L16_2(L17_2)
  L17_2 = L15_2
  L16_2 = L15_2.get_drop_resources
  L16_2 = L16_2(L17_2)
  L17_2 = ipairs
  L18_2 = L16_2
  L17_2, L18_2, L19_2 = L17_2(L18_2)
  for L20_2, L21_2 in L17_2, L18_2, L19_2 do
    L23_2 = A0_2
    L22_2 = A0_2.drop_resource
    L24_2 = L21_2
    L22_2(L23_2, L24_2)
  end
  L17_2 = {}
  L18_2 = A0_2.map
  L19_2 = L18_2
  L18_2 = L18_2.set_keep_selection
  L20_2 = false
  L18_2(L19_2, L20_2)
  L18_2 = L7_2.result
  L19_2 = L3_1.battle_result_code
  L19_2 = L19_2.win
  if L18_2 == L19_2 then
    L17_2.opponent_id = L5_2
    L18_2 = L9_2.team_exp_reward
    if 0 < L18_2 then
      L18_2 = application
      L18_2 = L18_2.stat
      L19_2 = L18_2
      L18_2 = L18_2.receive
      L20_2 = {}
      L20_2.currency = "exp"
      L21_2 = L9_2.team_exp_reward
      if not L21_2 then
        L21_2 = 0
      end
      L20_2.amount = L21_2
      L21_2 = {}
      L21_2.mechanics = "spaceport"
      L22_2 = tostring
      L23_2 = L6_1.instance
      L23_2 = L23_2.model
      L23_2 = L23_2.user
      L23_2 = L23_2.spaceport
      L23_2 = L23_2.level
      L22_2 = L22_2(L23_2)
      L21_2.k1 = L22_2
      L20_2.mechanics = L21_2
      L18_2(L19_2, L20_2)
    end
    L19_2 = L15_2
    L18_2 = L15_2.get_chest
    L18_2 = L18_2(L19_2)
    L17_2.chest = L18_2
  end
  L18_2 = A0_2.map
  L19_2 = L18_2
  L18_2 = L18_2.update_delegate
  L20_2 = A0_2._map_delegate
  L21_2 = false
  L18_2(L19_2, L20_2, L21_2)
  L19_2 = A0_2
  L18_2 = A0_2.process_battle_end_data
  L20_2 = L17_2
  L18_2(L19_2, L20_2)
  L19_2 = L10_2
  L18_2 = L10_2.free
  L18_2(L19_2)
  L19_2 = A0_2
  L18_2 = A0_2.check_complete
  L18_2(L19_2)
end

L32_1.play_auto_battle = L35_1
return L32_1
