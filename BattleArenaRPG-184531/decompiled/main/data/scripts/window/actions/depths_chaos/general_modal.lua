local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1
L0_1 = require
L1_1 = "ui.notification_popup"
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
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.resource_drop_label"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.actions"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "battle.resources_loader"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.actions.depths_chaos.map_point_class"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.actions.depths_chaos.my_team_panel"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.actions.depths_chaos.hero_choose_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.actions.depths_chaos.reset_modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "scenes.depths_chaos_battle_scene"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.scene_manager"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.actions.depths_chaos.inventory_modal"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.message_box"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.actions.depths_chaos.mercenary_setup_modal"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "client.actions.special_actions"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "ui.string"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "window.actions.depths_chaos.top_modal"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "window.actions.depths_chaos.quests_modal"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "window.actions.depths_chaos.quest_pass_panel"
L22_1 = L22_1(L23_1)
L23_1 = require
L24_1 = "ui.actions"
L23_1 = L23_1(L24_1)
L24_1 = require
L25_1 = "model.constants"
L24_1 = L24_1(L25_1)
L25_1 = require
L26_1 = "window.actions.depths_chaos.complete_modal"
L25_1 = L25_1(L26_1)
L26_1 = require
L27_1 = "client.utils"
L26_1 = L26_1(L27_1)
L27_1 = require
L28_1 = "utils.time"
L27_1 = L27_1(L28_1)
L28_1 = require
L29_1 = "ui.utils"
L28_1 = L28_1(L29_1)
L29_1 = require
L30_1 = "utils.animation"
L29_1 = L29_1(L30_1)
L30_1 = require
L31_1 = "window.actions.popup_with_rewards"
L30_1 = L30_1(L31_1)
L31_1 = require
L32_1 = "model.drop"
L31_1 = L31_1(L32_1)
L32_1 = require
L33_1 = "model.endless_bank_model"
L32_1 = L32_1(L33_1)
L33_1 = L1_1.class
L34_1 = L2_1
L33_1 = L33_1(L34_1)
L33_1.name = "depths_chaos_modal"

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L33_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/depths_chaos/general_window.layout"
  L1_2 = {}
  L2_2 = {}
  L2_2.container = "team_panel"
  L2_2.layout = "ui/actions/depths_chaos/team_panel.layout"
  L3_2 = {}
  L3_2.container = "pass_root"
  L3_2.layout = "ui/actions/depths_chaos/pass_scene_icon.layout"
  L4_2 = {}
  L4_2.container = "action_container"
  L4_2.layout = "ui/actions/depths_chaos/season_action.layout"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  A0_2.layout_subitems = L1_2
  L1_2 = {}
  A0_2.buildings = L1_2
  A0_2._time = 1
  L1_2 = Sandbox
  L1_2 = L1_2.Container
  L1_2 = L1_2()
  A0_2._points_container = L1_2
  L1_2 = Sandbox
  L1_2 = L1_2.Container
  L1_2 = L1_2()
  A0_2._scene_container = L1_2
  L1_2 = A0_2._scene_container
  L2_2 = L1_2
  L1_2 = L1_2.AddObject
  L3_2 = A0_2._points_container
  L1_2(L2_2, L3_2)
end

L33_1._init = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L33_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "map_scene"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._scene_container
  L1_2.object = L2_2
  L2_2 = MyGUI
  L2_2 = L2_2.Widget
  L2_2 = L2_2[3]
  L2_2 = L2_2.eventMouseMove
  if L2_2 then
    L3_2 = L1_2
    L2_2 = L1_2.eventMouseMove
    
    function L4_2(A0_3, A1_3, A2_3)
      local L3_3, L4_3, L5_3, L6_3, L7_3
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.on_mouse_move
      L5_3 = Sandbox
      L5_3 = L5_3.Vector2f
      L6_3 = A1_3
      L7_3 = A2_3
      L5_3, L6_3, L7_3 = L5_3(L6_3, L7_3)
      L3_3(L4_3, L5_3, L6_3, L7_3)
    end
    
    L2_2(L3_2, L4_2)
  end
  L3_2 = L1_2
  L2_2 = L1_2.eventMouseLostFocus
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_lost_focus
    L0_3(L1_3)
  end
  
  L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.eventMouseButtonPressed
  
  function L4_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.on_mouse_down
    L6_3 = Sandbox
    L6_3 = L6_3.Vector2f
    L7_3 = A1_3
    L8_3 = A2_3
    L6_3, L7_3, L8_3 = L6_3(L7_3, L8_3)
    L4_3(L5_3, L6_3, L7_3, L8_3)
  end
  
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_action_info
  L2_2 = L2_2(L3_2)
  A0_2.action_info = L2_2
  L2_2 = A0_2.action_info
  if L2_2 then
    L2_2 = A0_2.action_info
    L2_2 = L2_2.current_season
    if L2_2 then
      goto lbl_39
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
  do return end
  ::lbl_39::
  L2_2 = A0_2.action_info
  L2_2 = L2_2.current_season
  L2_2 = L2_2.reskin
  if not L2_2 then
    L2_2 = "common"
  end
  A0_2.reskin = L2_2
  A0_2.images_prefix = "gamedata/art/depths_chaos/"
  L2_2 = A0_2.images_prefix
  L3_2 = "common/"
  L2_2 = L2_2 .. L3_2
  A0_2.common_images_prefix = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.load_bg
  L2_2(L3_2)
  L2_2 = L6_1
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "attack_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.attack_label = L2_2
  L2_2 = L7_1.configure_depths_chaos_attack_label
  L3_2 = A0_2.attack_label
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.preload_art
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_points_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_team_panel
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_buildings
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_pass_icon
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_attack_in_time
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_action
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.check_stage_is_complete
  L2_2(L3_2)
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.set_user_profile_data
  L4_2 = "last_dc_season"
  L5_2 = A0_2.action_info
  L5_2 = L5_2.current_season
  L5_2 = L5_2.id
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_goblins_info
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_quests_panel
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_event_panel
  L2_2(L3_2)
end

