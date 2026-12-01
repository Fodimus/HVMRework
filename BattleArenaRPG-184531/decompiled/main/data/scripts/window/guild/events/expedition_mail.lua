local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.time"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.anim.chest"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = require
L9_1 = "window.guild.events.base"
L8_1, L9_1 = L8_1(L9_1)
L7_1 = L7_1(L8_1, L9_1)
L7_1.name = "expedition_mail"

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  A0_2._layout = "ui/guild/expedition_mail_event.layout"
  L4_2 = L7_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.events_tab
  A0_2._tab = L4_2
  A0_2._time = 0
  A0_2._id = A2_2
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = nil
  L4_2 = nil
  L5_2 = L3_1.instance
  L6_2 = L3_1.instance
  L6_2 = L6_2.guild
  L7_2 = L6_2
  L6_2 = L6_2.is_my_guild
  L8_2 = A2_2.id
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    return L3_2
  end
  L7_2 = L5_2
  L6_2 = L5_2.server_time
  L6_2 = L6_2(L7_2)
  L8_2 = A0_2
  L7_2 = A0_2.check_created
  L9_2 = A1_2
  L10_2 = L6_2
  L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
  L4_2 = L8_2
  L3_2 = L7_2
  L7_2 = L3_2
  L8_2 = L4_2
  return L7_2, L8_2
end

L7_1.need_create = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = 0
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = A1_2._event_cells
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.name
    L11_2 = A0_2.name
    if L10_2 == L11_2 then
      L3_2 = L3_2 + 1
      L10_2 = L9_2._id
      L4_2[L10_2] = true
    end
  end
  L5_2 = L3_1.instance
  L6_2 = L5_2.model
  L6_2 = L6_2.inbox
  L7_2 = L6_2
  L6_2 = L6_2.get_guild_mail_list
  L8_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = 0
  L8_2 = ipairs
  L9_2 = L6_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.id
    L13_2 = L4_2[L13_2]
    if not L13_2 then
      L7_2 = L11_2
      break
    end
  end
  L8_2 = L6_2[L7_2]
  if L8_2 then
    L9_2 = L8_2.id
    if L9_2 then
      goto lbl_42
    end
  end
  L9_2 = nil
  ::lbl_42::
  L10_2 = L3_2 + 2
  L10_2 = L6_2[L10_2]
  return L9_2, L10_2
end

L7_1.check_created = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.fill_data
  L3_2(L4_2)
  A0_2._container = A1_2
  L3_2 = L7_1.baseclass
  L3_2 = L3_2.load_ui
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.setup
  L3_2(L4_2)
end

