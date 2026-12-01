local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.animation"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.rewards_fill"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.unit_utils"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L10_1 = L10_1()
L10_1.widgetType = 1
L10_1.size = 58

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  A0_2._tab = A1_2
  L3_2 = A2_2.progress_target
  A0_2.progress_target = L3_2
  L3_2 = A2_2.is_big
  A0_2.is_big = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_pass_def
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L10_1._init = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.season_battle
  L3_2 = L2_2
  L2_2 = L2_2.get_battle_pass_donate_def
  L2_2 = L2_2(L3_2)
  L3_2 = pairs
  L4_2 = L2_2.by_level
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A1_2[L6_2]
    if L8_2 then
      L8_2 = A1_2[L6_2]
      L8_2 = L8_2.def
      L8_2 = L8_2.level
      L8_2 = L8_2.donate_id
      if L8_2 then
        L8_2 = A1_2[L6_2]
        L8_2 = L8_2.id
        A0_2.pass_id = L8_2
        L8_2 = A1_2[L6_2]
        L8_2 = L8_2.def
        A0_2.pass_def = L8_2
      else
        L8_2 = A1_2[L6_2]
        L8_2 = L8_2.id
        A0_2.common_id = L8_2
        L8_2 = A1_2[L6_2]
        L8_2 = L8_2.def
        A0_2.common_def = L8_2
      end
    end
  end
end

L10_1.get_pass_def = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.common_id
  if L1_2 then
    L1_2 = L3_1.instance
    L1_2 = L1_2.model
    L1_2 = L1_2.season_rewards
    L2_2 = A0_2.common_id
    L1_2 = L1_2[L2_2]
  end
  return L1_2
end

L10_1.get_common = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.pass_id
  if L1_2 then
    L1_2 = L3_1.instance
    L1_2 = L1_2.model
    L1_2 = L1_2.season_rewards
    L2_2 = A0_2.pass_id
    L1_2 = L1_2[L2_2]
  end
  return L1_2
end

L10_1.get_pass = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/season_battle/reward_item.layout"
  L6_2 = ""
  L7_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  A0_2.widget = L3_2
  L3_2 = A0_2.widget
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "reward"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "reward_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.widget
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "pass_reward"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "reward_container"
  L6_2 = L6_2(L7_2, L8_2)
  A0_2.animated = A2_2
  L7_2 = L6_1.setup_button_click
  L8_2 = L4_2
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2._tab
    L1_3 = L0_3
    L0_3 = L0_3.show_reward_popup
    L2_3 = L4_2
    L3_3 = A0_2.common_def
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = L6_1.setup_button_click
  L8_2 = L6_2
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2.pass_def
    L0_3 = L0_3.reward_type
    L1_3 = L2_1.extra_reward_type
    L1_3 = L1_3.battle_pass_unlock
    if L0_3 == L1_3 then
      L0_3 = A0_2._tab
      L1_3 = L0_3
      L0_3 = L0_3.show_reward_wnd
      L2_3 = A0_2.pass_def
      L0_3(L1_3, L2_3)
    else
      L0_3 = A0_2._tab
      L1_3 = L0_3
      L0_3 = L0_3.show_reward_popup
      L2_3 = L6_2
      L3_3 = A0_2.pass_def
      L0_3(L1_3, L2_3, L3_3)
    end
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = L6_1.setup_button_click
  L9_2 = L3_2
  L8_2 = L3_2.findWidget
  L10_2 = "button"
  L8_2 = L8_2(L9_2, L10_2)
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2._tab
    L1_3 = L0_3
    L0_3 = L0_3.on_reward_clicked
    L2_3 = A0_2.widget
    L3_3 = A0_2.common_def
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = L6_1.setup_button_click
  L9_2 = L5_2
  L8_2 = L5_2.findWidget
  L10_2 = "button"
  L8_2 = L8_2(L9_2, L10_2)
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2._tab
    L1_3 = L0_3
    L0_3 = L0_3.on_pass_reward_clicked
    L2_3 = A0_2.widget
    L3_3 = A0_2.pass_def
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = L6_1.setup_button_click
  L8_2 = A0_2.widget
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "buy_progress_button"
  L8_2 = L8_2(L9_2, L10_2)
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2._tab
    L1_3 = L0_3
    L0_3 = L0_3.on_progress_purchase_clicked
    L2_3 = A0_2.widget
    L3_3 = A0_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.widget
  return L7_2
end

