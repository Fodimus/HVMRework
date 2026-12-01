local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.anim.money_get"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.anim.icon"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L5_1 = L5_1()

function L6_1(A0_2)
  local L1_2
  A0_2._is_complete = false
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
end

L5_1.update = L6_1

function L6_1(A0_2)
  local L1_2
  A0_2._is_complete = true
end

L5_1.on_finish = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = error
  L2_2 = "not implemented"
  L1_2(L2_2)
end

L5_1.cancel = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2._is_complete
  return L1_2
end

L5_1.is_complete = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  while true do
    L2_2 = A0_2
    L1_2 = A0_2.is_complete
    L1_2 = L1_2(L2_2)
    if L1_2 then
      break
    end
    L1_2 = coroutine
    L1_2 = L1_2.yield
    L1_2()
  end
end

L5_1.wait = L6_1
L6_1 = L0_1.class
L7_1 = L5_1
L6_1 = L6_1(L7_1)
L6_1.name = "stars"
L6_1.period_delay = 0.1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = A1_2.window
  A0_2.window = L2_2
  L2_2 = A1_2.data
  A0_2.data = L2_2
  L2_2 = A1_2.origin_level
  A0_2.level = L2_2
  L2_2 = A1_2.upgrade_data
  A0_2.upgrade_data = L2_2
  A0_2.parent = A1_2
  L2_2 = {}
  A0_2.stars_delegates = L2_2
  A0_2.star_delay = nil
  L2_2 = A0_2.level
  L2_2 = 5 <= L2_2
  A0_2.changed_star_tier = L2_2
end

L6_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.level
  L2_2 = A0_2.data
  L3_2 = L2_2
  L2_2 = L2_2.get_target_level
  L2_2 = L2_2(L3_2)
  L1_2 = L1_2 >= L2_2
  return L1_2
end

L6_1.is_all_send = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.on_finish
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.parent
  L1_2.icon_level = nil
end

L6_1.on_finish = L7_1

function L7_1(A0_2, A1_2)
  local L2_2
  if 5 < A1_2 then
    L2_2 = A1_2 - 5
    return L2_2
  end
  return A1_2
end

L6_1.get_show_star_level = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if A1_2 == 6 then
    L2_2 = A0_2.changed_star_tier
    if not L2_2 then
      L2_2 = next
      L3_2 = A0_2.stars_delegates
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L2_2 = false
        return L2_2
      end
      A0_2.changed_star_tier = true
      L2_2 = A0_2.window
      L3_2 = L2_2
      L2_2 = L2_2.anim_icon
      L2_2(L3_2)
      L2_2 = A0_2.window
      L3_2 = L2_2
      L2_2 = L2_2.update_item_icon
      L4_2 = A0_2.data
      L4_2 = L4_2.position
      L5_2 = A1_2
      L2_2(L3_2, L4_2, L5_2)
    end
  end
  L2_2 = true
  return L2_2
end