L7_1.load_ui = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.data
  if not L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.build_icon
  L1_2(L2_2)
  L1_2 = A0_2._layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.data
  L2_2 = L2_2.header
  L1_2.caption = L2_2
  L1_2 = A0_2._layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "content_text"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.data
  L2_2 = L2_2.text
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_rewards
  L1_2 = L1_2(L2_2)
  L2_2 = #L1_2
  L2_2 = 0 < L2_2
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "rewards"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = L2_2
  if L2_2 then
    L3_2 = L5_1.fill_loot
    L4_2 = A0_2._layout
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "rewards_label"
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = A0_2
    L5_2 = A0_2.get_rewards
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L5_2(L6_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_remove_at
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1.instance
  L5_2 = A0_2._layout
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "life_period"
  L5_2 = L5_2(L6_2, L7_2)
  if L3_2 and L3_2 ~= 0 then
    L5_2.visible = true
    L7_2 = L4_2
    L6_2 = L4_2.server_time
    L6_2 = L6_2(L7_2)
    L6_2 = L3_2 - L6_2
    A0_2._to_remove = L6_2
    L6_2 = A0_2._to_remove
    if L6_2 < 0 then
      A0_2._to_remove = nil
    end
  else
    L5_2.visible = false
  end
  L6_2 = A0_2._layout
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "get_button"
  L6_2 = L6_2(L7_2, L8_2)
  
  function L7_2(...)
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_btn_click
    L0_3(L1_3)
  end
  
  L9_2 = A0_2
  L8_2 = A0_2.get_button
  L8_2 = L8_2(L9_2)
  L9_2 = TRSTR
  L9_2 = L9_2[L8_2]
  L6_2.caption = L9_2
  L9_2 = L6_1.setup_button_click
  L10_2 = L6_2
  L11_2 = L7_2
  L9_2(L10_2, L11_2)
  L10_2 = A0_2
  L9_2 = A0_2.resize
  L9_2(L10_2)
end

L7_1.setup = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L4_1
  L1_2 = L1_2()
  A0_2.chest_obj = L1_2
  L1_2 = A0_2._layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "chest_icon"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L2_2.widget = L1_2
  L3_2 = {}
  L4_2 = L1_2.width
  L4_2 = L4_2 / 2
  L5_2 = L1_2.height
  L5_2 = L5_2 - 10
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.pos = L3_2
  L2_2.scale = 0.3
  L3_2 = A0_2.data
  L3_2 = L3_2.chest_icon
  if L3_2 == "pairs" then
    L2_2.animation_name = "/images/chests.nxa#pairs"
  else
    L3_2 = A0_2.data
    L3_2 = L3_2.chest_icon
    L2_2.type = L3_2
  end
  L3_2 = A0_2.chest_obj
  L4_2 = L3_2
  L3_2 = L3_2.load
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.chest_obj
  L4_2 = L3_2
  L3_2 = L3_2.play
  L5_2 = "chest_ready"
  L6_2 = true
  L3_2(L4_2, L5_2, L6_2)
end

L7_1.build_icon = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  A0_2.data = nil
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.inbox
  L3_2 = L2_2
  L2_2 = L2_2.get_guild_mail
  L4_2 = A0_2._id
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_2.type
    L4_2 = L2_1.mail_type
    L4_2 = L4_2.guild
    if L3_2 == L4_2 then
      goto lbl_16
    end
  end
  do return end
  ::lbl_16::
  L3_2 = {}
  L4_2 = L2_2.text_params
  L3_2.text_params = L4_2
  L4_2 = L0_1.format
  L5_2 = TRSTR
  L6_2 = L2_2.title
  L5_2 = L5_2[L6_2]
  L6_2 = L2_2.text_params
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.header = L4_2
  L3_2.options = L2_2
  L4_2 = L0_1.format
  L5_2 = TRSTR
  L6_2 = L2_2.text
  L5_2 = L5_2[L6_2]
  L6_2 = L2_2.text_params
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.text = L4_2
  L4_2 = L2_2.type
  L3_2.type = L4_2
  L4_2 = L2_2.text_params
  L4_2 = L4_2.chest_icon
  L3_2.chest_icon = L4_2
  A0_2.data = L3_2
end

L7_1.fill_data = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
  L2_2 = A0_2.data
  if not L2_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = true
  return L2_2
end

L7_1.update_data = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2._layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "content_text"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2 = L1_2.size
  L2_2 = A0_2._layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "content_text"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.textSize
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "content_text"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.size = L2_2
  L3_2 = L2_2.height
  L4_2 = L1_2.height
  L3_2 = L3_2 - L4_2
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "life_period"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.position
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = L5_2.left
  L8_2 = L5_2.top
  L8_2 = L8_2 + L3_2
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.position = L6_2
  L6_2 = A0_2._layout
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "rewards"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2.visible
  if L7_2 then
    L7_2 = L6_2.position
    L8_2 = L7_2.top
    L8_2 = L8_2 + L3_2
    L7_2.top = L8_2
  else
    L7_2 = L6_2.size
    L7_2 = L7_2.height
    L3_2 = L3_2 - L7_2
  end
  L7_2 = A0_2._layout
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "get_button"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2.position
  L9_2 = L8_2.top
  L9_2 = L9_2 + L3_2
  L10_2 = L4_2.position
  L10_2 = L10_2.top
  if L9_2 < L10_2 then
    L9_2 = L4_2.position
    L9_2 = L9_2.top
    L10_2 = L8_2.top
    L3_2 = L9_2 - L10_2
  end
  L9_2 = MyGUI
  L9_2 = L9_2.IntPoint
  L10_2 = L8_2.left
  L11_2 = L8_2.top
  L11_2 = L11_2 + L3_2
  L9_2 = L9_2(L10_2, L11_2)
  L7_2.position = L9_2
  L9_2 = A0_2._layout
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "main_hex"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2 = L9_2.size
  L10_2 = math
  L10_2 = L10_2.max
  L11_2 = L9_2.height
  L11_2 = L11_2 + L3_2
  L12_2 = tonumber
  L13_2 = A0_2._layout
  L14_2 = L13_2
  L13_2 = L13_2.getUserString
  L15_2 = "MinHeight"
  L13_2, L14_2, L15_2 = L13_2(L14_2, L15_2)
  L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2, L14_2, L15_2)
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  L9_2.height = L10_2
  L10_2 = A0_2._layout
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "main_hex"
  L10_2 = L10_2(L11_2, L12_2)
  L10_2.size = L9_2