L33_1.on_show = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L33_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_action_info
  L1_2 = L1_2(L2_2)
  A0_2.action_info = L1_2
  L1_2 = A0_2.action_info
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.update_team_panel
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.fill_pass_icon
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.update_attack_in_time
    L1_2(L2_2)
    L1_2 = A0_2.last_completed_point
    L3_2 = A0_2
    L2_2 = A0_2.load_points_data
    L4_2 = true
    L2_2(L3_2, L4_2)
    L2_2 = A0_2.last_completed_point
    if L1_2 ~= L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.update_visual
      L2_2(L3_2)
    end
    L3_2 = A0_2
    L2_2 = A0_2.check_stage_is_complete
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_goblins_info
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_quests_panel
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_event_panel
    L2_2(L3_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
  end
end

L33_1.on_show_modal = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "title_lb"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["action.depths_chaos_common.title"]
  L1_2.caption = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "map_bg"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.image
  if not L3_2 then
    L3_2 = application
    L3_2 = L3_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.GetDelayedImage
    L5_2 = A0_2.images_prefix
    L6_2 = A0_2.reskin
    L7_2 = "/full_map_bg.nxi"
    L5_2 = L5_2 .. L6_2 .. L7_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.image = L3_2
  end
  L3_2 = A0_2.reskin
  if L3_2 == "halloween" then
    L3_2 = A0_2._background_animation
    if not L3_2 then
      L3_2 = L29_1.load_skeleton_animation
      L4_2 = {}
      L4_2.skelet = "/gamedata/art/depths_chaos/halloween/bg_animation.nxa"
      L5_2 = A0_2.thread
      L4_2.thread = L5_2
      L4_2.shared = true
      L3_2 = L3_2(L4_2)
      A0_2._background_animation = L3_2
      L3_2 = A0_2.root
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "background_animation"
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = A0_2._background_animation
      L4_2 = L4_2.container
      L3_2.object = L4_2
      L4_2 = A0_2
      L3_2 = A0_2.update_background_animation
      L3_2(L4_2)
      L3_2 = A0_2._background_animation
      L4_2 = L3_2
      L3_2 = L3_2.play_loop
      L5_2 = "Idle"
      L3_2(L4_2, L5_2)
    end
  end
end

L33_1.load_bg = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._background_animation
  if not L1_2 then
    return
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "map_bg"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.image
  L3_2 = A0_2._background_animation
  L3_2 = L3_2.transform
  L4_2 = L1_2.width
  L5_2 = L2_2.Width
  L4_2 = L4_2 / L5_2
  L3_2.ScaleX = L4_2
  L3_2 = A0_2._background_animation
  L3_2 = L3_2.transform
  L4_2 = L1_2.height
  L5_2 = L2_2.Height
  L4_2 = L4_2 / L5_2
  L3_2.ScaleY = L4_2
end

L33_1.update_background_animation = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pass_root"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L18_1.depths_chaos
  L4_2 = L2_2
  L3_2 = L2_2.get
  L3_2 = L3_2(L4_2)
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "image"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findSkinWidget
  L7_2 = "icon"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L19_1.split
  L7_2 = ","
  L8_2 = L3_2.icon
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = application
  L7_2 = L7_2.resources
  L8_2 = L7_2
  L7_2 = L7_2.GetDelayedImage
  L9_2 = "gamedata/art/"
  L10_2 = L6_2[1]
  L9_2 = L9_2 .. L10_2
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.image = L7_2
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "progress_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = application
  L8_2 = L8_2.resources
  L9_2 = L8_2
  L8_2 = L8_2.GetDelayedImage
  L10_2 = A0_2.common_images_prefix
  L11_2 = "progress.nxi"
  L10_2 = L10_2 .. L11_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.image = L8_2
  L9_2 = L1_2
  L8_2 = L1_2.findWidget
  L10_2 = "progress"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L3_1.instance
  L10_2 = L9_2.depths_chaos
  L11_2 = L10_2
  L10_2 = L10_2.get_model
  L10_2 = L10_2(L11_2)
  L11_2 = L9_2.depths_chaos
  L12_2 = L11_2
  L11_2 = L11_2.get_trophy_progress_data
  L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2)
  L8_2.progressRange = L11_2
  L8_2.progressPosition = L12_2
  if 0 < L14_2 then
    L15_2 = math
    L15_2 = L15_2.max
    L16_2 = 1
    L17_2 = L12_2
    L15_2 = L15_2(L16_2, L17_2)
    L8_2.progressPosition = L15_2
  end
  L16_2 = L8_2
  L15_2 = L8_2.findWidget
  L17_2 = "progress_lable"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L12_2 + L14_2
  L17_2 = L11_2 + L14_2
  L18_2 = L16_2
  L19_2 = "/"
  L20_2 = L17_2
  L18_2 = L18_2 .. L19_2 .. L20_2
  L15_2.caption = L18_2
  L19_2 = L10_2
  L18_2 = L10_2.get_endless_bank_progress
  L21_2 = L9_2
  L20_2 = L9_2.server_time
  L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2 = L20_2(L21_2)
  L18_2, L19_2 = L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)
  L20_2 = L4_1.endless_bank_rewards
  L20_2 = L20_2.by_action_name
  L20_2 = L20_2.depths_chaos
  L21_2 = L32_1
  L22_2 = L21_2
  L21_2 = L21_2.get_progress_endless_bank
  L23_2 = L20_2
  L25_2 = L10_2
  L24_2 = L10_2.get_endless_chest_taken
  L24_2, L25_2, L26_2, L27_2, L28_2, L29_2 = L24_2(L25_2)
  L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)
  L22_2 = L19_2 - L18_2
  L22_2 = L22_2 - L21_2
  L24_2 = L10_2
  L23_2 = L10_2.get_endless_chest_taken
  L23_2 = L23_2(L24_2)
  L24_2 = 0
  L25_2 = L22_2
  while true do
    L26_2 = L32_1
    L27_2 = L26_2
    L26_2 = L26_2.get_chest_price
    L28_2 = L20_2
    L29_2 = L24_2 + L23_2
    L26_2 = L26_2(L27_2, L28_2, L29_2)
    if not (L26_2 <= 0) and L25_2 >= L26_2 then
      L25_2 = L25_2 - L26_2
      L24_2 = L24_2 + 1
    else
      break
    end
  end
  if L24_2 then
    L27_2 = L10_2
    L26_2 = L10_2.get_pass
    L29_2 = L9_2
    L28_2 = L9_2.server_time
    L28_2, L29_2 = L28_2(L29_2)
    L26_2 = L26_2(L27_2, L28_2, L29_2)
    if L26_2 then
      L13_2 = L13_2 + L24_2
    end
  end
  L27_2 = L1_2
  L26_2 = L1_2.findWidget
  L28_2 = "notification"
  L26_2 = L26_2(L27_2, L28_2)
  L28_2 = L26_2
  L27_2 = L26_2.findWidget
  L29_2 = "counter"
  L27_2 = L27_2(L28_2, L29_2)
  L27_2.caption = L13_2
  L27_2 = 0 < L13_2
  L26_2.visible = L27_2
end

L33_1.fill_pass_icon = L34_1

function L34_1(A0_2)
  local L1_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.depths_chaos
  return L1_2
end

L33_1.get_model = L34_1

function L34_1(A0_2)
  local L1_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.shop_depths_chaos
  return L1_2
end

L33_1.get_shop_model = L34_1

function L34_1(A0_2)
  local L1_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.depths_chaos_map
  return L1_2
end

L33_1.get_map_model = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = {}
  L3_2 = {}
  L5_2 = A0_2
  L4_2 = A0_2.get_map_model
  L4_2 = L4_2(L5_2)
  L6_2 = L4_2
  L5_2 = L4_2.get_last_completed_point
  L5_2 = L5_2(L6_2)
  A0_2.last_completed_point = L5_2
  L5_2 = L4_2.state
  L5_2 = L5_2.generate_seed
  A0_2._buildings_seed = L5_2
  L6_2 = L4_2
  L5_2 = L4_2.get_stage_points
  L5_2 = L5_2(L6_2)
  L6_2 = 1
  L7_2 = 1
  A0_2.ready_line = nil
  A0_2.levels = L7_2
  A0_2.lines = L6_2
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L4_2[L10_2]
    L13_2 = L11_2
    L12_2 = L11_2.dump
    L12_2 = L12_2(L13_2)
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = L2_2
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
    L13_2 = L12_2.def
    L13_2 = L13_2.line
    if L13_2 == 1 then
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L3_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
    L13_2 = A0_2.lines
    L14_2 = L12_2.def
    L14_2 = L14_2.line
    if L13_2 < L14_2 then
      L13_2 = L12_2.def
      L13_2 = L13_2.line
      A0_2.lines = L13_2
    end
    L13_2 = A0_2.levels
    L14_2 = L12_2.def
    L14_2 = L14_2.level
    if L13_2 < L14_2 then
      L13_2 = L12_2.def
      L13_2 = L13_2.level
      A0_2.levels = L13_2
    end
    L13_2 = L12_2.is_available
    if L13_2 then
      L13_2 = L12_2.def
      L13_2 = L13_2.line
      A0_2.ready_line = L13_2
    end
  end
  if A1_2 then
    L6_2 = A0_2.points
    if L6_2 then
      goto lbl_70
    end
  end
  A0_2.points = L2_2
  A0_2.first_points_line = L3_2
  ::lbl_70::
  L7_2 = A0_2
  L6_2 = A0_2.update_stage_lb
  L6_2(L7_2)
end

L33_1.load_points_data = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.get_map_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.state
  L2_2 = L2_2.stage
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "stage_label"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L4_2 = L4_2["depths_chaos.complexity"]
  L5_2 = L2_2
  L6_2 = " / "
  L7_2 = L4_1.depths_chaos_settings
  L7_2 = L7_2.stages_count
  L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2
  L3_2.caption = L4_2
end