L6_1.prepare_next_star = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2._is_complete
  if L2_2 then
    return
  end
  L2_2 = A0_2.star_delay
  if L2_2 then
    L2_2 = A0_2.star_delay
    if 0 < L2_2 then
      L2_2 = A0_2.star_delay
      L2_2 = L2_2 - A1_2
      A0_2.star_delay = L2_2
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.is_all_send
  L2_2 = L2_2(L3_2)
  if L2_2 then
    return
  end
  L2_2 = A0_2.level
  L2_2 = L2_2 + 1
  L3_2 = A0_2.upgrade_data
  if L3_2 then
    L3_2 = A0_2.data
    L4_2 = L3_2
    L3_2 = L3_2.get_item_exp_data
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2.item_level
    if L2_2 > L4_2 then
      return
    end
  end
  L3_2 = A0_2.star_delay
  if L3_2 then
    L3_2 = A0_2.star_delay
    if 0 < L3_2 then
      return
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.prepare_next_star
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_show_star_level
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = images
  L4_2 = L4_2.icons
  L4_2 = L4_2.star
  if 5 < L2_2 then
    L5_2 = images
    L5_2 = L5_2.icons
    L4_2 = L5_2.upgrade_star
  end
  L5_2 = "star_"
  L6_2 = L2_2
  L5_2 = L5_2 .. L6_2
  L6_2 = "star_"
  L7_2 = L3_2
  L6_2 = L6_2 .. L7_2
  L7_2 = A0_2.window
  L7_2 = L7_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "star_container"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.findWidget
  L10_2 = L5_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.window
  L9_2 = L9_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "container_"
  L12_2 = A0_2.data
  L12_2 = L12_2.position
  L11_2 = L11_2 .. L12_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L9_2
  L9_2 = L9_2.findSkinWidget
  L11_2 = "item_stars"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.findWidget
  L12_2 = L6_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L8_2.enabled
  if not L11_2 then
    return
  end
  L11_2 = L3_1.play
  L12_2 = {}
  L13_2 = A0_2.window
  L12_2.modal = L13_2
  L12_2.count = 1
  L12_2.highligt_show = true
  L12_2.icon = L4_2
  L13_2 = L10_2.height
  L14_2 = L4_2.Height
  L13_2 = L13_2 / L14_2
  L12_2.end_scale = L13_2
  L13_2 = L2_1.absolute_center
  L14_2 = L8_2
  L13_2 = L13_2(L14_2)
  L12_2.start_pos = L13_2
  L13_2 = L2_1.absolute_center
  L14_2 = L10_2
  L13_2 = L13_2(L14_2)
  L12_2.end_pos = L13_2
  L13_2 = {}
  L14_2 = -20
  L15_2 = 10
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L12_2.delta = L13_2
  L12_2.time = 1
  L12_2.hide_time = 0
  
  function L13_2()
    local L0_3, L1_3
    L0_3 = A0_2.stars_delegates
    L1_3 = L2_2
    L0_3[L1_3] = nil
    L10_2.enabled = true
    L0_3 = A0_2.parent
    L1_3 = A0_2.parent
    L1_3 = L1_3.icon_level
    L1_3 = L1_3 + 1
    L0_3.icon_level = L1_3
    L0_3 = ui_event_sound
    L1_3 = "snd_hit_punch_2"
    L0_3(L1_3)
    L0_3 = next
    L1_3 = A0_2.stars_delegates
    L0_3 = L0_3(L1_3)
    if not L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.is_all_send
      L0_3 = L0_3(L1_3)
      if L0_3 then
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.on_finish
        L0_3(L1_3)
      end
    end
  end
  
  L12_2.on_end = L13_2
  L11_2 = L11_2(L12_2)
  L12_2 = A0_2.stars_delegates
  L12_2[L2_2] = L11_2
  A0_2.level = L2_2
  L12_2 = A0_2.upgrade_data
  if not L12_2 then
    L12_2 = A0_2.period_delay
    A0_2.star_delay = L12_2
  end
end

L6_1.update = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = "star_"
  L3_2 = A1_2
  L2_2 = L2_2 .. L3_2
  L3_2 = A0_2.window
  L3_2 = L3_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "container_"
  L6_2 = A0_2.data
  L6_2 = L6_2.position
  L5_2 = L5_2 .. L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.findSkinWidget
  L5_2 = "item_stars"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.enabled = true
end

L6_1._enable_star = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2.stars_delegates
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.finish
    L6_2(L7_2)
  end
  L1_2 = 1
  L3_2 = A0_2
  L2_2 = A0_2.get_show_star_level
  L4_2 = A0_2.data
  L5_2 = L4_2
  L4_2 = L4_2.get_target_level
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L6_2 = A0_2
    L5_2 = A0_2._enable_star
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
  L1_2 = {}
  A0_2.stars_delegates = L1_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.update_item_icon
  L3_2 = A0_2.data
  L3_2 = L3_2.position
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.on_finish
  L1_2(L2_2)
end

L6_1.cancel = L7_1
L7_1 = L0_1.class
L8_1 = L5_1
L7_1 = L7_1(L8_1)
L7_1.name = "icon"

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = A1_2.window
  A0_2.window = L2_2
  L2_2 = A1_2.data
  A0_2.data = L2_2
  A0_2.parent = A1_2
  A0_2.anim_pr = nil
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "container_"
  L4_2 = A0_2.data
  L4_2 = L4_2.position
  L3_2 = L3_2 .. L4_2
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findSkinWidget
  L4_2 = "item_container"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L4_1.animate_widget
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  A0_2.anim_pr = L3_2
end

L7_1.start = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._is_complete
  if L2_2 then
    return
  end
  L2_2 = A0_2.anim_pr
  if L2_2 then
    L2_2 = A0_2.anim_pr
    L2_2 = L2_2.Completed
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.on_finish
      L2_2(L3_2)
    end
  else
    L3_2 = A0_2
    L2_2 = A0_2.start
    L2_2(L3_2)
  end
end

L7_1.update = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.anim_pr
  if L1_2 then
    L1_2 = A0_2.anim_pr
    L2_2 = L1_2
    L1_2 = L1_2.Stop
    L1_2(L2_2)
    A0_2.anim_pr = nil
    L1_2 = A0_2.window
    L1_2 = L1_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "container_"
    L4_2 = A0_2.data
    L4_2 = L4_2.position
    L3_2 = L3_2 .. L4_2
    L1_2 = L1_2(L2_2, L3_2)
    L3_2 = L1_2
    L2_2 = L1_2.findSkinWidget
    L4_2 = "item_container"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2 = L2_2.Transform
    L2_2.Scale = 1
  end
  L2_2 = A0_2
  L1_2 = A0_2.on_finish
  L1_2(L2_2)
