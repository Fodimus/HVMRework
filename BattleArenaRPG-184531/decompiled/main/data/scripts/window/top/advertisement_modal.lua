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
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.guild_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.commands"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.actions"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.notification_popup"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L1_1
L12_1 = L12_1(L13_1)
L13_1 = 3

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/top/advertisement_create.layout"
  L1_2 = {}
  A0_2.selected_labels = L1_2
  L1_2 = {}
  A0_2.labels_set = L1_2
end

L12_1._init = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/advertisements/"
  L5_2 = A1_2
  L6_2 = ".nxi"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.image = L2_2
end

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L11_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/baloon_title.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.is_guild_commander
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.fill_header
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_send_button
  L1_2(L2_2)
end

L12_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.is_guild_commander
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.fill_header
  L1_2(L2_2)
end

L12_1.on_show_modal = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.guild
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.is_joined
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = L1_2
      L2_2 = L1_2.is_valid
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L2_2 = L2_1.instance
        L2_2 = L2_2.guild
        L3_2 = L2_2
        L2_2 = L2_2.get_my_role
        L2_2 = L2_2(L3_2)
        L3_2 = L3_1.guild_member_role
        L3_2 = L3_2.commander
        L3_2 = L2_2 == L3_2
        return L3_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

L12_1.is_guild_commander = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "in_guild_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "not_in_guild_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.guild
  L4_2 = L3_2
  L3_2 = L3_2.is_joined
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L1_2.visible = false
    L2_2.visible = true
    return
  end
  L3_2 = L2_1.instance
  L3_2 = L3_2.guild
  L3_2 = L3_2.self_guild_info
  if L3_2 then
    L3_2 = L2_1.instance
    L3_2 = L3_2.guild
    L3_2 = L3_2.self_guild_info
    L3_2 = L3_2.region
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "region_caption"
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 and L3_2 then
      L5_2 = TRSTR
      L6_2 = "regions."
      L7_2 = L3_2
      L6_2 = L6_2 .. L7_2
      L5_2 = L5_2[L6_2]
      L4_2.caption = L5_2
    end
    L5_2 = L2_1.instance
    L5_2 = L5_2.guild
    L5_2 = L5_2.self_guild_info
    L5_2 = L5_2.members_count
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "member_count"
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 and L5_2 then
      L7_2 = L5_2
      L8_2 = "/"
      L9_2 = L3_1.max_guild_members
      L7_2 = L7_2 .. L8_2 .. L9_2
      L6_2.caption = L7_2
    end
    L7_2 = L2_1.instance
    L7_2 = L7_2.guild
    L7_2 = L7_2.self_guild_info
    L7_2 = L7_2.type
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "type_val"
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L9_2 = L4_1.get_guild_type
      L10_2 = L7_2
      L9_2 = L9_2(L10_2)
      L8_2.caption = L9_2
    end
    L9_2 = L2_1.instance
    L9_2 = L9_2.guild
    L9_2 = L9_2.self_guild_info
    L9_2 = L9_2.min_fame
    L10_2 = A0_2.root
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = "min_rating"
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L11_2 = L6_1.int_to_string
      L12_2 = L9_2
      L11_2 = L11_2(L12_2)
      L12_2 = "#ffffff"
      L13_2 = TRSTR
      L13_2 = L13_2.icon_sword
      L11_2 = L11_2 .. L12_2 .. L13_2
      L10_2.caption = L11_2
    end
  end
  L1_2.visible = true
  L2_2.visible = false
  L3_2 = L10_1.set_shrinked_name
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "own_guild_name"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.get_guild_name
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "own_guild_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L4_1.setup_guild_icon
  L5_2 = L3_2
  L6_2 = L2_1.instance
  L6_2 = L6_2.guild
  L7_2 = L6_2
  L6_2 = L6_2.get_badge
  L6_2 = L6_2(L7_2)
  L7_2 = false
  L8_2 = L2_1.instance
  L8_2 = L8_2.guild
  L8_2 = L8_2.id
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = L3_2.left
  if L4_2 then
    L7_2 = 2
    if L7_2 then
      goto lbl_125
    end
  end
  L7_2 = 4
  ::lbl_125::
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.position = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.fill_labels
  L5_2(L6_2)