L10_1.create_widget = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.season_battle
  L4_2 = L3_2
  L3_2 = L3_2.has_battle_pass
  L5_2 = A0_2.pass_def
  L5_2 = L5_2.level_name
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.pass
  if L3_2 then
    L3_2 = L2_2.model
    L3_2 = L3_2.season_battle
    L4_2 = L3_2
    L3_2 = L3_2.has_battle_pass
    L5_2 = A0_2.pass_def
    L5_2 = L5_2.level_name
    L3_2 = L3_2(L4_2, L5_2)
    L3_2 = not L3_2
  end
  return L3_2
end

L10_1.need_show_lock_bnt = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "reward_container"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "tick"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "button"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.changeWidgetSkin
  L8_2 = "nx_common_gold_button"
  L6_2(L7_2, L8_2)
  L5_2.visible = false
  L6_2 = A2_2.taken_at
  if 0 < L6_2 then
    L4_2.visible = true
  else
    L7_2 = A0_2
    L6_2 = A0_2.need_show_lock_bnt
    L8_2 = A2_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L5_2.visible = true
      L6_2 = TRSTR
      L6_2 = L6_2["season_battle.button.unlock"]
      L5_2.caption = L6_2
    end
    L6_2 = A2_2.complete
    if L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.changeWidgetSkin
      L8_2 = "nx_common_green_button"
      L6_2(L7_2, L8_2)
      L5_2.visible = true
      L6_2 = TRSTR
      L6_2 = L6_2.GET
      L5_2.caption = L6_2
    end
    L4_2.visible = false
  end
  L7_2 = L3_2
  L6_2 = L3_2.destroyAllChilds
  L6_2(L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.isTypeOf
  L8_2 = "AnimatedWidget"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L6_2 = L3_2.Thread
    L7_2 = L6_2
    L6_2 = L6_2.Clear
    L6_2(L7_2)
  end
  L6_2 = 0
  L7_2 = A2_2.template
  if L7_2 == "medium" then
    L7_2 = A2_2.reward
    L7_2 = L7_2.reward_type
    L8_2 = L2_1.extra_reward_type
    L8_2 = L8_2.rune_rnd
    if L7_2 == L8_2 then
      L6_2 = -3
    end
  end
  L7_2 = nil
  L8_2 = A2_2.reward
  L8_2 = L8_2.reward_type
  L9_2 = L2_1.reward_type
  L9_2 = L9_2.avatar
  if L8_2 == L9_2 then
    L7_2 = 1
  end
  L8_2 = L7_1.fill_season_reward
  L9_2 = L3_2
  L10_2 = A2_2.reward
  L11_2 = {}
  L12_2 = A2_2.taken_at
  L12_2 = 0 < L12_2
  L11_2.completed = L12_2
  L12_2 = A2_2.template
  L11_2.template = L12_2
  L11_2.y_offset = L6_2
  L11_2.multistate = L7_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L10_2 = A0_2
  L9_2 = A0_2.add_animation
  L11_2 = L3_2
  L12_2 = L8_2
  L13_2 = A2_2
  L9_2(L10_2, L11_2, L12_2, L13_2)
  if L8_2 then
    L9_2 = A2_2.template
    if L9_2 then
      L9_2 = A2_2.template
      if L9_2 == "medium" then
        L9_2 = L3_2.Transform
        L9_2.Scale = 1.25
      end
    end
  end
end

L10_1.update_reward = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  if A2_2 then
    L5_2 = A1_2
    L4_2 = A1_2.isTypeOf
    L6_2 = "AnimatedWidget"
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = A3_2.taken_at
      if not (0 < L4_2) then
        goto lbl_12
      end
    end
  end
  do return end
  ::lbl_12::
  L4_2 = A3_2.reward
  L5_2 = L4_2.reward_type
  L6_2 = L2_1.reward_type
  L6_2 = L6_2.item
  if L5_2 == L6_2 then
    L5_2 = L1_1
    L6_2 = L5_2
    L5_2 = L5_2.get_hero_with_stone
    L7_2 = L4_2.reward_id
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = L9_1.is_premium
      L7_2 = L5_2.id
      L6_2 = L6_2(L7_2)
      if L6_2 then
        L6_2 = L6_1.create_legend_animation
        L7_2 = A2_2
        L8_2 = A1_2.Thread
        L6_2(L7_2, L8_2)
      end
    end
  end
end

L10_1.add_animation = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2
  if A1_2 then
    L3_2 = A1_2.progress_target
  end
  L3_2 = A2_2 >= L3_2 or not A1_2 and L3_2
  return L3_2
end

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L1_2 = A0_2.widget
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "area"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = MyGUI
  L3_2 = L3_2.IntSize
  L4_2 = L1_2.width
  L5_2 = L2_2.height
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.size = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_common
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_pass
  L4_2 = L4_2(L5_2)
  L5_2 = L3_1.instance
  L6_2 = L5_2.model
  L6_2 = L6_2.season_battle
  L6_2 = L6_2.state
  L6_2 = L6_2.progress
  L7_2 = A0_2.progress_target
  L6_2 = L6_2 >= L7_2
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "reward"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L1_2
  L8_2 = L1_2.findWidget
  L10_2 = "pass_reward"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L1_2
  L9_2 = L1_2.findWidget
  L11_2 = "target"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L1_2
  L10_2 = L1_2.findWidget
  L12_2 = "buy_progress_button"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L1_2
  L11_2 = L1_2.findWidget
  L13_2 = "buy_progress_arrow"
  L11_2 = L11_2(L12_2, L13_2)
  L13_2 = L1_2
  L12_2 = L1_2.findWidget
  L14_2 = "pedestal"
  L12_2 = L12_2(L13_2, L14_2)
  if L4_2 then
    L13_2 = L5_2.model
    L13_2 = L13_2.season_battle
    L14_2 = L13_2
    L13_2 = L13_2.has_battle_pass
    L15_2 = A0_2.pass_def
    L15_2 = L15_2.level_name
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = L13_2 or L14_2
    if not L13_2 then
      L14_2 = L5_2.model
      L14_2 = L14_2.season_rewards
      L15_2 = L14_2
      L14_2 = L14_2.can_be_showed
      L16_2 = A0_2.pass_def
      L14_2 = L14_2(L15_2, L16_2)
    end
    L8_2.visible = L14_2
    L15_2 = images
    L15_2 = L15_2.season_battle
    L16_2 = A0_2.pass_def
    L16_2 = L16_2.level_name
    L17_2 = "_pedestal"
    L16_2 = L16_2 .. L17_2
    L15_2 = L15_2[L16_2]
    L12_2.image = L15_2
    L16_2 = A0_2
    L15_2 = A0_2.update_reward
    L17_2 = L8_2
    L18_2 = {}
    L19_2 = A0_2.pass_def
    L18_2.reward = L19_2
    L19_2 = L4_2.taken_at
    L18_2.taken_at = L19_2
    L19_2 = L6_2 or L19_2
    if L6_2 then
      L19_2 = L13_2
    end
    L18_2.complete = L19_2
    L19_2 = A0_2.is_big
    if L19_2 then
      L19_2 = "medium"
      if L19_2 then
        goto lbl_85
      end
    end
    L19_2 = nil
    ::lbl_85::
    L18_2.template = L19_2
    L18_2.pass = true
    L15_2(L16_2, L17_2, L18_2)
    L15_2 = A0_2.animated
    if L15_2 then
      L16_2 = A0_2
      L15_2 = A0_2.set_appear_anim
      L17_2 = L8_2
      L15_2(L16_2, L17_2)
      A0_2.animated = false
    end
    L16_2 = L8_2
    L15_2 = L8_2.findWidget
    L17_2 = "lock"
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = images
    L16_2 = L16_2.icons
    L16_2 = L16_2.season_battle
    L17_2 = A0_2.pass_def
    L17_2 = L17_2.level_name
    L18_2 = "_pass"
    L17_2 = L17_2 .. L18_2
    L16_2 = L16_2[L17_2]
    L15_2.image = L16_2
    L16_2 = L8_2
    L15_2 = L8_2.findWidget
    L17_2 = "lock"
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = not L13_2
    L15_2.visible = L16_2
    L16_2 = A0_2
    L15_2 = A0_2.redraw_complete
    L17_2 = L6_2
    L15_2(L16_2, L17_2)
  else
    L8_2.visible = false
  end
  if L3_2 then
    L7_2.visible = true
    L14_2 = A0_2
    L13_2 = A0_2.update_reward
    L15_2 = L7_2
    L16_2 = {}
    L17_2 = A0_2.common_def
    L16_2.reward = L17_2
    L17_2 = L3_2.taken_at
    L16_2.taken_at = L17_2
    L16_2.complete = L6_2
    L13_2(L14_2, L15_2, L16_2)
    L14_2 = A0_2
    L13_2 = A0_2.redraw_complete
    L15_2 = L6_2
    L13_2(L14_2, L15_2)
  else
    L7_2.visible = false
  end
  L13_2 = A0_2.pass_def
  if L13_2 then
    L13_2 = A0_2.pass_def
    L13_2 = L13_2.level_name
    if L13_2 then
      goto lbl_142
    end
  end
  L13_2 = "golden"
  ::lbl_142::
  L14_2 = L5_2.model
  L14_2 = L14_2.season_rewards
  L15_2 = L14_2
  L14_2 = L14_2.get_previous_def
  L16_2 = A0_2.pass_def
  if not L16_2 then
    L16_2 = A0_2.common_def
  end
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L5_2.model
  L15_2 = L15_2.season_battle
  L15_2 = L15_2.state
  L15_2 = L15_2.progress
  if not L6_2 then
    L16_2 = L9_2.visible
    if L16_2 then
      L16_2 = L5_2.model
      L16_2 = L16_2.season_battle
      L17_2 = L16_2
      L16_2 = L16_2.has_battle_pass
      L18_2 = L13_2
      L16_2 = L16_2(L17_2, L18_2)
      if L16_2 then
        L16_2 = L11_1
        L17_2 = A0_2.pass_def
        if not L17_2 then
          L17_2 = A0_2.common_def
        end
        L18_2 = L14_2
        L19_2 = L15_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        if L16_2 then
          L10_2.visible = true
          L10_2.enabled = true
          L16_2 = L5_2.model
          L16_2 = L16_2.season_battle
          L17_2 = L16_2
          L16_2 = L16_2.get_progress_price
          L16_2 = L16_2(L17_2)
          L17_2 = L5_1.int_to_string
          L18_2 = L16_2
          L17_2 = L17_2(L18_2)
          L18_2 = " #ffffff"
          L19_2 = TRSTR
          L19_2 = L19_2.icon_gems
          L17_2 = L17_2 .. L18_2 .. L19_2
          L10_2.caption = L17_2
          L17_2 = L5_2.model
          L17_2 = L17_2.user
          L17_2 = L17_2.resources
          L17_2 = L17_2.gems
          if L16_2 > L17_2 then
            L10_2.textColour = "#ff2400"
          else
            L10_2.textColour = "#ffffff"
          end
          L11_2.visible = true
          L17_2 = A0_2.arrow_animator
          if not L17_2 then
            L17_2 = L0_1.new
            L18_2 = {}
            L19_2 = Sandbox
            L19_2 = L19_2.ControllerTranslate
            L20_2 = L11_2.Transform
            L19_2 = L19_2(L20_2)
            L20_2 = {}
            L21_2 = 0
            L22_2 = 0
            L20_2[1] = L21_2
            L20_2[2] = L22_2
            L18_2.Begin = L20_2
            L20_2 = {}
            L21_2 = 3
            L22_2 = 0
            L20_2[1] = L21_2
            L20_2[2] = L22_2
            L18_2.End = L20_2
            L18_2[1] = L19_2
            L17_2 = L17_2(L18_2)
            L18_2 = L0_1.new
            L19_2 = {}
            L20_2 = Sandbox
            L20_2 = L20_2.Processor
            L20_2 = L20_2()
            L19_2.Loop = true
            L19_2.Time = 0.8
            L21_2 = L0_1.new
            L22_2 = {}
            L23_2 = Sandbox
            L23_2 = L23_2.ControllerBidirect
            L24_2 = L17_2
            L23_2, L24_2 = L23_2(L24_2)
            L22_2[1] = L23_2
            L22_2[2] = L24_2
            L21_2 = L21_2(L22_2)
            L19_2.Controller = L21_2
            L19_2[1] = L20_2
            L18_2 = L18_2(L19_2)
            A0_2.arrow_animator = L18_2
            L18_2 = L11_2.Thread
            L19_2 = L18_2
            L18_2 = L18_2.AddThread
            L20_2 = A0_2.arrow_animator
            L18_2(L19_2, L20_2)
            L18_2 = A0_2.arrow_animator
            L19_2 = L18_2
            L18_2 = L18_2.Start
            L18_2(L19_2)
          end
      end
    end
  end
  else
    L10_2.visible = false
    L11_2.visible = false
    L16_2 = A0_2.arrow_animator
    if L16_2 then
      L16_2 = A0_2.arrow_animator
      L17_2 = L16_2
      L16_2 = L16_2.Stop
      L16_2(L17_2)
      A0_2.arrow_animator = nil
    end
  end
end

L10_1.update_widget = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.widget
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "target"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L4_2 = L5_1.int_to_string
  L5_2 = A0_2.progress_target
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
end

L10_1.redraw_complete = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L4_1.build_sequency
  L3_2 = {}
  L3_2.processor = nil
  L4_2 = {}
  L5_2 = {}
  L6_2 = {}
  L7_2 = Sandbox
  L7_2 = L7_2.ControllerAlpha
  L8_2 = A1_2.Color
  L7_2 = L7_2(L8_2)
  L6_2.Begin = 0.05
  L6_2.End = 1
  L6_2[1] = L7_2
  L5_2[1] = L6_2
  L4_2.time = 1.5
  L4_2[1] = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.Thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.Start
  L3_2(L4_2)
  return L2_2
end

L10_1.set_appear_anim = L12_1
return L10_1
