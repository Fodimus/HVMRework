local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.tab_bar"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.modal_base"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.notification_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.time"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.animation"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.anim.chest"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.rewards_fill"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.utils"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.season_battle.reward_popup"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.choose_pass.choose_fortune_pass_modal"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.item_cell"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.vip.vip_shop_modal"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.actions.fortune.fortune_tab"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "window.actions.fortune.shop_tab"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "window.actions.fortune.top_tab"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "window.challenge.all_rewards_popup"
L20_1 = L20_1(L21_1)
L21_1 = L0_1.class
L22_1 = L4_1
L21_1 = L21_1(L22_1)
L21_1.name = "fortune_modal"

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L21_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/actions/fortune/fortune_window.layout"
  A0_2.action_name = "fortune_action"
  A0_2._time = 0
  L2_2 = {}
  L3_2 = L17_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.fortune = L3_2
  L3_2 = L19_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.top = L3_2
  L3_2 = L18_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.shop = L3_2
  A0_2.tabs = L2_2
  L2_2 = A1_2 or L2_2
  if not A1_2 then
    L2_2 = "fortune"
  end
  A0_2._active_tab = L2_2
end

L21_1._init = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L21_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L20_1
  L2_2 = A0_2.root
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.all_rewards_popup = L1_2
  L1_2 = L1_1
  L2_2 = A0_2
  L3_2 = "tabs_panel"
  L4_2 = A0_2.tabs
  L5_2 = A0_2._active_tab
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  A0_2.tab_bar = L1_2
  L1_2 = L5_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = A0_2.action_name
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.action = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.send_open_stat
  L2_2(L3_2)
  L2_2 = A0_2.action
  L2_2 = L2_2.def
  L2_2 = L2_2.special_text
  if L2_2 then
    L2_2 = A0_2.action
    L2_2 = L2_2.def
    L2_2 = L2_2.special_text
    if L2_2 ~= "" then
      L2_2 = A0_2.root
      L3_2 = L2_2
      L2_2 = L2_2.findWidget
      L4_2 = "goto_fortune"
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = TRSTR
      L4_2 = "fortune.name_"
      L5_2 = A0_2.action
      L5_2 = L5_2.def
      L5_2 = L5_2.id
      L4_2 = L4_2 .. L5_2
      L3_2 = L3_2[L4_2]
      L2_2.caption = L3_2
    end
  end
  L2_2 = L13_1
  L3_2 = A0_2.root
  L4_2 = "fortune"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.sb_popup = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_dots
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_timer
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_background
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_info
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_animations
  L2_2(L3_2)
end

L21_1.on_show = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L21_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_info
  L1_2(L2_2)
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.get_current_tab
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.on_show_modal
    if L2_2 then
      L3_2 = L1_2
      L2_2 = L1_2.on_show_modal
      L2_2(L3_2)
    end
  end
end

L21_1.on_show_modal = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.action
  L1_2 = L1_2.def
  L1_2 = L1_2.bg
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "bg"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/"
  L6_2 = L1_2
  L5_2 = L5_2 .. L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.image = L3_2
end

L21_1.setup_background = L22_1

function L22_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.action
  L1_2 = L1_2.def
  L1_2 = L1_2.season_def
  A0_2._season_def = L1_2
  L1_2 = A0_2._season_def
  L1_2 = L1_2.unique_rewards
  A0_2._unique_rewards = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_unique_rewards
  L1_2(L2_2)
end

L21_1.fill_data = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "unic_rewards_lb"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["fortune.chest_info"]
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.set_pass
  L1_2(L2_2)
end