end

L7_1.cancel = L8_1
L8_1 = L0_1.class
L9_1 = L5_1
L8_1 = L8_1(L9_1)
L8_1.period_delay = 0.2
L8_1.name = "texts"
L8_1.min_height = 6

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = A1_2.window
  A0_2.window = L2_2
  L2_2 = A1_2.data
  A0_2.data = L2_2
  L2_2 = A1_2.data
  L3_2 = L2_2
  L2_2 = L2_2.get_target_level
  L2_2 = L2_2(L3_2)
  A0_2.level = L2_2
  A0_2.parent = A1_2
  L2_2 = A0_2.window
  L2_2 = L2_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "improve_list"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.container = L2_2
  A0_2.delay = 0
  A0_2.started = false
  L2_2 = {}
  A0_2.anim_prs = L2_2
end

L8_1._init = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L2_1.is_widget_visisble_min_v
  L4_2 = A2_2
  L5_2 = A1_2.absoluteRect
  L6_2 = A0_2.min_height
  return L3_2(L4_2, L5_2, L6_2)
end

L8_1.is_visible_part = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_finish
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.container
  L1_2.manualScroll = true
end

L8_1.on_finish = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  A0_2.started = true
  L1_2 = A0_2.container
  L1_2.manualScroll = false
  L1_2 = A0_2.data
  L1_2 = L1_2.attribs
  A0_2.position = 1
  L2_2 = {}
  A0_2.widget_datas = L2_2
  L2_2 = {}
  A0_2.post_widgets = L2_2
  L2_2 = true
  L3_2 = 1
  L4_2 = #L1_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = "item"
    L8_2 = tostring
    L9_2 = L6_2
    L8_2 = L8_2(L9_2)
    L7_2 = L7_2 .. L8_2
    L8_2 = A0_2.container
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = L7_2
    L11_2 = "improvement_add_value_label"
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = A0_2.container
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = L7_2
    L12_2 = "anim_add"
    L11_2 = L11_2 .. L12_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = {}
    L10_2.w = L8_2
    L10_2.anim_w = L9_2
    L11_2 = L1_2[L6_2]
    L10_2.attrib = L11_2
    L12_2 = A0_2
    L11_2 = A0_2.is_visible_part
    L13_2 = A0_2.container
    L14_2 = L8_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    if L11_2 then
      L11_2 = L1_2[L6_2]
      L11_2 = L11_2.add
      if L11_2 ~= 0 then
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = A0_2.widget_datas
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
        L2_2 = false
    end
    elseif L2_2 then
      L12_2 = A0_2
      L11_2 = A0_2.setup_label
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    else
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A0_2.post_widgets
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
end

L8_1.on_start = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = A0_2.post_widgets
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = A0_2
    L6_2 = A0_2.setup_label
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
  A0_2.post_widgets = nil
end

L8_1.post_updates = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2.anim_prs
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.Completed
    if L7_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L1_2
      L9_2 = L5_2
      L7_2(L8_2, L9_2)
    end
  end
  L2_2 = #L1_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = table
    L6_2 = L6_2.remove
    L7_2 = A0_2.anim_prs
    L8_2 = L1_2[L5_2]
    L6_2(L7_2, L8_2)
  end
  L2_2 = A0_2.anim_prs
  L2_2 = #L2_2
  if L2_2 == 0 then
    L3_2 = A0_2
    L2_2 = A0_2.on_finish
    L2_2(L3_2)
  end
end

L8_1.check_pr = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.set_add_attrib
  L4_2 = A1_2.w
  L5_2 = A1_2.anim_w
  L6_2 = A1_2.attrib
  L6_2 = L6_2.add
  L7_2 = A0_2.level
  L6_2 = L6_2 * L7_2
  L7_2 = L1_1.colors
  L7_2 = L7_2.attrib_base
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
end