L33_1.update_stage_lb = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = A0_2.buildings
  L1_2 = L1_2[1]
  if L1_2 then
    L1_2 = ipairs
    L2_2 = A0_2.buildings
    if not L2_2 then
      L2_2 = {}
    end
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L7_2 = L5_2
      L6_2 = L5_2.discard
      L6_2(L7_2)
    end
    L1_2 = A0_2._points_container
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    L1_2 = {}
    A0_2.buildings = L1_2
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "map_scene"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.width
  L3_2 = L1_2.height
  L4_2 = 54
  L5_2 = 70
  L6_2 = A0_2.lines
  L6_2 = L6_2 + 1.5
  L6_2 = L4_2 * L6_2
  L7_2 = L2_2 - L6_2
  L7_2 = L7_2 * 0.5
  L8_2 = 0.4 * L4_2
  L7_2 = L7_2 - L8_2
  L8_2 = 0.5 * L4_2
  L9_2 = ipairs
  L10_2 = A0_2.points
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = {}
    L15_2 = L13_2.def
    L15_2 = L15_2.line
    L15_2 = L4_2 * L15_2
    L15_2 = L7_2 + L15_2
    L14_2.x = L15_2
    L15_2 = L13_2.def
    L15_2 = L15_2.level
    L15_2 = L15_2 - 1
    L15_2 = L5_2 * L15_2
    L14_2.y = L15_2
    L15_2 = L13_2.def
    L15_2 = L15_2.level
    if L15_2 == 2 then
      L15_2 = L14_2.x
      L15_2 = L15_2 + L8_2
      L14_2.x = L15_2
    end
    L15_2 = L13_2.rooms
    L15_2 = #L15_2
    if L15_2 == 1 then
      L15_2 = "boss"
      if L15_2 then
        goto lbl_68
      end
    end
    L15_2 = L13_2.rooms
    L15_2 = L15_2[1]
    ::lbl_68::
    if L15_2 == "boss" then
      L16_2 = L13_2.battle_type
      if L16_2 then
        L15_2 = L13_2.battle_type
      end
    end
    L16_2 = L9_1
    L17_2 = {}
    L17_2.id = L12_2
    L18_2 = L13_2.def
    L18_2 = L18_2.level
    L17_2.order = L18_2
    L18_2 = L13_2.def
    L18_2 = L18_2.line
    L17_2.line = L18_2
    L17_2.position = L14_2
    L17_2.image = "flag"
    L18_2 = L13_2.quality
    L17_2.quality = L18_2
    L17_2.bage = L15_2
    L17_2.scale = 1
    L18_2 = A0_2
    L19_2 = L1_2
    L16_2 = L16_2(L17_2, L18_2, L19_2)
    L18_2 = L16_2
    L17_2 = L16_2.set_info
    L19_2 = L13_2
    L20_2 = A0_2.points
    L21_2 = L12_2 + 1
    L20_2 = L20_2[L21_2]
    L20_2 = not L20_2
    L17_2(L18_2, L19_2, L20_2)
    L17_2 = A0_2.buildings
    L17_2[L12_2] = L16_2
    L18_2 = L16_2
    L17_2 = L16_2.update_state
    L17_2(L18_2)
    L18_2 = L16_2
    L17_2 = L16_2.load_visual
    L17_2(L18_2)
    L18_2 = L16_2
    L17_2 = L16_2.start_render
    L19_2 = A0_2.thread
    L17_2(L18_2, L19_2)
    L17_2 = A0_2._points_container
    L18_2 = L17_2
    L17_2 = L17_2.AddObject
    L19_2 = L16_2._container
    L17_2(L18_2, L19_2)
  end
  L9_2 = 2
  L10_2 = {}
  L11_2 = ipairs
  L12_2 = A0_2.first_points_line
  if not L12_2 then
    L12_2 = {}
  end
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = L10_2
    L18_2 = L15_2.def
    L18_2 = L18_2.id
    L16_2(L17_2, L18_2)
    L16_2 = L15_2.def
    L9_2 = L16_2.level
  end
  L11_2 = A0_2.first_points_line
  L11_2 = L11_2[2]
  if L11_2 then
    L9_2 = 2
  end
  L11_2 = L9_1
  L12_2 = {}
  L13_2 = A0_2.points
  L13_2 = #L13_2
  L13_2 = L13_2 + 1
  L12_2.id = L13_2
  L12_2.is_fake = true
  L12_2.order = L9_2
  L12_2.line = 0
  L13_2 = {}
  L14_2 = 0.5 * L4_2
  L14_2 = L7_2 + L14_2
  L13_2.x = L14_2
  L13_2.y = L5_2
  L12_2.position = L13_2
  L12_2.image = "fake"
  L12_2.scale = 1
  L13_2 = A0_2
  L14_2 = L1_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L13_2 = L11_2
  L12_2 = L11_2.set_info
  L14_2 = {}
  L15_2 = {}
  L15_2.go_to = L10_2
  L14_2.def = L15_2
  L15_2 = false
  L12_2(L13_2, L14_2, L15_2)
  L12_2 = A0_2.buildings
  L13_2 = L11_2._def
  L13_2 = L13_2.id
  L12_2[L13_2] = L11_2
  L13_2 = L11_2
  L12_2 = L11_2.update_state
  L12_2(L13_2)
  L13_2 = L11_2
  L12_2 = L11_2.load_visual
  L12_2(L13_2)
  L13_2 = L11_2
  L12_2 = L11_2.start_render
  L14_2 = A0_2.thread
  L12_2(L13_2, L14_2)
  L12_2 = A0_2._points_container
  L13_2 = L12_2
  L12_2 = L12_2.AddObject
  L14_2 = L11_2._container
  L12_2(L13_2, L14_2)
end