L21_1.set_info = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L5_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.fortune
  L4_2 = L2_2
  L3_2 = L2_2.have_pass
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "pass_wnd"
  L4_2 = L4_2(L5_2, L6_2)
  if L3_2 then
    L6_2 = L4_2
    L5_2 = L4_2.changeWidgetSkin
    L7_2 = "nx_common_green_button"
    L5_2(L6_2, L7_2)
    L5_2 = TRSTR
    L5_2 = L5_2["collection.rewards"]
    L4_2.caption = L5_2
  else
    L6_2 = L4_2
    L5_2 = L4_2.changeWidgetSkin
    L7_2 = "nx_common_gold_button"
    L5_2(L6_2, L7_2)
    L5_2 = TRSTR
    L5_2 = L5_2.ACTIVATE
    L4_2.caption = L5_2
  end
  L5_2 = A0_2.pass_anim
  if not L5_2 then
    L5_2 = Sandbox
    L5_2 = L5_2.ContainerBlend
    L5_2 = L5_2()
    L7_2 = L5_2
    L6_2 = L5_2.GetTransformModificator
    L6_2 = L6_2(L7_2)
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "pass_animation"
    L7_2 = L7_2(L8_2, L9_2)
    if not L7_2 then
      return
    end
    L8_2 = L7_2.width
    L9_2 = L7_2.height
    L10_2 = Sandbox
    L10_2 = L10_2.Vector2f
    L11_2 = L8_2 * 0.5
    L12_2 = L9_2 * 0.5
    L12_2 = L12_2 + 4
    L10_2 = L10_2(L11_2, L12_2)
    L6_2.Translate = L10_2
    L10_2 = L9_1.load_skeleton_animation
    L11_2 = {}
    L11_2.skelet = "/images/animations/fortune_pass.nxa"
    L11_2.scale = 0.47
    L10_2 = L10_2(L11_2)
    L11_2 = L10_2.controller
    L12_2 = L11_2
    L11_2 = L11_2.StartAnimation
    L13_2 = "loop"
    L14_2 = true
    L11_2(L12_2, L13_2, L14_2)
    L11_2 = L7_2.Thread
    L12_2 = L11_2
    L11_2 = L11_2.AddThread
    L13_2 = L10_2.controller
    L11_2(L12_2, L13_2)
    L7_2.object = L5_2
    L12_2 = L5_2
    L11_2 = L5_2.AddObject
    L13_2 = L10_2.container
    L11_2(L12_2, L13_2)
    A0_2.pass_anim = L10_2
  end
end

L21_1.set_pass = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "fortune_chest_animation"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L10_1
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.load
  L5_2 = {}
  L5_2.type = "fortune_chest"
  L5_2.animation_name = "/images/chests.nxa#fortune_chest"
  L5_2.widget = L1_2
  L5_2.shadow = false
  L6_2 = {}
  L7_2 = L1_2.width
  L7_2 = L7_2 * 0.5
  L8_2 = L1_2.height
  L8_2 = L8_2 * 0.5
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.pos = L6_2
  L5_2.scale = 0.44
  L3_2(L4_2, L5_2)
  A0_2._fortune_chest_anim = L2_2
  L3_2 = A0_2._fortune_chest_anim
  L4_2 = L3_2
  L3_2 = L3_2.play
  L5_2 = "static"
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "skin_animation"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._unique_rewards
  L4_2 = L4_2.by_variant
  L4_2 = L4_2[1]
  L5_2 = L3_1.skins
  L5_2 = L5_2.by_id
  L6_2 = L4_2.id
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.skelet
  L6_2 = L3_1
  L7_2 = L6_2
  L6_2 = L6_2.get_animations_info
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L8_1.get_skelet_fly_tr
    L8_2 = L5_2
    L7_2 = L7_2(L8_2)
    L8_2 = L7_2 * 90
    L9_2 = L12_1.create_delayed_container
    L10_2 = {}
    L11_2 = {}
    L12_2 = 0
    L13_2 = -50
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L10_2.pos = L11_2
    L9_2 = L9_2(L10_2)
    L11_2 = L9_2
    L10_2 = L9_2.GetTransformModificator
    L10_2 = L10_2(L11_2)
    L11_2 = L10_2.ScaleX
    L11_2 = -L11_2
    L10_2.ScaleX = L11_2
    L11_2 = Sandbox
    L11_2 = L11_2.Vector2f
    L12_2 = L3_2.width
    L12_2 = L12_2 * 0.5
    L13_2 = L3_2.height
    L13_2 = L13_2 * 0.85
    L13_2 = L13_2 + L8_2
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.Translate = L11_2
    L11_2 = L9_1.load_skeleton_animation
    L12_2 = {}
    L12_2.skelet = L5_2
    L12_2.shared = true
    L13_2 = L6_2.scale
    L13_2 = L13_2 * 0.9
    L12_2.scale = L13_2
    L11_2 = L11_2(L12_2)
    L12_2 = L3_2.Thread
    L13_2 = L12_2
    L12_2 = L12_2.AddThread
    L14_2 = L11_2.controller
    L12_2(L13_2, L14_2)
    L12_2 = L11_2.controller
    L13_2 = L12_2
    L12_2 = L12_2.StartAnimation
    L14_2 = "Idle"
    L15_2 = 0
    L12_2(L13_2, L14_2, L15_2)
    L13_2 = L9_2
    L12_2 = L9_2.AddObject
    L14_2 = L11_2.container
    L12_2(L13_2, L14_2)
    L3_2.object = L9_2
  end
