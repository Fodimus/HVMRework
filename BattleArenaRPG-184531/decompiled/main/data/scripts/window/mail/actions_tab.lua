local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.mail.mail_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.actions.special_actions"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.anim.chest"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.notification_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.defs"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.time"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.utils"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1.base_tab
L11_1 = L11_1(L12_1)
L11_1.name = "actions"
L12_1 = 3
L13_1 = {}
L13_1.vk_tickets = true
L13_1.beginner_booster = true
L13_1.collection_vip = true
L13_1.cyber_vip = true
L14_1 = L0_1.class
L15_1 = L1_1.element_class
L14_1 = L14_1(L15_1)

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.info
  if L3_2 then
    L3_2 = A0_2.info
    L4_2 = L3_2
    L3_2 = L3_2.on_action_click
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L14_1.on_click = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.is_future
  if L2_2 then
    L2_2 = A0_2.start_at
    L2_2 = L2_2 - L1_2
    if L2_2 < 0 then
      L2_2 = 0
    end
    L3_2 = A0_2.layout
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "date"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L0_1.format
    L5_2 = {}
    L6_2 = TRSTR
    L6_2 = L6_2["actions.start_through_format"]
    L7_2 = L9_1.timediff_tostring
    L8_2 = L2_2
    L7_2 = L7_2(L8_2)
    L5_2.time = L7_2
    L5_2[1] = L6_2
    L4_2 = L4_2(L5_2)
    L3_2.caption = L4_2
    return
  end
  L2_2 = A0_2.end_at
  if L2_2 ~= 0 then
    L2_2 = A0_2.end_at
    L2_2 = L2_2 - L1_2
    L3_2 = A0_2.show_after_complete
    if not L3_2 then
      if 0 < L2_2 then
        L3_2 = A0_2.layout
        L4_2 = L3_2
        L3_2 = L3_2.findWidget
        L5_2 = "losttime_panel"
        L3_2 = L3_2(L4_2, L5_2)
        L4_2 = L3_2
        L3_2 = L3_2.findWidget
        L5_2 = "progress"
        L3_2 = L3_2(L4_2, L5_2)
        L5_2 = L3_2
        L4_2 = L3_2.findWidget
        L6_2 = "lost_time"
        L4_2 = L4_2(L5_2, L6_2)
        L3_2.progressPosition = L2_2
        L5_2 = L9_1.timediff_tostring
        L6_2 = L2_2
        L5_2 = L5_2(L6_2)
        L4_2.caption = L5_2
      else
        L3_2 = true
        return L3_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

L14_1.update_content = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.border = 1
end

L14_1._init = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.layout
  L2_2 = L2_2.position
  L3_2 = A0_2.border
  L3_2 = A1_2 + L3_2
  L2_2.top = L3_2
  L3_2 = A0_2.layout
  L3_2.position = L2_2
end

L14_1.update_position = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.is_future
  if not L1_2 then
    L1_2 = A0_2.unreaded
    if L1_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.get_user_profile_data
  L3_2 = "view_action_at"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L1_2 = {}
  end
  L2_2 = A0_2.id
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L1_2[L2_2] = L3_2
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.set_user_profile_data
  L4_2 = "view_action_at"
  L5_2 = L1_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.mark_readed
  L3_2 = A0_2
  L2_2(L3_2)
end

L14_1.mark_readed = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/mail_events/action_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  return L2_2
end

L14_1.get_event_layout = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "content_text"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "date"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_2.size
  L5_2 = L2_2.textSize
  L6_2 = L5_2.height
  L7_2 = L4_2.height
  L6_2 = L6_2 - L7_2
  L7_2 = A1_2.is_future
  if not L7_2 then
    L7_2 = L3_2.bottom
    L7_2 = L6_2 - L7_2
    L8_2 = L2_2.bottom
    L6_2 = L7_2 + L8_2
  end
  L7_2 = A0_2.layout
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "content_text"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.size = L5_2
  L7_2 = A0_2.layout
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "main_hex"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2 = L7_2.size
  L8_2 = math
  L8_2 = L8_2.max
  L9_2 = L7_2.height
  L9_2 = L9_2 + L6_2
  L10_2 = tonumber
  L11_2 = A0_2.layout
  L12_2 = L11_2
  L11_2 = L11_2.getUserString
  L13_2 = "MinHeight"
  L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
  L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2, L12_2, L13_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  L7_2.height = L8_2
  L8_2 = A0_2.layout
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "main_hex"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.size = L7_2
  L8_2 = L7_2.height
  L9_2 = A0_2.border
  L9_2 = L9_2 * 2
  L8_2 = L8_2 + L9_2
  A0_2.height = L8_2
end

L14_1.resize_layout = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = A0_2
  L4_2 = A0_2
  L3_2 = A0_2.get_event_layout
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "header"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2.header
  L4_2.caption = L5_2
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "content_text"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2.text
  L4_2.caption = L5_2
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "bg"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L2_2.is_future
  if L6_2 then
    L6_2 = "#969696"
    if L6_2 then
      goto lbl_25
    end
  end
  L6_2 = "#ffffff"
  ::lbl_25::
  L5_2.colour = L6_2
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "losttime_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L2_2.is_future
  L7_2 = not L7_2
  L6_2.visible = L7_2
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "date_excepted"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L2_2.is_future
  L6_2.visible = L7_2
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "date"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L2_2.is_future
  L6_2.visible = L7_2
  L7_2 = L2_2.is_future
  if not L7_2 then
    L7_2 = L2_2.show_after_complete
    if not L7_2 then
      L7_2 = A0_2.end_at
      if L7_2 ~= 0 then
        goto lbl_57
      end
    end
    L6_2.visible = false
    L8_2 = L3_2
    L7_2 = L3_2.findWidget
    L9_2 = "losttime_panel"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = false
    goto lbl_67
    ::lbl_57::
    L8_2 = L3_2
    L7_2 = L3_2.findWidget
    L9_2 = "losttime_panel"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "progress"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A0_2.end_at
    L9_2 = A0_2.start_at
    L8_2 = L8_2 - L9_2
    L7_2.progressRange = L8_2
  end
  ::lbl_67::
  L8_2 = L3_2
  L7_2 = L3_2.findWidget
  L9_2 = "image"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.findSkinWidget
  L10_2 = "icon"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L7_2
  L9_2 = L7_2.findSkinWidget
  L11_2 = "add_icon"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L2_2.icon
  if L10_2 then
    L11_2 = L3_1.split
    L12_2 = ","
    L13_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = application
    L12_2 = L12_2.resources
    L13_2 = L12_2
    L12_2 = L12_2.GetDelayedImage
    L14_2 = "gamedata/art/"
    L15_2 = L11_2[1]
    L14_2 = L14_2 .. L15_2
    L12_2 = L12_2(L13_2, L14_2)
    if L12_2 then
      L13_2 = {}
      L14_2 = math
      L14_2 = L14_2.abs
      L15_2 = math
      L15_2 = L15_2.min
      L16_2 = 0
      L17_2 = L12_2.TextureH
      L18_2 = L12_2.TextureW
      L17_2 = L17_2 - L18_2
      L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L15_2(L16_2, L17_2)
      L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
      L15_2 = math
      L15_2 = L15_2.max
      L16_2 = 0
      L17_2 = L12_2.TextureH
      L18_2 = L12_2.TextureW
      L17_2 = L17_2 - L18_2
      L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L15_2(L16_2, L17_2)
      L13_2[1] = L14_2
      L13_2[2] = L15_2
      L13_2[3] = L16_2
      L13_2[4] = L17_2
      L13_2[5] = L18_2
      L13_2[6] = L19_2
      L13_2[7] = L20_2
      L15_2 = L12_2
      L14_2 = L12_2.SetTextureRect
      L16_2 = L12_2.TextureX
      L17_2 = L13_2[1]
      L17_2 = L17_2 / 2
      L16_2 = L16_2 + L17_2
      L17_2 = L12_2.TextureY
      L18_2 = L13_2[2]
      L18_2 = L18_2 / 2
      L17_2 = L17_2 + L18_2
      L18_2 = L12_2.TextureW
      L19_2 = L13_2[1]
      L18_2 = L18_2 - L19_2
      L19_2 = L12_2.TextureH
      L20_2 = L13_2[2]
      L19_2 = L19_2 - L20_2
      L14_2(L15_2, L16_2, L17_2, L18_2, L19_2)
      L8_2.image = L12_2
      L14_2 = L11_2[2]
      if L14_2 then
        L14_2 = "gamedata/art/"
        L15_2 = L11_2[2]
        L14_2 = L14_2 .. L15_2
        L9_2.texture = L14_2
      end
    end
  end
  L12_2 = L3_2
  L11_2 = L3_2.findWidget
  L13_2 = "dot"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A0_2.unreaded
  L11_2.visible = L12_2
  A0_2.layout = L3_2
  L12_2 = A0_2
  L11_2 = A0_2.resize_layout
  L13_2 = L2_2
  L11_2(L12_2, L13_2)
  L12_2 = A0_2
  L11_2 = A0_2.update_content
  L11_2(L12_2)
end

