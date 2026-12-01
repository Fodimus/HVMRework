local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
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
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.time"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.rewards_fill"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.season_battle.reward_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.defs"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.constants"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "utils.animation"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "utils.unit_utils"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "platform.social"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L1_1
L14_1 = L14_1(L15_1)
L14_1.name = "login_quest_modal"

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/login_quest/window.layout"
  A0_2._time = 0
end

L14_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.bind_ui
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_action
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
    return
  end
  L1_2 = L7_1
  L2_2 = A0_2.root
  L3_2 = "login_quest"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.sb_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_skin
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_rewards
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_window
  L4_2 = A0_2
  L3_2 = A0_2.is_registered
  L3_2, L4_2 = L3_2(L4_2)
  L1_2(L2_2, L3_2, L4_2)
end

L14_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "timer"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.timer = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "background_obj"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.background_obj = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero_name"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.hero_name = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "skin_name"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.skin_name = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero_scene"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.hero_scene = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "action_btn"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.action_btn = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "rewards_container"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.rewards_container = L2_2
  A0_2._ui = L1_2
end

L14_1.bind_ui = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L14_1.baseclass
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
      L3_2 = A0_2
      L2_2 = A0_2.close
      L2_2(L3_2)
    end
  end
end

L14_1.update = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L13_1.platform
  if L1_2 ~= "web" then
    L1_2 = false
    return L1_2
  end
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.login_quest
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.end_at
  if L4_2 then
    L4_2 = L3_2.end_at
    L4_2 = L3_2.end_at
    L4_2 = L2_2 < L4_2 and L4_2
  end
  L5_2 = L3_2.active
  if L5_2 and L4_2 and 0 < L4_2 then
    L5_2 = A0_2._ui
    L5_2 = L5_2.timer
    L6_2 = L5_1.timediff_tostring
    L7_2 = L4_2
    L6_2 = L6_2(L7_2)
    L5_2.caption = L6_2
    L5_2 = true
    return L5_2
  end
  L5_2 = false
  return L5_2
end

L14_1.check_action = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.login_quest
  L2_2 = L1_2
  L1_2 = L1_2.get_reward_def
  return L1_2(L2_2)
end

L14_1.get_reward_def = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_reward_def
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = L1_2.rewards
    if L2_2 then
      L2_2 = L1_2.rewards
      L2_2 = L2_2[1]
    end
  end
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = L6_1.prepear_reward_data
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.string_type
  if L4_2 == "skin" then
    return L3_2
  end
  L4_2 = nil
  return L4_2
end

L14_1.get_skin_reward = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2
  L1_2 = A0_2.get_skin_reward
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = L9_1.skins
    L2_2 = L2_2.by_id
    L3_2 = L1_2.id
    L2_2 = L2_2[L3_2]
  end
  if not L2_2 then
    return
  end
  L3_2 = L2_2.bg_name
  if not L3_2 then
    L3_2 = "gothic"
  end
  L4_2 = L8_1.setup_hero_back
  L5_2 = L3_2
  L6_2 = A0_2._ui
  L6_2 = L6_2.background_obj
  L4_2(L5_2, L6_2)
  L4_2 = A0_2._ui
  L4_2 = L4_2.hero_name
  L5_2 = L8_1.get_hero_name
  L6_2 = L2_2.hero_id
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = L8_1.skin_type_to_color
  L5_2 = L2_2.type
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2._ui
  L5_2 = L5_2.skin_name
  L6_2 = L4_2
  L7_2 = L8_1.get_skin_name
  L8_2 = L1_2.id
  L7_2 = L7_2(L8_2)
  L8_2 = " - "
  L9_2 = L4_2
  L10_2 = TRSTR
  L11_2 = "hero_skin."
  L12_2 = L10_1.skin_types
  L12_2 = L12_2._tostring
  L13_2 = L2_2.type
  L12_2 = L12_2[L13_2]
  L13_2 = "_skin"
  L11_2 = L11_2 .. L12_2 .. L13_2
  L10_2 = L10_2[L11_2]
  L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2
  L5_2.caption = L6_2
  L6_2 = A0_2
  L5_2 = A0_2.show_hero
  L7_2 = L2_2
  L8_2 = L3_2
  L5_2(L6_2, L7_2, L8_2)
end

