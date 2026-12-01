local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "map.slot_building"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.time"
L7_1 = L7_1(L8_1)
L8_1 = {}
L9_1 = require
L10_1 = "ui.widgets.label"
L9_1 = L9_1(L10_1)
L8_1.label = L9_1
L9_1 = require
L10_1 = "ui.widgets.popup"
L9_1 = L9_1(L10_1)
L8_1.popup = L9_1
L9_1 = 10
L10_1 = L0_1.class
L11_1 = L4_1
L10_1 = L10_1(L11_1)
L11_1 = {}
L12_1 = {}
L12_1.animation = "mine_gold"
L11_1.gold = L12_1
L12_1 = {}
L12_1.animation = "mine_elixir"
L11_1.elixir = L12_1
L12_1 = {}
L12_1.animation = "mine_relic"
L11_1.relic = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._def
  A0_2._original_def = L1_2
  A0_2._timer = 0
end

L10_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.mine_def
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.is_unlocked
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      return
    end
    L1_2 = A0_2.map
    L1_2 = L1_2.delegate
    L2_2 = L1_2
    L1_2 = L1_2.on_build_mine_clicked
    L3_2 = A0_2._def
    L3_2 = L3_2.id
    L1_2(L2_2, L3_2)
  else
    L1_2 = A0_2.map
    L1_2 = L1_2.delegate
    L2_2 = L1_2
    L1_2 = L1_2.on_mine_clicked
    L3_2 = A0_2._def
    L3_2 = L3_2.id
    L1_2(L2_2, L3_2)
  end
end

L10_1.on_click = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.place_unlocked
  return L1_2(L2_2)
end

L10_1.is_unlocked = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.is_unlocked
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.check_touch
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = true
    return L3_2
  end
  L3_2 = A0_2._popup
  if L3_2 then
    L3_2 = A0_2._popup
    L3_2 = L3_2._root
    L4_2 = L3_2
    L3_2 = L3_2.GlobalToLocal
    L5_2 = {}
    L6_2 = A1_2.x
    L7_2 = A1_2.y
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2._popup
    L5_2 = L4_2
    L4_2 = L4_2.check_over
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = true
      return L4_2
    end
  end
  L3_2 = false
  return L3_2
end

L10_1.check_touch = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.get_islands_model
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._def
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L10_1.get_model = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.mine_def
  if L1_2 then
    L1_2 = L0_1.copy
    L2_2 = A0_2.mine_def
    L2_2 = L2_2.type
    L2_2 = L11_1[L2_2]
    L1_2 = L1_2(L2_2)
    L2_2 = L0_1.wraptable
    L3_2 = A0_2._original_def
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2._def = L2_2
  else
    L1_2 = A0_2._original_def
    A0_2._def = L1_2
  end
end

L10_1.update_mine_state = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.mine_def
  if not L1_2 then
    return
  end
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.add_label
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1.add_label = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.mine_def
  if not L1_2 then
    L1_2 = TRSTR
    L1_2 = L1_2["islands.mine_place"]
    return L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.map
  L3_2 = L3_2.is_revenge
  if L3_2 then
    L3_2 = L1_2.locked_for_revenge
    if L3_2 == 1 then
      L3_2 = L5_1.instance
      L3_2 = L3_2.islands
      L4_2 = L3_2
      L3_2 = L3_2.get_attacked_at
      L3_2 = L3_2(L4_2)
      L2_2 = L3_2
    end
    L4_2 = A0_2
    L3_2 = A0_2.is_looted
    L5_2 = L1_2
    L6_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    if L3_2 then
      L3_2 = TRSTR
      L3_2 = L3_2["islands.mine.status.looted"]
      return L3_2
    end
    L4_2 = L1_2
    L3_2 = L1_2.get_state
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L2_1.islands_mining_state
    L4_2 = L4_2.active
    if L3_2 == L4_2 then
      L5_2 = L1_2
      L4_2 = L1_2.get_robbery_loot
      L6_2 = L2_2
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = TRSTR
      L6_2 = "icon_"
      L7_2 = L2_1.currency
      L7_2 = L7_2._tostring
      L8_2 = A0_2.mine_def
      L8_2 = L8_2.currency
      L7_2 = L7_2[L8_2]
      L6_2 = L6_2 .. L7_2
      L5_2 = L5_2[L6_2]
      L6_2 = L6_1.int_to_string
      L7_2 = L4_2
      L6_2 = L6_2(L7_2)
      L7_2 = L5_2
      L6_2 = L6_2 .. L7_2
      return L6_2
    else
      L4_2 = TRSTR
      L4_2 = L4_2["islands.mine_production.timer_stop"]
      return L4_2
    end
  end
  L4_2 = L1_2
  L3_2 = L1_2.get_level
  L3_2 = L3_2(L4_2)
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["building.island_mine.suffix_format"]
  L5_2.level = L3_2
  L5_2[1] = L6_2
  return L4_2(L5_2)