L14_1.setup = L15_1
L15_1 = L0_1.class
L16_1 = L14_1
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L14_1
L16_1 = L16_1(L17_1)
L17_1 = L0_1.class
L18_1 = L14_1
L17_1 = L17_1(L18_1)
L18_1 = L0_1.class
L19_1 = L14_1
L18_1 = L18_1(L19_1)
L19_1 = L0_1.class
L20_1 = L14_1
L19_1 = L19_1(L20_1)
L20_1 = L0_1.class
L21_1 = L14_1
L20_1 = L20_1(L21_1)
L21_1 = L0_1.class
L22_1 = L16_1
L21_1 = L21_1(L22_1)
L22_1 = L0_1.class
L23_1 = L14_1
L22_1 = L22_1(L23_1)

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/mail_events/base_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
  A0_2.update_content = true
  A0_2.tab_name = "actions"
  A0_2.next_update_time = nil
end

L11_1._init = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "empty_message"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["events.empty"]
  L1_2.caption = L2_2
end

L11_1.on_show = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.next_update_time
  if L1_2 then
    L1_2 = L2_1.instance
    L2_2 = L1_2
    L1_2 = L1_2.server_time
    L1_2 = L1_2(L2_2)
    L2_2 = A0_2.next_update_time
    if L1_2 >= L2_2 then
      L2_2 = log
      L2_2 = L2_2.info
      L3_2 = "[actions_tab] update by start_timer"
      L2_2(L3_2)
      A0_2.next_update_time = nil
      L3_2 = A0_2
      L2_2 = A0_2.fill_data
      L2_2(L3_2)
      L3_2 = A0_2
      L2_2 = A0_2.fill_elements
      L2_2(L3_2)
      return
    end
  end
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.update_elements
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.update_elements = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.type
  L2_2 = "challenge.task."
  L3_2 = A0_2.challenge
  L3_2 = L3_2.play_hero_id
  L4_2 = A0_2.challenge
  L4_2 = L4_2.relic_skill
  if L4_2 then
    L4_2 = A0_2.challenge
    L4_2 = L4_2.relic_skill
    if L4_2 ~= 0 then
      L4_2 = L2_2
      L5_2 = "relic."
      L2_2 = L4_2 .. L5_2
    end
  end
  L4_2 = L7_1.challenge_type
  L4_2 = L4_2.guild
  if L1_2 == L4_2 then
    L4_2 = A0_2.is_champion
    if L4_2 then
      L4_2 = "champion_"
      if L4_2 then
        goto lbl_27
      end
    end
    L4_2 = ""
    ::lbl_27::
    L5_2 = L4_2
    L6_2 = "challenge_guild.task."
    L2_2 = L5_2 .. L6_2
  end
  L4_2 = next
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = L2_2
    L5_2 = "play."
    L2_2 = L4_2 .. L5_2
  end
  return L2_2
end

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  if A0_2 then
    L1_2 = next
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = A0_2[1]
      if L1_2 then
        L2_2 = L8_1
        L3_2 = L2_2
        L2_2 = L2_2.get_pet_with_stone
        L4_2 = L1_2
        L2_2 = L2_2(L3_2, L4_2)
        if L2_2 then
          L3_2 = true
          return L3_2
        end
      end
    end
  end
  L1_2 = false
  return L1_2
end

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.relic_skill
  if L2_2 then
    L2_2 = A0_2.relic_skill
    L2_2 = L2_2 ~= 0
  end
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "relic_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "chest_icon"
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.visible = L2_2
  L5_2 = not L2_2
  L4_2.visible = L5_2
  if L2_2 then
    L5_2 = require
    L6_2 = "ui.relic_cell"
    L5_2 = L5_2(L6_2)
    L6_2 = L8_1
    L7_2 = L6_2
    L6_2 = L6_2.get_relic_def
    L8_2 = A0_2.relic_skill
    L9_2 = 6
    L10_2 = 1
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L7_2 = L5_2.fill_layout
    L8_2 = L3_2
    L9_2 = L6_2.id
    L7_2(L8_2, L9_2)
  else
    L5_2 = "pairs"
    L6_2 = L24_1
    L7_2 = A0_2.play_hero_id
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L5_2 = "pet_pairs"
      L6_2 = A0_2.scale
      if L6_2 then
        L6_2 = 0.2
        if L6_2 then
          goto lbl_48
        end
      end
      L6_2 = 0.25
      ::lbl_48::
      A0_2.scale = L6_2
    end
    L6_2 = L5_1
    L6_2 = L6_2()
    L7_2 = {}
    L7_2.widget = L4_2
    L8_2 = {}
    L9_2 = L4_2.width
    L9_2 = L9_2 / 2
    L10_2 = L4_2.height
    L10_2 = L10_2 - 10
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L7_2.pos = L8_2
    L8_2 = A0_2.scale
    if not L8_2 then
      L8_2 = 0.3
    end
    L7_2.scale = L8_2
    L8_2 = "/images/chests.nxa#"
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L7_2.animation_name = L8_2
    L9_2 = L6_2
    L8_2 = L6_2.load
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    L9_2 = L6_2
    L8_2 = L6_2.play
    L10_2 = "chest_opened_2"
    L11_2 = true
    L8_2(L9_2, L10_2, L11_2)
  end
end

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = 1
  L2_2 = 3
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L6_2 = A0_2
    L5_2 = A0_2.findWidget
    L7_2 = "cup_"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = images
      L6_2 = L6_2.icons
      L6_2 = L6_2.challenge
      L7_2 = "guild_cup_"
      L8_2 = L4_2
      L7_2 = L7_2 .. L8_2
      L6_2 = L6_2[L7_2]
      L5_2.image = L6_2
    end
  end
end

function L27_1(A0_2)
  local L1_2, L2_2
  L1_2 = "quests_icons/daily_quest_icon_midas.nxi"
  L2_2 = A0_2.icon
  if L2_2 then
    L2_2 = A0_2.icon
    if L2_2 ~= "" then
      L1_2 = A0_2.icon
  end
  else
    L2_2 = A0_2.def
    L2_2 = L2_2.icon
    if L2_2 then
      L2_2 = A0_2.def
      L2_2 = L2_2.icon
      if L2_2 ~= "" then
        L2_2 = A0_2.def
        L1_2 = L2_2.icon
      end
    end
  end
  return L1_2
end

function L28_1(A0_2)
  local L1_2
  L1_2 = A0_2.id
  if L1_2 then
    L1_2 = A0_2.id
    L1_2 = L13_1[L1_2]
    if L1_2 then
      L1_2 = 0
      return L1_2
  end
  else
    L1_2 = A0_2.end_at
    return L1_2
  end
end

function L29_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.def
  L3_2 = A0_2.start_at
  if A1_2 > L3_2 then
    L3_2 = false
    return L3_2
  end
  if L2_2 then
    L3_2 = L2_2.announcement
    if L3_2 then
      L3_2 = L2_2.announcement
      if 0 < L3_2 then
        L3_2 = true
        return L3_2
      end
    end
  end
  L3_2 = false
  return L3_2
end

