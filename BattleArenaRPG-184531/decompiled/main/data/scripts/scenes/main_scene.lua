local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.message_box"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.scene_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.actions"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.resource_drop_label"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.defs"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.player_cell"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.heroes_info.heroes_info_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.inventory.modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.vip.vip_shop_modal"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.settings.settings_controller"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.quests.quests_modal"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.mail.mail_modal"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.guild.guild_modal"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "window.manual.manual_modal"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "client.actions.special_actions"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "map.city_map"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "utils.profiler"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "utils.time"
L22_1 = L22_1(L23_1)
L23_1 = require
L24_1 = "utils.update"
L23_1 = L23_1(L24_1)
L24_1 = L0_1.class
L25_1 = L2_1
L24_1 = L24_1(L25_1)
L24_1.name = "MainScene"
L25_1 = 195
L26_1 = 175
L27_1 = 300
L28_1 = true
L29_1 = 16
L30_1 = 4
L31_1 = 10
L24_1.message_shown = true
L24_1.is_static_scene = true
L32_1 = L21_1
L33_1 = "main_scene_present"
L32_1 = L32_1(L33_1)

function L33_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L24_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = {}
  A0_2.layers = L2_2
  A0_2.top_layer = nil
  A0_2.start_x = 0
  L2_2 = require
  L3_2 = "scenes.scene_popup"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.extend
  L3_2 = A0_2
  L4_2 = L24_1
  L2_2(L3_2, L4_2)
end

L24_1._init = L33_1