end

L7_1.resize = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._time
  L2_2 = L2_2 - A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if L2_2 < 0 then
    A0_2._time = 1
    L3_2 = A0_2
    L2_2 = A0_2.timer_update
    L2_2(L3_2)
  end
  L2_2 = A0_2._to_remove
  if L2_2 then
    L2_2 = A0_2._to_remove
    L2_2 = L2_2 - A1_2
    A0_2._to_remove = L2_2
    L2_2 = A0_2._to_remove
    if L2_2 <= 0 then
      L3_2 = A0_2
      L2_2 = A0_2.change_cell_visibility
      L4_2 = false
      L2_2(L3_2, L4_2)
      A0_2._to_remove = nil
    end
  end
end

L7_1.update = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_remove_at
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "life_period"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2 or L5_2
  if not L3_2 then
    L5_2 = 0
  end
  L5_2 = L5_2 - L2_2
  if L5_2 < 0 then
    L5_2 = 0
  end
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["mail.will_be_removed_after_format"]
  L9_2 = L1_1.timediff_tostring
  L10_2 = L5_2
  L11_2 = true
  L9_2 = L9_2(L10_2, L11_2)
  L7_2.time = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L4_2.caption = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.get_created_at
  L6_2 = L6_2(L7_2)
  if L6_2 and L6_2 ~= 0 then
    L7_2 = L2_2 - L6_2
    L8_2 = A0_2._layout
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "date"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["mail.time_ago_format"]
    L12_2 = L1_1.timediff_tostring
    L13_2 = L7_2
    L14_2 = true
    L12_2 = L12_2(L13_2, L14_2)
    L10_2.time = L12_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L8_2.caption = L9_2
  else
    L7_2 = A0_2._layout
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "date"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.caption = ""
  end
end

L7_1.timer_update = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "events_list"
  return L2_2(L3_2, L4_2)
end

L7_1.get_container = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.data
  L1_2 = L1_2.options
  L1_2 = L1_2.rewards
  return L1_2
end

L7_1.get_rewards = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.data
  L1_2 = L1_2.options
  L1_2 = L1_2.remove_at
  return L1_2
end

L7_1.get_remove_at = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.data
  L1_2 = L1_2.options
  L1_2 = L1_2.created_at
  return L1_2
end

L7_1.get_created_at = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.data
  L1_2 = L1_2.text_params
  L1_2 = L1_2.button
  return L1_2
end

L7_1.get_button = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._tab
  L2_2 = L1_2
  L1_2 = L1_2.take_mail_reward
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end

L7_1.on_btn_click = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._layout
  L2_2 = L2_2.visible
  if L2_2 == A1_2 then
    return
  end
  L2_2 = A0_2._layout
  L2_2.visible = A1_2
  L2_2 = A0_2._window
  L2_2 = L2_2.active_tab
  L3_2 = A0_2._tab
  if L2_2 == L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.update_cells
    L5_2 = L3_1.instance
    L5_2 = L5_2.guild
    L3_2(L4_2, L5_2)
  end
end

L7_1.change_cell_visibility = L8_1
return L7_1