end

L12_1.fill_header = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.labels
  if not L1_2 then
    L1_2 = {}
    A0_2.labels = L1_2
    L1_2 = ipairs
    L2_2 = L5_1.squad_tags
    L2_2 = L2_2.by_id_sorted
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L6_2 = L5_2.enabled
      if L6_2 then
        L6_2 = table
        L6_2 = L6_2.insert
        L7_2 = A0_2.labels
        L8_2 = L5_2
        L6_2(L7_2, L8_2)
      end
    end
  end
  L1_2 = A0_2.labels
  return L1_2
end

L12_1.get_labels_list = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "adv_labels"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "adv_labels_bg"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.label_buttons
  if L3_2 then
    return
  end
  L3_2 = {}
  A0_2.label_buttons = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.change_adv_caption
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_labels_list
  L3_2 = L3_2(L4_2)
  L4_2 = #L3_2
  L5_2 = 4
  L6_2 = L1_2.size
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "adv_caption"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2 = L7_2.size
  L7_2 = L7_2.height
  L8_2 = 24
  L9_2 = 110
  L10_2 = 5
  L11_2 = math
  L11_2 = L11_2.ceil
  L12_2 = L4_2 / L5_2
  L11_2 = L11_2(L12_2)
  L12_2 = L8_2 + L10_2
  L11_2 = L11_2 * L12_2
  L12_2 = MyGUI
  L12_2 = L12_2.IntSize
  L13_2 = L6_2.width
  L14_2 = L7_2 + L11_2
  L12_2 = L12_2(L13_2, L14_2)
  L2_2.size = L12_2
  L12_2 = 0
  L13_2 = 0
  L14_2 = 3
  L15_2 = L14_2
  L16_2 = 1
  L17_2 = L4_2
  L18_2 = 1
  for L19_2 = L16_2, L17_2, L18_2 do
    L20_2 = MyGUI
    L20_2 = L20_2.LayoutManager
    L20_2 = L20_2.getInstancePtr
    L20_2 = L20_2()
    L21_2 = L20_2
    L20_2 = L20_2.loadLayout
    L22_2 = "ui/top/labels_cell.layout"
    L23_2 = ""
    L24_2 = L1_2
    L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
    L20_2 = L20_2[1]
    L21_2 = MyGUI
    L21_2 = L21_2.IntPoint
    L22_2 = L15_2
    L23_2 = L13_2
    L21_2 = L21_2(L22_2, L23_2)
    L20_2.position = L21_2
    L21_2 = L3_2[L19_2]
    L21_2 = L21_2.name
    L23_2 = A0_2
    L22_2 = A0_2.setup_label_widget
    L24_2 = L20_2
    L25_2 = L21_2
    L22_2(L23_2, L24_2, L25_2)
    L15_2 = L15_2 + L9_2
    L12_2 = L12_2 + 1
    if L12_2 == L5_2 then
      L12_2 = 0
      L22_2 = L13_2 + L8_2
      L13_2 = L22_2 + L10_2
      L15_2 = L14_2
      L22_2 = math
      L22_2 = L22_2.floor
      L23_2 = L4_2 / L5_2
      L22_2 = L22_2(L23_2)
      L22_2 = L22_2 * L5_2
      if L19_2 >= L22_2 then
        L23_2 = L6_2.width
        L23_2 = L23_2 - L14_2
        L23_2 = L23_2 / 2
        L23_2 = L14_2 + L23_2
        L24_2 = L4_2 - L22_2
        L24_2 = L24_2 / 2
        L24_2 = L24_2 * L9_2
        L15_2 = L23_2 - L24_2
      end
    end
    L22_2 = {}
    L22_2.label_w = L20_2
    L23_2 = L3_2[L19_2]
    L22_2.label_def = L23_2
    L22_2.state = false
    L23_2 = table
    L23_2 = L23_2.insert
    L24_2 = A0_2.label_buttons
    L25_2 = L22_2
    L23_2(L24_2, L25_2)
    L23_2 = A0_2.labels_set
    L24_2 = L3_2[L19_2]
    L24_2 = L24_2.id
    L23_2 = L23_2[L24_2]
    if L23_2 then
      L24_2 = A0_2
      L23_2 = A0_2.set_selected_label_button
      L25_2 = L20_2
      L23_2(L24_2, L25_2)
      L24_2 = A0_2
      L23_2 = A0_2.set_state_label_button
      L25_2 = L20_2
      L26_2 = L21_2
      L27_2 = true
      L23_2(L24_2, L25_2, L26_2, L27_2)
      L22_2.state = true
    end
    L24_2 = L20_2
    L23_2 = L20_2.eventMouseButtonClick
    
    function L25_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2.selected_labels
      L1_3 = #L1_3
      L2_3 = L13_1
      if L1_3 == L2_3 then
        L1_3 = A0_2.labels_set
        L2_3 = L22_2.label_def
        L2_3 = L2_3.id
        L1_3 = L1_3[L2_3]
        if not L1_3 then
          goto lbl_18
        end
      end
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.choose_label
      L3_3 = A0_3
      L4_3 = L22_2
      L1_3(L2_3, L3_3, L4_3)
      goto lbl_24
      ::lbl_18::
      L1_3 = A0_2.popup
      L2_3 = L1_3
      L1_3 = L1_3.show_on_widget
      L3_3 = A0_3
      L4_3 = TRSTR
      L4_3 = L4_3["squad.activity.selected_all"]
      L1_3(L2_3, L3_3, L4_3)
      ::lbl_24::
    end
    
    L23_2(L24_2, L25_2)
  end
  L17_2 = A0_2
  L16_2 = A0_2.update_selected_labels
  L16_2(L17_2)