function L33_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L2_2.name = "ui/main/scene.layout"
  L2_2.fullscreen = true
  L3_2 = {}
  L4_2 = {}
  L4_2.container = "buttons"
  L4_2.layout = "ui/common/scene_chat_heroes.layout"
  L5_2 = {}
  L5_2.container = "topgui_place"
  L5_2.layout = "ui/main/resource_panels.layout"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.subitems = L3_2
  A0_2.layout = L2_2
  L2_2 = {}
  A0_2._special_actions = L2_2
  A0_2._waterfall_button = nil
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.is_show_video_buttons
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.setup_video_mode
    L2_2(L3_2)
  end
  L2_2 = L24_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.is_developer
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.gui
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "btn_editor"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = true
    L2_2 = A0_2.gui
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "btn_open_dungeon"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = true
  end
  A0_2._transition_image = nil
  if A1_2 then
    L2_2 = A1_2.transition_image
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.show_transition
      L4_2 = A1_2.transition_image
      L2_2(L3_2, L4_2)
      L2_2 = A1_2.transition_image
      A0_2._transition_image = L2_2
    end
  end
  L2_2 = L20_1
  L2_2 = L2_2()
  A0_2.map = L2_2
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
  L2_2(L3_2)
  L2_2 = L5_1.setup_mouse_handling
  L3_2 = A0_2.gui
  L4_2 = A0_2.map
  L2_2(L3_2, L4_2)
  L2_2 = L4_1.create_notification_helper
  L3_2 = A0_2.gui
  L4_2 = {}
  L5_2 = "heroes"
  L6_2 = "items"
  L7_2 = "chat"
  L8_2 = "quests"
  L9_2 = "super"
  L10_2 = "rating"
  L11_2 = "mail"
  L12_2 = "offers_shop"
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L4_2[4] = L8_2
  L4_2[5] = L9_2
  L4_2[6] = L10_2
  L4_2[7] = L11_2
  L4_2[8] = L12_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._btns_notification = L2_2
  A0_2.time = 0
  L2_2 = L7_1
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "add_gold_label_button"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.gold_label = L2_2
  L2_2 = L4_1.configure_gold_label
  L3_2 = A0_2.gold_label
  L2_2(L3_2)
  L2_2 = L7_1
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "add_crystals_label_button"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.gems_label = L2_2
  L2_2 = L4_1.configure_gems_label
  L3_2 = A0_2.gems_label
  L2_2(L3_2)
  L2_2 = L7_1
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "add_energy_label_button"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.energy_label = L2_2
  L2_2 = L7_1
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "exp_label_container"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._exp_label = L2_2
  L2_2 = L4_1.configure_energy_label
  L3_2 = A0_2.energy_label
  L2_2(L3_2)
  L2_2 = L4_1.configure_exp_label
  L3_2 = A0_2._exp_label
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "exp_progress"
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L4_2(L5_2, L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L2_2 = L28_1
  if L2_2 then
    L2_2 = A0_2.energy_label
    L3_2 = L2_2
    L2_2 = L2_2.counter_roll_animation
    L4_2 = L24_1
    L2_2(L3_2, L4_2)
    L2_2 = false
    L28_1 = L2_2
  end
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.get_user_profile_data
  L4_2 = "global_chat_message_hide"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = not L2_2
  A0_2.message_shown = L2_2
  A0_2.last_chat_message = nil
  A0_2._user_avatar = nil
  A0_2._user_name = nil
  A0_2._user_level = nil
  A0_2._user_vip_level = nil
  A0_2._special_frame = nil
  L3_2 = A0_2
  L2_2 = A0_2.update_gui
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_new
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.unlock_buttons
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_actions
  L2_2(L3_2)
  L2_2 = L32_1
  if L2_2 then
    L2_2 = L32_1
    L3_2 = L2_2
    L2_2 = L2_2.stop
    L2_2(L3_2)
    L2_2 = nil
    L32_1 = L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.on_screen_resize
  L2_2(L3_2)
  L2_2 = A0_2._map_position
  if L2_2 then
    L2_2 = A0_2.map
    if L2_2 then
      L2_2 = A0_2.map
      L3_2 = L2_2
      L2_2 = L2_2.set_pos
      L4_2 = A0_2._map_position
      L2_2(L3_2, L4_2)
    end
  end
  L2_2 = L8_1
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/common/notification_popup.layout"
  L6_2 = ""
  L7_2 = A0_2.gui
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L2_2 = L2_2(L3_2)
  A0_2.popup = L2_2
  A0_2._sent_performance_stat = 0
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "application.desktop_ui:"
  L4_2 = application
  L4_2 = L4_2.desktop_ui
  L2_2(L3_2, L4_2)
  L2_2 = application
  L2_2 = L2_2.desktop_ui
  if not L2_2 then
    L2_2 = application
    L2_2 = L2_2.fullscreen_switch_supported
    if not L2_2 then
      goto lbl_234
    end
  end
  L2_2 = application
  L2_2 = L2_2.has_fullscreen_button
  if L2_2 then
    L2_2 = A0_2.gui
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "btn_settings_fullscreen"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = false
  end
  L3_2 = A0_2
  L2_2 = A0_2.on_full_screen_state_changed
  L2_2(L3_2)
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "btn_settings_sound"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = application
  L3_2 = L3_2.app
  L3_2 = L3_2.SoundEnabled
  L3_2 = not L3_2
  L2_2.stateSelected = L3_2
  goto lbl_244
  ::lbl_234::
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "btn_settings_fullscreen"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "btn_settings_sound"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  ::lbl_244::
  L2_2 = application
  L2_2 = L2_2.need_snd_button
  if L2_2 then
    L2_2 = A0_2.gui
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "btn_settings_sound"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = true
  end
  L3_2 = A0_2
  L2_2 = A0_2.show_manual_advices_popup
  L2_2(L3_2)
  L2_2 = L0_1.call_delayed
  L3_2 = A0_2.root_thread
  L4_2 = 0.1
  L5_2 = L3_1.instance
  L5_2 = L5_2.video_ad
  L5_2 = L5_2.check_pending
  L6_2 = L3_1.instance
  L6_2 = L6_2.video_ad
  L2_2(L3_2, L4_2, L5_2, L6_2)
end

L24_1.present = L33_1

function L33_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_effects_scene
  L2_2 = L2_2(L3_2)
  L3_2 = Sandbox
  L3_2 = L3_2.ContainerShader
  L3_2 = L3_2()
  L4_2 = shaders
  L4_2 = L4_2.noalpha
  L3_2.Shader = L4_2
  L5_2 = L3_2
  L4_2 = L3_2.AddObject
  L6_2 = L0_1.new
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.Sprite
  L8_2 = L8_2()
  L7_2.Image = A1_2
  L7_2[1] = L8_2
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L5_2 = L2_2
  L4_2 = L2_2.AddObject
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.GetColorModificator
  L4_2 = L4_2(L5_2)
  L5_2 = L0_1.new
  L6_2 = {}
  L7_2 = Sandbox
  L7_2 = L7_2.ControllerAlpha
  L8_2 = L4_2
  L7_2 = L7_2(L8_2)
  L6_2.Begin = 1
  L6_2.End = 0
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L6_2 = L0_1.new
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.Processor
  L8_2 = L8_2()
  L7_2.Time = 0.5
  L7_2.Controller = L5_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  
  function L7_2()
    local L0_3, L1_3
    L0_3 = L3_2
    L1_3 = L0_3
    L0_3 = L0_3.RemoveFromScene
    L0_3(L1_3)
  end
  
  L6_2.OnEnd = L7_2
  L7_2 = A0_2.root_thread
  L8_2 = L7_2
  L7_2 = L7_2.AddThread
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L8_2 = L6_2
  L7_2 = L6_2.Start
  L7_2(L8_2)
end

L24_1.show_transition = L33_1

function L33_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.gui
  if not L1_2 then
    L1_2 = log
    L1_2 = L1_2.error
    L2_2 = "wtF?"
    L1_2(L2_2)
    return
  end
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L1_2 = L1_2.team
  L1_2 = L1_2.level
  L2_2 = A0_2._user_level
  if L2_2 then
    L2_2 = A0_2._user_level
    if L2_2 == L1_2 then
      goto lbl_26
    end
  end
  A0_2._user_level = L1_2
  L2_2 = A0_2._exp_label
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "user_level_label"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.caption = L1_2
  ::lbl_26::
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.get_user_name
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._user_name
  if L3_2 then
    L3_2 = A0_2._user_name
    if L3_2 == L2_2 then
      goto lbl_61
    end
  end
  L3_2 = A0_2._exp_label
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "user_name_label"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._user_name = L2_2
  L4_2 = L0_1.utf8_list
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L5_2 = #L4_2
  L6_2 = L29_1
  if L5_2 > L6_2 then
    L5_2 = ""
    L6_2 = 1
    L7_2 = L29_1
    L7_2 = L7_2 - 3
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L10_2 = L5_2
      L11_2 = L4_2[L9_2]
      L5_2 = L10_2 .. L11_2
    end
    L6_2 = L5_2
    L7_2 = "..."
    L2_2 = L6_2 .. L7_2
  end
  L3_2.caption = L2_2
  ::lbl_61::
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "calendar_event"
  L6_2 = L3_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.server_time
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L6_2(L7_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "super"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "super_icon"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = "gamedata/art/actions/calendar_icon.nxi"
  L7_2 = L3_2.active
  if L7_2 then
    L7_2 = L3_2.def
    if L7_2 then
      L7_2 = L3_2.def
      L7_2 = L7_2.reskin
      if L7_2 then
        L7_2 = "gamedata/art/actions/calendar_event_"
        L8_2 = L3_2.def
        L8_2 = L8_2.reskin
        L9_2 = "_pass_icon.nxi"
        L6_2 = L7_2 .. L8_2 .. L9_2
      end
    end
  end
  L7_2 = application
  L7_2 = L7_2.resources
  L8_2 = L7_2
  L7_2 = L7_2.GetDelayedImage
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.image = L7_2
  L7_2 = L3_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.get_vip_level
  L7_2 = L7_2(L8_2)
  L8_2 = L6_1.get_user_frame
  L9_2 = L3_1.instance
  L9_2 = L9_2.user_id
  L10_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.special_frame
  if not L9_2 then
    L9_2 = -1
  end
  L10_2 = L8_2 or L10_2
  if not L8_2 then
    L10_2 = -1
  end
  L9_2 = L9_2 ~= L10_2
  L10_2 = nil
  L11_2 = A0_2._user_vip_level
  if L11_2 then
    L11_2 = A0_2._user_vip_level
    if not (L11_2 ~= L7_2 or L9_2) then
      goto lbl_143
    end
  end
  A0_2._user_vip_level = L7_2
  A0_2._special_frame = L8_2
  L11_2 = A0_2._exp_label
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "vip_level_icon"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L5_1.format_vip
  L13_2 = L7_2
  L12_2 = L12_2(L13_2)
  L11_2.caption = L12_2
  L11_2 = {}
  L11_2.special_frame = L8_2
  L11_2.vip_level = L7_2
  L10_2 = L11_2
  ::lbl_143::
  L11_2 = L3_1.instance
  L11_2 = L11_2.avatar
  L12_2 = A0_2._user_avatar
  if L12_2 then
    L12_2 = A0_2._user_avatar
    if L12_2 == L11_2 then
      goto lbl_170
    end
  end
  A0_2._user_avatar = L11_2
  L12_2 = L5_1.get_avatar_image
  L13_2 = L11_2
  L12_2 = L12_2(L13_2)
  L13_2 = L10_1.set_avatar
  L14_2 = A0_2._exp_label
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "user_icon"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L12_2
  L16_2 = L10_2
  L13_2(L14_2, L15_2, L16_2)
  L13_2 = L3_1.instance
  L13_2 = L13_2.server_frames_storage
  L14_2 = L13_2
  L13_2 = L13_2.loaded
  L13_2 = L13_2(L14_2)
  if not L13_2 then
    A0_2._user_avatar = nil
  end
  ::lbl_170::
  L12_2 = A0_2._tutor_uncomplete
  if not L12_2 then
    L12_2 = A0_2._btns_notification
    L13_2 = L12_2
    L12_2 = L12_2.on_update
    L12_2(L13_2)
  end
  L13_2 = A0_2
  L12_2 = A0_2.show_chat_message
  L12_2(L13_2)
  L13_2 = A0_2
  L12_2 = A0_2.update_actions
  L12_2(L13_2)
  L13_2 = A0_2
  L12_2 = A0_2.update_offers_shop_btn
  L12_2(L13_2)
  L13_2 = A0_2
  L12_2 = A0_2.update_waterfall_btn
  L12_2(L13_2)
  L13_2 = A0_2
  L12_2 = A0_2.update_small_icons_pos
  L12_2(L13_2)
end

L24_1.update_gui = L33_1

function L33_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.energy_label
  if L1_2 then
    L1_2 = A0_2.energy_label
    L2_2 = L1_2
    L1_2 = L1_2.update_value
    L1_2(L2_2)
  end
end

L24_1.update_energy_in_time = L33_1

function L33_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L24_1.show_popup = L33_1

function L33_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "last_message"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.message_orig_pos
  if not L2_2 then
    L2_2 = A0_2.gui
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "buttons"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2 = L2_2.size
    L2_2 = L2_2.width
    L3_2 = L25_1
    L2_2 = L2_2 - L3_2
    A0_2.message_orig_pos = L2_2
  end
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.check_area_unlock
  L4_2 = "global_chat"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = L9_1.settings
    L2_2 = L2_2.global_chat_enabled
  end
  L1_2.visible = L2_2
  if L2_2 then
    L3_2 = A0_2.message_shown
    if L3_2 then
      L3_2 = L3_1.instance
      L3_2 = L3_2.global_chat
      L4_2 = L3_2
      L3_2 = L3_2.get_last_message
      L3_2 = L3_2(L4_2)
      L4_2 = A0_2.last_chat_message
      if L3_2 ~= L4_2 and L3_2 ~= "chat.user_notice.message" and L3_2 ~= "chat.user_ban.message" then
        A0_2.last_chat_message = L3_2
        L4_2 = A0_2.gui
        L5_2 = L4_2
        L4_2 = L4_2.findWidget
        L6_2 = "last_message_label"
        L4_2 = L4_2(L5_2, L6_2)
        L5_2 = L5_1.name_shrinker
        L6_2 = L4_2
        L7_2 = L3_2
        L5_2 = L5_2(L6_2, L7_2)
        L3_2 = L5_2
        L4_2.caption = L3_2
      end
    else
      L3_2 = A0_2.gui
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "hide_message"
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = L3_2.enabled
      if L4_2 then
        L4_2 = {}
        L5_2 = A0_2.message_orig_pos
        L6_2 = L26_1
        L5_2 = L5_2 + L6_2
        L6_2 = L1_2.position
        L6_2 = L6_2.top
        L4_2[1] = L5_2
        L4_2[2] = L6_2
        L1_2.position = L4_2
        L5_2 = L3_2
        L4_2 = L3_2.changeWidgetSkin
        L6_2 = "nx_main_arrow_left"
        L4_2(L5_2, L6_2)
      end
    end
  end
end

L24_1.show_chat_message = L33_1

function L33_1(A0_2)
  local L1_2
  L1_2 = A0_2.top_modal
  if L1_2 then
    L1_2 = A0_2.top_modal
    L1_2 = L1_2.name
    if L1_2 then
      L1_2 = A0_2.top_modal
      L1_2 = L1_2.name
      if L1_2 == "mail_events_base" then
        L1_2 = false
        return L1_2
      end
    end
  end
  L1_2 = A0_2.message_shown
  return L1_2
end

L24_1.need_global_chat_message = L33_1

function L33_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_hide_message_MouseButtonClick
  L1_2(L2_2)
end

L24_1.on_hide_message_plate_MouseButtonClick = L33_1

function L33_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.message_shown
  L1_2 = not L1_2
  A0_2.message_shown = L1_2
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.set_user_profile_data
  L4_2 = "global_chat_message_hide"
  L5_2 = not L1_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.message_shown
  if L2_2 then
    L2_2 = A0_2.message_orig_pos
    if L2_2 then
      goto lbl_18
    end
  end
  L2_2 = A0_2.message_orig_pos
  L3_2 = L26_1
  L2_2 = L2_2 + L3_2
  ::lbl_18::
  L3_2 = A0_2.message_shown
  if L3_2 then
    L3_2 = "nx_main_arrow_right"
    if L3_2 then
      goto lbl_25
    end
  end
  L3_2 = "nx_main_arrow_left"
  ::lbl_25::
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hide_message"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.enabled = false
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "last_message"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = MyGUI
  L6_2 = L6_2.ControllerManager
  L6_2 = L6_2.getInstancePtr
  L6_2 = L6_2()
  L7_2 = L6_2
  L6_2 = L6_2.createItem
  L8_2 = "ControllerPosition"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = MyGUI
  L7_2 = L7_2.IntPoint
  L8_2 = L2_2
  L9_2 = L5_2.top
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.position = L7_2
  L6_2.time = 1
  L6_2["function"] = "Inertional"
  L8_2 = L6_2
  L7_2 = L6_2.eventPostAction
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L4_2.enabled = true
    L2_3 = L4_2
    L3_3 = L2_3
    L2_3 = L2_3.changeWidgetSkin
    L4_3 = L3_2
    L2_3(L3_3, L4_3)
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = MyGUI
  L7_2 = L7_2.ControllerManager
  L7_2 = L7_2.getInstancePtr
  L7_2 = L7_2()
  L8_2 = L7_2
  L7_2 = L7_2.addItem
  L9_2 = L5_2
  L10_2 = L6_2
  L7_2(L8_2, L9_2, L10_2)
end

L24_1.on_hide_message_MouseButtonClick = L33_1

function L33_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2.energy_popup
  if L1_2 then
    L1_2 = A0_2.energy_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.gold_label
  if L1_2 then
    L1_2 = A0_2.gold_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.gems_label
  if L1_2 then
    L1_2 = A0_2.gems_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.energy_label
  if L1_2 then
    L1_2 = A0_2.energy_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2._exp_label
  if L1_2 then
    L1_2 = A0_2._exp_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.map
  if L1_2 then
    L1_2 = A0_2.map
    L2_2 = L1_2
    L1_2 = L1_2.get_pos
    L1_2 = L1_2(L2_2)
    A0_2._map_position = L1_2
    L1_2 = A0_2.map
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.manual_advices_popup
  if L1_2 then
    L1_2 = A0_2.manual_advices_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
    A0_2.manual_advices_popup = nil
  end
  L1_2 = L24_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L24_1.discard = L33_1

function L33_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L24_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if 1 < L2_2 then
    L2_2 = A0_2.time
    L2_2 = L2_2 - 1
    A0_2.time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_gui
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.rotate_last_action
    L4_2 = 1
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_energy_in_time
    L2_2(L3_2)
    L2_2 = A0_2._sent_performance_stat
    L2_2 = L2_2 + 1
    A0_2._sent_performance_stat = L2_2
    L2_2 = A0_2._sent_performance_stat
    L3_2 = L27_1
    if L2_2 > L3_2 then
      L2_2 = application
      L2_2 = L2_2.stat
      L3_2 = L2_2
      L2_2 = L2_2.sent_performance
      L4_2 = "city"
      L2_2(L3_2, L4_2)
      A0_2._sent_performance_stat = 0
    end
  end
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._need_music
  if L2_2 then
    A0_2.music_theme = "city_music"
    L2_2 = application
    L3_2 = L2_2
    L2_2 = L2_2.play_music
    L4_2 = "sound/city_music.mp3"
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.music_theme
  L2_2 = not L2_2
  A0_2._need_music = L2_2
end

L24_1.update = L33_1

function L33_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L24_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_new
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_gui
  L2_2(L3_2)
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.process_events
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.show_manual_advices_popup
  L2_2(L3_2)
end

L24_1.process_events = L33_1

function L33_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "ui.scene_manager"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.present
  L3_2 = "CampaignScene"
  L1_2(L2_2, L3_2)
end

L24_1.open_campaign_window = L33_1

function L33_1(A0_2)
  local L1_2
  L1_2 = L17_1.check_and_show_window
  L1_2()
end

L24_1.on_chat_MouseButtonClick = L33_1

function L33_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L24_1.on_items_MouseButtonClick = L33_1

function L33_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L24_1.on_quests_MouseButtonClick = L33_1

function L33_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = L11_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L24_1.open_heroes_window = L33_1

function L33_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.open_heroes_window
  L1_2(L2_2)
end

L24_1.on_heroes_MouseButtonClick = L33_1

function L33_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L4_1.add_gold
  L3_2 = A0_2.gold_label
  L2_2(L3_2)
end

L24_1.on_add_gold_button_MouseButtonClick = L33_1

function L33_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L4_1.add_gold
  L3_2 = A0_2.gold_label
  L2_2(L3_2)
end

L24_1.on_add_gold_label_button_MouseButtonClick = L33_1

function L33_1(A0_2)
  local L1_2, L2_2
  L1_2 = L13_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L24_1.on_add_crystals_button_MouseButtonClick = L33_1

function L33_1(A0_2)
  local L1_2, L2_2
  L1_2 = L13_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L24_1.on_add_crystals_label_button_MouseButtonClick = L33_1

function L33_1(A0_2)
  local L1_2
  L1_2 = L4_1.add_energy
  L1_2()
end

L24_1.on_add_energy_button_MouseButtonClick = L33_1

function L33_1(A0_2)
  local L1_2
  L1_2 = L4_1.add_energy
  L1_2()
end

L24_1.on_add_energy_button_label_MouseButtonClick = L33_1

function L33_1(A0_2)
  local L1_2, L2_2
  L1_2 = require
  L2_2 = "window.calendar_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L24_1.on_super_MouseButtonClick = L33_1

function L33_1(A0_2)
  local L1_2, L2_2
  L1_2 = require
  L2_2 = "window.top.top_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L24_1.on_rating_MouseButtonClick = L33_1

function L33_1(A0_2)
  local L1_2, L2_2
  L1_2 = L16_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L24_1.on_mail_MouseButtonClick = L33_1

function L33_1(A0_2)
  local L1_2, L2_2
  L1_2 = L16_1
  L2_2 = {}
  L2_2.tab = "chat"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L24_1.on_open_chat_MouseButtonClick = L33_1

function L33_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.manual_advices_popup
  if L1_2 then
    L1_2 = A0_2.manual_advices_popup
    L2_2 = L1_2
    L1_2 = L1_2.on_click
    L1_2(L2_2)
  else
    L1_2 = L18_1
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.show
    L1_2(L2_2)
  end
end

L24_1.on_manual_MouseButtonClick = L33_1

function L33_1(A0_2)
  local L1_2, L2_2
  L1_2 = require
  L2_2 = "window.offers_shop.offers_shop_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L24_1.on_offers_shop_MouseButtonClick = L33_1

function L33_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.available
  L2_2 = L1_2
  L1_2 = L1_2.check_offer_video_cached
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.video_ad
  L3_2 = L2_2
  L2_2 = L2_2.build_supported
  L2_2 = L2_2(L3_2)
  L2_2 = not L2_2
  if L1_2 then
    L3_2 = require
    L4_2 = "window.offers_shop.offers_shop_modal"
    L3_2 = L3_2(L4_2)
    L4_2 = "video_ad"
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2
    L3_2 = L3_2.show
    L3_2(L4_2)
  elseif L2_2 then
    L3_2 = L1_1.show
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2["video_offer.need_build_update"]
    L4_2.text = L5_2
    L5_2 = {}
    
    function L6_2()
      local L0_3, L1_3
      L0_3 = L23_1
      L1_3 = L0_3
      L0_3 = L0_3.redirect_to_update
      L0_3(L1_3)
    end
    
    L5_2.on = L6_2
    L4_2.ok = L5_2
    L5_2 = {}
    L5_2.red = true
    L4_2.cancel = L5_2
    L3_2(L4_2)
  end
end

L24_1.on_video_ad_bnt_MouseButtonClick = L33_1

function L33_1(A0_2)
  local L1_2
  L1_2 = L14_1.show_setting_modal
  L1_2()
end

L24_1.on_settings_MouseButtonClick = L33_1

function L33_1(A0_2)
  local L1_2
  L1_2 = L14_1.show_setting_modal
  L1_2()
end

L24_1.on_user_icon_MouseButtonClick = L33_1

function L33_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = L3_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.user
  L4_2 = nil
  L5_2 = L3_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = L2_2.guild
  L7_2 = L6_2
  L6_2 = L6_2.is_joined
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L7_2 = L3_2
    L6_2 = L3_2.get_guild_activity_points
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["main_scene.exp_msg_format"]
    L10_2 = "\n"
    L11_2 = TRSTR
    L11_2 = L11_2["main_scene.my_activity_points"]
    L9_2 = L9_2 .. L10_2 .. L11_2
    L11_2 = L3_2
    L10_2 = L3_2.get_hero_level_limit
    L10_2 = L10_2(L11_2)
    L8_2.hero_level = L10_2
    L8_2.points = L6_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L4_2 = L7_2
  else
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["main_scene.exp_msg_format"]
    L10_2 = L3_2
    L9_2 = L3_2.get_hero_level_limit
    L9_2 = L9_2(L10_2)
    L7_2.hero_level = L9_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L4_2 = L6_2
  end
  L6_2 = L2_2.model
  L6_2 = L6_2.actions
  L7_2 = L6_2
  L6_2 = L6_2.get_exp_modifier
  L6_2 = L6_2(L7_2)
  if 0 < L6_2 then
    L7_2 = L2_2.model
    L7_2 = L7_2.actions
    L8_2 = L7_2
    L7_2 = L7_2.get_exp_modifier_time
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L7_2 - L5_2
    if 0 < L8_2 then
      L9_2 = L4_2
      L10_2 = "\n"
      L11_2 = "#0fe7ff"
      L12_2 = L0_1.format
      L13_2 = {}
      L14_2 = TRSTR
      L14_2 = L14_2["increased_experience.exp_msg"]
      L15_2 = L22_1.timediff_tostring
      L16_2 = L8_2
      L15_2 = L15_2(L16_2)
      L13_2.timer = L15_2
      L13_2[1] = L14_2
      L12_2 = L12_2(L13_2)
      L13_2 = "#ffffff"
      L4_2 = L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2.show_popup
  L9_2 = A1_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
end

L24_1.on_level_block_MouseButtonPressed = L33_1

function L33_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = application
  L1_2 = L1_2.app
  L1_2 = L1_2.FullScreen
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "btn_settings_fullscreen"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.stateSelected = L1_2
end

L24_1.on_full_screen_state_changed = L33_1

function L33_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.stateSelected
  L2_2 = not L2_2
  A1_2.stateSelected = L2_2
  L2_2 = application
  L2_2 = L2_2.app
  L3_2 = A1_2.stateSelected
  L2_2.FullScreen = L3_2
end

L24_1.on_btn_settings_fullscreen_MouseButtonPressed = L33_1

function L33_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.stateSelected
  L2_2 = not L2_2
  A1_2.stateSelected = L2_2
  L2_2 = application
  L2_2 = L2_2.app
  L3_2 = A1_2.stateSelected
  L3_2 = not L3_2
  L2_2.SoundEnabled = L3_2
  L2_2 = application
  L2_2 = L2_2.app
  L3_2 = A1_2.stateSelected
  L3_2 = not L3_2
  L2_2.MusicEnabled = L3_2
end

L24_1.on_btn_settings_sound_MouseButtonPressed = L33_1

function L33_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.isometric_tutorial
  L3_2 = L2_2
  L2_2 = L2_2.show_tutorial
  L2_2(L3_2)
end

L24_1.on_btn_open_dungeon_MouseButtonPressed = L33_1

function L33_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = require
  L3_2 = "ui.scene_manager"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.present
  L4_2 = "TestAnimationScene"
  L2_2(L3_2, L4_2)
end

L24_1.on_btn_editor_MouseButtonPressed = L33_1

function L33_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "topgui_place"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.needMouse = false
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "exp_label_container"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.needMouse = false
  L2_2 = ipairs
  L3_2 = A0_2._btns_notification
  L3_2 = L3_2.notifications
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.gui
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.needMouse = false
  end
  if A1_2 then
    L2_2 = A0_2.gui
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.needMouse = true
  end
end

L24_1.lock_buttons = L33_1

function L33_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "topgui_place"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.needMouse = true
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "exp_label_container"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.needMouse = true
  L1_2 = ipairs
  L2_2 = A0_2._btns_notification
  L2_2 = L2_2.notifications
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.gui
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.needMouse = true
  end
end

L24_1.unlock_buttons = L33_1

function L33_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.map
  L2_2._lock_for_building_click = true
  L2_2 = A0_2.map
  L4_2 = L2_2
  L3_2 = L2_2.find_building
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L4_2 = L3_2.on_click
  L5_2 = false
  
  function L6_2()
    local L0_3, L1_3
    L0_3 = true
    L5_2 = L0_3
  end
  
  L3_2.on_click = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.lock_buttons
  L6_2(L7_2)
  L7_2 = L2_2
  L6_2 = L2_2.move_to_building_with_fade
  L8_2 = A1_2
  L6_2(L7_2, L8_2)
  while not L5_2 do
    L6_2 = L2_2.fader
    if not L6_2 then
      break
    end
    L6_2 = coroutine
    L6_2 = L6_2.yield
    L6_2()
  end
  L6_2 = A0_2.map
  L6_2._lock_for_building_click = nil
  L6_2 = A0_2.unlock_buttons
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.unlock_buttons
    L6_2(L7_2)
  end
  L3_2.on_click = L4_2
  L7_2 = L2_2
  L6_2 = L2_2.on_mouse_lost_focus
  L6_2(L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.on_click
  L6_2(L7_2)
end

L24_1.show_building_with_fade = L33_1

function L33_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.map
  L4_2 = L2_2
  L3_2 = L2_2.find_building
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L5_2 = L3_2
  L4_2 = L3_2.on_click
  L4_2(L5_2)
end

L24_1.open_building = L33_1

function L33_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.tutorial
  L2_2 = L1_2
  L1_2 = L1_2.is_line_complete
  L3_2 = "intro"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L1_2 = A0_2._btns_notification
    L2_2 = L1_2
    L1_2 = L1_2.setup
    L1_2(L2_2)
    L1_2 = A0_2.gems_label
    L2_2 = L1_2
    L1_2 = L1_2.setup_notification
    L1_2(L2_2)
    L1_2 = A0_2.energy_label
    L2_2 = L1_2
    L1_2 = L1_2.setup_notification
    L1_2(L2_2)
    A0_2._tutor_uncomplete = nil
  else
    L1_2 = A0_2._btns_notification
    L2_2 = L1_2
    L1_2 = L1_2.hide_all
    L1_2(L2_2)
    L1_2 = A0_2.gems_label
    L2_2 = L1_2
    L1_2 = L1_2.hide_notification
    L1_2(L2_2)
    L1_2 = A0_2.energy_label
    L2_2 = L1_2
    L1_2 = L1_2.hide_notification
    L1_2(L2_2)
    A0_2._tutor_uncomplete = true
  end
end

L24_1.update_new = L33_1

function L33_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L24_1.baseclass
  L2_2 = L2_2.on_modal_showed
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.gems_label
  if L2_2 then
    L2_2 = L3_1.instance
    L2_2 = L2_2.tutorial
    L3_2 = L2_2
    L2_2 = L2_2.is_line_complete
    L4_2 = "intro"
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L2_2 = A0_2.gems_label
      L3_2 = L2_2
      L2_2 = L2_2.setup_notification
      L2_2(L3_2)
    else
      L2_2 = A0_2.gems_label
      L3_2 = L2_2
      L2_2 = L2_2.hide_notification
      L2_2(L3_2)
    end
  end
end

L24_1.on_modal_showed = L33_1

function L33_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L24_1.baseclass
  L1_2 = L1_2.on_back_pressed
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = true
    return L1_2
  end
  L1_2 = application
  L1_2 = L1_2.exit
  if L1_2 then
    L1_2 = L3_1.instance
    L1_2 = L1_2.tutorial
    L2_2 = L1_2
    L1_2 = L1_2.is_active
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = L3_1.instance
      L1_2 = L1_2.tutorial
      L2_2 = L1_2
      L1_2 = L1_2.is_back_allowed
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L1_2 = application
        L1_2 = L1_2.thread
        L2_2 = L1_2
        L1_2 = L1_2.RemoveThread
        L3_2 = L3_1.instance
        L3_2 = L3_2.tutorial
        L3_2 = L3_2.thread
        L1_2(L2_2, L3_2)
      end
    end
    L1_2 = A0_2.root_thread
    L2_2 = L1_2
    L1_2 = L1_2.AddThread
    
    function L3_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = L1_1.show_and_wait
      L1_3 = {}
      L2_3 = TRSTR
      L2_3 = L2_3.exit
      L1_3.caption = L2_3
      L2_3 = TRSTR
      L2_3 = L2_3.ensure_exit
      L1_3.text = L2_3
      L1_3.top_layer = true
      L1_3.layer = "SystemModal"
      L2_3 = {}
      L3_3 = TRSTR
      L3_3 = L3_3.yes
      L2_3.caption = L3_3
      L1_3.ok = L2_3
      L2_3 = {}
      L3_3 = TRSTR
      L3_3 = L3_3.cancel
      L2_3.caption = L3_3
      L1_3.cancel = L2_3
      L0_3 = L0_3(L1_3)
      if L0_3 == "ok" then
        L0_3 = application
        L0_3 = L0_3.exit
        L0_3()
      end
      L0_3 = L3_1.instance
      L0_3 = L0_3.tutorial
      L1_3 = L0_3
      L0_3 = L0_3.is_active
      L0_3 = L0_3(L1_3)
      if L0_3 then
        L0_3 = L3_1.instance
        L0_3 = L0_3.tutorial
        L1_3 = L0_3
        L0_3 = L0_3.is_back_allowed
        L0_3 = L0_3(L1_3)
        if L0_3 then
          L0_3 = application
          L0_3 = L0_3.thread
          L1_3 = L0_3
          L0_3 = L0_3.AddThread
          L2_3 = L3_1.instance
          L2_3 = L2_3.tutorial
          L2_3 = L2_3.thread
          L0_3(L1_3, L2_3)
        end
      end
    end
    
    L1_2(L2_2, L3_2)
  end
  L1_2 = true
  return L1_2
end

L24_1.on_back_pressed = L33_1

function L33_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L24_1.baseclass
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
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "_Main"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "topgui_place"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "buttons"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2.size
  L3_2 = L3_2.width
  L4_2 = L25_1
  L3_2 = L3_2 - L4_2
  A0_2.message_orig_pos = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.show_chat_message
  L3_2(L4_2)
end

L24_1.on_screen_resize = L33_1

function L33_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = table
  L1_2 = L1_2.insert
  L2_2 = A0_2.layout
  L2_2 = L2_2.subitems
  L3_2 = {}
  L3_2.layout = "ui/main/video_buttons.layout"
  L1_2(L2_2, L3_2)
  
  function L1_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2.map
    L2_3 = L1_3
    L1_3 = L1_3.reset_selection
    L1_3(L2_3)
    L1_3 = A0_2.map
    L2_3 = L1_3
    L1_3 = L1_3.set_pos
    L3_3 = {}
    L3_3.x = 0
    L3_3.y = 0
    L1_3(L2_3, L3_3)
    L1_3 = L0_1.pause
    L2_3 = 2
    L1_3(L2_3)
    L1_3 = A0_2.map
    L2_3 = L1_3
    L1_3 = L1_3.scroll_to_building
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
    L1_3 = L0_1.pause
    L2_3 = 0.5
    L1_3(L2_3)
    L1_3 = A0_2.map
    L2_3 = L1_3
    L1_3 = L1_3.select_building
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
    L1_3 = L0_1.pause
    L2_3 = 3
    L1_3(L2_3)
  end
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.gui
    L3_3 = L2_3
    L2_3 = L2_3.findWidget
    L4_3 = "video_buttons_root"
    L2_3 = L2_3(L3_3, L4_3)
    L2_3.visible = false
    L2_3 = A0_3.root_thread
    L3_3 = L2_3
    L2_3 = L2_3.AddThread
    
    function L4_3()
      local L0_4, L1_4, L2_4, L3_4
      L0_4 = L9_1.building_types
      L0_4 = L0_4.by_name
      L0_4 = L0_4.arena
      L1_4 = L0_4.id
      while true do
        L2_4 = L1_2
        L3_4 = L1_4
        L2_4(L3_4)
      end
    end
    
    L2_3(L3_3, L4_3)
  end
  
  L24_1.on_video_to_arena_MouseButtonClick = L2_2
end

L24_1.setup_video_mode = L33_1

function L33_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = {}
  L4_2 = pairs
  L5_2 = L19_1
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L8_2
    L9_2 = L8_2.need_show_btn
    L9_2 = L9_2(L10_2)
    L10_2 = A0_2._special_actions
    L10_2 = L10_2[L7_2]
    if L9_2 and not L10_2 then
      L11_2 = L8_2.create_gui_btn
      if L11_2 then
        L11_2 = L8_2.place_area
        if not L11_2 then
          L11_2 = "actions_place"
        end
        L13_2 = L8_2
        L12_2 = L8_2.create_gui_btn
        L14_2 = A0_2.gui
        L15_2 = L14_2
        L14_2 = L14_2.findWidget
        L16_2 = L11_2
        L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2 = L14_2(L15_2, L16_2)
        L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)
        L10_2 = L12_2
        L10_2.place_area = L11_2
        L13_2 = L10_2
        L12_2 = L10_2.update
        L15_2 = L8_2
        L14_2 = L8_2.get
        L14_2 = L14_2(L15_2)
        L15_2 = L1_2
        L12_2(L13_2, L14_2, L15_2)
        L12_2 = A0_2._special_actions
        L12_2[L7_2] = L10_2
        L12_2 = L2_2[L11_2]
        if not L12_2 then
          L12_2 = 0
        end
        L12_2 = L12_2 + 1
        L2_2[L11_2] = L12_2
        L3_2[L11_2] = true
        L12_2 = L8_2.push_to_scene
        if L12_2 then
          L13_2 = L8_2
          L12_2 = L8_2.push_to_scene
          L14_2 = A0_2
          L12_2(L13_2, L14_2)
        end
    end
    elseif not L9_2 and L10_2 then
      L12_2 = L10_2
      L11_2 = L10_2.destroy
      L11_2(L12_2)
      L11_2 = L10_2.place_area
      L3_2[L11_2] = true
      L11_2 = A0_2._special_actions
      L11_2[L7_2] = nil
    elseif L9_2 and L10_2 then
      L12_2 = L10_2
      L11_2 = L10_2.update
      L14_2 = L8_2
      L13_2 = L8_2.get
      L13_2 = L13_2(L14_2)
      L14_2 = L1_2
      L11_2(L12_2, L13_2, L14_2)
      L11_2 = L10_2.place_area
      L12_2 = L2_2[L11_2]
      if not L12_2 then
        L12_2 = 0
      end
      L12_2 = L12_2 + 1
      L2_2[L11_2] = L12_2
    end
  end
  L4_2 = pairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = {}
    L10_2 = pairs
    L11_2 = A0_2._special_actions
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L14_2.place_area
      if L15_2 == L7_2 then
        L15_2 = table
        L15_2 = L15_2.insert
        L16_2 = L9_2
        L17_2 = L14_2
        L15_2(L16_2, L17_2)
      end
    end
    L10_2 = table
    L10_2 = L10_2.sort
    L11_2 = L9_2
    
    function L12_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3._info
      L2_3 = L2_3.priority
      L3_3 = A1_3._info
      L3_3 = L3_3.priority
      if L2_3 == L3_3 then
        L2_3 = A0_3._info
        L2_3 = L2_3._name
        L3_3 = A1_3._info
        L3_3 = L3_3._name
        L2_3 = L2_3 < L3_3
        return L2_3
      else
        L2_3 = A0_3._info
        L2_3 = L2_3.priority
        L3_3 = A1_3._info
        L3_3 = L3_3.priority
        L2_3 = L2_3 < L3_3
        return L2_3
      end
    end
    
    L10_2(L11_2, L12_2)
    if L7_2 == "right_actions" then
      L10_2 = A0_2.gui
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = L7_2
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = 8
      L12_2 = 8
      L13_2 = {}
      L14_2 = 1
      L15_2 = 1
      L16_2 = 2
      L17_2 = 2
      L18_2 = 1
      L19_2 = 2
      L20_2 = 3
      L21_2 = 3
      L13_2[1] = L14_2
      L13_2[2] = L15_2
      L13_2[3] = L16_2
      L13_2[4] = L17_2
      L13_2[5] = L18_2
      L13_2[6] = L19_2
      L13_2[7] = L20_2
      L13_2[8] = L21_2
      L14_2 = {}
      L15_2 = 0
      L16_2 = 44
      L17_2 = 88
      L14_2[1] = L15_2
      L14_2[2] = L16_2
      L14_2[3] = L17_2
      L15_2 = {}
      L16_2 = L10_2.width
      L17_2 = L10_2.width
      L18_2 = L10_2.width
      L15_2[1] = L16_2
      L15_2[2] = L17_2
      L15_2[3] = L18_2
      L16_2 = ipairs
      L17_2 = L9_2
      L16_2, L17_2, L18_2 = L16_2(L17_2)
      for L19_2, L20_2 in L16_2, L17_2, L18_2 do
        L21_2 = L13_2[L19_2]
        if L21_2 then
          L23_2 = L20_2
          L22_2 = L20_2.get_size
          L22_2 = L22_2(L23_2)
          L23_2 = tonumber
          L24_2 = L20_2._layout
          L25_2 = L24_2
          L24_2 = L24_2.getUserString
          L26_2 = "ShowWidth"
          L24_2, L25_2, L26_2, L27_2, L28_2, L29_2 = L24_2(L25_2, L26_2)
          L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)
          if not L23_2 then
            L23_2 = L22_2.width
          end
          L25_2 = L20_2
          L24_2 = L20_2.set_pos
          L26_2 = MyGUI
          L26_2 = L26_2.IntPoint
          L27_2 = L15_2[L21_2]
          L28_2 = L22_2.width
          L27_2 = L27_2 - L28_2
          L28_2 = L10_2.height
          L28_2 = L28_2 / 3
          L29_2 = L22_2.height
          L28_2 = L28_2 - L29_2
          L29_2 = L14_2[L21_2]
          L28_2 = L28_2 + L29_2
          L26_2, L27_2, L28_2, L29_2 = L26_2(L27_2, L28_2)
          L24_2(L25_2, L26_2, L27_2, L28_2, L29_2)
          L24_2 = L15_2[L21_2]
          L25_2 = L23_2 + L12_2
          L24_2 = L24_2 - L25_2
          L15_2[L21_2] = L24_2
          L24_2 = L20_2._layout
          L24_2.visible = true
          L24_2 = L20_2._layout
          L24_2.alpha = 1
        else
          break
        end
      end
      L16_2 = #L9_2
      if L11_2 < L16_2 then
        L16_2 = {}
        A0_2._rotating_actions = L16_2
        L16_2 = L11_2
        L17_2 = #L9_2
        L18_2 = 1
        for L19_2 = L16_2, L17_2, L18_2 do
          L20_2 = L9_2[L19_2]
          L21_2 = L20_2
          L20_2 = L20_2.get_size
          L20_2 = L20_2(L21_2)
          L21_2 = A0_2.gui
          L22_2 = L21_2
          L21_2 = L21_2.findWidget
          L23_2 = "right_actions"
          L21_2 = L21_2(L22_2, L23_2)
          L22_2 = L21_2.height
          L22_2 = L22_2 / 3
          L23_2 = L20_2.height
          L22_2 = L22_2 - L23_2
          L23_2 = L14_2[3]
          L22_2 = L22_2 + L23_2
          L23_2 = nil
          L24_2 = tonumber
          L25_2 = L9_2[L19_2]
          L25_2 = L25_2._layout
          L26_2 = L25_2
          L25_2 = L25_2.getUserString
          L27_2 = "ShowWidth"
          L25_2, L26_2, L27_2, L28_2, L29_2 = L25_2(L26_2, L27_2)
          L24_2 = L24_2(L25_2, L26_2, L27_2, L28_2, L29_2)
          if not L24_2 then
            L24_2 = L20_2.width
          end
          L25_2 = L20_2.width
          if L25_2 ~= L24_2 then
            L25_2 = L21_2.width
            L26_2 = L20_2.width
            L26_2 = L26_2 * 2
            L23_2 = L25_2 - L26_2
          else
            L25_2 = L21_2.width
            L26_2 = L20_2.width
            L26_2 = L26_2 * 2
            L25_2 = L25_2 - L26_2
            L23_2 = L25_2 - L12_2
          end
          L25_2 = L9_2[L19_2]
          L26_2 = L25_2
          L25_2 = L25_2.set_pos
          L27_2 = MyGUI
          L27_2 = L27_2.IntPoint
          L28_2 = L23_2
          L29_2 = L22_2
          L27_2, L28_2, L29_2 = L27_2(L28_2, L29_2)
          L25_2(L26_2, L27_2, L28_2, L29_2)
          L25_2 = L9_2[L19_2]
          L25_2 = L25_2._layout
          L25_2.visible = false
          L25_2 = L9_2[L11_2]
          L25_2 = L25_2._layout
          L25_2.visible = true
          L25_2 = table
          L25_2 = L25_2.insert
          L26_2 = A0_2._rotating_actions
          L27_2 = L9_2[L19_2]
          L25_2(L26_2, L27_2)
        end
        A0_2._rotating_action_index = 1
        A0_2._rotation_time = 0
      else
        A0_2._rotating_actions = nil
      end
    elseif L7_2 == "actions_place_second_line" then
      L10_2 = {}
      L10_2.width = 36
      L10_2.height = 36
      L11_2 = 5
      L12_2 = 0
      L13_2 = ipairs
      L14_2 = L9_2
      L13_2, L14_2, L15_2 = L13_2(L14_2)
      for L16_2, L17_2 in L13_2, L14_2, L15_2 do
        L19_2 = L17_2
        L18_2 = L17_2.set_pos
        L20_2 = MyGUI
        L20_2 = L20_2.IntPoint
        L21_2 = L16_2 - 1
        L22_2 = L10_2.width
        L22_2 = L22_2 + L11_2
        L21_2 = L21_2 * L22_2
        L22_2 = L12_2
        L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2 = L20_2(L21_2, L22_2)
        L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)
      end
    else
      L10_2 = ipairs
      L11_2 = L9_2
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        L16_2 = L14_2
        L15_2 = L14_2.set_pos
        L17_2 = MyGUI
        L17_2 = L17_2.IntPoint
        L18_2 = L13_2 - 1
        L18_2 = L18_2 * 54
        L19_2 = 0
        L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2 = L17_2(L18_2, L19_2)
        L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)
        L15_2 = L14_2._layout
        if L15_2 then
          L15_2 = L14_2._layout
          L16_2 = L30_1
          L16_2 = L13_2 <= L16_2
          L15_2.visible = L16_2
        end
      end
      L10_2 = #L9_2
      L11_2 = L30_1
      if L10_2 > L11_2 then
        L10_2 = {}
        A0_2._rotating_left_actions = L10_2
        L10_2 = L30_1
        L11_2 = #L9_2
        L12_2 = 1
        for L13_2 = L10_2, L11_2, L12_2 do
          L14_2 = L9_2[L13_2]
          L15_2 = L14_2
          L14_2 = L14_2.set_pos
          L16_2 = MyGUI
          L16_2 = L16_2.IntPoint
          L17_2 = L30_1
          L17_2 = L17_2 - 1
          L17_2 = L17_2 * 54
          L18_2 = 0
          L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2 = L16_2(L17_2, L18_2)
          L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)
          L14_2 = L9_2[L13_2]
          L14_2 = L14_2._layout
          L14_2.visible = false
          L14_2 = table
          L14_2 = L14_2.insert
          L15_2 = A0_2._rotating_left_actions
          L16_2 = L9_2[L13_2]
          L14_2(L15_2, L16_2)
        end
        L10_2 = A0_2._rotating_left_actions
        L10_2 = L10_2[1]
        L10_2 = L10_2._layout
        L10_2.visible = true
        A0_2._rotating_left_action_index = 1
        A0_2._rotation_left_time = 0
      else
        A0_2._rotating_left_actions = nil
      end
    end
  end
  A0_2._active_actions_count_by_place = L2_2