end

L10_1.get_name = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_def
  L2_2 = L2_2(L3_2)
  A0_2.mine_def = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_mine_state
  L2_2(L3_2)
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.load_visual
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = A0_2._skeleton
  if L2_2 then
    L2_2 = A0_2._skeleton
    L2_2 = L2_2.controller
    L3_2 = L2_2
    L2_2 = L2_2.Update
    L4_2 = 0
    L2_2(L3_2, L4_2)
  end
end

L10_1.load_visual = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._timer
  L3_2 = L3_2 - A1_2
  A0_2._timer = L3_2
  L3_2 = A0_2._timer
  if L3_2 <= 0 then
    L3_2 = A0_2._timer
    L3_2 = L3_2 + 1
    A0_2._timer = L3_2
    L4_2 = A0_2
    L3_2 = A0_2.update_popup
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2._finish_timer
  if L3_2 then
    L3_2 = A0_2._finish_timer
    L3_2 = L3_2 - A1_2
    A0_2._finish_timer = L3_2
    L3_2 = A0_2._finish_timer
    if L3_2 < 0 then
      L3_2 = log
      L3_2 = L3_2.info
      L4_2 = "[mine_building] update visual, reason: finish"
      L3_2(L4_2)
      L4_2 = A0_2
      L3_2 = A0_2.update_visual
      L3_2(L4_2)
      L4_2 = A0_2
      L3_2 = A0_2.setup_finish_timer
      L3_2(L4_2)
    end
  end
end

L10_1.update = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.map
  L1_2 = L1_2.is_revenge
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_state
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.islands_mining_state
  L4_2 = L4_2.finished
  if L3_2 == L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.set_notification
    L6_2 = true
    L4_2(L5_2, L6_2)
  else
    L5_2 = L1_2
    L4_2 = L1_2.can_be_collected
    L6_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L5_2 = L1_2
      L4_2 = L1_2.get_notification_time
      L4_2 = L4_2(L5_2)
      if L2_2 >= L4_2 then
        L5_2 = A0_2
        L4_2 = A0_2.set_notification
        L6_2 = true
        L4_2(L5_2, L6_2)
    end
    else
      L4_2 = L2_1.islands_mining_state
      L4_2 = L4_2.none
      if L3_2 ~= L4_2 then
        L5_2 = A0_2
        L4_2 = A0_2.set_notification
        L6_2 = false
        L4_2(L5_2, L6_2)
      end
    end
  end
end