end

L21_1.load_animations = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.reward_type
  L2_2 = L2_2.skin
  if A0_2 == L2_2 then
    L2_2 = L3_1.skins
    L2_2 = L2_2.by_id
    L2_2 = L2_2[A1_2]
    L3_2 = L2_2.type
    L4_2 = L2_1.skin_types
    L4_2 = L4_2.rare
    if L3_2 == L4_2 then
      L3_2 = 5
      return L3_2
    else
      L3_2 = 4
      return L3_2
    end
  else
    L2_2 = L2_1.reward_type
    L2_2 = L2_2.relic
    if A0_2 == L2_2 then
      L2_2 = 1
      return L2_2
    else
      L2_2 = L2_1.reward_type
      L2_2 = L2_2.avatar
      if A0_2 ~= L2_2 then
        L2_2 = L2_1.reward_type
        L2_2 = L2_2.pet_coins
        if A0_2 ~= L2_2 then
          goto lbl_37
        end
      end
      L2_2 = 3
      do return L2_2 end
      goto lbl_43
      ::lbl_37::
      L2_2 = L2_1.extra_reward_type
      L2_2 = L2_2.rune_rnd
      if A0_2 == L2_2 then
        L2_2 = 2
        return L2_2
      end
    end
  end
  ::lbl_43::
  L2_2 = 0
  return L2_2
end