end

L24_1.update_actions = L33_1

function L33_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._rotating_actions
  if L2_2 then
    L2_2 = A0_2._rotating_actions
    L2_2 = L2_2[1]
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.rotate_action
      L4_2 = A0_2._rotating_actions
      L5_2 = A0_2._rotating_action_index
      L6_2 = A0_2._rotation_time
      L7_2 = A1_2
      L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
      A0_2._rotation_time = L3_2
      A0_2._rotating_action_index = L2_2
    end
  end
  L2_2 = A0_2._rotating_left_actions
  if L2_2 then
    L2_2 = A0_2._rotating_left_actions
    L2_2 = #L2_2
    if 0 < L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.rotate_action
      L4_2 = A0_2._rotating_left_actions
      L5_2 = A0_2._rotating_left_action_index
      L6_2 = A0_2._rotation_left_time
      L7_2 = A1_2
      L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
      A0_2._rotation_left_time = L3_2
      A0_2._rotating_left_action_index = L2_2
    end
  end
end

L24_1.rotate_last_action = L33_1

function L33_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2
  L5_2 = A3_2 or nil
  if not A3_2 then
    L5_2 = 0
  end
  A3_2 = L5_2 + A4_2
  if not A2_2 then
    A2_2 = 1
    A3_2 = 0
  end
  L5_2 = L31_1
  if A3_2 >= L5_2 then
    A3_2 = 0
    L5_2 = A1_2[A2_2]
    if L5_2 then
      L6_2 = A0_2
      L5_2 = A0_2.animate_icon_visible_off
      L7_2 = A1_2
      L8_2 = A2_2
      L5_2(L6_2, L7_2, L8_2)
    end
    A2_2 = A2_2 + 1
    L5_2 = #A1_2
    if A2_2 > L5_2 then
      A2_2 = 1
    end
    L6_2 = A0_2
    L5_2 = A0_2.animate_icon_visible_on
    L7_2 = A1_2
    L8_2 = A2_2
    L5_2(L6_2, L7_2, L8_2)
  end
  L5_2 = A2_2
  L6_2 = A3_2
  return L5_2, L6_2