L10_1.update_notification = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_finish_timer
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.mine_def
  L2_2 = not L2_2
  L2_2 = not L2_2
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = A0_2.mine_def
    L3_2 = L3_2.type
  end
  L5_2 = L1_2
  L4_2 = L1_2.get_def
  L4_2 = L4_2(L5_2)
  A0_2.mine_def = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.set_object_image_visible
  L7_2 = A0_2
  L6_2 = A0_2.is_unlocked
  L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  if not L2_2 then
    L4_2 = A0_2.mine_def
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.unload_visual
      L4_2(L5_2)
      L5_2 = A0_2
      L4_2 = A0_2.load_visual
      L4_2(L5_2)
  end
  else
    L4_2 = A0_2.mine_def
    if L4_2 then
      L4_2 = A0_2.mine_def
      L4_2 = L4_2.type
      if L3_2 ~= L4_2 then
        L5_2 = A0_2
        L4_2 = A0_2.unload_visual
        L4_2(L5_2)
        L5_2 = A0_2
        L4_2 = A0_2.load_visual
        L4_2(L5_2)
    end
    else
      L5_2 = A0_2
      L4_2 = A0_2.update_notification
      L4_2(L5_2)
      L4_2 = L10_1.baseclass
      L4_2 = L4_2.update_visual
      L5_2 = A0_2
      L4_2(L5_2)
    end
  end
  L4_2 = A0_2.mine_def
  if L4_2 then
    L4_2 = L5_1.instance
    L5_2 = L4_2
    L4_2 = L4_2.server_time
    L4_2 = L4_2(L5_2)
    L6_2 = L1_2
    L5_2 = L1_2.get_state
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    L7_2 = A0_2
    L6_2 = A0_2.update_mine_animation
    L8_2 = L1_2
    L9_2 = L5_2
    L10_2 = not L2_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
  else
  end
end

L10_1.update_visual = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.map
  L3_2 = L3_2.is_revenge
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A1_2
  L3_2 = A1_2.is_revenge_looted
  L5_2 = A2_2 or L5_2
  if not A2_2 then
    L5_2 = L5_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.server_time
    L5_2 = L5_2(L6_2)
  end
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = true
    return L3_2
  end
  L3_2 = false
  return L3_2
end

L10_1.is_looted = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L2_1.islands_mining_state
  L4_2 = L4_2.none
  if A2_2 ~= L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.is_looted
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = A0_2._skeleton
      L4_2 = L4_2.controller
      L5_2 = L4_2
      L4_2 = L4_2.StartAnimation
      L6_2 = "Destroy"
      L7_2 = 0
      L4_2(L5_2, L6_2, L7_2)
      return
    end
  end
  L4_2 = L2_1.islands_mining_state
  L4_2 = L4_2.active
  if A2_2 == L4_2 then
    L4_2 = log
    L4_2 = L4_2.debug
    L6_2 = A1_2
    L5_2 = A1_2.get_def
    L5_2 = L5_2(L6_2)
    L5_2 = L5_2.type
    L6_2 = "present active mine"
    L4_2(L5_2, L6_2)
    L4_2 = A0_2._skeleton
    L4_2 = L4_2.controller
    L5_2 = L4_2
    L4_2 = L4_2.StartAnimation
    L6_2 = "Loop"
    L7_2 = 0
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = A0_2.map
    L4_2 = L4_2.is_revenge
    if not L4_2 then
      L5_2 = A1_2
      L4_2 = A1_2.can_be_collected
      L6_2 = L5_1.instance
      L7_2 = L6_2
      L6_2 = L6_2.server_time
      L6_2, L7_2 = L6_2(L7_2)
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      if L4_2 then
        L5_2 = A0_2
        L4_2 = A0_2.show_popup
        L6_2 = A1_2
        L4_2(L5_2, L6_2)
    end
    else
      L5_2 = A0_2
      L4_2 = A0_2.hide_popup
      L4_2(L5_2)
    end
  else
    L4_2 = L2_1.islands_mining_state
    L4_2 = L4_2.finished
    if A2_2 == L4_2 then
      L4_2 = A0_2._skeleton
      L4_2 = L4_2.controller
      L5_2 = L4_2
      L4_2 = L4_2.StartAnimation
      L6_2 = "Idle"
      L7_2 = 1
      L4_2(L5_2, L6_2, L7_2)
      L5_2 = A0_2
      L4_2 = A0_2.show_popup
      L6_2 = A1_2
      L4_2(L5_2, L6_2)
    else
      L5_2 = A0_2
      L4_2 = A0_2.hide_popup
      L4_2(L5_2)
    end
    if A3_2 then
      L4_2 = log
      L4_2 = L4_2.debug
      L6_2 = A1_2
      L5_2 = A1_2.get_def
      L5_2 = L5_2(L6_2)
      L5_2 = L5_2.type
      L6_2 = "appear mine"
      L4_2(L5_2, L6_2)
      L4_2 = A0_2._skeleton
      L4_2 = L4_2.controller
      L5_2 = L4_2
      L4_2 = L4_2.StartAnimation
      L6_2 = "Appear"
      L7_2 = 1
      L4_2(L5_2, L6_2, L7_2)
    else
      L4_2 = log
      L4_2 = L4_2.debug
      L6_2 = A1_2
      L5_2 = A1_2.get_def
      L5_2 = L5_2(L6_2)
      L5_2 = L5_2.type
      L6_2 = "present mine"
      L4_2(L5_2, L6_2)
    end
    L4_2 = A0_2._skeleton
    L4_2 = L4_2.controller
    L5_2 = L4_2
    L4_2 = L4_2.AddAnimation
    L6_2 = "Idle"
    L7_2 = 0
    L4_2(L5_2, L6_2, L7_2)
  end