L33_1.load_buildings = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "team_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.depths_chaos
  L3_2 = L2_2
  L2_2 = L2_2.get_user_used_squad
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.my_team_panel
  if not L3_2 then
    L3_2 = L10_1
    L4_2 = L2_2
    L5_2 = L1_2
    L6_2 = A0_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    A0_2.my_team_panel = L3_2
  end
  L3_2 = A0_2.my_team_panel
  L4_2 = L3_2
  L3_2 = L3_2.fill
  L3_2(L4_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.depths_chaos
  L4_2 = L3_2
  L3_2 = L3_2.get_user_squad
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2[1]
  L4_2 = not L4_2
  L4_2 = not L4_2
  A0_2.team_is_ready = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.attach_team_set_btn
  L4_2(L5_2)
end

L33_1.setup_team_panel = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "team_set"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.my_team_panel
  if not L2_2 then
    L1_2.visible = false
    return
  end
  L2_2 = A0_2.my_team_panel
  L2_2 = L2_2.units_widget
  L3_2 = A0_2.my_team_panel
  L3_2 = L3_2.root
  L3_2 = L3_2.left
  L4_2 = A0_2.my_team_panel
  L4_2 = L4_2._empty_label
  L4_2 = L4_2.visible
  if L4_2 then
    L4_2 = A0_2.my_team_panel
    L4_2 = L4_2.root
    L4_2 = L4_2.width
    L4_2 = L3_2 + L4_2
    L3_2 = L4_2 - 30
  else
    L4_2 = L2_2.left
    L4_2 = L3_2 + L4_2
    L5_2 = L2_2.width
    L4_2 = L4_2 + L5_2
    L3_2 = L4_2 + 10
  end
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = L3_2
  L6_2 = L1_2.top
  L4_2 = L4_2(L5_2, L6_2)
  L1_2.position = L4_2
  L4_2 = L3_1.instance
  L4_2 = L4_2.depths_chaos
  L5_2 = L4_2
  L4_2 = L4_2.get_user_squad
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2[1]
  L5_2 = not L5_2
  L5_2 = not L5_2
  L1_2.visible = L5_2
end

L33_1.attach_team_set_btn = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._lock_team_panel
  if L1_2 then
    return
  end
  L1_2 = A0_2.my_team_panel
  if L1_2 then
    L1_2 = L3_1.instance
    L1_2 = L1_2.depths_chaos
    L2_2 = L1_2
    L1_2 = L1_2.get_user_used_squad
    L1_2 = L1_2(L2_2)
    L2_2 = A0_2.my_team_panel
    L3_2 = L2_2
    L2_2 = L2_2.set_data
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.setup_team_panel
  L1_2(L2_2)
end

L33_1.update_team_panel = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L33_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._animate_reset_thread
  if L2_2 then
    L2_2 = A0_2._animate_reset_thread
    L3_2 = L2_2
    L2_2 = L2_2.Update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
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
    L2_2 = A0_2.update_attack_in_time
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_season_action
    L4_2 = 1
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_shop_panel
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_quests_panel
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_event_panel
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.get_action_info
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L2_2 = A0_2.locked
      if not L2_2 then
        L3_2 = A0_2
        L2_2 = A0_2.close
        L2_2(L3_2)
      end
    end
  end
end

L33_1.update = L34_1

function L34_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.attack_label
  if L1_2 then
    L1_2 = A0_2.attack_label
    L2_2 = L1_2
    L1_2 = L1_2.update_value
    L1_2(L2_2)
  end
end

L33_1.update_attack_in_time = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L33_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_quests_panel
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_event_panel
  L2_2(L3_2)
  L2_2 = A1_2.world_change
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.update_team_panel
    L2_2(L3_2)
  end
end

L33_1.process_events = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.lock
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_points_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_team_panel
  L2_2(L3_2)
  if A1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.do_update_anim
    L2_2(L3_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.load_buildings
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.unlock
    L2_2(L3_2)
  end
end

L33_1.update_visual = L34_1

function L34_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._animate_reset_thread
  if L1_2 then
    return
  end
  L1_2 = Sandbox
  L1_2 = L1_2.LuaThread
  
  function L2_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3
    L0_3 = {}
    L1_3 = 0.3
    L2_3 = ipairs
    L3_3 = A0_2.buildings
    if not L3_3 then
      L3_3 = {}
    end
    L2_3, L3_3, L4_3 = L2_3(L3_3)
    for L5_3, L6_3 in L2_3, L3_3, L4_3 do
      L8_3 = L6_3
      L7_3 = L6_3.do_hide
      L9_3 = A0_2.thread
      L10_3 = 0.5
      L11_3 = L1_3
      L7_3 = L7_3(L8_3, L9_3, L10_3, L11_3)
      L8_3 = L6_3._def
      L8_3 = L8_3.line
      if 0 < L8_3 then
        L8_3 = L6_3._def
        L8_3 = L8_3.line
        L8_3 = L0_3[L8_3]
        if not L8_3 then
          L8_3 = L6_3._def
          L8_3 = L8_3.line
          L0_3[L8_3] = L7_3
        end
      end
    end
    L2_3 = math
    L2_3 = L2_3.ceil
    L3_3 = #L0_3
    L3_3 = L3_3 * 0.5
    L2_3 = L2_3(L3_3)
    L3_3 = L0_3[L2_3]
    L4_3 = L1_1.pause
    L5_3 = L3_3
    L4_3(L5_3)
    L4_3 = {}
    A0_2.buildings = L4_3
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.load_buildings
    L4_3(L5_3)
    L4_3 = {}
    L5_3 = ipairs
    L6_3 = A0_2.buildings
    if not L6_3 then
      L6_3 = {}
    end
    L5_3, L6_3, L7_3 = L5_3(L6_3)
    for L8_3, L9_3 in L5_3, L6_3, L7_3 do
      L10_3 = L9_3._def
      L10_3 = L10_3.line
      if L10_3 < 1 then
        L10_3 = 1
      end
      L11_3 = L4_3[L10_3]
      if not L11_3 then
        L11_3 = {}
        L4_3[L10_3] = L11_3
      end
      L11_3 = table
      L11_3 = L11_3.insert
      L12_3 = L4_3[L10_3]
      L13_3 = L9_3
      L11_3(L12_3, L13_3)
      L12_3 = L9_3
      L11_3 = L9_3.force_hide
      L11_3(L12_3)
    end
    L5_3 = 2
    L6_3 = L0_3[L5_3]
    while L6_3 do
      L7_3 = L5_3 - 1
      L7_3 = L4_3[L7_3]
      if not L7_3 then
        L7_3 = {}
      end
      L8_3 = ipairs
      L9_3 = L7_3
      L8_3, L9_3, L10_3 = L8_3(L9_3)
      for L11_3, L12_3 in L8_3, L9_3, L10_3 do
        L14_3 = L12_3
        L13_3 = L12_3.do_show
        L15_3 = A0_2.thread
        L16_3 = 0.5
        L13_3(L14_3, L15_3, L16_3)
      end
      L8_3 = L1_1.pause
      L9_3 = L1_3
      L8_3(L9_3)
      L5_3 = L5_3 + 1
      L6_3 = L0_3[L5_3]
    end
    L7_3 = L5_3 - 1
    L7_3 = L4_3[L7_3]
    if not L7_3 then
      L7_3 = {}
    end
    L8_3 = ipairs
    L9_3 = L7_3
    L8_3, L9_3, L10_3 = L8_3(L9_3)
    for L11_3, L12_3 in L8_3, L9_3, L10_3 do
      L14_3 = L12_3
      L13_3 = L12_3.do_show
      L15_3 = A0_2.thread
      L16_3 = 0.5
      L13_3(L14_3, L15_3, L16_3)
    end
    L8_3 = L1_1.pause
    L9_3 = 0.5
    L8_3(L9_3)
    L8_3 = A0_2
    L9_3 = L8_3
    L8_3 = L8_3.unlock
    L8_3(L9_3)
    A0_2.goblins = nil
    L8_3 = A0_2
    L9_3 = L8_3
    L8_3 = L8_3.update_goblins_info
    L8_3(L9_3)
    A0_2._animate_reset_thread = nil
  end
  
  L1_2 = L1_2(L2_2)
  A0_2._animate_reset_thread = L1_2
end

L33_1.do_update_anim = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L3_1.instance
  L3_2 = A0_2
  L2_2 = A0_2.get_shop_model
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "shop"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "notification"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L2_2
  L5_2 = L2_2.need_refresh
  L8_2 = L1_2
  L7_2 = L1_2.server_time
  L7_2, L8_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L4_2.visible = L5_2
end

L33_1.update_shop_panel = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.locked
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.check_active
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      goto lbl_10
    end
  end
  do return end
  ::lbl_10::
  L2_2 = L3_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.depths_chaos_event
  L4_2 = L3_2
  L3_2 = L3_2.is_active
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if not L3_2 then
    return
  end
  L3_2 = L2_2.guild
  if L3_2 then
    L3_2 = L2_2.guild
    L4_2 = L3_2
    L3_2 = L3_2.is_joined
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_34
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.show_popup
  L5_2 = A1_2
  L6_2 = TRSTR
  L6_2 = L6_2["festive_event.cant_join.no_guild"]
  L3_2(L4_2, L5_2, L6_2)
  do return end
  ::lbl_34::
  L3_2 = require
  L4_2 = "window.actions.depths_chaos.event_modal"
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.show
  L3_2(L4_2)
end

L33_1.on_event_MouseButtonClick = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.depths_chaos_event
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "event"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2.active
  L4_2.visible = L5_2
  L5_2 = L3_2.active
  if not L5_2 then
    return
  end
  L5_2 = L1_2.model
  L5_2 = L5_2.depths_chaos_event
  L7_2 = L5_2
  L6_2 = L5_2.get_attack_price
  L8_2 = 1
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L1_2.depths_chaos_event_controller
  L9_2 = L7_2
  L8_2 = L7_2.load_info
  L8_2(L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.can_join
  L8_2 = L8_2(L9_2)
  L8_2 = L8_2 and L6_2 ~= nil
  L10_2 = L4_2
  L9_2 = L4_2.findWidget
  L11_2 = "notification"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L5_2
  L10_2 = L5_2.get_unclaimed_road_rewards
  L10_2 = L10_2(L11_2)
  L10_2 = #L10_2
  L10_2 = 0 < L10_2 or L10_2
  L9_2.visible = L10_2
  L10_2 = L4_2
  L9_2 = L4_2.findWidget
  L11_2 = "event_timer"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L27_1.timediff_tostring
  L11_2 = math
  L11_2 = L11_2.max
  L12_2 = 0
  L13_2 = L3_2.end_at
  L13_2 = L13_2 - L2_2
  L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L9_2.caption = L10_2
  L10_2 = L7_2
  L9_2 = L7_2.get_event_avatar
  L11_2 = L3_2.current_season
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2._event_portrait_asset
  if L10_2 ~= L9_2 then
    L11_2 = A0_2
    L10_2 = A0_2.load_event_portrait
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  L11_2 = L4_2
  L10_2 = L4_2.findWidget
  L12_2 = "event_title"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = TRSTR
  L11_2 = L11_2["depths_chaos_event.start"]
  L10_2.caption = L11_2
end

L33_1.update_event_panel = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  A0_2._event_portrait_asset = A1_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "event"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "event_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L28_1.get_avatar_image
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L3_2.image = L4_2
  L4_2 = Sandbox
  L4_2 = L4_2.Vector2f
  L5_2 = L3_2.width
  L5_2 = L5_2 / 2
  L6_2 = L3_2.height
  L6_2 = L6_2 / 2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.Origin = L4_2
  L4_2 = L3_2.Transform
  L4_2.ScaleX = -1
end

L33_1.load_event_portrait = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "quests"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "quest_pass_icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L22_1.get_owned_pass_index
  L6_2 = L2_2
  L5_2 = L5_2(L6_2)
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = "gamedata/art/depths_chaos_quests/pass_"
  L9_2 = L5_2
  L10_2 = ".nxi"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.image = L6_2
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "notification"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L1_2.model
  L7_2 = L7_2.depths_chaos
  L8_2 = L7_2
  L7_2 = L7_2.has_avail_quest_reward
  L9_2 = L2_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.visible = L7_2
end

L33_1.update_quests_panel = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.depths_chaos
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_timer_panel
  L6_2 = L3_2
  L7_2 = L2_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L3_2.active
  L4_2 = L3_2 or L4_2
  if not L4_2 or not L3_2 then
    L4_2 = nil
  end
  return L4_2
end

L33_1.get_action_info = L34_1

function L34_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "timer_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.end_at
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = L4_2 - A2_2
  if L5_2 < 0 then
    L5_2 = 0
  end
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "timer"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L27_1.timediff_tostring
  L8_2 = L5_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
end

L33_1.update_timer_panel = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.on_team_panel_click
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L33_1.on_team_panel_MouseButtonClick = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.on_team_panel_click
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L33_1.on_setup_team_label_MouseButtonClick = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = L3_1.instance
  L3_2 = L2_2.depths_chaos
  L4_2 = L3_2
  L3_2 = L3_2.get_user_squad
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2[1]
  if L4_2 then
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.start_thread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
    L0_3 = L11_1
    L0_3 = L0_3()
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.accepted
    if L1_3 then
      L2_3 = L0_3
      L1_3 = L0_3.get_selected_list
      L1_3 = L1_3(L2_3)
      L2_3 = #L1_3
      if L2_3 < 1 then
        return
      end
      L2_3 = L5_1.depths_chaos_set_squad
      L3_3 = {}
      L3_3.units = L1_3
      L2_3 = L2_3(L3_3)
      L3_3 = L2_2
      L4_3 = L3_3
      L3_3 = L3_3.execute
      L5_3 = L2_3
      L3_3 = L3_3(L4_3, L5_3)
      if L3_3 then
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.update_visual
        L3_3(L4_3)
        L3_3 = L2_2.depths_chaos
        L4_3 = L3_3
        L3_3 = L3_3.get_league_info
        L3_3, L4_3 = L3_3(L4_3)
        L5_3 = ipairs
        L6_3 = L1_3
        L5_3, L6_3, L7_3 = L5_3(L6_3)
        for L8_3, L9_3 in L5_3, L6_3, L7_3 do
          L10_3 = application
          L10_3 = L10_3.stat
          L11_3 = L10_3
          L10_3 = L10_3.send_event
          L12_3 = "battle_hero"
          L13_3 = {}
          L14_3 = "depths_chaos"
          L13_3.k1 = "depths_chaos_start"
          L15_3 = L9_3.id
          L13_3.type = L15_3
          L13_3.k4 = L3_3
          L13_3.k5 = L4_3
          L13_3[1] = L14_3
          L10_3(L11_3, L12_3, L13_3)
        end
      end
    end
  end
  
  L4_2(L5_2, L6_2)
end

L33_1.on_team_panel_click = L34_1

function L34_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L0_1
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

L33_1.show_popup = L34_1

function L34_1(A0_2)
  local L1_2
  A0_2.locked = true
end

L33_1.lock = L34_1

function L34_1(A0_2)
  local L1_2
  A0_2.locked = nil
end

L33_1.unlock = L34_1

function L34_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L33_1.on_close_MouseButtonClick = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._background_animation
  if L1_2 then
    L1_2 = A0_2._background_animation
    L2_2 = L1_2
    L1_2 = L1_2.release
    L1_2(L2_2)
    A0_2._background_animation = nil
  end
  L1_2 = ipairs
  L2_2 = A0_2.buildings
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.discard
    L6_2(L7_2)
  end
  L1_2 = A0_2.attack_label
  if L1_2 then
    L1_2 = A0_2.attack_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2.attack_label = nil
  end
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.goblin_popup
  if L1_2 then
    L1_2 = A0_2.goblin_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.get_checker
  L4_2 = "action_is_complete"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.process
    L5_2 = L1_2
    L6_2 = {}
    L3_2(L4_2, L5_2, L6_2)
  end
  L3_2 = L33_1.baseclass
  L3_2 = L3_2.on_close
  L4_2 = A0_2
  L3_2(L4_2)
end

L33_1.on_close = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.restart_click
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L33_1.on_restart_panel_MouseButtonClick = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.restart_click
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L33_1.on_restart_MouseButtonClick = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  A0_2._update_mod = nil
  L3_2 = A0_2
  L2_2 = A0_2.check_stage_is_complete
  L2_2 = L2_2(L3_2)
  if L2_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L12_1
    L0_3 = L0_3()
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
      L1_3 = L1_3.do_reset
      L3_3 = L0_3.accepted
      L1_3(L2_3, L3_3)
    end
  end
  
  L3_2(L4_2, L5_2)
end

L33_1.restart_click = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.lock
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.do_next_stage
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_visual
  L4_2 = true
  L2_2(L3_2, L4_2)
end

L33_1.do_reset = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = L3_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.depths_chaos_map
  L4_2 = L3_2.state
  L4_2 = L4_2.stage
  L6_2 = L3_2
  L5_2 = L3_2.get_last_point
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L7_2 = L5_2
    L6_2 = L5_2.dump
    L6_2 = L6_2(L7_2)
    if L6_2 then
      goto lbl_22
    end
  end
  L6_2 = {}
  L7_2 = {}
  L6_2.def = L7_2
  ::lbl_22::
  L7_2 = 0
  L8_2 = L2_2.depths_chaos
  L9_2 = L8_2
  L8_2 = L8_2.get_all_units_in_squad
  L8_2 = L8_2(L9_2)
  L9_2 = ipairs
  L10_2 = L8_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L13_2.is_dead
    if not L14_2 then
      L14_2 = L13_2.unit_type
      L15_2 = L24_1.unit_type
      L15_2 = L15_2.pet
      if L14_2 ~= L15_2 then
        L7_2 = L7_2 + 1
      end
    end
  end
  L10_2 = L2_2
  L9_2 = L2_2.server_time
  L9_2 = L9_2(L10_2)
  L10_2 = L5_1.reset_cooldown
  L11_2 = {}
  L11_2.type = A1_2
  L11_2.category = "depths_chaos"
  L10_2 = L10_2(L11_2)
  L12_2 = L2_2
  L11_2 = L2_2.execute
  L13_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2)
  if L11_2 then
    L11_2 = application
    L11_2 = L11_2.stat
    L12_2 = L11_2
    L11_2 = L11_2.spent
    L13_2 = {}
    L14_2 = L24_1.reward_type
    L14_2 = L14_2._tostring
    L15_2 = L10_2.currency
    L14_2 = L14_2[L15_2]
    L13_2.currency = L14_2
    L14_2 = L10_2.spent_currency
    L13_2.amount = L14_2
    L14_2 = {}
    L15_2 = "depths_chaos"
    L14_2.k1 = "restart_depths_chaos"
    L14_2[1] = L15_2
    L13_2.mechanics = L14_2
    L14_2 = L2_2.model
    L14_2 = L14_2.user
    L15_2 = L14_2
    L14_2 = L14_2.get_depths_chaos_attack
    L16_2 = L9_2
    L14_2 = L14_2(L15_2, L16_2)
    L13_2.value = L14_2
    L11_2(L12_2, L13_2)
    L11_2 = L2_2.depths_chaos
    L12_2 = L11_2
    L11_2 = L11_2.get_league_info
    L11_2, L12_2 = L11_2(L12_2)
    L13_2 = application
    L13_2 = L13_2.stat
    L14_2 = L13_2
    L13_2 = L13_2.send_event
    L15_2 = "restart_depths_chaos"
    L16_2 = {}
    L17_2 = "depths_chaos"
    L16_2.k1 = L4_2
    L16_2.k2 = A1_2
    L18_2 = L6_2.def
    L18_2 = L18_2.line
    L16_2.k3 = L18_2
    L16_2.k4 = L11_2
    L16_2.k5 = L12_2
    L18_2 = L2_2.model
    L18_2 = L18_2.depths_chaos
    L19_2 = L18_2
    L18_2 = L18_2.get_team_level_data
    L18_2 = L18_2(L19_2)
    L16_2.value = L18_2
    L16_2.count = L7_2
    L16_2[1] = L17_2
    L13_2(L14_2, L15_2, L16_2)
  end
end

L33_1.do_next_stage = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = nx
  L1_2 = L1_2.DelayedImageWidget
  if L1_2 then
    L1_2 = {}
    L1_2.preload_delayed = true
    L1_2.delegate = nil
    L2_2 = L8_1
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    L3_2 = 1
    L4_2 = 9
    L5_2 = 1
    for L6_2 = L3_2, L4_2, L5_2 do
      L8_2 = L2_2
      L7_2 = L2_2.add_image
      L9_2 = A0_2.images_prefix
      L10_2 = "general/island_"
      L11_2 = L6_2
      L12_2 = ".nxi"
      L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
      L7_2(L8_2, L9_2)
    end
    L3_2 = 1
    L4_2 = 3
    L5_2 = 1
    for L6_2 = L3_2, L4_2, L5_2 do
      L8_2 = L2_2
      L7_2 = L2_2.add_image
      L9_2 = A0_2.images_prefix
      L10_2 = "general/arena_"
      L11_2 = L6_2
      L12_2 = ".nxi"
      L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
      L7_2(L8_2, L9_2)
      L8_2 = L2_2
      L7_2 = L2_2.add_image
      L9_2 = A0_2.images_prefix
      L10_2 = "general/battle_"
      L11_2 = L6_2
      L12_2 = ".nxi"
      L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
      L7_2(L8_2, L9_2)
      L8_2 = L2_2
      L7_2 = L2_2.add_image
      L9_2 = A0_2.images_prefix
      L10_2 = "general/bonfire_"
      L11_2 = L6_2
      L12_2 = ".nxi"
      L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
      L7_2(L8_2, L9_2)
      L8_2 = L2_2
      L7_2 = L2_2.add_image
      L9_2 = A0_2.images_prefix
      L10_2 = "general/hire_"
      L11_2 = L6_2
      L12_2 = ".nxi"
      L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
      L7_2(L8_2, L9_2)
      L8_2 = L2_2
      L7_2 = L2_2.add_image
      L9_2 = A0_2.images_prefix
      L10_2 = "general/buff_"
      L11_2 = L6_2
      L12_2 = ".nxi"
      L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
      L7_2(L8_2, L9_2)
      L8_2 = L2_2
      L7_2 = L2_2.add_image
      L9_2 = A0_2.images_prefix
      L10_2 = "general/shop_"
      L11_2 = L6_2
      L12_2 = ".nxi"
      L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
      L7_2(L8_2, L9_2)
    end
    L4_2 = L2_2
    L3_2 = L2_2.add_image
    L5_2 = A0_2.images_prefix
    L6_2 = "general/boss_3.nxi"
    L5_2 = L5_2 .. L6_2
    L3_2(L4_2, L5_2)
    L4_2 = L2_2
    L3_2 = L2_2.add_image
    L5_2 = A0_2.images_prefix
    L6_2 = "general/main_boss_3.nxi"
    L5_2 = L5_2 .. L6_2
    L3_2(L4_2, L5_2)
    L4_2 = L2_2
    L3_2 = L2_2.start_iterate_loader
    L3_2(L4_2)
    A0_2._resources_loader = L2_2
  end
end

L33_1.preload_art = L34_1

function L34_1(A0_2)
  local L1_2
  L1_2 = A0_2._resources_loader
  L1_2 = not L1_2
  return L1_2
end

L33_1.resources_loaded = L34_1

function L34_1(A0_2, A1_2)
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
    else
      L2_2 = true
      return L2_2
    end
  end
  L2_2 = false
  return L2_2
end

L33_1.process_load_resources = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L3_1.instance
  L3_2 = L2_2.depths_chaos
  L4_2 = L3_2
  L3_2 = L3_2.action_is_active
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = true
    return L3_2
  end
  if A1_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_popup
    L5_2 = A1_2
    L6_2 = TRSTR
    L6_2 = L6_2["guild_chest.finished"]
    L3_2(L4_2, L5_2, L6_2)
  end
end

L33_1.check_active = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L2_2 = A0_2._points_container
  L3_2 = L2_2
  L2_2 = L2_2.GlobalToLocal
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = ipairs
  L4_2 = A0_2.buildings
  if not L4_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.check_touch
    L10_2 = L2_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.on_down
      L8_2(L9_2)
      break
    else
      L9_2 = L7_2
      L8_2 = L7_2.on_up
      L8_2(L9_2)
    end
  end
end

L33_1.on_mouse_move = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.locked
  if L1_2 then
    return
  end
  L1_2 = ipairs
  L2_2 = A0_2.buildings
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.on_up
    L6_2(L7_2)
  end
end

L33_1.on_lost_focus = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.selected_point
  if L1_2 then
    L1_2 = A0_2.selected_point
    L2_2 = L1_2
    L1_2 = L1_2.set_selected
    L3_2 = false
    L1_2(L2_2, L3_2)
    A0_2.selected_point = nil
  end
end

L33_1.check_point_selected = L34_1

function L34_1(A0_2, A1_2)
  A0_2.selected_point = A1_2
end

L33_1.on_point_selected = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L2_2 = A0_2.ready_line
  if not L2_2 then
    return
  end
  L2_2 = ipairs
  L3_2 = A0_2.buildings
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.check_touch
    L9_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L8_2 = L6_2
      L7_2 = L6_2.on_click
      L7_2(L8_2)
    end
  end
end

L33_1.on_mouse_down = L34_1

function L34_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2.point_popup
  if not L4_2 then
    L4_2 = L0_1
    L5_2 = MyGUI
    L5_2 = L5_2.LayoutManager
    L5_2 = L5_2.getInstancePtr
    L5_2 = L5_2()
    L6_2 = L5_2
    L5_2 = L5_2.loadLayout
    L7_2 = "ui/common/baloon_title.layout"
    L8_2 = ""
    L9_2 = A0_2.root
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    L5_2 = L5_2[1]
    L4_2 = L4_2(L5_2)
    A0_2.point_popup = L4_2
  end
  L4_2 = A1_2.top
  L5_2 = A1_2.height
  L5_2 = L5_2 / 2
  L4_2 = L4_2 + L5_2
  L5_2 = nil
  L6_2 = application
  L6_2 = L6_2.size
  L6_2 = L6_2.height
  L6_2 = L6_2 / 2
  if L4_2 < L6_2 then
    L6_2 = A0_2.point_popup
    L7_2 = L6_2
    L6_2 = L6_2.align
    L8_2 = "bottom"
    L9_2 = A1_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L5_2 = L6_2
  else
    L6_2 = A0_2.point_popup
    L7_2 = L6_2
    L6_2 = L6_2.align
    L8_2 = "top"
    L9_2 = A1_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L5_2 = L6_2
  end
  L5_2.center = false
  L6_2 = A0_2.point_popup
  L7_2 = L6_2
  L6_2 = L6_2.show
  L8_2 = L5_2
  L9_2 = A2_2
  L6_2(L7_2, L8_2, L9_2)
end

L33_1.show_point_popup = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = require
    L1_3 = "window.actions.depths_chaos.stage_start_wnd"
    L0_3 = L0_3(L1_3)
    L1_3 = A0_2.reskin
    L2_3 = A1_2
    L0_3 = L0_3(L1_3, L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.check_point_selected
    L1_3(L2_3)
    L1_3 = false
    L2_3 = L0_3._hire_setup
    if L2_3 then
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.show_hire_setup
      L4_3 = true
      L2_3 = L2_3(L3_3, L4_3)
      L1_3 = L2_3
    end
    L2_3 = L0_3.accepted
    if L2_3 or L1_3 then
      L2_3 = L3_1.instance
      L3_3 = L2_3.depths_chaos
      L4_3 = L3_3
      L3_3 = L3_3.get_user_used_squad
      L3_3 = L3_3(L4_3)
      L4_3 = L5_1.start_depths_chaos_battle
      L5_3 = {}
      L6_3 = A1_2
      L5_3.point_id = L6_3
      L6_3 = L0_3.multy_battle
      L5_3.use_multy = L6_3
      L4_3 = L4_3(L5_3)
      L6_3 = L2_3
      L5_3 = L2_3.execute
      L7_3 = L4_3
      L5_3 = L5_3(L6_3, L7_3)
      if L5_3 then
        A0_2.goblins = nil
        A0_2._update_mod = nil
        L5_3 = L13_1.send_start_stat
        L6_3 = L4_3
        L5_3(L6_3)
        L5_3 = L14_1
        L6_3 = L5_3
        L5_3 = L5_3.present
        L7_3 = L13_1.name
        L8_3 = {}
        L8_3.stage_id = 1
        L8_3.heroes = L3_3
        L8_3.type = "campaign"
        L9_3 = A0_2.reskin
        L8_3.reskin = L9_3
        L9_3 = A1_2
        L8_3.point_id = L9_3
        L5_3(L6_3, L7_3, L8_3)
      else
        L5_3 = log
        L5_3 = L5_3.info
        L6_3 = "failed start depths_chaos battle"
        L5_3(L6_3)
        L5_3 = L16_1.show
        L6_3 = {}
        L7_3 = TRSTR
        L7_3 = L7_3.ERROR
        L6_3.title = L7_3
        L7_3 = TRSTR
        L7_3 = L7_3["tournament.all_repeats.failed"]
        L6_3.text = L7_3
        L5_3(L6_3)
      end
    end
  end
  
  L2_2(L3_2, L4_2)
end

L33_1.on_room_click = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = L15_1
  L3_2 = "buffs"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.show
  L2_2(L3_2)
end

L33_1.on_buffs_MouseButtonClick = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = L20_1
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.show
  L2_2(L3_2)
end

L33_1.on_rating_MouseButtonClick = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = L21_1
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.show
  L2_2(L3_2)
end

L33_1.on_quests_MouseButtonClick = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = require
  L3_2 = "window.actions.depths_chaos.trophy_road_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L33_1.on_pass_root_MouseButtonClick = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.goblins
  if not L1_2 then
    L1_2 = {}
    L1_2.all = 0
    L1_2.done = 0
    A0_2.goblins = L1_2
    L1_2 = ipairs
    L2_2 = A0_2.buildings
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L6_2 = L5_2.dump_info
      L6_2 = L6_2.goblin
      if L6_2 then
        L6_2 = A0_2.goblins
        L7_2 = A0_2.goblins
        L7_2 = L7_2.all
        L7_2 = L7_2 + 1
        L6_2.all = L7_2
        L6_2 = L5_2.dump_info
        L6_2 = L6_2.goblin_state
        if L6_2 then
          L6_2 = A0_2.goblins
          L7_2 = A0_2.goblins
          L7_2 = L7_2.done
          L7_2 = L7_2 + 1
          L6_2.done = L7_2
        end
      end
    end
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "goblins"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = true
    L3_2 = L1_2
    L2_2 = L1_2.findWidget
    L4_2 = "goblins_label"
    L2_2 = L2_2(L3_2, L4_2)
    L4_2 = L1_2
    L3_2 = L1_2.findWidget
    L5_2 = "goblins_icon"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2.goblins
    L4_2 = L4_2.done
    L5_2 = "/"
    L6_2 = A0_2.goblins
    L6_2 = L6_2.all
    L4_2 = L4_2 .. L5_2 .. L6_2
    L2_2.caption = L4_2
    L4_2 = application
    L4_2 = L4_2.resources
    L5_2 = L4_2
    L4_2 = L4_2.GetDelayedImage
    L6_2 = "gamedata/art/depths_chaos/general/goblin_icon.nxi"
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.image = L4_2
  end
end

L33_1.update_goblins_info = L34_1

function L34_1(A0_2)
  local L1_2, L2_2
  L1_2 = L33_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.attach_team_set_btn
  L1_2(L2_2)
end

L33_1.on_screen_resize = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_hire_setup
    L2_3 = nil
    L0_3(L1_3, L2_3)
  end
  
  L2_2(L3_2, L4_2)
end

L33_1.on_team_set_MouseButtonClick = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = L17_1
  L3_2 = {}
  L3_2.to_battle = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.wait_close
  L3_2(L4_2)
  L3_2 = L2_2.accepted
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.update_team_panel
    L3_2(L4_2)
    L3_2 = true
    return L3_2
  end
end

L33_1.show_hire_setup = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.on_attack_panel_MouseButtonClick
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L33_1.on_add_coins_button_MouseButtonClick = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = L23_1.add_depths_chaos_attack
  L3_2 = {}
  L3_2.parent = A0_2
  L4_2 = A0_2.attack_label
  L3_2.drop_target = L4_2
  L2_2(L3_2)
end

L33_1.on_attack_panel_MouseButtonClick = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2
  L1_2 = A0_2.check_active
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L1_2 = L3_1.instance
  L2_2 = L1_2.depths_chaos
  L3_2 = L2_2
  L2_2 = L2_2.get_user_squad
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2[1]
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_map_model
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_last_point
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L1_2.depths_chaos
    L6_2 = L5_2
    L5_2 = L5_2.get_all_units_in_squad
    L5_2 = L5_2(L6_2)
    L6_2 = 0
    L7_2 = ipairs
    L8_2 = L5_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2.is_dead
      if not L12_2 then
        L12_2 = L11_2.unit_type
        L13_2 = L24_1.unit_type
        L13_2 = L13_2.pet
        if L12_2 ~= L13_2 then
          L6_2 = L6_2 + 1
        end
      end
    end
    L8_2 = L4_2
    L7_2 = L4_2.is_completed
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L8_2 = L3_2
      L7_2 = L3_2.last_stage
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L7_2 = A0_2._update_mod
        if not L7_2 then
          L8_2 = A0_2
          L7_2 = A0_2.start_thread
          
          function L9_2()
            local L0_3, L1_3, L2_3, L3_3
            A0_2._update_mod = true
            L0_3 = L25_1
            L1_3 = "completed"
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
              L1_3 = L1_3.do_reset
              L3_3 = L0_3.accepted
              L1_3(L2_3, L3_3)
              A0_2._update_mod = nil
            end
          end
          
          L7_2(L8_2, L9_2)
          L7_2 = true
          return L7_2
      end
      else
        L7_2 = A0_2._update_mod
        if not L7_2 then
          L8_2 = A0_2
          L7_2 = A0_2.start_thread
          
          function L9_2()
            local L0_3, L1_3, L2_3, L3_3
            A0_2._update_mod = true
            L0_3 = L25_1
            L1_3 = "continue"
            L0_3 = L0_3(L1_3)
            L2_3 = L0_3
            L1_3 = L0_3.show
            L1_3(L2_3)
            L2_3 = L0_3
            L1_3 = L0_3.wait_close
            L1_3(L2_3)
            L1_3 = L0_3.accepted
            if L1_3 then
              L1_3 = L0_3.accepted
              if L1_3 == "continue" then
                L1_3 = A0_2
                L2_3 = L1_3
                L1_3 = L1_3.do_reset
                L3_3 = "continue"
                L1_3(L2_3, L3_3)
                A0_2._update_mod = nil
              end
            end
          end
          
          L7_2(L8_2, L9_2)
          L7_2 = true
          return L7_2
        end
      end
    elseif L6_2 == 0 then
      L7_2 = A0_2._update_mod
      if not L7_2 then
        L8_2 = A0_2
        L7_2 = A0_2.start_thread
        
        function L9_2()
          local L0_3, L1_3, L2_3, L3_3
          A0_2._update_mod = true
          L0_3 = L25_1
          L1_3 = "loose"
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
            L1_3 = L1_3.do_reset
            L3_3 = L0_3.accepted
            L1_3(L2_3, L3_3)
            A0_2._update_mod = nil
          end
        end
        
        L7_2(L8_2, L9_2)
      end
      L7_2 = true
      return L7_2
    end
  end
end

L33_1.check_stage_is_complete = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = require
  L3_2 = "window.shop.shop_depths_chaos_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = nil
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L33_1.on_shop_MouseButtonClick = L34_1
L34_1 = 5

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.depths_chaos
  L3_2 = L2_2
  L2_2 = L2_2.get_season_units
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "action_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = 0.23
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "scene"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = Sandbox
  L6_2 = L6_2.Container
  L6_2 = L6_2()
  L5_2.object = L6_2
  L7_2 = Sandbox
  L7_2 = L7_2.ContainerMask
  L7_2 = L7_2()
  L8_2 = Sandbox
  L8_2 = L8_2.MaskMode
  L8_2 = L8_2.MASK_MODE_ALPHA
  L7_2.Mode = L8_2
  L8_2 = images
  L8_2 = L8_2.campaign_bp
  L8_2 = L8_2.mask
  L7_2.Image = L8_2
  L8_2 = {}
  L9_2 = 0
  L10_2 = 0
  L11_2 = L5_2.width
  L12_2 = L5_2.height
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L8_2[4] = L12_2
  L7_2.Rect = L8_2
  L8_2 = Sandbox
  L8_2 = L8_2.ImageBox
  L8_2 = L8_2()
  L9_2 = images
  L9_2 = L9_2.campaign_bp
  L9_2 = L9_2.frame
  L10_2 = L9_2.Texture
  L8_2.Texture = L10_2
  L11_2 = L8_2
  L10_2 = L8_2.SetTextureRect
  L12_2 = 0
  L13_2 = 0
  L14_2 = L9_2.Width
  L15_2 = L9_2.Height
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  L11_2 = L8_2
  L10_2 = L8_2.SetSize
  L12_2 = L5_2.width
  L13_2 = L5_2.height
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = L1_1.new
  L11_2 = {}
  L12_2 = Sandbox
  L12_2 = L12_2.SpriteBox
  L12_2 = L12_2()
  L11_2.Image = L8_2
  L13_2 = {}
  L14_2 = 0
  L15_2 = 0
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L11_2.Pos = L13_2
  L13_2 = {}
  L14_2 = L5_2.width
  L15_2 = L5_2.height
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L11_2.Size = L13_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L11_2 = Sandbox
  L11_2 = L11_2.Container
  L11_2 = L11_2()
  L12_2 = 0
  L13_2 = ipairs
  L14_2 = L2_2
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = L4_1
    L19_2 = L18_2
    L18_2 = L18_2.get_unit_icon
    L20_2 = L17_2
    L21_2 = nil
    L22_2 = nil
    L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
    L19_2 = L26_1.get_avatar_icon
    L20_2 = L18_2
    L19_2 = L19_2(L20_2)
    L21_2 = L11_2
    L20_2 = L11_2.AddObject
    L22_2 = L1_1.new
    L23_2 = {}
    L24_2 = Sandbox
    L24_2 = L24_2.Sprite
    L24_2 = L24_2()
    L23_2.Image = L19_2
    L25_2 = {}
    L26_2 = L12_2
    L27_2 = -30
    L25_2[1] = L26_2
    L25_2[2] = L27_2
    L23_2.Pos = L25_2
    L23_2[1] = L24_2
    L22_2, L23_2, L24_2, L25_2, L26_2, L27_2 = L22_2(L23_2)
    L20_2(L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)
    L12_2 = L12_2 + 200
  end
  L13_2 = L4_1
  L14_2 = L13_2
  L13_2 = L13_2.get_unit_icon
  L15_2 = L2_2[1]
  L16_2 = nil
  L17_2 = nil
  L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
  L14_2 = L26_1.get_avatar_icon
  L15_2 = L13_2
  L14_2 = L14_2(L15_2)
  L16_2 = L11_2
  L15_2 = L11_2.AddObject
  L17_2 = L1_1.new
  L18_2 = {}
  L19_2 = Sandbox
  L19_2 = L19_2.Sprite
  L19_2 = L19_2()
  L18_2.Image = L14_2
  L20_2 = {}
  L21_2 = L12_2
  L22_2 = -30
  L20_2[1] = L21_2
  L20_2[2] = L22_2
  L18_2.Pos = L20_2
  L18_2[1] = L19_2
  L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2 = L17_2(L18_2)
  L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)
  L16_2 = L11_2
  L15_2 = L11_2.GetTransformModificator
  L15_2 = L15_2(L16_2)
  L15_2.Scale = L4_2
  L16_2 = L7_2
  L15_2 = L7_2.AddObject
  L17_2 = L11_2
  L15_2(L16_2, L17_2)
  L16_2 = L6_2
  L15_2 = L6_2.AddObject
  L17_2 = L7_2
  L15_2(L16_2, L17_2)
  L16_2 = L6_2
  L15_2 = L6_2.AddObject
  L17_2 = L10_2
  L15_2(L16_2, L17_2)
  L15_2 = {}
  L16_2 = L34_1
  L15_2.timer = L16_2
  L16_2 = 200 * L4_2
  L15_2.step = L16_2
  L17_2 = L11_2
  L16_2 = L11_2.GetTransformModificator
  L16_2 = L16_2(L17_2)
  L15_2.tr = L16_2
  L16_2 = L12_2 * L4_2
  L15_2.width = L16_2
  A0_2._season_action_anim = L15_2
end

L33_1.fill_action = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._season_action_anim
  if not L2_2 then
    return
  end
  L2_2 = A0_2._season_action_anim_thread
  if L2_2 then
    return
  end
  L2_2 = A0_2._season_action_anim
  L3_2 = A0_2._season_action_anim
  L3_2 = L3_2.timer
  L3_2 = L3_2 - A1_2
  L2_2.timer = L3_2
  L2_2 = A0_2._season_action_anim
  L2_2 = L2_2.timer
  L3_2 = L34_1
  if L2_2 <= L3_2 then
    L2_2 = A0_2._season_action_anim
    L3_2 = A0_2._season_action_anim
    L3_2 = L3_2.timer
    L4_2 = L34_1
    L3_2 = L3_2 + L4_2
    L2_2.timer = L3_2
    L2_2 = Sandbox
    L2_2 = L2_2.LuaThread
    
    function L3_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
      L0_3 = 0
      L1_3 = 0.5
      L2_3 = A0_2._season_action_anim
      L2_3 = L2_3.step
      L3_3 = A0_2._season_action_anim
      L3_3 = L3_3.width
      L4_3 = A0_2._season_action_anim
      L4_3 = L4_3.tr
      L4_3 = L4_3.TranslateX
      L5_3 = L2_3 / L1_3
      L6_3 = L4_3 - L2_3
      while L0_3 < L1_3 do
        L7_3 = coroutine
        L7_3 = L7_3.yield
        L7_3 = L7_3()
        L0_3 = L0_3 + L7_3
        L8_3 = L5_3 * L7_3
        L4_3 = L4_3 - L8_3
        L8_3 = A0_2._season_action_anim
        L8_3 = L8_3.tr
        L9_3 = math
        L9_3 = L9_3.max
        L10_3 = L4_3
        L11_3 = L6_3
        L9_3 = L9_3(L10_3, L11_3)
        L8_3.TranslateX = L9_3
      end
      L7_3 = A0_2._season_action_anim
      L7_3 = L7_3.tr
      L7_3.TranslateX = L6_3
      L7_3 = -L3_3
      if L6_3 <= L7_3 then
        L7_3 = A0_2._season_action_anim
        L7_3 = L7_3.tr
        L7_3.TranslateX = 0
      end
      A0_2._season_action_anim_thread = nil
    end
    
    L2_2 = L2_2(L3_2)
    A0_2._season_action_anim_thread = L2_2
    L2_2 = A0_2.thread
    L3_2 = L2_2
    L2_2 = L2_2.AddThread
    L4_2 = A0_2._season_action_anim_thread
    L2_2(L3_2, L4_2)
  end
end

L33_1.update_season_action = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = require
  L3_2 = "window.actions.depths_chaos.season_packs"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L33_1.show_pack_window = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_pack_window
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L33_1.on_pack_bnt_MouseButtonClick = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_pack_window
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L33_1.on_action_icon_root_MouseButtonClick = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = require
  L3_2 = "window.actions.depths_chaos.rules"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L4_2 = A0_2.reskin
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
end

L33_1.on_rules_MouseButtonClick = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_goblin_popup
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L33_1.on_goblins_MouseButtonClick = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.goblin_popup
  if not L2_2 then
    L2_2 = L30_1
    L3_2 = A0_2.root
    L4_2 = A0_2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.goblin_popup = L2_2
  end
  L2_2 = {}
  L3_2 = L4_1.depths_chaos_settings
  L3_2 = L3_2.goblin_popup_show_rewards
  if not L3_2 then
    L3_2 = 3
  end
  L4_2 = nil
  L5_2 = ipairs
  L6_2 = L4_1.depths_chaos_goblin_rewards
  L6_2 = L6_2.by_type_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.pass_level
    if L10_2 == "legend" then
      L4_2 = L9_2.variants
      break
    end
  end
  if L4_2 then
    L5_2 = ipairs
    L6_2 = L4_2.by_id_sorted
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      if L8_2 <= L3_2 then
        L10_2 = nil
        L11_2 = L9_2.drop_type
        L12_2 = L24_1.drop_type
        L12_2 = L12_2.legend_titan_soul_stone
        if L11_2 == L12_2 then
          L11_2 = L24_1.extra_reward_type
          L10_2 = L11_2.legend_titan_soul_stone_rnd
        else
          L11_2 = L9_2.drop_type
          L12_2 = L24_1.drop_type
          L12_2 = L12_2.legend_soul_stone
          if L11_2 == L12_2 then
            L11_2 = L24_1.extra_reward_type
            L10_2 = L11_2.legend_soul_stone_rnd
          else
            L11_2 = L31_1.drop_type_to_reward_type
            L12_2 = L9_2.drop_type
            L11_2 = L11_2(L12_2)
            L10_2 = L11_2
          end
        end
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L2_2
        L13_2 = {}
        L13_2.type = L10_2
        L14_2 = L9_2.count
        L13_2.amount = L14_2
        L14_2 = tonumber
        L15_2 = L9_2.quality
        L14_2 = L14_2(L15_2)
        L13_2.id = L14_2
        L14_2 = L9_2.tag
        L13_2.tag = L14_2
        L11_2(L12_2, L13_2)
      end
    end
  end
  L5_2 = A0_2.goblin_popup
  L6_2 = L5_2
  L5_2 = L5_2.update_info
  L7_2 = {}
  L7_2.rewards = L2_2
  L8_2 = TRSTR
  L8_2 = L8_2["depths_chaos.goblin_info"]
  L7_2.title = L8_2
  L8_2 = TRSTR
  L8_2 = L8_2["season_battle.pass.reward_other"]
  L7_2.info_text = L8_2
  L8_2 = {}
  L8_2.is_mini_24 = true
  L7_2.conf = L8_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.goblin_popup
  L5_2 = L5_2.root
  L6_2 = L5_2
  L5_2 = L5_2.show_on_widget
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
end

L33_1.show_goblin_popup = L35_1
return L33_1