function L30_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.fill_data
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1.get_all
  L2_2 = L2_2()
  L4_2 = A0_2
  L3_2 = A0_2.add_fake_actions
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.get_user_profile_data
  L5_2 = "view_action_at"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = nil
  L5_2 = {}
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = L2_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2
    L13_2 = L12_2.def
    if L13_2 then
      L13_2 = L12_2.def
      L13_2 = L13_2.window
      if L13_2 ~= "actions" then
        L13_2 = L12_2.need_annonce
        if not L13_2 then
          goto lbl_313
        end
      end
    end
    L13_2 = L12_2.skip_actions_window
    if L13_2 then
    else
      L13_2 = L12_2.active
      if L13_2 then
        L13_2 = L11_2.name
        L13_2 = L3_2[L13_2]
        L14_2 = {}
        L15_2 = L11_2.name
        L14_2.id = L15_2
        L15_2 = L12_2.override_title
        if not L15_2 then
          L15_2 = TRSTR
          L16_2 = "action."
          L17_2 = L11_2.name
          L18_2 = ".title"
          L16_2 = L16_2 .. L17_2 .. L18_2
          L15_2 = L15_2[L16_2]
        end
        L14_2.header = L15_2
        L15_2 = assert
        L16_2 = L12_2.start_at
        L15_2 = L15_2(L16_2)
        L14_2.start_at = L15_2
        L15_2 = L12_2.end_at
        if not L15_2 then
          L15_2 = 0
        end
        L14_2.end_at = L15_2
        L15_2 = not L13_2
        L14_2.unreaded = L15_2
        L15_2 = L12_2.override_text
        if not L15_2 then
          L15_2 = TRSTR
          L16_2 = "action."
          L17_2 = L11_2.name
          L18_2 = ".text"
          L16_2 = L16_2 .. L17_2 .. L18_2
          L15_2 = L15_2[L16_2]
        end
        L14_2.text = L15_2
        L15_2 = L27_1
        L16_2 = L12_2
        L15_2 = L15_2(L16_2)
        L14_2.icon = L15_2
        L15_2 = L11_2.name
        L15_2 = L4_1[L15_2]
        L14_2.info = L15_2
        L15_2 = L14_2.id
        if L15_2 == "challenge" then
          L15_2 = L23_1
          L16_2 = L12_2
          L15_2 = L15_2(L16_2)
          L16_2 = L12_2.type
          L14_2.challenge_type = L16_2
          L16_2 = L12_2.challenge
          L16_2 = L16_2.relic_skill
          L14_2.relic_skill = L16_2
          L16_2 = TRSTR
          L17_2 = L15_2
          L18_2 = L12_2.task_id
          L19_2 = ".name"
          L17_2 = L17_2 .. L18_2 .. L19_2
          L16_2 = L16_2[L17_2]
          L14_2.header = L16_2
          L16_2 = L24_1
          L17_2 = L12_2.challenge
          L17_2 = L17_2.play_hero_id
          L16_2 = L16_2(L17_2)
          if L16_2 then
            L16_2 = "_pet"
            if L16_2 then
              goto lbl_125
            end
          end
          L16_2 = ""
          ::lbl_125::
          L17_2 = L0_1.format
          L18_2 = {}
          L19_2 = TRSTR
          L20_2 = L15_2
          L21_2 = L12_2.task_id
          L22_2 = ".descr"
          L23_2 = L16_2
          L20_2 = L20_2 .. L21_2 .. L22_2 .. L23_2
          L19_2 = L19_2[L20_2]
          L18_2[1] = L19_2
          L17_2 = L17_2(L18_2)
          L14_2.text = L17_2
          L17_2 = L12_2.challenge
          L17_2 = L17_2.play_hero_id
          L14_2.play_hero_id = L17_2
        end
        L15_2 = nil
        L16_2 = L14_2.id
        if L16_2 == "challenge" then
          L16_2 = L15_1
          L17_2 = L14_2
          L16_2 = L16_2(L17_2)
          L15_2 = L16_2
        else
          L16_2 = L14_2.id
          if L16_2 == "tournament" then
            L16_2 = L16_1
            L17_2 = L14_2
            L16_2 = L16_2(L17_2)
            L15_2 = L16_2
          else
            L16_2 = L14_2.id
            if L16_2 == "collection_vip" then
              L16_2 = L17_1
              L17_2 = L14_2
              L16_2 = L16_2(L17_2)
              L15_2 = L16_2
            else
              L16_2 = L14_2.id
              if L16_2 == "cyber_vip" then
                L16_2 = L20_1
                L17_2 = L14_2
                L16_2 = L16_2(L17_2)
                L15_2 = L16_2
              else
                L16_2 = L14_2.id
                if L16_2 == "offer_shop_guild_boss_pack" then
                  L16_2 = L18_1
                  L17_2 = L14_2
                  L16_2 = L16_2(L17_2)
                  L15_2 = L16_2
                else
                  L16_2 = L14_2.id
                  if L16_2 == "bastion" then
                    L16_2 = L21_1
                    L17_2 = L14_2
                    L16_2 = L16_2(L17_2)
                    L15_2 = L16_2
                  else
                    L16_2 = L14_2.id
                    if L16_2 == "clanwar" then
                      L16_2 = L22_1
                      L17_2 = L14_2
                      L16_2 = L16_2(L17_2)
                      L15_2 = L16_2
                    else
                      L16_2 = L14_1
                      L17_2 = L14_2
                      L16_2 = L16_2(L17_2)
                      L15_2 = L16_2
                    end
                  end
                end
              end
            end
          end
        end
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = A0_2.elements
        L18_2 = L15_2
        L16_2(L17_2, L18_2)
        L16_2 = L14_2.end_at
        if not (L1_2 < L16_2) then
          goto lbl_313
        end
        if not L4_2 then
          L16_2 = L14_2.end_at
          if L16_2 then
            goto lbl_220
            L4_2 = L16_2 or L4_2
          end
        end
        L16_2 = math
        L16_2 = L16_2.min
        L17_2 = L15_2.end_at
        L18_2 = L4_2
        L16_2 = L16_2(L17_2, L18_2)
        L4_2 = L16_2
        ::lbl_220::
      else
        L13_2 = L12_2.completed_view_time
        if L13_2 then
          L13_2 = L12_2.completed_view_time
          if not (L1_2 < L13_2) then
            goto lbl_313
          end
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = L6_2
          L15_2 = L11_2
          L13_2(L14_2, L15_2)
          if not L4_2 then
            L13_2 = L12_2.completed_view_time
            if L13_2 then
              goto lbl_243
              L4_2 = L13_2 or L4_2
            end
          end
          L13_2 = math
          L13_2 = L13_2.min
          L14_2 = L12_2.completed_view_time
          L15_2 = L4_2
          L13_2 = L13_2(L14_2, L15_2)
          L4_2 = L13_2
          ::lbl_243::
        else
          L13_2 = L12_2.start_at
          if L13_2 then
            L13_2 = L29_1
            L14_2 = L12_2
            L15_2 = L1_2
            L13_2 = L13_2(L14_2, L15_2)
            if L13_2 then
              L13_2 = table
              L13_2 = L13_2.insert
              L14_2 = L5_2
              L15_2 = L11_2
              L13_2(L14_2, L15_2)
              if not L4_2 then
                L13_2 = L12_2.start_at
                if L13_2 then
                  goto lbl_269
                  L4_2 = L13_2 or L4_2
                end
              end
              L13_2 = math
              L13_2 = L13_2.min
              L14_2 = L12_2.start_at
              L15_2 = L4_2
              L13_2 = L13_2(L14_2, L15_2)
              L4_2 = L13_2
              ::lbl_269::
          end
          else
            L13_2 = L12_2.def
            if L13_2 then
              L13_2 = L12_2.def
              L13_2 = L13_2.show_after_complete
              if L13_2 then
                L13_2 = {}
                L14_2 = L11_2.name
                L13_2.id = L14_2
                L13_2.start_at = 0
                L13_2.end_at = 0
                L14_2 = TRSTR
                L15_2 = "action."
                L16_2 = L11_2.name
                L17_2 = ".title"
                L15_2 = L15_2 .. L16_2 .. L17_2
                L14_2 = L14_2[L15_2]
                L13_2.header = L14_2
                L14_2 = TRSTR
                L15_2 = "action."
                L16_2 = L11_2.name
                L17_2 = ".text"
                L15_2 = L15_2 .. L16_2 .. L17_2
                L14_2 = L14_2[L15_2]
                L13_2.text = L14_2
                L14_2 = L27_1
                L15_2 = L12_2
                L14_2 = L14_2(L15_2)
                L13_2.icon = L14_2
                L14_2 = L11_2.name
                L14_2 = L4_1[L14_2]
                L13_2.info = L14_2
                L13_2.show_after_complete = true
                L14_2 = L14_1
                L15_2 = L13_2
                L14_2 = L14_2(L15_2)
                L12_2 = L14_2
                L14_2 = table
                L14_2 = L14_2.insert
                L15_2 = A0_2.elements
                L16_2 = L12_2
                L14_2(L15_2, L16_2)
              end
            end
          end
        end
      end
    end
    ::lbl_313::
  end
  A0_2.next_update_time = L4_2
  L7_2 = log
  L7_2 = L7_2.info
  L8_2 = "[actions_tab] next_update_time = "
  L9_2 = A0_2.next_update_time
  L7_2(L8_2, L9_2)
  L7_2 = table
  L7_2 = L7_2.sort
  L8_2 = A0_2.elements
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = L28_1
    L3_3 = A0_3
    L2_3 = L2_3(L3_3)
    L3_3 = L28_1
    L4_3 = A1_3
    L3_3 = L3_3(L4_3)
    L4_3 = L2_3 < L3_3
    return L4_3
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = #L6_2
  if 0 < L7_2 then
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2.elements
    L9_2 = L1_1.space_class
    L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L9_2()
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
    L7_2 = table
    L7_2 = L7_2.sort
    L8_2 = L6_2
    
    function L9_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3.completed_view_time
      L3_3 = A1_3.completed_view_time
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    
    L7_2(L8_2, L9_2)
    L7_2 = ipairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = {}
      L13_2 = L11_2.name
      L12_2.id = L13_2
      L12_2.action = L11_2
      L13_2 = L11_2.override_title
      if not L13_2 then
        L13_2 = TRSTR
        L14_2 = "action."
        L15_2 = L11_2.name
        L16_2 = ".title"
        L14_2 = L14_2 .. L15_2 .. L16_2
        L13_2 = L13_2[L14_2]
      end
      L12_2.header = L13_2
      L13_2 = L11_2.override_completed_text
      if not L13_2 then
        L13_2 = TRSTR
        L13_2 = L13_2["action.completed_text"]
      end
      L12_2.text = L13_2
      L13_2 = L27_1
      L14_2 = L11_2
      L13_2 = L13_2(L14_2)
      L12_2.icon = L13_2
      L13_2 = L11_2.name
      L13_2 = L4_1[L13_2]
      L12_2.info = L13_2
      L13_2 = L11_2.last_finished_season
      L12_2.last_finished_season = L13_2
      L13_2 = L11_2.challenge
      if L13_2 then
        L13_2 = L11_2.challenge
        L13_2 = L13_2.relic_skill
      end
      L12_2.relic_skill = L13_2
      L13_2 = L11_2.challenge
      if L13_2 then
        L13_2 = L11_2.challenge
        L13_2 = L13_2.play_hero_id
      end
      L12_2.play_hero_id = L13_2
      L13_2 = L12_2.id
      if L13_2 == "fortune" then
        L13_2 = L4_1.fortune_action
        L12_2.info = L13_2
      end
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A0_2.elements
      L15_2 = L19_1
      L16_2 = L12_2
      L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L15_2(L16_2)
      L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
    end
  end
  L7_2 = #L5_2
  if L7_2 == 0 then
    return
  end
  L7_2 = table
  L7_2 = L7_2.insert
  L8_2 = A0_2.elements
  L9_2 = L1_1.space_class
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L9_2()
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
  L7_2 = table
  L7_2 = L7_2.sort
  L8_2 = L5_2
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.start_at
    L3_3 = A1_3.start_at
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = 0
  L8_2 = ipairs
  L9_2 = L5_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = {}
    L13_2.is_future = true
    L14_2 = L12_2.name
    L13_2.id = L14_2
    L14_2 = L12_2.override_title
    if not L14_2 then
      L14_2 = TRSTR
      L15_2 = "action."
      L16_2 = L12_2.name
      L17_2 = ".anonce.title"
      L15_2 = L15_2 .. L16_2 .. L17_2
      L14_2 = L14_2[L15_2]
    end
    L13_2.header = L14_2
    L14_2 = L12_2.start_at
    L13_2.start_at = L14_2
    L14_2 = L12_2.override_text
    if not L14_2 then
      L14_2 = TRSTR
      L15_2 = "action."
      L16_2 = L12_2.name
      L17_2 = ".anonce.text"
      L15_2 = L15_2 .. L16_2 .. L17_2
      L14_2 = L14_2[L15_2]
    end
    L13_2.text = L14_2
    L14_2 = L27_1
    L15_2 = L12_2
    L14_2 = L14_2(L15_2)
    L13_2.icon = L14_2
    L14_2 = L13_2.id
    if L14_2 == "challenge" then
      L14_2 = L12_2.state
      L15_2 = L7_1.challenge_action_state
      L15_2 = L15_2.anonce
      if L14_2 == L15_2 then
        L14_2 = L23_1
        L15_2 = L12_2
        L14_2 = L14_2(L15_2)
        L15_2 = L12_2.type
        L13_2.challenge_type = L15_2
        L15_2 = L12_2.challenge
        L15_2 = L15_2.relic_skill
        L13_2.relic_skill = L15_2
        L15_2 = TRSTR
        L16_2 = L14_2
        L17_2 = L12_2.task_id
        L18_2 = ".name"
        L16_2 = L16_2 .. L17_2 .. L18_2
        L15_2 = L15_2[L16_2]
        L13_2.header = L15_2
        L15_2 = L24_1
        L16_2 = L12_2.challenge
        L16_2 = L16_2.play_hero_id
        L15_2 = L15_2(L16_2)
        if L15_2 then
          L15_2 = "_pet"
          if L15_2 then
            goto lbl_482
          end
        end
        L15_2 = ""
        ::lbl_482::
        L16_2 = TRSTR
        L17_2 = L14_2
        L18_2 = L12_2.task_id
        L19_2 = ".descr"
        L20_2 = L15_2
        L17_2 = L17_2 .. L18_2 .. L19_2 .. L20_2
        L16_2 = L16_2[L17_2]
        L13_2.text = L16_2
        L16_2 = L12_2.challenge
        L16_2 = L16_2.play_hero_id
        L13_2.play_hero_id = L16_2
      else
        L13_2.skip = true
      end
    end
    L14_2 = L13_2.skip
    if not L14_2 then
      L14_2 = nil
      L15_2 = L13_2.id
      if L15_2 == "challenge" then
        L15_2 = L15_1
        L16_2 = L13_2
        L15_2 = L15_2(L16_2)
        L14_2 = L15_2
      else
        L15_2 = L13_2.id
        if L15_2 == "tournament" then
          L15_2 = L16_1
          L16_2 = L13_2
          L15_2 = L15_2(L16_2)
          L14_2 = L15_2
        else
          L15_2 = L13_2.id
          if L15_2 == "offer_shop_guild_boss_pack" then
            L15_2 = L18_1
            L16_2 = L13_2
            L15_2 = L15_2(L16_2)
            L14_2 = L15_2
          else
            L15_2 = L13_2.id
            if L15_2 == "bastion" then
              L15_2 = L21_1
              L16_2 = L13_2
              L15_2 = L15_2(L16_2)
              L14_2 = L15_2
            else
              L15_2 = L13_2.id
              if L15_2 == "clanwar" then
                L15_2 = L22_1
                L16_2 = L13_2
                L15_2 = L15_2(L16_2)
                L14_2 = L15_2
              else
                L15_2 = L14_1
                L16_2 = L13_2
                L15_2 = L15_2(L16_2)
                L14_2 = L15_2
              end
            end
          end
        end
      end
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = A0_2.elements
      L17_2 = L14_2
      L15_2(L16_2, L17_2)
      L7_2 = L7_2 + 1
    end
    L14_2 = L12_1
    if L7_2 >= L14_2 then
      break
    end
  end