L23_1 = {}
L23_1["#ff42ff"] = "#65035f"
L23_1["#ff861a"] = "#8a4100"
L23_1["#91ff1c"] = "#236000"

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L1_2 = L5_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.fortune
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "unique_rewards_container"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.destroyAllChilds
  L4_2(L5_2)
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = A0_2._unique_rewards
  L6_2 = L6_2.by_variant_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L4_2
    L12_2 = {}
    L13_2 = L9_2.type
    L12_2.type = L13_2
    L13_2 = L9_2.tag
    L12_2.tag = L13_2
    L13_2 = L9_2.id
    L12_2.id = L13_2
    L13_2 = L9_2.amount
    L12_2.amount = L13_2
    L13_2 = L9_2.variant
    L12_2.variant = L13_2
    L13_2 = L22_1
    L14_2 = L9_2.type
    L15_2 = L9_2.id
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.priority = L13_2
    L10_2(L11_2, L12_2)
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L4_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.priority
    L3_3 = A1_3.priority
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = L4_2
  L7_2 = 1
  L8_2 = {}
  L9_2 = L2_1.drop_type
  L9_2 = L9_2.legend_soul_stone
  L8_2.drop_type = L9_2
  L9_2 = L3_1.fortune_settings
  L9_2 = L9_2.guaranteed_drop_amount
  L8_2.amount = L9_2
  L9_2 = L2_1.reward_type
  L9_2 = L9_2.item
  L8_2.type = L9_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L8_2 - 1
    L10_2 = L10_2 * 38
    L10_2 = 190 - L10_2
    L11_2 = nil
    L12_2 = nil
    L13_2 = 18
    L14_2 = 22
    L16_2 = L2_2
    L15_2 = L2_2.unique_rewards_is_taken
    L17_2 = L1_2
    L18_2 = L9_2.variant
    L15_2 = L15_2(L16_2, L17_2, L18_2)
    L16_2 = L9_2.drop_type
    if L16_2 then
      L17_2 = L3_2
      L16_2 = L3_2.createWidget
      L18_2 = "Widget"
      L19_2 = "nx_item_drop_36x36"
      L20_2 = MyGUI
      L20_2 = L20_2.IntCoord
      L21_2 = L10_2 + 3
      L22_2 = 4
      L23_2 = 30
      L24_2 = 30
      L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
      L21_2 = MyGUI
      L21_2 = L21_2.Align
      L21_2 = L21_2()
      L22_2 = ""
      L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
      L16_2.inheritsPick = false
      L18_2 = L16_2
      L17_2 = L16_2.findSkinWidget
      L19_2 = "icon"
      L17_2 = L17_2(L18_2, L19_2)
      L18_2 = images
      L18_2 = L18_2.icons
      L18_2 = L18_2.loot
      L18_2 = L18_2.icon_legend_sphere
      L17_2.image = L18_2
      L19_2 = {}
      L20_2 = L8_1.get_legend_hero_color
      L20_2 = L20_2()
      L19_2.color = L20_2
      L20_2 = TRSTR
      L20_2 = L20_2["fortune.popup.legend_soul_stone"]
      L19_2.title = L20_2
      L21_2 = L16_2
      L20_2 = L16_2.eventMouseButtonPressed
      
      function L22_2(A0_3)
        local L1_3, L2_3, L3_3
        L1_3 = A0_2.sb_popup
        L2_3 = L1_3
        L1_3 = L1_3.update_info
        L3_3 = L19_2
        L1_3(L2_3, L3_3)
        L1_3 = A0_2.sb_popup
        L1_3 = L1_3.root
        L2_3 = L1_3
        L1_3 = L1_3.show_on_widget
        L3_3 = A0_3
        L1_3(L2_3, L3_3)
      end
      
      L20_2(L21_2, L22_2)
    else
      L16_2 = L9_2.type
      L17_2 = L2_1.reward_type
      L17_2 = L17_2.skin
      if L16_2 == L17_2 then
        L16_2 = L11_1.create_skin_item
        L17_2 = L3_2
        L18_2 = L9_2.id
        L19_2 = "ui/actions/fortune/skin_reward.layout"
        L20_2 = L15_2
        L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
        L11_2 = L16_2
        L16_2 = MyGUI
        L16_2 = L16_2.IntPoint
        L17_2 = L10_2
        L18_2 = L11_2.top
        L16_2 = L16_2(L17_2, L18_2)
        L11_2.position = L16_2
        L11_2.inheritsPick = false
        L13_2 = 21
        if L15_2 then
          L16_2 = L3_1.skins
          L16_2 = L16_2.by_id
          L17_2 = L9_2.id
          L16_2 = L16_2[L17_2]
          L17_2 = L8_1.skin_type_to_color
          L18_2 = L16_2.type
          L17_2 = L17_2(L18_2)
          L18_2 = L23_1[L17_2]
          if not L18_2 then
            L18_2 = L17_2
          end
          L20_2 = L11_2
          L19_2 = L11_2.findSkinWidget
          L21_2 = "hero_frame"
          L19_2 = L19_2(L20_2, L21_2)
          L19_2.colour = L18_2
        end
        L16_2 = {}
        L17_2 = L9_2.id
        L16_2.reward_id = L17_2
        L16_2.reward_tag = ""
        L17_2 = L9_2.type
        L16_2.reward_type = L17_2
        L12_2 = L16_2
      else
        L16_2 = L9_2.type
        L17_2 = L2_1.reward_type
        L17_2 = L17_2.relic
        if L16_2 == L17_2 then
          L16_2 = L11_1.create_relic_item
          L17_2 = L3_2
          L18_2 = L9_2
          L19_2 = {}
          L19_2.layout = "ui/actions/fortune/relic_reward.layout"
          L20_2 = {}
          L20_2.completed = false
          L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
          L11_2 = L16_2
          L16_2 = MyGUI
          L16_2 = L16_2.IntPoint
          L17_2 = L10_2
          L18_2 = 0
          L16_2 = L16_2(L17_2, L18_2)
          L11_2.position = L16_2
          L11_2.inheritsPick = false
          L16_2 = MyGUI
          L16_2 = L16_2.IntSize
          L17_2 = 38
          L18_2 = 38
          L16_2 = L16_2(L17_2, L18_2)
          L11_2.size = L16_2
          if L15_2 then
            L17_2 = L11_2
            L16_2 = L11_2.findSkinWidget
            L18_2 = "normal_icon"
            L16_2 = L16_2(L17_2, L18_2)
            L16_2.colour = "#969696"
            L16_2 = L3_1.relics
            L16_2 = L16_2.by_id
            L17_2 = L9_2.id
            L16_2 = L16_2[L17_2]
            L17_2 = L8_1.quality_to_color
            L18_2 = L16_2.quality
            L17_2 = L17_2(L18_2)
            L18_2 = L23_1[L17_2]
            if not L18_2 then
              L18_2 = L17_2
            end
            L20_2 = L11_2
            L19_2 = L11_2.findSkinWidget
            L21_2 = "normal_frame"
            L19_2 = L19_2(L20_2, L21_2)
            L19_2.colour = L18_2
          end
          L16_2 = {}
          L17_2 = L9_2.id
          L16_2.reward_id = L17_2
          L17_2 = L9_2.tag
          L16_2.reward_tag = L17_2
          L17_2 = L9_2.type
          L16_2.reward_type = L17_2
          L12_2 = L16_2
        else
          L16_2 = L9_2.type
          L17_2 = L2_1.reward_type
          L17_2 = L17_2.avatar
          if L16_2 == L17_2 then
            L16_2 = MyGUI
            L16_2 = L16_2.LayoutManager
            L16_2 = L16_2.getInstancePtr
            L16_2 = L16_2()
            L17_2 = L16_2
            L16_2 = L16_2.loadLayout
            L18_2 = "ui/actions/fortune/avatar_reward.layout"
            L19_2 = ""
            L20_2 = L3_2
            L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
            L11_2 = L16_2[1]
            L17_2 = L11_2
            L16_2 = L11_2.findWidget
            L18_2 = "icon"
            L16_2 = L16_2(L17_2, L18_2)
            L17_2 = L12_1.get_avatar_image
            L18_2 = L9_2.tag
            L17_2 = L17_2(L18_2)
            L16_2.image = L17_2
            L17_2 = L11_2
            L16_2 = L11_2.findWidget
            L18_2 = "frame"
            L16_2 = L16_2(L17_2, L18_2)
            L16_2.multistate = 1
            L16_2 = MyGUI
            L16_2 = L16_2.IntPoint
            L17_2 = L10_2 + 3
            L18_2 = 2
            L16_2 = L16_2(L17_2, L18_2)
            L11_2.position = L16_2
            L11_2.inheritsPick = false
            if L15_2 then
              L17_2 = L11_2
              L16_2 = L11_2.findWidget
              L18_2 = "icon"
              L16_2 = L16_2(L17_2, L18_2)
              L16_2.colour = "#969696"
              L17_2 = L11_2
              L16_2 = L11_2.findWidget
              L18_2 = "frame"
              L16_2 = L16_2(L17_2, L18_2)
              L16_2.colour = "#969696"
            end
            L16_2 = {}
            L17_2 = L9_2.type
            L16_2.reward_type = L17_2
            L17_2 = L9_2.tag
            L16_2.reward_tag = L17_2
            L12_2 = L16_2
          else
            L16_2 = L9_2.type
            L17_2 = L2_1.reward_type
            L17_2 = L17_2.pet_coins
            if L16_2 == L17_2 then
              L17_2 = L3_2
              L16_2 = L3_2.createWidget
              L18_2 = "ItemWidget"
              L19_2 = "nx_item_38x33_text"
              L20_2 = MyGUI
              L20_2 = L20_2.IntCoord
              L21_2 = L10_2
              L22_2 = 3
              L23_2 = 38
              L24_2 = 33
              L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
              L21_2 = MyGUI
              L21_2 = L21_2.Align
              L21_2 = L21_2()
              L22_2 = ""
              L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
              L17_2 = L15_1.resource_cell
              L18_2 = L16_2
              L19_2 = {}
              L19_2.resource_name = "pet_coins"
              L17_2(L18_2, L19_2)
              L16_2.inheritsPick = false
              if L15_2 then
                L18_2 = L16_2
                L17_2 = L16_2.findSkinWidget
                L19_2 = "normal_icon"
                L17_2 = L17_2(L18_2, L19_2)
                L17_2.colour = "#969696"
              end
              L17_2 = {}
              L17_2.color = "#efd955"
              L18_2 = TRSTR
              L18_2 = L18_2.pet_coins
              L19_2 = " x"
              L20_2 = L9_2.amount
              L18_2 = L18_2 .. L19_2 .. L20_2
              L17_2.title = L18_2
              L18_2 = TRSTR
              L18_2 = L18_2["pet_coins.descr"]
              L17_2.description = L18_2
              L19_2 = L16_2
              L18_2 = L16_2.eventMouseButtonPressed
              
              function L20_2(A0_3)
                local L1_3, L2_3, L3_3
                L1_3 = A0_2.sb_popup
                L2_3 = L1_3
                L1_3 = L1_3.update_info
                L3_3 = L17_2
                L1_3(L2_3, L3_3)
                L1_3 = A0_2.sb_popup
                L1_3 = L1_3.root
                L2_3 = L1_3
                L1_3 = L1_3.show_on_widget
                L3_3 = A0_3
                L1_3(L2_3, L3_3)
              end
              
              L18_2(L19_2, L20_2)
            else
              L16_2 = L9_2.type
              L17_2 = L2_1.extra_reward_type
              L17_2 = L17_2.rune_rnd
              if L16_2 == L17_2 then
                L16_2 = tonumber
                L17_2 = L9_2.tag
                L16_2 = L16_2(L17_2)
                L17_2 = L11_1.fill_rune_rnd
                L18_2 = L3_2
                L19_2 = {}
                L19_2.quality = L16_2
                L20_2 = {}
                L20_2.scale = 0.8
                L20_2.x = L10_2
                L20_2.y = 0
                L20_2.disabled = L15_2
                L17_2 = L17_2(L18_2, L19_2, L20_2)
                L18_2 = L8_1.quality_to_color
                L19_2 = L16_2
                L18_2 = L18_2(L19_2)
                L19_2 = L8_1.quality_to_name
                L20_2 = L16_2
                L19_2 = L19_2(L20_2)
                L20_2 = "#efd955"
                L18_2 = L18_2 .. L19_2 .. L20_2
                L19_2 = L0_1.format
                L20_2 = {}
                L21_2 = TRSTR
                L21_2 = L21_2["rnd_rune.quality"]
                L20_2.quality = L18_2
                L20_2[1] = L21_2
                L19_2 = L19_2(L20_2)
                L20_2 = {}
                L20_2.color = "#efd955"
                L21_2 = L19_2
                L22_2 = " x"
                L23_2 = L9_2.amount
                L21_2 = L21_2 .. L22_2 .. L23_2
                L20_2.title = L21_2
                L21_2 = TRSTR
                L21_2 = L21_2["rune.descr"]
                L20_2.description = L21_2
                L22_2 = L17_2
                L21_2 = L17_2.eventMouseButtonPressed
                
                function L23_2(A0_3)
                  local L1_3, L2_3, L3_3
                  L1_3 = A0_2.sb_popup
                  L2_3 = L1_3
                  L1_3 = L1_3.update_info
                  L3_3 = L20_2
                  L1_3(L2_3, L3_3)
                  L1_3 = A0_2.sb_popup
                  L1_3 = L1_3.root
                  L2_3 = L1_3
                  L1_3 = L1_3.show_on_widget
                  L3_3 = A0_3
                  L1_3(L2_3, L3_3)
                end
                
                L21_2(L22_2, L23_2)
              end
            end
          end
        end
      end
    end
    if L15_2 then
      L17_2 = L3_2
      L16_2 = L3_2.createWidget
      L18_2 = "Widget"
      L19_2 = "nx_common_choose_tick"
      L20_2 = MyGUI
      L20_2 = L20_2.IntCoord
      L21_2 = L10_2 + L13_2
      L22_2 = L14_2
      L23_2 = 18
      L24_2 = 14
      L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
      L21_2 = MyGUI
      L21_2 = L21_2.Align
      L21_2 = L21_2()
      L22_2 = MyGUI
      L22_2 = L22_2.WidgetStyle
      L22_2 = L22_2.Overlapped
      L23_2 = ""
      L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
      L16_2.inheritsPick = true
    end
    if L11_2 then
      L17_2 = L11_2
      L16_2 = L11_2.eventMouseButtonPressed
      
      function L18_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.show_sb_poppup
        L3_3 = A0_3
        L4_3 = L12_2
        L1_3(L2_3, L3_3, L4_3)
      end
      
      L16_2(L17_2, L18_2)
    end
  end