end

L12_1.fill_labels = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "adv_caption"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L6_1.get_plural_with_number
  L3_2 = TRSTR
  L3_2 = L3_2["advertisement.choose_activities"]
  L4_2 = {}
  L6_2 = A0_2
  L5_2 = A0_2.get_left_labels
  L5_2 = L5_2(L6_2)
  L4_2.count = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.selected_labels
  L3_2 = #L3_2
  L4_2 = L13_1
  if L3_2 == L4_2 then
    L3_2 = TRSTR
    L2_2 = L3_2["squad.activity.selected_all"]
  end
  L1_2.caption = L2_2
end

L12_1.change_adv_caption = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.selected_labels
  if L1_2 then
    L1_2 = L13_1
    L2_2 = A0_2.selected_labels
    L2_2 = #L2_2
    L1_2 = L1_2 - L2_2
    return L1_2
  else
    L1_2 = L13_1
    return L1_2
  end
end

L12_1.get_left_labels = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L14_1
  L5_2 = L3_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "caption"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L6_2 = "advertisement."
  L7_2 = A2_2
  L6_2 = L6_2 .. L7_2
  L5_2 = L5_2[L6_2]
  L4_2.caption = L5_2
end

L12_1.setup_label_widget = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A2_2.state
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.set_unselected_label_button
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
    A2_2.state = false
  else
    L4_2 = A0_2
    L3_2 = A0_2.set_selected_label_button
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
    A2_2.state = true
  end
  L4_2 = A0_2
  L3_2 = A0_2.select_label
  L5_2 = A2_2.label_def
  L5_2 = L5_2.id
  L3_2(L4_2, L5_2)
end

L12_1.choose_label = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "select"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
end

L12_1.set_selected_label_button = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "select"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
end

L12_1.set_unselected_label_button = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "icon"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "caption"
  L5_2 = L5_2(L6_2, L7_2)
  if A3_2 then
    L6_2 = "#ffffff"
    L7_2 = TRSTR
    L8_2 = "advertisement."
    L9_2 = A2_2
    L8_2 = L8_2 .. L9_2
    L7_2 = L7_2[L8_2]
    L6_2 = L6_2 .. L7_2
    if L6_2 then
      goto lbl_25
    end
  end
  L6_2 = "#969696"
  L7_2 = TRSTR
  L8_2 = "advertisement."
  L9_2 = A2_2
  L8_2 = L8_2 .. L9_2
  L7_2 = L7_2[L8_2]
  L6_2 = L6_2 .. L7_2
  ::lbl_25::
  L5_2.caption = L6_2
  if A3_2 then
    L6_2 = "#ffffff"
    if L6_2 then
      goto lbl_32
    end
  end
  L6_2 = "#555555"
  ::lbl_32::
  L4_2.colour = L6_2
  if not A3_2 then
    L6_2 = shaders
    L6_2 = L6_2.grayscaled
    if L6_2 then
      goto lbl_40
    end
  end
  L6_2 = nil
  ::lbl_40::
  L4_2.shader = L6_2