end

L11_1.fill_data = L30_1

function L30_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.check_actions
  return L1_2(L2_2)
end

L11_1.get_need_notification = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = "season_battle_offer"
  L4_2 = "collection_vip"
  L5_2 = "cyber_vip"
  L6_2 = "festive_presale"
  L7_2 = "hero_event_presale"
  L8_2 = "depths_chaos_event"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L2_2[4] = L6_2
  L2_2[5] = L7_2
  L2_2[6] = L8_2
  L3_2 = pairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A1_2
    L10_2 = L4_1[L7_2]
    L11_2 = L10_2
    L10_2 = L10_2.get
    L10_2, L11_2 = L10_2(L11_2)
    L8_2(L9_2, L10_2, L11_2)
  end
end

L11_1.add_fake_actions = L30_1

function L30_1(A0_2)
  local L1_2, L2_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "actions:on_show_modal"
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_elements
  L1_2(L2_2)
end

L11_1.on_show_modal = L30_1

function L30_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2.elements
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.cup_popup
    if L6_2 then
      L6_2 = L5_2.cup_popup
      L7_2 = L6_2
      L6_2 = L6_2.close
      L6_2(L7_2)
    end
    L6_2 = L5_2.vip_popup
    if L6_2 then
      L6_2 = L5_2.vip_popup
      L7_2 = L6_2
      L6_2 = L6_2.close
      L6_2(L7_2)
    end
  end
end

L11_1.on_close = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/mail_events/challenge_action_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  return L2_2
end

L15_1.get_event_layout = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.setup
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "image"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.cup_popup
  if not L3_2 then
    L3_2 = L6_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/baloon_title.layout"
    L7_2 = ""
    L8_2 = A0_2.layout
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.cup_popup = L3_2
  end
  L3_2 = A0_2.layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "cups"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.challenge_type
  if L4_2 then
    L4_2 = A0_2.challenge_type
    L5_2 = L7_1.challenge_type
    L5_2 = L5_2.guild
    if L4_2 == L5_2 then
      L4_2 = L26_1
      L5_2 = L3_2
      L4_2(L5_2)
    end
  end
  L5_2 = L3_2
  L4_2 = L3_2.eventMouseButtonClick
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2.cup_popup
    L1_3 = L0_3
    L0_3 = L0_3.show_on_widget
    L2_3 = L3_2
    L3_3 = TRSTR
    L3_3 = L3_3["challenge.action.cup_popup_text"]
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L4_2(L5_2, L6_2)
  L3_2.visible = true
  L2_2.visible = false
  L4_2 = L25_1
  L5_2 = {}
  L6_2 = A0_2.relic_skill
  L5_2.relic_skill = L6_2
  L6_2 = A0_2.play_hero_id
  L5_2.play_hero_id = L6_2
  L6_2 = A0_2.layout
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.play_hero_id
  if L4_2 then
    L4_2 = next
    L5_2 = A0_2.play_hero_id
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A0_2.layout
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "hero_img"
      L4_2 = L4_2(L5_2, L6_2)
      L4_2.visible = true
  end
  else
    L4_2 = A0_2.layout
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "hero_img"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
  end
end

L15_1.setup = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "content_text"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "date"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "cups"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2.size
  L6_2 = L2_2.textSize
  L7_2 = L6_2.height
  L8_2 = L5_2.height
  L7_2 = L7_2 - L8_2
  L8_2 = A1_2.is_future
  if not L8_2 then
    L8_2 = L3_2.bottom
    L8_2 = L7_2 - L8_2
    L9_2 = L2_2.bottom
    L7_2 = L8_2 + L9_2
    L7_2 = L7_2 + 6
  end
  if L4_2 then
    L7_2 = L7_2 + 30
    L8_2 = MyGUI
    L8_2 = L8_2.IntPoint
    L9_2 = L4_2.position
    L9_2 = L9_2.left
    L10_2 = L2_2.position
    L10_2 = L10_2.top
    L11_2 = L6_2.height
    L10_2 = L10_2 + L11_2
    L10_2 = L10_2 + 4
    L8_2 = L8_2(L9_2, L10_2)
    L4_2.position = L8_2
  end
  L8_2 = A0_2.layout
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "content_text"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.size = L6_2
  L8_2 = A0_2.layout
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "main_hex"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2 = L8_2.size
  L9_2 = math
  L9_2 = L9_2.max
  L10_2 = L8_2.height
  L10_2 = L10_2 + L7_2
  L11_2 = tonumber
  L12_2 = A0_2.layout
  L13_2 = L12_2
  L12_2 = L12_2.getUserString
  L14_2 = "MinHeight"
  L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
  L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2, L13_2, L14_2)
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L8_2.height = L9_2
  L9_2 = A0_2.layout
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "main_hex"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.size = L8_2
  L9_2 = L8_2.height
  L10_2 = A0_2.border
  L10_2 = L10_2 * 2
  L9_2 = L9_2 + L10_2
  A0_2.height = L9_2
