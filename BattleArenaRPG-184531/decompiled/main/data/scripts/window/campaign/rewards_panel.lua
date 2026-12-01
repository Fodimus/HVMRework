local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.rewards_fill"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.dungeon.rewards_panel"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L6_1
L7_1 = L7_1(L8_1)

function L8_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = L2_1.instance
  L0_2 = L0_2.model
  L0_2 = L0_2.user
  L0_2 = L0_2.tutorial
  L0_2 = L0_2.intro
  if L0_2 < 40 then
    L0_2 = 0
    return L0_2
  else
    L0_2 = L2_1.instance
    L0_2 = L0_2.available
    L1_2 = L0_2
    L0_2 = L0_2.get_user_campaign_stars
    L0_2, L1_2 = L0_2(L1_2)
    L2_2 = L0_2
    L3_2 = L1_2
    return L2_2, L3_2
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L7_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A1_2
  L3_2 = A1_2.eventMouseButtonPressed
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_reward_panel_click
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L3_2(L4_2, L5_2)
end

L7_1._init = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2.setup
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_info
  L2_2(L3_2)
end

L7_1.setup = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = "ui/campaign/progress_reward_item_small.layout"
  return L1_2
end

L7_1.get_small_layout = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = "ui/campaign/progress_reward_item_small.layout"
  return L1_2
end

L7_1.get_big_layout = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.campaign_trophy_road
  return L1_2
end

L7_1.get_model = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = {}
  L2_2 = A0_2.reward_id
  L1_2.id = L2_2
  L2_2 = A0_2.reward_type
  L1_2.type = L2_2
  L2_2 = A0_2.reward_tag
  L1_2.tag = L2_2
  L2_2 = A0_2.reward_amount
  L1_2.amount = L2_2
  L2_2 = A0_2.is_big
  L1_2.is_big = L2_2
  return L1_2
end

L7_1.create_reward = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_progress_taken
  L2_2 = L2_2(L3_2)
  A0_2.last_taken = L2_2
  L3_2 = nil
  L4_2 = nil
  L5_2 = {}
  A0_2.items = L5_2
  L5_2 = ipairs
  L6_2 = L3_1.campaign_trophy_road
  L6_2 = L6_2.by_id_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = {}
    L10_2.def = L9_2
    L11_2 = L9_2.stars_target
    L10_2.level = L11_2
    L11_2 = L7_1.create_reward
    L12_2 = L9_2
    L11_2 = L11_2(L12_2)
    L10_2.reward = L11_2
    L11_2 = L9_2.stars_target
    L11_2 = L2_2 >= L11_2
    L10_2.is_taken = L11_2
    L11_2 = L9_2.is_big
    L10_2.is_big = L11_2
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2.items
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
    L11_2 = L9_2.is_big
    if L11_2 then
      L11_2 = L9_2.stars_target
      if L2_2 >= L11_2 then
        L3_2 = L10_2
      elseif not L4_2 then
        L4_2 = L10_2
      end
    end
  end
  if L3_2 then
    L5_2 = L3_2.level
    if L5_2 then
      goto lbl_54
    end
  end
  L5_2 = 0
  ::lbl_54::
  A0_2.last_big = L5_2
  if L4_2 then
    L5_2 = L4_2.level
    if L5_2 then
      goto lbl_62
    end
  end
  L5_2 = math
  L5_2 = L5_2.huge
  ::lbl_62::
  A0_2.next_big = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.fill_sp_data
  L5_2(L6_2)
end