end

L12_1.set_state_label_button = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.label_buttons
  if not L1_2 then
    return
  end
  L1_2 = ipairs
  L2_2 = A0_2.label_buttons
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = true
    L7_2 = A0_2.selected_labels
    L7_2 = #L7_2
    L8_2 = L13_1
    if L7_2 == L8_2 then
      L7_2 = A0_2.labels_set
      L8_2 = L5_2.label_def
      L8_2 = L8_2.id
      L7_2 = L7_2[L8_2]
      if not L7_2 then
        L6_2 = false
      end
    end
    L8_2 = A0_2
    L7_2 = A0_2.set_state_label_button
    L9_2 = L5_2.label_w
    L10_2 = L5_2.label_def
    L10_2 = L10_2.name
    L11_2 = L6_2
    L7_2(L8_2, L9_2, L10_2, L11_2)
  end
end

L12_1.set_disabled_labels = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = nil
  L3_2 = 1
  L4_2 = L13_1
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2.selected_labels
    L7_2 = L7_2[L6_2]
    if L7_2 == A1_2 then
      L7_2 = table
      L7_2 = L7_2.remove
      L8_2 = A0_2.selected_labels
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
      L7_2 = A0_2.labels_set
      L7_2[A1_2] = nil
      L2_2 = true
      break
    end
  end
  if not L2_2 then
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = A0_2.selected_labels
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
    L3_2 = A0_2.labels_set
    L3_2[A1_2] = true
  end
  L3_2 = A0_2.selected_labels
  L3_2 = #L3_2
  L4_2 = L13_1
  if L3_2 == L4_2 then
    L4_2 = A0_2
    L3_2 = A0_2.set_send_to_green
    L3_2(L4_2)
  else
    L4_2 = A0_2
    L3_2 = A0_2.set_send_to_gray
    L3_2(L4_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.set_disabled_labels
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_selected_labels
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.change_adv_caption
  L3_2(L4_2)
end

L12_1.select_label = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = 1
  L2_2 = L13_1
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "guild_label_"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A0_2.selected_labels
    L6_2 = L6_2[L4_2]
    if L6_2 then
      L6_2 = L5_1.squad_tags
      L6_2 = L6_2.by_id_sorted
      L7_2 = A0_2.selected_labels
      L7_2 = L7_2[L4_2]
      L6_2 = L6_2[L7_2]
      L6_2 = L6_2.name
      L7_2 = L14_1
      L8_2 = L5_2
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    else
      L5_2.image = nil
    end
  end
end

L12_1.update_selected_labels = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "send"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.changeWidgetSkin
  L4_2 = "nx_common_gray_button"
  L2_2(L3_2, L4_2)
  L2_2 = L0_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["advertisement.send"]
  L5_2 = L5_1.advertisement_settings
  L5_2 = L5_2.price
  L3_2.gems = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
end

L12_1.set_send_to_gray = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "send"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.changeWidgetSkin
  L4_2 = "nx_common_green_button"
  L2_2(L3_2, L4_2)
  L2_2 = L5_1.advertisement_settings
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.gems
  L4_2 = L2_2.price
  if L3_2 >= L4_2 then
    L4_2 = ""
    if L4_2 then
      goto lbl_22
    end
  end
  L4_2 = L9_1.colors
  L4_2 = L4_2.insufficient
  ::lbl_22::
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["advertisement.send"]
  L8_2 = L4_2
  L9_2 = L5_1.advertisement_settings
  L9_2 = L9_2.price
  L10_2 = "#ffffff"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L6_2.gems = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L1_2.caption = L5_2
end

L12_1.set_send_to_green = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "send"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L3_2 = A0_2
  L2_2 = A0_2.set_send_to_gray
  L2_2(L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.eventMouseButtonClick
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.click_send_button
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L2_2(L3_2, L4_2)
end

L12_1.set_send_button = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.selected_labels
  L2_2 = #L2_2
  L3_2 = L13_1
  if L2_2 < L3_2 then
    L2_2 = A0_2.popup
    L3_2 = L2_2
    L2_2 = L2_2.show_on_widget
    L4_2 = A1_2
    L5_2 = L6_1.get_plural_with_number
    L6_2 = TRSTR
    L6_2 = L6_2["advertisement.choose_activities"]
    L7_2 = {}
    L9_2 = A0_2
    L8_2 = A0_2.get_left_labels
    L8_2 = L8_2(L9_2)
    L7_2.count = L8_2
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L5_2(L6_2, L7_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    return
  end
  L2_2 = L5_1.advertisement_settings
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.gems
  L4_2 = L2_2.price
  if L3_2 < L4_2 then
    L4_2 = L8_1.need_more_gems
    L5_2 = {}
    L6_2 = L2_2.price
    L5_2.cost = L6_2
    
    function L6_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.set_send_to_green
      L0_3(L1_3)
    end
    
    L5_2.wait_callback = L6_2
    L4_2(L5_2)
    return
  end
  L4_2 = L5_1.advertisement_settings
  L4_2 = L4_2.period
  L5_2 = L2_1.instance
  L5_2 = L5_2.ds
  L5_2 = L5_2.user
  L5_2 = L5_2.stats
  L5_2 = L5_2.last_advertisement_create_at
  L6_2 = L2_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.server_time
  L6_2 = L6_2(L7_2)
  L7_2 = L5_2 + L4_2
  if L6_2 < L7_2 then
    return
  end
  L7_2 = {}
  L8_2 = pairs
  L9_2 = A0_2.selected_labels
  if not L9_2 then
    L9_2 = {}
  end
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = L7_2
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
  end
  L8_2 = L7_1.add_squad_advertisement
  L9_2 = {}
  L9_2.tags = L7_2
  L8_2 = L8_2(L9_2)
  L9_2 = L2_1.instance
  L10_2 = L9_2
  L9_2 = L9_2.execute
  L11_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2)
  if L9_2 then
    L9_2 = application
    L9_2 = L9_2.stat
    L10_2 = L9_2
    L9_2 = L9_2.send_event
    L11_2 = "spent"
    L12_2 = {}
    L12_2.mechanics = "recruitment"
    L12_2.type = "gems"
    L13_2 = L2_1.instance
    L13_2 = L13_2.model
    L13_2 = L13_2.user
    L13_2 = L13_2.resources
    L13_2 = L13_2.gems
    L12_2.value = L13_2
    L13_2 = L2_2.price
    L12_2.count = L13_2
    L13_2 = L2_1.instance
    L13_2 = L13_2.guild
    if L13_2 then
      L13_2 = L2_1.instance
      L13_2 = L13_2.guild
      L13_2 = L13_2.id
      if L13_2 then
        goto lbl_100
      end
    end
    L13_2 = nil
    ::lbl_100::
    L12_2.gid = L13_2
    L9_2(L10_2, L11_2, L12_2)
  end
  L9_2 = L2_1.instance
  L9_2 = L9_2.guild
  L9_2 = L9_2.self_guild_info
  if L9_2 then
    L9_2 = L2_1.instance
    L9_2 = L9_2.guild
    L9_2 = L9_2.self_guild_info
    L10_2 = {}
    L11_2 = L9_2.id
    L10_2.id = L11_2
    L11_2 = L9_2.name
    L10_2.name = L11_2
    L11_2 = L9_2.type
    L10_2.type = L11_2
    L11_2 = L9_2.fame
    L10_2.fame = L11_2
    L11_2 = L9_2.min_fame
    L10_2.min_fame = L11_2
    L11_2 = L9_2.members_count
    L10_2.members_count = L11_2
    L11_2 = L9_2.place
    if not L11_2 then
      L11_2 = 0
    end
    L10_2.place = L11_2
    L11_2 = L9_2.badge
    L10_2.badge = L11_2
    L10_2.tags = L7_2
    A0_2.my_guild_info = L10_2
  end
  L10_2 = A0_2
  L9_2 = A0_2.close
  L9_2(L10_2)
end

L12_1.click_send_button = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L12_1.on_close_MouseButtonClick = L15_1
return L12_1