end

L15_1.resize_layout = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/mail_events/tournament_action_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  return L2_2
end

L16_1.get_event_layout = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2
  L4_2 = A0_2
  L3_2 = A0_2.get_event_layout
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.instance
  L5_2 = A0_2.start_at
  if not L5_2 then
    L6_2 = L4_2
    L5_2 = L4_2.server_time
    L5_2 = L5_2(L6_2)
  end
  L6_2 = L4_2.tournament
  L7_2 = L6_2
  L6_2 = L6_2.get_current_season_id
  L8_2 = L5_2
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  L8_2 = 1
  L9_2 = 3
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = L3_2
    L12_2 = L3_2.findWidget
    L14_2 = "cup_"
    L15_2 = L11_2
    L14_2 = L14_2 .. L15_2
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = images
    L13_2 = L13_2.tournament
    L14_2 = "cup_tournament_"
    L15_2 = L7_2
    L16_2 = L11_2
    L14_2 = L14_2 .. L15_2 .. L16_2
    L13_2 = L13_2[L14_2]
    L12_2.image = L13_2
  end
  L9_2 = L3_2
  L8_2 = L3_2.findWidget
  L10_2 = "header"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = TRSTR
  L10_2 = "action."
  L11_2 = L7_2
  L12_2 = "tournament.title"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L9_2 = L9_2[L10_2]
  L8_2.caption = L9_2
  L9_2 = L3_2
  L8_2 = L3_2.findWidget
  L10_2 = "content_text"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L0_1.format
  L10_2 = TRSTR
  L11_2 = "action."
  L12_2 = L7_2
  L13_2 = "tournament.text"
  L11_2 = L11_2 .. L12_2 .. L13_2
  L10_2 = L10_2[L11_2]
  L9_2 = L9_2(L10_2)
  L8_2.caption = L9_2
  L9_2 = L3_2
  L8_2 = L3_2.findWidget
  L10_2 = "bg"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L2_2.is_future
  if L9_2 then
    L9_2 = "#969696"
    if L9_2 then
      goto lbl_65
    end
  end
  L9_2 = "#ffffff"
  ::lbl_65::
  L8_2.colour = L9_2
  L10_2 = L3_2
  L9_2 = L3_2.findWidget
  L11_2 = "losttime_panel"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L2_2.is_future
  L10_2 = not L10_2
  L9_2.visible = L10_2
  L10_2 = L3_2
  L9_2 = L3_2.findWidget
  L11_2 = "date_excepted"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L2_2.is_future
  L9_2.visible = L10_2
  L10_2 = L3_2
  L9_2 = L3_2.findWidget
  L11_2 = "date"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L2_2.is_future
  L9_2.visible = L10_2
  L10_2 = L2_2.is_future
  if not L10_2 then
    L10_2 = L2_2.show_after_complete
    if not L10_2 then
      L10_2 = A0_2.end_at
      if L10_2 ~= 0 then
        goto lbl_97
      end
    end
    L9_2.visible = false
    L11_2 = L3_2
    L10_2 = L3_2.findWidget
    L12_2 = "losttime_panel"
    L10_2 = L10_2(L11_2, L12_2)
    L10_2.visible = false
    goto lbl_107
    ::lbl_97::
    L11_2 = L3_2
    L10_2 = L3_2.findWidget
    L12_2 = "losttime_panel"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = "progress"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = A0_2.end_at
    L12_2 = A0_2.start_at
    L11_2 = L11_2 - L12_2
    L10_2.progressRange = L11_2
  end
  ::lbl_107::
  L11_2 = L3_2
  L10_2 = L3_2.findWidget
  L12_2 = "image"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L10_2
  L11_2 = L10_2.findSkinWidget
  L13_2 = "icon"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = images
  L12_2 = L12_2.icons
  L13_2 = L7_2
  L14_2 = "tournament_icon"
  L13_2 = L13_2 .. L14_2
  L12_2 = L12_2[L13_2]
  L11_2.image = L12_2
  L14_2 = L3_2
  L13_2 = L3_2.findWidget
  L15_2 = "dot"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = A0_2.unreaded
  L13_2.visible = L14_2
  A0_2.layout = L3_2
  L14_2 = A0_2
  L13_2 = A0_2.resize_layout
  L15_2 = L2_2
  L13_2(L14_2, L15_2)
  L14_2 = A0_2
  L13_2 = A0_2.update_content
  L13_2(L14_2)
end

L16_1.setup = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "content_text"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "date"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "cups"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2.size
  L6_2 = L2_2.textSize
  L7_2 = L6_2.height
  L8_2 = L5_2.height
  L7_2 = L7_2 - L8_2
  L8_2 = A1_2.is_future
  if not L8_2 then
    L8_2 = L3_2.bottom
    L8_2 = L7_2 - L8_2
    L9_2 = L2_2.bottom
    L7_2 = L8_2 + L9_2
    L7_2 = L7_2 + 6
  end
  if L4_2 then
    L7_2 = L7_2 + 30
    L8_2 = MyGUI
    L8_2 = L8_2.IntPoint
    L9_2 = L4_2.position
    L9_2 = L9_2.left
    L10_2 = L2_2.position
    L10_2 = L10_2.top
    L11_2 = L6_2.height
    L10_2 = L10_2 + L11_2
    L10_2 = L10_2 + 4
    L8_2 = L8_2(L9_2, L10_2)
    L4_2.position = L8_2
  end
  L8_2 = A0_2.layout
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "content_text"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.size = L6_2
  L8_2 = A0_2.layout
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "main_hex"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2 = L8_2.size
  L9_2 = math
  L9_2 = L9_2.max
  L10_2 = L8_2.height
  L10_2 = L10_2 + L7_2
  L11_2 = tonumber
  L12_2 = A0_2.layout
  L13_2 = L12_2
  L12_2 = L12_2.getUserString
  L14_2 = "MinHeight"
  L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
  L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2, L13_2, L14_2)
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L8_2.height = L9_2
  L9_2 = A0_2.layout
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "main_hex"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.size = L8_2
  L9_2 = L8_2.height
  L10_2 = A0_2.border
  L10_2 = L10_2 * 2
  L9_2 = L9_2 + L10_2
  A0_2.height = L9_2
end

L16_1.resize_layout = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/mail_events/bastion_action_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  return L2_2
end