end

L24_1.rotate_action = L33_1

function L33_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2[A2_2]
  L3_2 = L3_2._layout
  if L3_2 then
    L3_2 = MyGUI
    L3_2 = L3_2.ControllerManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.createItem
    L5_2 = "ControllerFadeAlpha"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.alpha = 0
    L3_2.coef = 1
    L5_2 = L3_2
    L4_2 = L3_2.eventPostAction
    
    function L6_2(A0_3, A1_3)
      local L2_3
      L2_3 = A1_2
      if L2_3 then
        L2_3 = A2_2
        L2_3 = A1_2[L2_3]
        if L2_3 then
          L2_3 = A2_2
          L2_3 = A1_2[L2_3]
          L2_3 = L2_3._layout
          L2_3.visible = false
        end
      end
    end
    
    L4_2(L5_2, L6_2)
    L4_2 = MyGUI
    L4_2 = L4_2.ControllerManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.addItem
    L6_2 = A1_2[A2_2]
    L6_2 = L6_2._layout
    L7_2 = L3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L24_1.animate_icon_visible_off = L33_1

function L33_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2[A2_2]
  L3_2 = L3_2._layout
  if L3_2 then
    L3_2 = MyGUI
    L3_2 = L3_2.ControllerManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.createItem
    L5_2 = "ControllerFadeAlpha"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.alpha = 1
    L3_2.coef = 1
    L4_2 = MyGUI
    L4_2 = L4_2.ControllerManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.addItem
    L6_2 = A1_2[A2_2]
    L6_2 = L6_2._layout
    L7_2 = L3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L24_1.animate_icon_visible_on = L33_1