end

L10_1.update_mine_animation = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L5_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = TRSTR
  L3_2 = "icon_"
  L4_2 = L2_1.currency
  L4_2 = L4_2._tostring
  L6_2 = A0_2
  L5_2 = A0_2.get_def
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2.currency
  L4_2 = L4_2[L5_2]
  L3_2 = L3_2 .. L4_2
  L2_2 = L2_2[L3_2]
  L4_2 = A0_2
  L3_2 = A0_2.get_real_collected
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_real_keys_collected
  L6_2 = L1_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_conquered
  L5_2 = L5_2(L6_2)
  L6_2 = math
  L6_2 = L6_2.max
  L7_2 = L3_2 - L5_2
  L8_2 = 0
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = ""
  if 0 < L6_2 and 0 < L4_2 then
    L8_2 = L6_1.int_to_string
    L9_2 = L6_2
    L8_2 = L8_2(L9_2)
    L9_2 = L2_2
    L10_2 = "\n"
    L11_2 = L6_1.int_to_string
    L12_2 = L4_2
    L11_2 = L11_2(L12_2)
    L12_2 = TRSTR
    L12_2 = L12_2.icon_island_keys
    L7_2 = L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2
  elseif 0 < L6_2 then
    L8_2 = L6_1.int_to_string
    L9_2 = L6_2
    L8_2 = L8_2(L9_2)
    L9_2 = L2_2
    L7_2 = L8_2 .. L9_2
  elseif 0 < L4_2 then
    L8_2 = L6_1.int_to_string
    L9_2 = L4_2
    L8_2 = L8_2(L9_2)
    L9_2 = TRSTR
    L9_2 = L9_2.icon_island_keys
    L7_2 = L8_2 .. L9_2
  end
  return L7_2
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.map
  L2_2 = L2_2.is_revenge
  if L2_2 then
    return
  end
  L2_2 = A0_2._popup
  if L2_2 then
    return
  end
  L2_2 = L8_1.popup
  L3_2 = {}
  L4_2 = {}
  L5_2 = 0
  L6_2 = -25
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.pos = L4_2
  L4_2 = {}
  L5_2 = 65
  L6_2 = 40
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.size = L4_2
  L4_2 = A0_2._label
  L4_2 = L4_2.Scale
  L3_2.scale = L4_2
  L4_2 = fonts
  L4_2 = L4_2.main_10_ol
  L3_2.font = L4_2
  L2_2 = L2_2(L3_2)
  A0_2._popup = L2_2
  L2_2 = A0_2._popup
  L3_2 = L9_1
  L2_2.timer = L3_2
  L2_2 = L12_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._popup
  L4_2 = L3_2
  L3_2 = L3_2.set_text
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_popup_size
  L3_2(L4_2)
  L3_2 = A0_2._labels_container
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2._popup
  L5_2 = L5_2._root
  L3_2(L4_2, L5_2)