L21_1.get_event_layout = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2
  L4_2 = A0_2
  L3_2 = A0_2.get_event_layout
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.layout = L3_2
  L4_2 = L2_1.instance
  L5_2 = A0_2.start_at
  if not L5_2 then
    L6_2 = L4_2
    L5_2 = L4_2.server_time
    L5_2 = L5_2(L6_2)
  end
  L6_2 = L4_2.bastion
  L7_2 = L6_2
  L6_2 = L6_2.get_current_season_id
  L8_2 = L5_2
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  if L7_2 ~= "" then
    L8_2 = L7_2
    L9_2 = "_"
    L7_2 = L8_2 .. L9_2
  end
  L8_2 = A0_2.layout
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "cups"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.cup_popup
  if not L9_2 then
    L9_2 = L6_1
    L10_2 = MyGUI
    L10_2 = L10_2.LayoutManager
    L10_2 = L10_2.getInstancePtr
    L10_2 = L10_2()
    L11_2 = L10_2
    L10_2 = L10_2.loadLayout
    L12_2 = "ui/common/baloon_title.layout"
    L13_2 = ""
    L14_2 = A0_2.layout
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L10_2 = L10_2[1]
    L9_2 = L9_2(L10_2)
    A0_2.cup_popup = L9_2
  end
  L10_2 = L8_2
  L9_2 = L8_2.eventMouseButtonClick
  
  function L11_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2.cup_popup
    L1_3 = L0_3
    L0_3 = L0_3.show_on_widget
    L2_3 = L8_2
    L3_3 = TRSTR
    L3_3 = L3_3["challenge.action.cup_popup_text"]
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L9_2(L10_2, L11_2)
  L9_2 = 1
  L10_2 = 3
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L14_2 = L8_2
    L13_2 = L8_2.findWidget
    L15_2 = "cup_"
    L16_2 = L12_2
    L15_2 = L15_2 .. L16_2
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = images
    L14_2 = L14_2.bastion
    L15_2 = "cup_"
    L16_2 = L7_2
    L17_2 = L12_2
    L15_2 = L15_2 .. L16_2 .. L17_2
    L14_2 = L14_2[L15_2]
    L13_2.image = L14_2
  end
  L10_2 = L3_2
  L9_2 = L3_2.findWidget
  L11_2 = "header"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = TRSTR
  L11_2 = "action."
  L12_2 = L7_2
  L13_2 = "bastion.title"
  L11_2 = L11_2 .. L12_2 .. L13_2
  L10_2 = L10_2[L11_2]
  L9_2.caption = L10_2
  L10_2 = L3_2
  L9_2 = L3_2.findWidget
  L11_2 = "content_text"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L0_1.format
  L11_2 = TRSTR
  L12_2 = "action."
  L13_2 = L7_2
  L14_2 = "bastion.text"
  L12_2 = L12_2 .. L13_2 .. L14_2
  L11_2 = L11_2[L12_2]
  L10_2 = L10_2(L11_2)
  L9_2.caption = L10_2
  L10_2 = L3_2
  L9_2 = L3_2.findWidget
  L11_2 = "bg"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L2_2.is_future
  if L10_2 then
    L10_2 = "#969696"
    if L10_2 then
      goto lbl_94
    end
  end
  L10_2 = "#ffffff"
  ::lbl_94::
  L9_2.colour = L10_2
  L11_2 = L3_2
  L10_2 = L3_2.findWidget
  L12_2 = "losttime_panel"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L2_2.is_future
  L11_2 = not L11_2
  L10_2.visible = L11_2
  L11_2 = L3_2
  L10_2 = L3_2.findWidget
  L12_2 = "date_excepted"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L2_2.is_future
  L10_2.visible = L11_2
  L11_2 = L3_2
  L10_2 = L3_2.findWidget
  L12_2 = "date"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L2_2.is_future
  L10_2.visible = L11_2
  L11_2 = L2_2.is_future
  if not L11_2 then
    L11_2 = L2_2.show_after_complete
    if not L11_2 then
      L11_2 = A0_2.end_at
      if L11_2 ~= 0 then
        goto lbl_126
      end
    end
    L10_2.visible = false
    L12_2 = L3_2
    L11_2 = L3_2.findWidget
    L13_2 = "losttime_panel"
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.visible = false
    goto lbl_136
    ::lbl_126::
    L12_2 = L3_2
    L11_2 = L3_2.findWidget
    L13_2 = "losttime_panel"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L11_2
    L11_2 = L11_2.findWidget
    L13_2 = "progress"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = A0_2.end_at
    L13_2 = A0_2.start_at
    L12_2 = L12_2 - L13_2
    L11_2.progressRange = L12_2
  end
  ::lbl_136::
  L12_2 = L3_2
  L11_2 = L3_2.findWidget
  L13_2 = "image"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L11_2
  L11_2 = L11_2.findSkinWidget
  L13_2 = "icon"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L4_2.model
  L12_2 = L12_2.bastion
  L13_2 = L12_2
  L12_2 = L12_2.has_pass
  L15_2 = L4_2
  L14_2 = L4_2.server_time
  L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L14_2(L15_2)
  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  if L12_2 then
    L13_2 = "gold"
    if L13_2 then
      goto lbl_154
    end
  end
  L13_2 = "common"
  ::lbl_154::
  L14_2 = application
  L14_2 = L14_2.resources
  L15_2 = L14_2
  L14_2 = L14_2.GetDelayedImage
  L16_2 = "gamedata/art/bastion/icon_"
  L17_2 = L13_2
  L18_2 = L7_2
  L19_2 = ".nxi"
  L16_2 = L16_2 .. L17_2 .. L18_2 .. L19_2
  L14_2 = L14_2(L15_2, L16_2)
  L11_2.image = L14_2
  L15_2 = L3_2
  L14_2 = L3_2.findWidget
  L16_2 = "dot"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = A0_2.unreaded
  L14_2.visible = L15_2
  L15_2 = A0_2
  L14_2 = A0_2.resize_layout
  L16_2 = L2_2
  L14_2(L15_2, L16_2)
  L15_2 = A0_2
  L14_2 = A0_2.update_content
  L14_2(L15_2)
end

L21_1.setup = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "content_text"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "date"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "cups"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2.position
  L5_2 = L5_2.top
  L6_2 = 4
  L7_2 = L2_2.size
  L8_2 = L2_2.textSize
  L9_2 = L8_2.height
  L9_2 = L5_2 + L9_2
  L5_2 = L9_2 + L6_2
  L9_2 = A0_2.layout
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "content_text"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.size = L8_2
  if L4_2 then
    L9_2 = MyGUI
    L9_2 = L9_2.IntPoint
    L10_2 = L4_2.position
    L10_2 = L10_2.left
    L11_2 = L5_2
    L9_2 = L9_2(L10_2, L11_2)
    L4_2.position = L9_2
    L9_2 = L4_2.height
    L9_2 = L5_2 + L9_2
    L5_2 = L9_2 + L6_2
  end
  L9_2 = A1_2.is_future
  if not L9_2 then
    L3_2.visible = false
  else
    L3_2.visible = true
    L9_2 = MyGUI
    L9_2 = L9_2.IntPoint
    L10_2 = L3_2.position
    L10_2 = L10_2.left
    L11_2 = L5_2 - L6_2
    L9_2 = L9_2(L10_2, L11_2)
    L3_2.position = L9_2
    L9_2 = L3_2.height
    L5_2 = L5_2 + L9_2
  end
  L9_2 = A0_2.layout
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "main_hex"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2 = L9_2.size
  L10_2 = math
  L10_2 = L10_2.max
  L11_2 = L5_2
  L12_2 = tonumber
  L13_2 = A0_2.layout
  L14_2 = L13_2
  L13_2 = L13_2.getUserString
  L15_2 = "MinHeight"
  L13_2, L14_2, L15_2 = L13_2(L14_2, L15_2)
  L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2, L14_2, L15_2)
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  L9_2.height = L10_2
  L10_2 = A0_2.layout
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "main_hex"
  L10_2 = L10_2(L11_2, L12_2)
  L10_2.size = L9_2
  L10_2 = L9_2.height
  L11_2 = A0_2.border
  L11_2 = L11_2 * 2
  L10_2 = L10_2 + L11_2
  A0_2.height = L10_2
end

L21_1.resize_layout = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/mail_events/clanwar_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  return L2_2
end

L22_1.get_event_layout = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L22_1.baseclass
  L2_2 = L2_2.setup
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L22_1.setup = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L22_1.baseclass
  L2_2 = L2_2.resize_layout
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L22_1.resize_layout = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/mail_events/collection_vip_action_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  return L2_2
end

L17_1.get_event_layout = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2
  L4_2 = A0_2
  L3_2 = A0_2.get_event_layout
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "header"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2.header
  L4_2.caption = L5_2
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "content_text"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2.text
  L4_2.caption = L5_2
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "bg"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L2_2.is_future
  if L6_2 then
    L6_2 = "#969696"
    if L6_2 then
      goto lbl_25
    end
  end
  L6_2 = "#ffffff"
  ::lbl_25::
  L5_2.colour = L6_2
  L6_2 = L2_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.collection
  L8_2 = L3_2
  L7_2 = L3_2.findWidget
  L9_2 = "losttime_panel"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "progress"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L8_1.collection_settings
  L8_2 = L8_2.vip_points_to_card
  L7_2.progressRange = L8_2
  L9_2 = L3_2
  L8_2 = L3_2.findWidget
  L10_2 = "image"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L8_2
  L9_2 = L8_2.findSkinWidget
  L11_2 = "icon"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L8_2
  L10_2 = L8_2.findSkinWidget
  L12_2 = "add_icon"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L2_2.icon
  if L11_2 then
    L12_2 = L3_1.split
    L13_2 = ","
    L14_2 = L11_2
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = application
    L13_2 = L13_2.resources
    L14_2 = L13_2
    L13_2 = L13_2.GetImage
    L15_2 = "gamedata/art/"
    L16_2 = L12_2[1]
    L15_2 = L15_2 .. L16_2
    L13_2 = L13_2(L14_2, L15_2)
    L9_2.image = L13_2
    L13_2 = L12_2[2]
    if L13_2 then
      L13_2 = "gamedata/art/"
      L14_2 = L12_2[2]
      L13_2 = L13_2 .. L14_2
      L10_2.texture = L13_2
    end
  end
  L13_2 = L3_2
  L12_2 = L3_2.findWidget
  L14_2 = "dot"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = A0_2.unreaded
  if not L13_2 then
    L14_2 = L6_2
    L13_2 = L6_2.vip_points_change_avail
    L13_2 = L13_2(L14_2)
  end
  L12_2.visible = L13_2
  A0_2.layout = L3_2
  L13_2 = A0_2
  L12_2 = A0_2.resize_layout
  L14_2 = L2_2
  L12_2(L13_2, L14_2)
  L13_2 = A0_2
  L12_2 = A0_2.update_content
  L12_2(L13_2)
end

L17_1.setup = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "content_text"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.size
  L4_2 = L2_2.textSize
  L5_2 = L4_2.height
  L6_2 = L3_2.height
  L5_2 = L5_2 - L6_2
  L6_2 = A0_2.layout
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "content_text"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.size = L4_2
  L6_2 = A0_2.layout
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "main_hex"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2 = L6_2.size
  L7_2 = math
  L7_2 = L7_2.max
  L8_2 = L6_2.height
  L8_2 = L8_2 + L5_2
  L9_2 = tonumber
  L10_2 = A0_2.layout
  L11_2 = L10_2
  L10_2 = L10_2.getUserString
  L12_2 = "MinHeight"
  L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
  L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2, L11_2, L12_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  L6_2.height = L7_2
  L7_2 = A0_2.layout
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "main_hex"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.size = L6_2
  L7_2 = L6_2.height
  L8_2 = A0_2.border
  L8_2 = L8_2 * 2
  L7_2 = L7_2 + L8_2
  A0_2.height = L7_2