function L33_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.available
  L2_2 = L1_2
  L1_2 = L1_2.has_any_offer_pack
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "offers_shop_anim"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = L1_2
  if L1_2 then
    L3_2 = "actions_place"
    L4_2 = A0_2.gui
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2.position
    L5_2 = L5_2.left
    L6_2 = L4_2.position
    L6_2 = L6_2.top
    L6_2 = L6_2 + 3
    L7_2 = A0_2._active_actions_count_by_place
    L7_2 = L7_2[L3_2]
    if not L7_2 then
      L7_2 = 0
    end
    if 3 <= L7_2 then
      L8_2 = L4_2.position
      L8_2 = L8_2.top
      L9_2 = L4_2.size
      L9_2 = L9_2.height
      L6_2 = L8_2 + L9_2
    else
      L9_2 = L4_2
      L8_2 = L4_2.getUserString
      L10_2 = "offset_between_icons"
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = L4_2.position
      L9_2 = L9_2.left
      L10_2 = L7_2 * L8_2
      L5_2 = L9_2 + L10_2
    end
    L8_2 = MyGUI
    L8_2 = L8_2.IntPoint
    L9_2 = L5_2
    L10_2 = L6_2
    L8_2 = L8_2(L9_2, L10_2)
    L2_2.position = L8_2
    L8_2 = L3_1.instance
    L9_2 = L8_2
    L8_2 = L8_2.server_time
    L8_2 = L8_2(L9_2)
    L9_2 = L3_1.instance
    L9_2 = L9_2.short_offers
    L10_2 = L9_2
    L9_2 = L9_2.get_active_offers
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L2_2
    L10_2 = L2_2.findWidget
    L12_2 = "add_item"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = #L9_2
    L11_2 = 0 < L11_2
    L10_2.visible = L11_2
  end