L14_1.setup_skin = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = A0_2._ui
  L3_2 = L3_2.hero_scene
  if not L3_2 then
    return
  end
  L4_2 = A0_2.skeleton
  if L4_2 then
    L4_2 = A0_2.thread
    L5_2 = L4_2
    L4_2 = L4_2.RemoveThread
    L6_2 = A0_2.skeleton
    L6_2 = L6_2.controller
    L4_2(L5_2, L6_2)
  end
  L4_2 = Sandbox
  L4_2 = L4_2.ContainerBlend
  L4_2 = L4_2()
  L6_2 = L4_2
  L5_2 = L4_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L6_2 = L3_2.width
  L7_2 = L3_2.height
  L8_2 = Sandbox
  L8_2 = L8_2.Vector2f
  L9_2 = L6_2 * 0.5
  L10_2 = L7_2 * 0.84
  L8_2 = L8_2(L9_2, L10_2)
  L5_2.Translate = L8_2
  L8_2 = L9_1.units
  L8_2 = L8_2.by_id
  L9_2 = A1_2.hero_id
  L8_2 = L8_2[L9_2]
  L9_2 = L8_2 or L9_2
  if L8_2 then
    L9_2 = L12_1.is_premium
    L10_2 = L8_2.id
    L9_2 = L9_2(L10_2)
  end
  if L9_2 then
    L10_2 = application
    L10_2 = L10_2.resources
    L11_2 = L10_2
    L10_2 = L10_2.GetDelayedImage
    L12_2 = "gamedata/art/common/heroes_stands/hero_stand_leg.nxi"
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      goto lbl_53
    end
  end
  L10_2 = application
  L10_2 = L10_2.resources
  L11_2 = L10_2
  L10_2 = L10_2.GetDelayedImage
  L12_2 = "gamedata/art/common/heroes_stands/hero_stand_"
  L13_2 = A2_2
  L14_2 = ".nxi"
  L12_2 = L12_2 .. L13_2 .. L14_2
  L10_2 = L10_2(L11_2, L12_2)
  ::lbl_53::
  if L10_2 then
    L12_2 = L10_2
    L11_2 = L10_2.SetSize
    L13_2 = 125
    L14_2 = 60
    L11_2(L12_2, L13_2, L14_2)
    L12_2 = L4_2
    L11_2 = L4_2.AddObject
    L13_2 = L0_1.new
    L14_2 = {}
    L15_2 = Sandbox
    L15_2 = L15_2.Sprite
    L15_2 = L15_2()
    L14_2.Image = L10_2
    L16_2 = {}
    L17_2 = -62
    L18_2 = -23
    L16_2[1] = L17_2
    L16_2[2] = L18_2
    L14_2.Pos = L16_2
    L14_2[1] = L15_2
    L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L13_2(L14_2)
    L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  end
  L11_2 = A1_2.skelet
  if L11_2 then
    L11_2 = L9_1
    L12_2 = L11_2
    L11_2 = L11_2.get_animations_info
    L13_2 = A1_2.skelet
    L11_2 = L11_2(L12_2, L13_2)
  end
  if not L11_2 then
    return
  end
  L12_2 = L11_1.load_skeleton_animation
  L13_2 = {}
  L14_2 = A1_2.skelet
  L13_2.skelet = L14_2
  L13_2.shared = true
  L14_2 = L11_2.scale
  L13_2.scale = L14_2
  L12_2 = L12_2(L13_2)
  L13_2 = A0_2.thread
  L14_2 = L13_2
  L13_2 = L13_2.AddThread
  L15_2 = L12_2.controller
  L13_2(L14_2, L15_2)
  A0_2.skeleton = L12_2
  L13_2 = A0_2.skeleton
  L13_2 = L13_2.controller
  L14_2 = L13_2
  L13_2 = L13_2.StartAnimation
  L15_2 = "Idle"
  L16_2 = true
  L13_2(L14_2, L15_2, L16_2)
  L14_2 = L4_2
  L13_2 = L4_2.AddObject
  L15_2 = L12_2.container
  L13_2(L14_2, L15_2)
  L3_2.object = L4_2
end

L14_1.show_hero = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.is_user_registered_on_portal
  return L1_2(L2_2)
end

L14_1.is_registered = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._ui
  L2_2 = L2_2.action_btn
  if A1_2 then
    L4_2 = L2_2
    L3_2 = L2_2.changeWidgetSkin
    L5_2 = "nx_common_green_button"
    L3_2(L4_2, L5_2)
    L3_2 = TRSTR
    L3_2 = L3_2["rewards_path.get"]
    L2_2.caption = L3_2
  else
    L3_2 = TRSTR
    L3_2 = L3_2["login_quest.register"]
    L2_2.caption = L3_2
  end