end

L17_1.resize_layout = L30_1

function L30_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.unreaded
  if not L1_2 then
    return
  end
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.get_user_profile_data
  L3_2 = "view_action_at"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L1_2 = {}
  end
  L2_2 = A0_2.id
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L1_2[L2_2] = L3_2
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.set_user_profile_data
  L4_2 = "view_action_at"
  L5_2 = L1_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.collection
  L3_2 = L2_2
  L2_2 = L2_2.vip_points_change_avail
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = L14_1.baseclass
    L2_2 = L2_2.mark_readed
    L3_2 = A0_2
    L2_2(L3_2)
  end
end

L17_1.mark_readed = L30_1

function L30_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "losttime_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "progress"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "losttime_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "progress_header"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "progress_text"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.collection
  L6_2 = L4_2
  L5_2 = L4_2.get_vip_points_progress
  L5_2 = L5_2(L6_2)
  L6_2 = L8_1.collection_settings
  L6_2 = L6_2.vip_points_to_card
  L7_2 = L6_2 or L7_2
  if not (L5_2 >= L6_2) or not L6_2 then
    L7_2 = L5_2
  end
  L1_2.progressPosition = L7_2
  L7_2 = L3_1.int_to_string
  L8_2 = L5_2
  L7_2 = L7_2(L8_2)
  L8_2 = "/"
  L9_2 = L6_2
  L7_2 = L7_2 .. L8_2 .. L9_2
  L3_2.caption = L7_2
  L7_2 = A0_2.layout
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "losttime_panel"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "change"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L4_2
  L8_2 = L4_2.vip_points_change_avail
  L8_2 = L8_2(L9_2)
  if L8_2 then
    L7_2.visible = true
    L9_2 = TRSTR
    L9_2 = L9_2["bank.exchange"]
    L7_2.caption = L9_2
    L1_2.visible = false
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["collection.cards_action_count"]
    L12_2 = math
    L12_2 = L12_2.floor
    L13_2 = L5_2 / L6_2
    L12_2 = L12_2(L13_2)
    L10_2.count = L12_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L2_2.caption = L9_2
  else
    L7_2.visible = false
    L1_2.visible = true
    L9_2 = TRSTR
    L9_2 = L9_2["collection.vip_points"]
    L2_2.caption = L9_2
  end
  L9_2 = L10_1.setup_button_click
  L10_2 = L7_2
  
  function L11_2()
    local L0_3, L1_3
    L0_3 = L4_2
    L1_3 = L0_3
    L0_3 = L0_3.vip_points_change_avail
    L0_3 = L0_3(L1_3)
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_click
      L0_3(L1_3)
    end
  end
  
  L9_2(L10_2, L11_2)
end

L17_1.update_content = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/mail_events/collection_vip_action_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  return L2_2
end

L20_1.get_event_layout = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2
  L4_2 = A0_2
  L3_2 = A0_2.get_event_layout
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "header"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2.header
  L4_2.caption = L5_2
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "content_text"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2.text
  L4_2.caption = L5_2
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "bg"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L2_2.is_future
  if L6_2 then
    L6_2 = "#969696"
    if L6_2 then
      goto lbl_25
    end
  end
  L6_2 = "#ffffff"
  ::lbl_25::
  L5_2.colour = L6_2
  L6_2 = L2_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.cyber
  L8_2 = L3_2
  L7_2 = L3_2.findWidget
  L9_2 = "losttime_panel"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "progress"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L8_1.cyber_settings
  L8_2 = L8_2.vip_points_to_chip
  L7_2.progressRange = L8_2
  L9_2 = L3_2
  L8_2 = L3_2.findWidget
  L10_2 = "image"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L8_2
  L9_2 = L8_2.findSkinWidget
  L11_2 = "icon"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L8_2
  L10_2 = L8_2.findSkinWidget
  L12_2 = "add_icon"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L2_2.icon
  if L11_2 then
    L12_2 = L3_1.split
    L13_2 = ","
    L14_2 = L11_2
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = application
    L13_2 = L13_2.resources
    L14_2 = L13_2
    L13_2 = L13_2.GetImage
    L15_2 = "gamedata/art/"
    L16_2 = L12_2[1]
    L15_2 = L15_2 .. L16_2
    L13_2 = L13_2(L14_2, L15_2)
    L9_2.image = L13_2
    L13_2 = L12_2[2]
    if L13_2 then
      L13_2 = "gamedata/art/"
      L14_2 = L12_2[2]
      L13_2 = L13_2 .. L14_2
      L10_2.texture = L13_2
    end
  end
  L13_2 = L3_2
  L12_2 = L3_2.findWidget
  L14_2 = "dot"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = A0_2.unreaded
  if not L13_2 then
    L14_2 = L6_2
    L13_2 = L6_2.vip_points_change_avail
    L13_2 = L13_2(L14_2)
  end
  L12_2.visible = L13_2
  A0_2.layout = L3_2
  L13_2 = A0_2
  L12_2 = A0_2.resize_layout
  L14_2 = L2_2
  L12_2(L13_2, L14_2)
  L13_2 = A0_2
  L12_2 = A0_2.update_content
  L12_2(L13_2)
end

L20_1.setup = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "content_text"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.size
  L4_2 = L2_2.textSize
  L5_2 = L4_2.height
  L6_2 = L3_2.height
  L5_2 = L5_2 - L6_2
  L6_2 = A0_2.layout
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "content_text"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.size = L4_2
  L6_2 = A0_2.layout
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "main_hex"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2 = L6_2.size
  L7_2 = math
  L7_2 = L7_2.max
  L8_2 = L6_2.height
  L8_2 = L8_2 + L5_2
  L9_2 = tonumber
  L10_2 = A0_2.layout
  L11_2 = L10_2
  L10_2 = L10_2.getUserString
  L12_2 = "MinHeight"
  L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
  L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2, L11_2, L12_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  L6_2.height = L7_2
  L7_2 = A0_2.layout
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "main_hex"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.size = L6_2
  L7_2 = L6_2.height
  L8_2 = A0_2.border
  L8_2 = L8_2 * 2
  L7_2 = L7_2 + L8_2
  A0_2.height = L7_2
end

L20_1.resize_layout = L30_1

function L30_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.unreaded
  if not L1_2 then
    return
  end
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.get_user_profile_data
  L3_2 = "view_action_at"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L1_2 = {}
  end
  L2_2 = A0_2.id
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L1_2[L2_2] = L3_2
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.set_user_profile_data
  L4_2 = "view_action_at"
  L5_2 = L1_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.cyber
  L3_2 = L2_2
  L2_2 = L2_2.vip_points_change_avail
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = L14_1.baseclass
    L2_2 = L2_2.mark_readed
    L3_2 = A0_2
    L2_2(L3_2)
  end
end

L20_1.mark_readed = L30_1

function L30_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "losttime_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "progress"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "losttime_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "progress_header"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "progress_text"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.cyber
  L6_2 = L4_2
  L5_2 = L4_2.get_vip_points_progress
  L5_2 = L5_2(L6_2)
  L6_2 = L8_1.cyber_settings
  L6_2 = L6_2.vip_points_to_chip
  L7_2 = L6_2 or L7_2
  if not (L5_2 >= L6_2) or not L6_2 then
    L7_2 = L5_2
  end
  L1_2.progressPosition = L7_2
  L7_2 = L3_1.int_to_string
  L8_2 = L5_2
  L7_2 = L7_2(L8_2)
  L8_2 = "/"
  L9_2 = L6_2
  L7_2 = L7_2 .. L8_2 .. L9_2
  L3_2.caption = L7_2
  L7_2 = A0_2.layout
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "losttime_panel"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "change"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L4_2
  L8_2 = L4_2.vip_points_change_avail
  L8_2 = L8_2(L9_2)
  if L8_2 then
    L7_2.visible = true
    L9_2 = TRSTR
    L9_2 = L9_2["bank.exchange"]
    L7_2.caption = L9_2
    L1_2.visible = false
    L9_2 = ""
    L11_2 = L4_2
    L10_2 = L4_2.get_season_def
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L11_2 = L10_2.reskin
      if L11_2 then
        L11_2 = "_"
        L12_2 = L10_2.reskin
        L9_2 = L11_2 .. L12_2
      end
    end
    L11_2 = L0_1.format
    L12_2 = {}
    L13_2 = TRSTR
    L14_2 = "cyber.chips_action_count"
    L15_2 = L9_2
    L14_2 = L14_2 .. L15_2
    L13_2 = L13_2[L14_2]
    L14_2 = math
    L14_2 = L14_2.floor
    L15_2 = L5_2 / L6_2
    L14_2 = L14_2(L15_2)
    L12_2.count = L14_2
    L12_2[1] = L13_2
    L11_2 = L11_2(L12_2)
    L2_2.caption = L11_2
  else
    L7_2.visible = false
    L1_2.visible = true
    L9_2 = TRSTR
    L9_2 = L9_2["collection.vip_points"]
    L2_2.caption = L9_2
  end
  L9_2 = L10_1.setup_button_click
  L10_2 = L7_2
  
  function L11_2()
    local L0_3, L1_3
    L0_3 = L4_2
    L1_3 = L0_3
    L0_3 = L0_3.vip_points_change_avail
    L0_3 = L0_3(L1_3)
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_click
      L0_3(L1_3)
    end
  end
  
  L9_2(L10_2, L11_2)