end

L21_1.setup_unique_rewards = L24_1

function L24_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L6_1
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

L21_1.show_popup = L24_1

function L24_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.sb_popup
  L4_2 = L3_2
  L3_2 = L3_2.show
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L21_1.show_sb_poppup = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L21_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.video_ad_fortune_coins_reward
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.set_info
    L2_2(L3_2)
  else
    L2_2 = A1_2.world_change
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.reload_wnd
      L2_2(L3_2)
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_dots
  L2_2(L3_2)
  L2_2 = A0_2.tab_bar
  L3_2 = L2_2
  L2_2 = L2_2.get_current_tab
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.process_events
    if L3_2 then
      L4_2 = L2_2
      L3_2 = L2_2.process_events
      L5_2 = A1_2
      L3_2(L4_2, L5_2)
    end
  end
end

L21_1.process_events = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L5_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "timer_label"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.action
  if L4_2 then
    L4_2 = A0_2.action
    L4_2 = L4_2.end_at
    if L4_2 then
      goto lbl_16
    end
  end
  L4_2 = 0
  ::lbl_16::
  L4_2 = L4_2 - L2_2
  if 0 < L4_2 then
    L5_2 = L7_1.timediff_tostring
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    L3_2.caption = L5_2
  else
    L3_2.caption = "---"
    L5_2 = A0_2._lock_close
    if not L5_2 then
      L6_2 = A0_2
      L5_2 = A0_2.close
      L5_2(L6_2)
    end
  end