end

L24_1.update_offers_shop_btn = L33_1

function L33_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = nil
  L2_2 = nil
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "actions_place"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._active_actions_count_by_place
  L4_2 = L4_2.actions_place
  if not L4_2 then
    L4_2 = 0
  end
  if 3 <= L4_2 then
    L6_2 = L3_2
    L5_2 = L3_2.getUserString
    L7_2 = "offset_between_icons"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L3_2.position
    L6_2 = L6_2.left
    L1_2 = L6_2 + L5_2
    L6_2 = L3_2.position
    L6_2 = L6_2.top
    L7_2 = L3_2.size
    L7_2 = L7_2.height
    L6_2 = L6_2 + L7_2
    L2_2 = L6_2 + 15
  else
    L5_2 = L3_2.position
    L1_2 = L5_2.left
    L5_2 = L3_2.position
    L5_2 = L5_2.top
    L6_2 = L3_2.size
    L6_2 = L6_2.height
    L5_2 = L5_2 + L6_2
    L2_2 = L5_2 + 5
  end
  L5_2 = L1_2
  L6_2 = L2_2
  return L5_2, L6_2
end

L24_1.pos_for_small_icon_line = L33_1

function L33_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2
  L1_2 = A0_2.pos_for_small_icon_line
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "video_ad_bnt"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "waterfall_bnt"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "actions_place_second_line"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_1.instance
  L6_2 = L6_2.available
  L7_2 = L6_2
  L6_2 = L6_2.check_offer_video_cached
  L6_2 = L6_2(L7_2)
  L7_2 = L3_1.instance
  L7_2 = L7_2.video_ad
  L8_2 = L7_2
  L7_2 = L7_2.build_supported
  L7_2 = L7_2(L8_2)
  L7_2 = not L7_2
  L8_2 = L6_2 or L8_2
  if not L6_2 then
    L8_2 = L7_2
  end
  L3_2.visible = L8_2
  L8_2 = {}
  L9_2 = {}
  L9_2.btn = L4_2
  L9_2.y_offset = -2
  L10_2 = {}
  L10_2.btn = L3_2
  L10_2.y_offset = 0
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = ipairs
  L10_2 = L8_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L13_2.btn
    L14_2 = L14_2.visible
    if L14_2 then
      L14_2 = L13_2.btn
      L15_2 = MyGUI
      L15_2 = L15_2.IntPoint
      L16_2 = L1_2
      L17_2 = L13_2.y_offset
      L17_2 = L2_2 + L17_2
      L15_2 = L15_2(L16_2, L17_2)
      L14_2.position = L15_2
      L14_2 = L13_2.btn
      L14_2 = L14_2.size
      L14_2 = L14_2.width
      L14_2 = L1_2 + L14_2
      L1_2 = L14_2 + 5
    end
  end
  L9_2 = MyGUI
  L9_2 = L9_2.IntPoint
  L10_2 = L1_2
  L11_2 = L2_2
  L9_2 = L9_2(L10_2, L11_2)
  L5_2.position = L9_2