end

L20_1.update_content = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/mail_events/sq_action_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  return L2_2
end

L18_1.get_event_layout = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2
  L4_2 = A0_2
  L3_2 = A0_2.get_event_layout
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "header"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2.header
  L4_2.caption = L5_2
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "content_text"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2.text
  L4_2.caption = L5_2
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "bg"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L2_2.is_future
  if L6_2 then
    L6_2 = "#969696"
    if L6_2 then
      goto lbl_25
    end
  end
  L6_2 = "#ffffff"
  ::lbl_25::
  L5_2.colour = L6_2
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "losttime_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L2_2.is_future
  L7_2 = not L7_2
  L6_2.visible = L7_2
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "date_excepted"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L2_2.is_future
  L6_2.visible = L7_2
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "date"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L2_2.is_future
  L6_2.visible = L7_2
  L7_2 = L2_2.is_future
  if not L7_2 then
    L7_2 = L2_2.show_after_complete
    if not L7_2 then
      L7_2 = A0_2.end_at
      if L7_2 ~= 0 then
        goto lbl_57
      end
    end
    L6_2.visible = false
    L8_2 = L3_2
    L7_2 = L3_2.findWidget
    L9_2 = "losttime_panel"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = false
    goto lbl_67
    ::lbl_57::
    L8_2 = L3_2
    L7_2 = L3_2.findWidget
    L9_2 = "losttime_panel"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "progress"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A0_2.end_at
    L9_2 = A0_2.start_at
    L8_2 = L8_2 - L9_2
    L7_2.progressRange = L8_2
  end
  ::lbl_67::
  L8_2 = L3_2
  L7_2 = L3_2.findWidget
  L9_2 = "image"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.findSkinWidget
  L10_2 = "icon"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L7_2
  L9_2 = L7_2.findSkinWidget
  L11_2 = "add_icon"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L2_2.icon
  if L10_2 then
    L11_2 = L3_1.split
    L12_2 = ","
    L13_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = application
    L12_2 = L12_2.resources
    L13_2 = L12_2
    L12_2 = L12_2.GetImage
    L14_2 = "gamedata/art/"
    L15_2 = L11_2[1]
    L14_2 = L14_2 .. L15_2
    L12_2 = L12_2(L13_2, L14_2)
    L8_2.image = L12_2
    L9_2.visible = true
    L12_2 = images
    L12_2 = L12_2.icons
    L12_2 = L12_2.offer_sale
    L9_2.image = L12_2
  end
  L12_2 = L3_2
  L11_2 = L3_2.findWidget
  L13_2 = "dot"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A0_2.unreaded
  L11_2.visible = L12_2
  A0_2.layout = L3_2
  L12_2 = A0_2
  L11_2 = A0_2.resize_layout
  L13_2 = L2_2
  L11_2(L12_2, L13_2)
  L12_2 = A0_2
  L11_2 = A0_2.update_content
  L11_2(L12_2)
end

L18_1.setup = L30_1

function L30_1(A0_2)
  local L1_2
end

L19_1.update_content = L30_1

function L30_1(A0_2)
  local L1_2
end

L19_1.mark_readed = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/mail_events/completed_action_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  return L2_2
end

L19_1.get_event_layout = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "content_text"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "date"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_2.size
  L5_2 = L2_2.textSize
  L6_2 = L5_2.height
  L7_2 = L4_2.height
  L6_2 = L6_2 - L7_2
  L7_2 = A0_2.layout
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "content_text"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.size = L5_2
  L7_2 = A0_2.layout
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "main_hex"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2 = L7_2.size
  L8_2 = math
  L8_2 = L8_2.max
  L9_2 = L7_2.height
  L9_2 = L9_2 + L6_2
  L10_2 = tonumber
  L11_2 = A0_2.layout
  L12_2 = L11_2
  L11_2 = L11_2.getUserString
  L13_2 = "MinHeight"
  L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
  L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2, L12_2, L13_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  L7_2.height = L8_2
  L8_2 = A0_2.layout
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "main_hex"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.size = L7_2
  L8_2 = L7_2.height
  L9_2 = A0_2.border
  L9_2 = L9_2 * 2
  L8_2 = L8_2 + L9_2
  A0_2.height = L8_2
end

L19_1.resize_layout = L30_1

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L4_2 = A0_2
  L3_2 = A0_2.get_event_layout
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "bg"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.colour = "#ffffff"
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "content_text"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2.text
  L4_2.caption = L5_2
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "btn_go"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.eventMouseButtonClick
  
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_click
    L3_3 = A0_3
    L4_3 = A0_2.window
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = {}
  L5_2 = "image"
  L6_2 = "chest_icon"
  L7_2 = "relic_icon"
  L8_2 = "hero_img"
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L4_2[4] = L8_2
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L3_2
    L10_2 = L3_2.findWidget
    L12_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2)
    L10_2.visible = false
  end
  L5_2 = L2_2.id
  if L5_2 == "tournament" then
    L5_2 = L2_1.instance
    L6_2 = L5_2.tournament
    L7_2 = L6_2
    L6_2 = L6_2.get_season_reskin
    L8_2 = L2_2.last_finished_season
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = L3_2
    L7_2 = L3_2.findWidget
    L9_2 = "header"
    L7_2 = L7_2(L8_2, L9_2)
    if L6_2 then
      L8_2 = TRSTR
      L9_2 = "action."
      L10_2 = L6_2
      L11_2 = "tournament.title"
      L9_2 = L9_2 .. L10_2 .. L11_2
      L8_2 = L8_2[L9_2]
      if L8_2 then
        goto lbl_58
      end
    end
    L8_2 = L2_2.header
    ::lbl_58::
    L7_2.caption = L8_2
    L8_2 = L3_2
    L7_2 = L3_2.findWidget
    L9_2 = "image"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L7_2
    L7_2 = L7_2.findSkinWidget
    L9_2 = "icon"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = images
    L8_2 = L8_2.icons
    L9_2 = L6_2
    L10_2 = "tournament_icon"
    L9_2 = L9_2 .. L10_2
    L8_2 = L8_2[L9_2]
    L7_2.image = L8_2
    L8_2 = L3_2
    L7_2 = L3_2.findWidget
    L9_2 = "image"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = true
  else
    L5_2 = L2_2.id
    if L5_2 == "challenge" then
      L5_2 = L23_1
      L6_2 = L2_2.action
      L5_2 = L5_2(L6_2)
      L7_2 = L3_2
      L6_2 = L3_2.findWidget
      L8_2 = "header"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = TRSTR
      L8_2 = L5_2
      L9_2 = L2_2.action
      L9_2 = L9_2.task_id
      L10_2 = ".name"
      L8_2 = L8_2 .. L9_2 .. L10_2
      L7_2 = L7_2[L8_2]
      L6_2.caption = L7_2
      L6_2 = L25_1
      L7_2 = {}
      L8_2 = L2_2.relic_skill
      L7_2.relic_skill = L8_2
      L7_2.scale = 0.25
      L8_2 = L2_2.play_hero_id
      L7_2.play_hero_id = L8_2
      L8_2 = L3_2
      L6_2(L7_2, L8_2)
      L7_2 = L3_2
      L6_2 = L3_2.findWidget
      L8_2 = "hero_img"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L2_2.play_hero_id
      if L7_2 then
        L7_2 = next
        L8_2 = L2_2.play_hero_id
        L7_2 = L7_2(L8_2)
        if L7_2 then
          L7_2 = L2_2.relic_skill
          L7_2 = not L7_2
        end
      end
      L6_2.visible = L7_2
    else
      L6_2 = L3_2
      L5_2 = L3_2.findWidget
      L7_2 = "header"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = L2_2.header
      L5_2.caption = L6_2
      L5_2 = L2_2.icon
      if L5_2 then
        L6_2 = L3_2
        L5_2 = L3_2.findWidget
        L7_2 = "image"
        L5_2 = L5_2(L6_2, L7_2)
        L6_2 = L5_2
        L5_2 = L5_2.findSkinWidget
        L7_2 = "icon"
        L5_2 = L5_2(L6_2, L7_2)
        L6_2 = application
        L6_2 = L6_2.resources
        L7_2 = L6_2
        L6_2 = L6_2.GetDelayedImage
        L8_2 = "gamedata/art/"
        L9_2 = L2_2.icon
        L8_2 = L8_2 .. L9_2
        L6_2 = L6_2(L7_2, L8_2)
        L5_2.image = L6_2
        L6_2 = L3_2
        L5_2 = L3_2.findWidget
        L7_2 = "image"
        L5_2 = L5_2(L6_2, L7_2)
        L5_2.visible = true
      end
    end
  end
  A0_2.layout = L3_2
  L6_2 = A0_2
  L5_2 = A0_2.resize_layout
  L7_2 = L2_2
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.update_content
  L5_2(L6_2)
end

L19_1.setup = L30_1
return L11_1