end

L21_1.update_timer = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L21_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 - A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if L2_2 <= 0 then
    A0_2._time = 1
    L3_2 = A0_2
    L2_2 = A0_2.update_timer
    L2_2(L3_2)
  end
  L2_2 = A0_2.tab_bar
  L3_2 = L2_2
  L2_2 = L2_2.get_current_tab
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.update
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L21_1.update = L24_1

function L24_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.sb_popup
  if L1_2 then
    L1_2 = A0_2.sb_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.error_msg_popup
  if L1_2 then
    L1_2 = A0_2.error_msg_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.all_rewards_popup
  if L1_2 then
    L1_2 = A0_2.all_rewards_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.on_close
  L1_2(L2_2)
  L1_2 = L21_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L21_1.on_close = L24_1

function L24_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.tab_bar
  if L1_2 then
    L1_2 = A0_2.tab_bar
    L2_2 = L1_2
    L1_2 = L1_2.update_notifications
    L1_2(L2_2)
  end
end

L21_1.update_dots = L24_1

function L24_1(A0_2)
  local L1_2
end

L21_1.send_open_stat = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = TRSTR
  L2_2 = L2_2["chest.fortune_chest.desc"]
  L4_2 = A0_2
  L3_2 = A0_2.show_popup
  L5_2 = A1_2
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end