end

L14_1.update_window = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = A0_2._ui
  L1_2 = L1_2.rewards_container
  L3_2 = L1_2
  L2_2 = L1_2.destroyAllChilds
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_reward_def
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.rewards
    if L3_2 then
      goto lbl_13
    end
  end
  L3_2 = {}
  ::lbl_13::
  L4_2 = math
  L4_2 = L4_2.max
  L5_2 = 0
  L6_2 = #L3_2
  L6_2 = L6_2 - 1
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 46
  L6_2 = math
  L6_2 = L6_2.max
  L7_2 = 0
  L8_2 = math
  L8_2 = L8_2.floor
  L9_2 = L1_2.width
  L10_2 = L4_2 * L5_2
  L9_2 = L9_2 - L10_2
  L9_2 = L9_2 / 2
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L8_2(L9_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  L7_2 = 2
  L8_2 = #L3_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L3_2[L10_2]
    L13_2 = L1_2
    L12_2 = L1_2.createWidget
    L14_2 = "Widget"
    L15_2 = "PanelEmpty"
    L16_2 = MyGUI
    L16_2 = L16_2.IntCoord
    L17_2 = L10_2 - 2
    L17_2 = L17_2 * L5_2
    L17_2 = L6_2 + L17_2
    L18_2 = 0
    L19_2 = 40
    L20_2 = 40
    L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
    L17_2 = MyGUI
    L17_2 = L17_2.Align
    L17_2 = L17_2()
    L18_2 = "reward_"
    L19_2 = L10_2
    L18_2 = L18_2 .. L19_2
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L13_2 = L3_1.setup_button_click
    L14_2 = L12_2
    
    function L15_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_reward_popup
      L2_3 = L11_2
      L3_3 = L12_2
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L13_2(L14_2, L15_2)
    L13_2 = L6_1.fill_event_reward
    L14_2 = L12_2
    L15_2 = L6_1.prepear_reward_data
    L16_2 = L11_2
    L15_2 = L15_2(L16_2)
    L16_2 = {}
    L16_2.TextAlign = "HCenter Bottom"
    L16_2.hide_tick = true
    L16_2.is_small = true
    L13_2(L14_2, L15_2, L16_2)
  end
end

L14_1.fill_rewards = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.is_registered
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = L13_1.login
    L2_2 = true
    L1_2(L2_2)
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L4_1.login_quest_collect_reward
    L1_3 = {}
    L0_3 = L0_3(L1_3)
    L1_3 = L2_1.instance
    L2_3 = L1_3
    L1_3 = L1_3.execute_drop
    L3_3 = L0_3
    L1_3 = L1_3(L2_3, L3_3)
    if L1_3 then
      L2_3 = L8_1.stat_rewards
      L3_3 = L0_3.rewards
      L4_3 = {}
      L5_3 = "login_quest"
      L4_3[1] = L5_3
      L5_3 = {}
      L5_3.mechanics = "login_quest"
      L2_3(L3_3, L4_3, L5_3)
      L2_3 = L3_1.drop_rewards
      L3_3 = A0_2._ui
      L3_3 = L3_3.rewards_container
      L4_3 = L1_3
      L2_3(L3_3, L4_3)
      L3_3 = L1_3
      L2_3 = L1_3.free
      L2_3(L3_3)
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.close
      L2_3(L3_3)
    end
  end
  
  L1_2(L2_2, L3_2)
end

L14_1.on_action_btn_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = {}
  L4_2 = A1_2.type
  L3_2.reward_type = L4_2
  L4_2 = A1_2.type
  L5_2 = L10_1.extra_reward_type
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
  L4_2 = A1_2.amount
  L3_2.reward_amount = L4_2
  L4_2 = A1_2.variants
  L3_2.reward_variants = L4_2
  L4_2 = A0_2.sb_popup
  L5_2 = L4_2
  L4_2 = L4_2.update_info
  L6_2 = L7_1.get_reward_info
  L7_2 = L3_2
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L6_2 = L6_1.get_popup_reward_info
    L7_2 = A1_2
    L6_2 = L6_2(L7_2)
  end
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.sb_popup
  L4_2 = L4_2.root
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

L14_1.show_reward_popup = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L14_1.on_close_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L8_1.resize_hero_back
  L2_2 = A0_2._ui
  L2_2 = L2_2.background_obj
  L1_2(L2_2)
end

L14_1.on_screen_resize = L15_1
return L14_1