L8_1.setup_label = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._is_complete
  if L2_2 then
    return
  end
  L2_2 = A0_2.started
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.on_start
    L2_2(L3_2)
  end
  L2_2 = A0_2.position
  L3_2 = A0_2.widget_datas
  L3_2 = #L3_2
  if L2_2 > L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.check_pr
    L2_2(L3_2)
    L2_2 = A0_2.post_widgets
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.post_updates
      L2_2(L3_2)
    end
    return
  end
  L2_2 = A0_2.delay
  L2_2 = L2_2 - A1_2
  A0_2.delay = L2_2
  L2_2 = A0_2.delay
  if 0 < L2_2 then
    return
  end
  L2_2 = A0_2.widget_datas
  L3_2 = A0_2.position
  L2_2 = L2_2[L3_2]
  L4_2 = A0_2
  L3_2 = A0_2.setup_label
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = L4_1.animate_widget
  L4_2 = L2_2.anim_w
  L3_2 = L3_2(L4_2)
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A0_2.anim_prs
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.position
  L4_2 = L4_2 + 1
  A0_2.position = L4_2
  L4_2 = A0_2.period_delay
  A0_2.delay = L4_2
end

L8_1.update = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_finish
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.parent
  L1_2.attrib_level = nil
  L1_2 = A0_2.parent
  L1_2.attrib_added_level = nil
end

L8_1.on_finish = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.started
  if L1_2 then
    L1_2 = ipairs
    L2_2 = A0_2.anim_prs
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L7_2 = L5_2
      L6_2 = L5_2.Stop
      L6_2(L7_2)
    end
    L1_2 = ipairs
    L2_2 = A0_2.widget_datas
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L6_2 = L5_2.anim_w
      L6_2 = L6_2.Transform
      L6_2.Scale = 1
    end
    L1_2 = {}
    A0_2.anim_prs = L1_2
    L1_2 = {}
    A0_2.widget_datas = L1_2
  end
  L1_2 = A0_2.data
  L1_2 = L1_2.attribs
  L2_2 = 1
  L3_2 = #L1_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = "item"
    L7_2 = tostring
    L8_2 = L5_2
    L7_2 = L7_2(L8_2)
    L6_2 = L6_2 .. L7_2
    L7_2 = A0_2.container
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = L6_2
    L10_2 = "improvement_add_value_label"
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A0_2.container
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = L6_2
    L11_2 = "anim_add"
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = A0_2
    L9_2 = A0_2.setup_label
    L11_2 = {}
    L11_2.w = L7_2
    L11_2.anim_w = L8_2
    L12_2 = L1_2[L5_2]
    L11_2.attrib = L12_2
    L9_2(L10_2, L11_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.on_finish
  L2_2(L3_2)
end

L8_1.cancel = L9_1
L9_1 = L0_1.class
L10_1 = L5_1
L9_1 = L9_1(L10_1)
L9_1.name = "enchant"

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = L9_1.baseclass
  L6_2 = L5_2
  L5_2 = L5_2._init
  L7_2 = A0_2
  L5_2(L6_2, L7_2)
  A0_2.window = A1_2
  A0_2.data = A2_2
  A0_2.origin_level = A3_2
  A0_2.upgrade_data = A4_2
  A0_2.icon_level = A3_2
  if A4_2 then
    A0_2.attrib_level = A3_2
    A0_2.attrib_added_level = A3_2
  else
    A0_2.attrib_level = A3_2
    L6_2 = A2_2
    L5_2 = A2_2.get_target_level
    L5_2 = L5_2(L6_2)
    A0_2.attrib_added_level = L5_2
  end
  L5_2 = {}
  L6_2 = L6_1
  L7_2 = A0_2
  L6_2 = L6_2(L7_2)
  L7_2 = L7_1
  L8_2 = A0_2
  L7_2 = L7_2(L8_2)
  L8_2 = L8_1
  L9_2 = A0_2
  L8_2, L9_2 = L8_2(L9_2)
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L5_2[4] = L9_2
  A0_2.animations = L5_2
  A0_2.state = 1
end

L9_1._init = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._is_complete
  if L2_2 then
    return
  end
  L2_2 = A0_2.animations
  L3_2 = A0_2.state
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.update
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.is_complete
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A0_2.state
    L3_2 = L3_2 + 1
    A0_2.state = L3_2
    L3_2 = A0_2.state
    L4_2 = A0_2.animations
    L4_2 = #L4_2
    if L3_2 > L4_2 then
      L4_2 = A0_2
      L3_2 = A0_2.on_finish
      L3_2(L4_2)
    end
  end
end

L9_1.update = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.is_complete
  L1_2 = L1_2(L2_2)
  if L1_2 then
    return
  end
  L1_2 = ipairs
  L2_2 = A0_2.animations
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.is_complete
    L6_2 = L6_2(L7_2)
    if not L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.cancel
      L6_2(L7_2)
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.on_finish
  L1_2(L2_2)
end

L9_1.cancel = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.icon_level
  return L1_2
end

L9_1.get_icon_item_level = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.attrib_level
  return L1_2
end

L9_1.get_attrib_item_level = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.attrib_added_level
  return L1_2
end

L9_1.get_attrib_item_added_level = L10_1
return L9_1