L21_1.on_fortune_chest_tap_MouseButtonClick = L24_1

function L24_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.show_pass_wnd
  L1_2(L2_2)
end

L21_1.on_pass_wnd_MouseButtonClick = L24_1

function L24_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.show_pass_wnd
  L1_2(L2_2)
end

L21_1.on_pass_tap_MouseButtonClick = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3
    A0_2._lock_close = true
    L0_3 = L14_1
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
      L1_3 = L1_3.update_data
      L1_3(L2_3)
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.set_info
      L1_3(L2_3)
      L1_3 = A0_2.tab_bar
      L2_3 = L1_3
      L1_3 = L1_3.get_current_tab
      L1_3 = L1_3(L2_3)
      if L1_3 then
        L2_3 = L1_3.set_info
        if L2_3 then
          L3_3 = L1_3
          L2_3 = L1_3.set_info
          L2_3(L3_3)
        end
      end
    end
    A0_2._lock_close = false
  end
  
  L1_2(L2_2, L3_2)
end

L21_1.show_pass_wnd = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.get_current_tab
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.update_data
    if L2_2 then
      L3_2 = L1_2
      L2_2 = L1_2.update_data
      L2_2(L3_2)
    end
  end
end

L21_1.update_data = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_info
  L1_2(L2_2)
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.get_current_tab
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.on_reload_wnd
    if L2_2 then
      L3_2 = L1_2
      L2_2 = L1_2.on_reload_wnd
      L2_2(L3_2)
    end
  end