L7_1.fill_data = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "reward"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "reward_container"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.destroyAllChilds
  L5_2(L6_2)
  L5_2 = {}
  L6_2 = A2_2.is_taken
  L5_2.disabled = L6_2
  L6_2 = {}
  L7_2 = A2_2.reward
  L7_2 = L7_2.id
  L6_2.id = L7_2
  L7_2 = A2_2.reward
  L7_2 = L7_2.tag
  L6_2.tag = L7_2
  L7_2 = A2_2.reward
  L7_2 = L7_2.amount
  L6_2.amount = L7_2
  L7_2 = A2_2.reward
  L7_2 = L7_2.type
  L6_2.type = L7_2
  L7_2 = L1_1.dungeon_reward
  L8_2 = L4_2
  L9_2 = L6_2
  L10_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L7_2.inheritsPick = true
  L9_2 = L7_2
  L8_2 = L7_2.isTypeOf
  L10_2 = "ItemWidget"
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L8_2 = A2_2.is_big
    if L8_2 then
      L8_2 = L5_1.get_legend_hero_color
      L8_2 = L8_2()
      L7_2.frame_color = L8_2
    end
  end
  L9_2 = L3_2
  L8_2 = L3_2.findWidget
  L10_2 = "descr_label"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A2_2.is_big
  if L9_2 then
    L9_2 = "#f9da0c"
    if L9_2 then
      goto lbl_52
    end
  end
  L9_2 = "#ffffff"
  ::lbl_52::
  L10_2 = L9_2
  L11_2 = A2_2.level
  L12_2 = "#ffffff"
  L13_2 = L0_1.format
  L14_2 = {}
  L15_2 = TRSTR
  L15_2 = L15_2["#{icon_star}"]
  L14_2[1] = L15_2
  L13_2 = L13_2(L14_2)
  L10_2 = L10_2 .. L11_2 .. L12_2 .. L13_2
  L8_2.caption = L10_2
  L11_2 = L3_2
  L10_2 = L3_2.findWidget
  L12_2 = "tick"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A2_2.is_taken
  L10_2.visible = L11_2
  L11_2 = L7_2
  L10_2 = L7_2.findSkinWidget
  L12_2 = "x_value"
  L10_2 = L10_2(L11_2, L12_2)
  if L10_2 then
    L12_2 = L10_2
    L11_2 = L10_2.setProperty
    L13_2 = "TextColour"
    L14_2 = L9_2
    L11_2(L12_2, L13_2, L14_2)
    L11_2 = MyGUI
    L11_2 = L11_2.LanguageManager
    L11_2 = L11_2.getOnlyText
    L12_2 = L10_2.caption
    L11_2 = L11_2(L12_2)
    L10_2.caption = L11_2
  end
  L11_2 = L8_1
  L11_2 = L11_2()
  L12_2 = A2_2.is_taken
  if not L12_2 then
    L12_2 = A2_2.level
    if L11_2 >= L12_2 then
      L12_2 = {}
      L12_2.name = "/images/animations/item_back.nxa"
      L12_2.scale = 0.2
      L12_2.need_pulse = true
      L13_2 = L7_1.add_anim
      L14_2 = L3_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
  end
  else
    L13_2 = L3_2
    L12_2 = L3_2.findWidget
    L14_2 = "reward_animation"
    L12_2 = L12_2(L13_2, L14_2)
    L12_2.object = nil
    L14_2 = L3_2
    L13_2 = L3_2.findWidget
    L15_2 = "container"
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = L13_2.Thread
    L15_2 = L14_2
    L14_2 = L14_2.Clear
    L14_2(L15_2)
    L14_2 = A2_2.is_big
    if L14_2 then
      L14_2 = {}
      L14_2.name = "/images/animations/legend_item_back.nxa"
      L14_2.scale = 0.2
      L14_2.need_pulse = false
      L15_2 = L7_1.add_anim
      L16_2 = L3_2
      L17_2 = L14_2
      L15_2(L16_2, L17_2)
    end
  end
end

L7_1.update_widget = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = nil
  L3_2 = nil
  L4_2 = ipairs
  L5_2 = A0_2.items
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.level
    L10_2 = A1_2.stars_target
    if L9_2 == L10_2 then
      L3_2 = L8_2
      L2_2 = L8_2.widget
      break
    end
  end
  L4_2 = L2_2
  L5_2 = L3_2
  return L4_2, L5_2
end

L7_1.get_next_reward_data = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2._lock_update
  if L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L4_2 = L8_1
  L4_2 = L4_2()
  L6_2 = L3_2
  L5_2 = L3_2.get_next_progress_reward
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = A2_2.is_taken
    if not L6_2 then
      L7_2 = A0_2
      L6_2 = A0_2.get_next_reward_data
      L8_2 = L5_2
      L6_2, L7_2 = L6_2(L7_2, L8_2)
      if L6_2 and L7_2 then
        A0_2._lock_update = true
        L8_2 = A0_2.scene
        L9_2 = L8_2
        L8_2 = L8_2.take_progress_reward
        L10_2 = L6_2
        L11_2 = L7_2
        L8_2(L9_2, L10_2, L11_2)
        A0_2._lock_update = nil
      end
  end
  else
    L7_2 = A0_2
    L6_2 = A0_2.get_reward_text
    L8_2 = A2_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A0_2.item_popup
    L8_2 = L7_2
    L7_2 = L7_2.show_on_widget
    L9_2 = A1_2
    L10_2 = L6_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

L7_1.on_reward_click = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2._lock_update
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L8_1
  L2_2 = L2_2()
  L4_2 = L1_2
  L3_2 = L1_2.get_next_progress_reward
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_next_reward_data
    L6_2 = L3_2
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    if L4_2 and L5_2 then
      A0_2._lock_update = true
      L6_2 = A0_2.scene
      L7_2 = L6_2
      L6_2 = L6_2.take_progress_reward
      L8_2 = L4_2
      L9_2 = L5_2
      L6_2(L7_2, L8_2, L9_2)
      A0_2._lock_update = nil
    end
  end