end

L10_1.show_popup = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._popup
  if not L1_2 then
    return
  end
  L1_2 = A0_2._popup
  L1_2 = L1_2._lbl
  L2_2 = L1_2
  L1_2 = L1_2.get_text_size
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._popup
  L3_2 = L2_2
  L2_2 = L2_2.set_size
  L4_2 = {}
  L5_2 = A0_2._popup
  L5_2 = L5_2._width
  L6_2 = L1_2.h
  L6_2 = L6_2 + 17
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._popup
  L2_2 = L2_2._lbl
  L2_2 = L2_2._root
  L2_2 = L2_2.Translate
  L3_2 = L2_2.y
  L3_2 = L3_2 + 20
  L3_2 = L3_2 / 2
  L4_2 = A0_2._popup
  L4_2 = L4_2._lbl
  L5_2 = L4_2
  L4_2 = L4_2.set_pos
  L6_2 = {}
  L7_2 = L2_2.x
  L8_2 = L2_2.y
  L8_2 = L8_2 + L3_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2(L5_2, L6_2)
end

L10_1.update_popup_size = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._popup
  if L1_2 then
    L1_2 = A0_2._popup
    L2_2 = L1_2
    L1_2 = L1_2.destroy
    L1_2(L2_2)
    A0_2._popup = nil
  end
end

L10_1.hide_popup = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._popup
  if L1_2 then
    L1_2 = A0_2._popup
    L1_2 = L1_2._root
    L2_2 = L1_2
    L1_2 = L1_2.LocalToGlobal
    L3_2 = {}
    L4_2 = 30
    L5_2 = -26
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    return L1_2(L2_2, L3_2)
  end
  L1_2 = A0_2._labels_container
  L2_2 = L1_2
  L1_2 = L1_2.LocalToGlobal
  L3_2 = {}
  L4_2 = 0
  L5_2 = 0
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  return L1_2(L2_2, L3_2)
end

L10_1.get_drop_pos = L13_1

function L13_1(A0_2, A1_2)
end

L10_1.update_animation = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = 2
  return L1_2
end

L10_1.get_order = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.mine_def
  if not L1_2 then
    L1_2 = log
    L1_2 = L1_2.debug
    L2_2 = "present empty"
    L1_2(L2_2)
    L1_2 = {}
    L2_2 = "Loop"
    L1_2[1] = L2_2
    return L1_2
  end
  L1_2 = {}
  return L1_2
end

L10_1.get_start_animations = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.map
  L2_2 = L2_2.is_revenge
  if L2_2 then
    return
  end
  L2_2 = A0_2._popup
  if not L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.can_be_collected
    L4_2 = L5_1.instance
    L5_2 = L4_2
    L4_2 = L4_2.server_time
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.show_popup
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    else
      return
    end
  end
  L2_2 = A0_2._popup
  L3_2 = A0_2._popup
  L3_2 = L3_2.timer
  L3_2 = L3_2 - 1
  L2_2.timer = L3_2
  L2_2 = A0_2._popup
  L2_2 = L2_2.timer
  if 0 < L2_2 then
    return
  end
  L2_2 = A0_2._popup
  L3_2 = L9_1
  L2_2.timer = L3_2
  if not A1_2 then
    return
  end
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = L12_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._popup
  L5_2 = L4_2
  L4_2 = L4_2.set_text
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_popup_size
  L4_2(L5_2)
end

L10_1.update_popup = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.map
  L3_2 = L3_2.is_revenge
  if not L3_2 then
    L4_2 = L1_2
    L3_2 = L1_2.get_state
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L2_1.islands_mining_state
    L4_2 = L4_2.active
    if L3_2 == L4_2 then
      L5_2 = L1_2
      L4_2 = L1_2.get_finish_time
      L4_2 = L4_2(L5_2)
      L4_2 = L4_2 - L2_2
      A0_2._finish_timer = L4_2
      return
    end
  end
  A0_2._finish_timer = nil
end

L10_1.setup_finish_timer = L13_1
return L10_1