end

L21_1.reload_wnd = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "unic_rewards_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = A1_2
end

L21_1.set_unic_rewards_panel_visible = L24_1

function L24_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  A0_2.lock_by_purchase = true
  L3_2 = L16_1.purchas_item_select
  L4_2 = A1_2
  L5_2 = A0_2
  L6_2 = A2_2
  L7_2 = true
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  A0_2.lock_by_purchase = nil
  return L3_2
end

L21_1.purchase_pack = L24_1

function L24_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "rewards_container"
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L6_2 = A1_2
  end
  if L6_2 then
    L7_2 = L12_1.drop_rewards
    L8_2 = L6_2
    L9_2 = A2_2
    L7_2(L8_2, L9_2)
  end
end

L21_1.drop_rewards = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.tab_bar
  L3_2 = L2_2
  L2_2 = L2_2.get_current_tab
  L2_2 = L2_2(L3_2)
  if L2_2 and A1_2 then
    L3_2 = L2_2.name
    L4_2 = A1_2.data
    L4_2 = L4_2.name
    if L3_2 == L4_2 then
      L3_2 = false
      return L3_2
  end
  else
    if L2_2 then
      L3_2 = L2_2.name
      if L3_2 == "fortune" then
        L3_2 = L2_2._animate_scroll_thread
        L3_2 = L2_2._animate_legend_progress_thread
        L3_2 = L2_2._on_execute_drop
        L3_2 = not L3_2 and L3_2
        return L3_2
    end
    elseif L2_2 then
      L3_2 = L2_2.name
      if L3_2 == "shop" then
      end
    end
  end
  L3_2 = true
  return L3_2
end

L21_1.on_tab_click = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.error_msg_popup
  if not L2_2 then
    L2_2 = L6_1
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = "ui/common/notification_popup.layout"
    L6_2 = ""
    L7_2 = A0_2.root
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    L2_2 = L2_2(L3_2)
    A0_2.error_msg_popup = L2_2
  end
  L2_2 = {}
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.width
  L3_2 = L3_2 / 2
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.height
  L4_2 = L4_2 / 2
  L2_2.center = true
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L3_2 = A0_2.error_msg_popup
  L4_2 = L3_2
  L3_2 = L3_2.show
  L5_2 = L2_2
  L6_2 = A1_2
  L3_2(L4_2, L5_2, L6_2)
end

L21_1.show_error_msg = L24_1
return L21_1