end

L24_1.update_small_icons_pos = L33_1

function L33_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.waterfall_offer
  L3_2 = L2_2
  L2_2 = L2_2.get_active_offer
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "waterfall_bnt"
  L3_2 = L3_2(L4_2, L5_2)
  if L2_2 then
    L3_2.visible = true
    L4_2 = A0_2._waterfall_button
    if not L4_2 then
      L4_2 = require
      L5_2 = "window.waterfall_offer.waterfall_gui_btn"
      L4_2 = L4_2(L5_2)
      L4_2 = L4_2()
      L6_2 = L4_2
      L5_2 = L4_2.create_gui_btn
      L7_2 = L3_2
      L5_2 = L5_2(L6_2, L7_2)
      A0_2._waterfall_button = L5_2
    end
    L4_2 = A0_2._waterfall_button
    L5_2 = L4_2
    L4_2 = L4_2.update
    L7_2 = L1_2
    L6_2 = L1_2.server_time
    L6_2, L7_2 = L6_2(L7_2)
    L4_2(L5_2, L6_2, L7_2)
  else
    L3_2.visible = false
  end
end

L24_1.update_waterfall_btn = L33_1

function L33_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.check_server_update
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.manual_advices_popup
    if not L1_2 then
      L1_2 = require
      L2_2 = "window.manual.manual_advices_popup"
      L1_2 = L1_2(L2_2)
      L2_2 = A0_2.gui
      L3_2 = L2_2
      L2_2 = L2_2.findWidget
      L4_2 = "manual"
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = "server_update"
      L1_2 = L1_2(L2_2, L3_2)
    end
    A0_2.manual_advices_popup = L1_2
    L1_2 = A0_2.manual_advices_popup
    L2_2 = L1_2
    L1_2 = L1_2.show
    L3_2 = A0_2.gui
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "manual"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = TRSTR
    L4_2 = L4_2["wiki.server_is_update"]
    L1_2(L2_2, L3_2, L4_2)
    return
  else
    L1_2 = require
    L2_2 = "client.manual_advices"
    L1_2 = L1_2(L2_2)
    L1_2 = L1_2.update_available_check
    L1_2 = L1_2()
    if L1_2 then
      L1_2 = L3_1.instance
      L2_2 = L1_2
      L1_2 = L1_2.server_time
      L1_2 = L1_2(L2_2)
      L2_2 = L3_1.instance
      L3_2 = L2_2
      L2_2 = L2_2.get_user_profile_data
      L4_2 = "last_show_update_notification"
      L2_2 = L2_2(L3_2, L4_2)
      if not L2_2 then
        L2_2 = 0
      end
      L3_2 = L22_1.is_some_day
      L4_2 = L2_2
      L5_2 = L1_2
      L3_2 = L3_2(L4_2, L5_2)
      if not L3_2 then
        L3_2 = A0_2.manual_advices_popup
        if not L3_2 then
          L3_2 = require
          L4_2 = "window.manual.manual_advices_popup"
          L3_2 = L3_2(L4_2)
          L4_2 = A0_2.gui
          L5_2 = L4_2
          L4_2 = L4_2.findWidget
          L6_2 = "manual"
          L4_2 = L4_2(L5_2, L6_2)
          L5_2 = "build"
          L3_2 = L3_2(L4_2, L5_2)
        end
        A0_2.manual_advices_popup = L3_2
        L3_2 = A0_2.manual_advices_popup
        L4_2 = L3_2
        L3_2 = L3_2.show
        L5_2 = A0_2.gui
        L6_2 = L5_2
        L5_2 = L5_2.findWidget
        L7_2 = "manual"
        L5_2 = L5_2(L6_2, L7_2)
        L6_2 = TRSTR
        L6_2 = L6_2["wiki.update_available_popup"]
        L3_2(L4_2, L5_2, L6_2)
        L3_2 = L3_1.instance
        L4_2 = L3_2
        L3_2 = L3_2.set_user_profile_data
        L5_2 = "last_show_update_notification"
        L6_2 = L1_2
        L3_2(L4_2, L5_2, L6_2)
      end
    else
      L1_2 = A0_2.manual_advices_popup
      if L1_2 then
        L1_2 = A0_2.manual_advices_popup
        L2_2 = L1_2
        L1_2 = L1_2.hide
        L1_2(L2_2)
      end
    end
  end
end

L24_1.show_manual_advices_popup = L33_1

function L33_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.short_offers
  L3_2 = L3_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.have_active
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = A0_2.gui
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "offers_shop_anim"
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L5_2 = L4_2.visible
      if L5_2 then
        L5_2 = A0_2.root_thread
        L6_2 = L5_2
        L5_2 = L5_2.AddThread
        
        function L7_2()
          local L0_3, L1_3, L2_3, L3_3, L4_3
          L0_3 = A1_2
          L1_3 = L0_3
          L0_3 = L0_3.wait_close_animation
          L0_3(L1_3)
          L0_3 = require
          L1_3 = "ui.anim.icon"
          L0_3 = L0_3(L1_3)
          L1_3 = L0_3.animate_widget
          L2_3 = L4_2
          L3_3 = nil
          L4_3 = 1.1
          L1_3(L2_3, L3_3, L4_3)
        end
        
        L5_2(L6_2, L7_2)
      end
    end
  end
end

L24_1.show_offers_shop_anim = L33_1
return L24_1