end

L7_1.on_reward_panel_click = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.scene
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "trophy_notification"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.get_model
    L2_2 = L2_2(L3_2)
    L4_2 = L2_2
    L3_2 = L2_2.has_available
    L3_2 = L3_2(L4_2)
    L4_2 = not L3_2
    L4_2 = not L4_2
    L1_2.visible = L4_2
  end
end

L7_1.setup_notification = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["campaign.trophy_road.progress.popup.info"]
  return L1_2
end

L7_1.get_progress_text = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L8_1
  L1_2, L2_2 = L1_2()
  L3_2 = A0_2._lock_stars
  if L3_2 and L2_2 then
    L1_2 = L2_2
    L3_2 = L1_2 - L2_2
    A0_2._anim_stars = L3_2
  end
  return L1_2
end

L7_1.get_max_progress = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2._root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "stars_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_max_progress
    L3_2 = L3_2(L4_2)
  end
  L4_2 = TRSTR
  L4_2 = L4_2["campaign_trophy_road.info.taken"]
  L5_2 = "\n"
  L6_2 = L4_1.int_to_string
  L7_2 = L3_2
  L6_2 = L6_2(L7_2)
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["#{icon_star}"]
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2
  L2_2.caption = L4_2
end

L7_1.set_info = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._animate_thread
  if not L1_2 then
    L1_2 = A0_2._stars_animate_thread
  end
  A0_2.store_animation = L1_2
  A0_2._animate_thread = nil
  A0_2._stars_animate_thread = nil
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L7_1.discard = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.store_animation
  if L1_2 then
    L1_2 = 1
    L2_2 = 3
    L3_2 = 1
    for L4_2 = L1_2, L2_2, L3_2 do
      L6_2 = A0_2
      L5_2 = A0_2.update_small_reward
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
    end
    L2_2 = A0_2
    L1_2 = A0_2.update_big_reward
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.setup_progress
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.set_info
    L1_2(L2_2)
  end
  A0_2._lock_update = nil
end

L7_1.restore_gui = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  A0_2._lock_stars = true
  L2_2 = A0_2
  L1_2 = A0_2.setup_progress
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_info
  L1_2(L2_2)
  A0_2._lock_stars = nil
end

L7_1.prepare_anim_ui = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "progress"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.progressPosition
  L3_2 = Sandbox
  L3_2 = L3_2.LuaThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    A0_2._lock_update = true
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.setup_progress
    L2_3 = true
    L3_3 = L2_2
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = 0
    L1_3 = 0.6
    L2_3 = A0_2._anim_stars
    if not L2_3 then
      L2_3 = 0
    end
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.get_max_progress
    L3_3 = L3_3(L4_3)
    L3_3 = L3_3 - L2_3
    while L0_3 < L1_3 do
      L4_3 = A0_2._new_progress
      if not L4_3 then
        break
      end
      L4_3 = coroutine
      L4_3 = L4_3.yield
      L4_3 = L4_3()
      L5_3 = A0_2._new_progress
      L6_3 = L1_2.progressPosition
      L5_3 = L5_3 - L6_3
      L6_3 = A0_2
      L7_3 = L6_3
      L6_3 = L6_3.anim_progress
      L8_3 = L4_3
      L9_3 = L5_3 / L1_3
      L6_3(L7_3, L8_3, L9_3)
      L6_3 = A0_2
      L7_3 = L6_3
      L6_3 = L6_3.set_info
      L8_3 = math
      L8_3 = L8_3.floor
      L9_3 = L2_3 * L0_3
      L9_3 = L3_3 + L9_3
      L8_3, L9_3 = L8_3(L9_3)
      L6_3(L7_3, L8_3, L9_3)
      L0_3 = L0_3 + L4_3
    end
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.set_info
    L4_3(L5_3)
    A0_2._lock_update = nil
    A0_2._stars_animate_thread = nil
  end
  
  L3_2 = L3_2(L4_2)
  A0_2._stars_animate_thread = L3_2
end

L7_1.animated_progress_from_stars = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._stars_animate_thread
  if L2_2 then
    L2_2 = A0_2._stars_animate_thread
    L3_2 = L2_2
    L2_2 = L2_2.Update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L7_1.update = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A1_2.level
  L3_2 = A2_2 >= L3_2
  return L3_2
end

L7_1.check_level = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = 0
  return L1_2
end

L7_1.get_level_offset = L9_1
return L7_1
