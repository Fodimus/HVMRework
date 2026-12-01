local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.message_box"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.notification_popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.guild_cell"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.guild.guild_choose_region_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.guild.guild_choose_badge_modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "model.commands"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.actions"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.string"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "client.profanity"
L16_1 = L16_1(L17_1)
L17_1 = L0_1.class
L18_1 = L1_1
L17_1 = L17_1(L18_1)
L17_1.need_keyboard = true
L17_1.name = "guild_edit_modal"
L18_1 = {}
L19_1 = "name"
L20_1 = "badge"
L21_1 = "description"
L22_1 = "region"
L23_1 = "type"
L24_1 = "min_fame"
L18_1[1] = L19_1
L18_1[2] = L20_1
L18_1[3] = L21_1
L18_1[4] = L22_1
L18_1[5] = L23_1
L18_1[6] = L24_1
L17_1.fields = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L17_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/guild/edit_window.layout"
  L2_2 = require
  L3_2 = "window.guild.guild_base_tab"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.get_regions
  L2_2 = L2_2()
  A0_2.regions = L2_2
  A0_2.guild = A1_2
  L2_2 = {}
  A0_2.data = L2_2
  L2_2 = ipairs
  L3_2 = A0_2.fields
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.data
    L8_2 = A1_2[L6_2]
    L7_2[L6_2] = L8_2
  end
  L2_2 = {}
  A0_2._region_indexes = L2_2
  L2_2 = ipairs
  L3_2 = A0_2.regions
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2._region_indexes
    L8_2 = L6_2.value
    L7_2[L8_2] = L5_2
  end
end

L17_1._init = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = ipairs
  L3_2 = A0_2.fields
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.data
    L7_2 = L7_2[L6_2]
    A1_2[L6_2] = L7_2
  end
end

L17_1.update_guild_info = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L4_1.instance
  L1_2 = L1_2.guild
  L1_2 = L1_2.model
  L1_2 = L1_2.main
  L2_2 = L1_2
  L1_2 = L1_2.rename_disabled
  L1_2 = L1_2(L2_2)
  A0_2._name_change_disabled = L1_2
  L1_2 = L6_1.get_name_ban_info
  L2_2 = A0_2.guild
  L2_2 = L2_2.name
  L1_2, L2_2 = L1_2(L2_2)
  A0_2.name_banned = L1_2
  A0_2.clear_guild_name = L2_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "guild_name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L5_1.guild_name_max_length
  L3_2.maxTextLength = L4_2
  L4_2 = A0_2.clear_guild_name
  L3_2.caption = L4_2
  L4_2 = L4_1.instance
  L4_2 = L4_2.guild
  L4_2 = L4_2.info
  L4_2 = L4_2.role
  L5_2 = L5_1.guild_member_role
  L5_2 = L5_2.commander
  L4_2 = L4_2 == L5_2
  L3_2.enabled = L4_2
  L4_2 = L10_1.setup_guild_icon
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "icon"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.data
  L6_2 = L6_2.badge
  L7_2 = false
  L8_2 = A0_2.guild
  L8_2 = L8_2.id
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "guild_description"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L5_1.guild_descr_max_length
  L4_2.maxTextLength = L5_2
  L5_2 = A0_2.data
  L5_2 = L5_2.description
  L4_2.caption = L5_2
  L5_2 = application
  L5_2 = L5_2.is_china_build
  if L5_2 then
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "region_panel"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
  else
    L6_2 = A0_2
    L5_2 = A0_2.update_region_title
    L5_2(L6_2)
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "guild_type"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L10_1.get_guild_type
  L7_2 = A0_2.data
  L7_2 = L7_2.type
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "guild_min_fame"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L8_1.int_to_string
  L7_2 = A0_2.data
  L7_2 = L7_2.min_fame
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L5_2 = L9_1
  L6_2 = MyGUI
  L6_2 = L6_2.LayoutManager
  L6_2 = L6_2.getInstancePtr
  L6_2 = L6_2()
  L7_2 = L6_2
  L6_2 = L6_2.loadLayout
  L8_2 = "ui/common/baloon_title.layout"
  L9_2 = ""
  L10_2 = A0_2.root
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2 = L6_2[1]
  L5_2 = L5_2(L6_2)
  A0_2.cannot_edit_popup = L5_2
  L5_2 = A0_2._name_change_disabled
  if L5_2 then
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "change_name_warn"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = true
    L3_2.enabled = false
    L4_2.enabled = false
    L3_2.textColour = "#878787"
    L4_2.textColour = "#878787"
  else
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "change_name_warn"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L3_2.textColour = "#0fe7ff"
    L4_2.textColour = "#0fe7ff"
  end
end

L17_1.on_show = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = MyGUI
  L2_2 = L2_2.InputManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.resetKeyFocusWidget
  L2_2(L3_2)
end

L17_1.on_guild_name_EditSelectAccept = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = MyGUI
  L2_2 = L2_2.InputManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.resetKeyFocusWidget
  L2_2(L3_2)
end

L17_1.on_guild_description_EditSelectAccept = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.data
  L1_2 = L1_2.region
  if L1_2 then
    L1_2 = A0_2._region_indexes
    L2_2 = A0_2.data
    L2_2 = L2_2.region
    L1_2 = L1_2[L2_2]
  end
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = A0_2.regions
    L2_2 = L2_2[L1_2]
  end
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L2_2.title
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "guild_region"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2 or L5_2
  if not L3_2 then
    L5_2 = ""
  end
  L4_2.caption = L5_2
end

L17_1.update_region_title = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L12_1
    L1_3 = A0_2.data
    L1_3 = L1_3.badge
    L2_3 = A0_2.guild
    L2_3 = L2_3.id
    L0_3 = L0_3(L1_3, L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.accepted
    if L1_3 then
      L1_3 = A0_2.data
      L3_3 = L0_3
      L2_3 = L0_3.get_badge
      L2_3 = L2_3(L3_3)
      L1_3.badge = L2_3
      L1_3 = L10_1.setup_guild_icon
      L2_3 = A0_2.root
      L3_3 = L2_3
      L2_3 = L2_3.findWidget
      L4_3 = "icon"
      L2_3 = L2_3(L3_3, L4_3)
      L3_3 = A0_2.data
      L3_3 = L3_3.badge
      L4_3 = false
      L5_3 = A0_2.guild
      L5_3 = L5_3.id
      L1_3(L2_3, L3_3, L4_3, L5_3)
    end
  end
  
  L1_2(L2_2, L3_2)
end

L17_1.on_change_badge_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L11_1
    L1_3 = A0_2.regions
    L2_3 = A0_2.data
    L2_3 = L2_3.region
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = A0_2.root
    L2_3 = L1_3
    L1_3 = L1_3.findWidget
    L3_3 = "change_region"
    L1_3 = L1_3(L2_3, L3_3)
    
    function L2_3(A0_4)
      local L1_4, L2_4, L3_4, L4_4, L5_4
      L1_4 = A0_4.root
      L2_4 = MyGUI
      L2_4 = L2_4.IntPoint
      L3_4 = L1_3.absolutePosition
      L3_4 = L3_4.left
      L4_4 = L1_3.absolutePosition
      L4_4 = L4_4.top
      L5_4 = L1_3.size
      L5_4 = L5_4.height
      L4_4 = L4_4 + L5_4
      L2_4 = L2_4(L3_4, L4_4)
      L1_4.position = L2_4
    end
    
    L0_3.center_root = L2_3
    L3_3 = L0_3
    L2_3 = L0_3.show
    L2_3(L3_3)
    L3_3 = L0_3
    L2_3 = L0_3.wait_close
    L2_3(L3_3)
    L2_3 = A0_2.data
    L4_3 = L0_3
    L3_3 = L0_3.get_region
    L3_3 = L3_3(L4_3)
    L2_3.region = L3_3
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.update_region_title
    L2_3(L3_3)
  end
  
  L1_2(L2_2, L3_2)
end

L17_1.on_change_region_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._region_indexes
  L2_2 = A0_2.data
  L2_2 = L2_2.region
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L1_2 = 0
  end
  L1_2 = L1_2 - 1
  if L1_2 < 1 then
    L2_2 = A0_2.regions
    L1_2 = #L2_2
  end
  L2_2 = A0_2.data
  L3_2 = A0_2.regions
  L3_2 = L3_2[L1_2]
  L3_2 = L3_2.value
  L2_2.region = L3_2
  L3_2 = A0_2
  L2_2 = A0_2.update_region_title
  L2_2(L3_2)
end

L17_1.on_region_prev_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._region_indexes
  L2_2 = A0_2.data
  L2_2 = L2_2.region
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L1_2 = 0
  end
  L1_2 = L1_2 + 1
  L2_2 = A0_2.regions
  L2_2 = #L2_2
  if L1_2 > L2_2 then
    L1_2 = 1
  end
  L2_2 = A0_2.data
  L3_2 = A0_2.regions
  L3_2 = L3_2[L1_2]
  L3_2 = L3_2.value
  L2_2.region = L3_2
  L3_2 = A0_2
  L2_2 = A0_2.update_region_title
  L2_2(L3_2)
end

L17_1.on_region_next_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.data
  L1_2 = L1_2.type
  L2_2 = L5_1.guild_type
  L2_2 = L2_2.open
  if L1_2 == L2_2 then
    L1_2 = A0_2.data
    L2_2 = L5_1.guild_type
    L2_2 = L2_2.close
    L1_2.type = L2_2
  else
    L1_2 = A0_2.data
    L1_2 = L1_2.type
    L2_2 = L5_1.guild_type
    L2_2 = L2_2.invite
    if L1_2 == L2_2 then
      L1_2 = A0_2.data
      L2_2 = L5_1.guild_type
      L2_2 = L2_2.open
      L1_2.type = L2_2
    else
      L1_2 = A0_2.data
      L2_2 = L5_1.guild_type
      L2_2 = L2_2.invite
      L1_2.type = L2_2
    end
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "guild_type"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L10_1.get_guild_type
  L3_2 = A0_2.data
  L3_2 = L3_2.type
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
end

L17_1.on_type_prev_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.data
  L1_2 = L1_2.type
  L2_2 = L5_1.guild_type
  L2_2 = L2_2.open
  if L1_2 == L2_2 then
    L1_2 = A0_2.data
    L2_2 = L5_1.guild_type
    L2_2 = L2_2.invite
    L1_2.type = L2_2
  else
    L1_2 = A0_2.data
    L1_2 = L1_2.type
    L2_2 = L5_1.guild_type
    L2_2 = L2_2.invite
    if L1_2 == L2_2 then
      L1_2 = A0_2.data
      L2_2 = L5_1.guild_type
      L2_2 = L2_2.close
      L1_2.type = L2_2
    else
      L1_2 = A0_2.data
      L2_2 = L5_1.guild_type
      L2_2 = L2_2.open
      L1_2.type = L2_2
    end
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "guild_type"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L10_1.get_guild_type
  L3_2 = A0_2.data
  L3_2 = L3_2.type
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
end

L17_1.on_type_next_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.data
  L2_2 = A0_2.data
  L2_2 = L2_2.min_fame
  L2_2 = L2_2 - 100
  L1_2.min_fame = L2_2
  L1_2 = A0_2.data
  L1_2 = L1_2.min_fame
  if L1_2 < 0 then
    L1_2 = A0_2.data
    L2_2 = L5_1.guild_max_min_fame
    L1_2.min_fame = L2_2
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "guild_min_fame"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L8_1.int_to_string
  L3_2 = A0_2.data
  L3_2 = L3_2.min_fame
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
end

L17_1.on_fame_minus_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.data
  L2_2 = A0_2.data
  L2_2 = L2_2.min_fame
  L2_2 = L2_2 + 100
  L1_2.min_fame = L2_2
  L1_2 = A0_2.data
  L1_2 = L1_2.min_fame
  L2_2 = L5_1.guild_max_min_fame
  if L1_2 > L2_2 then
    L1_2 = A0_2.data
    L1_2.min_fame = 0
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "guild_min_fame"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L8_1.int_to_string
  L3_2 = A0_2.data
  L3_2 = L3_2.min_fame
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
end

L17_1.on_fame_plus_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "guild_name"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L15_1.normalize_name
  L3_2 = L1_2.caption
  if not L3_2 then
    L3_2 = ""
  end
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.textLength
  L4_2 = L5_1.guild_name_min_length
  if L3_2 < L4_2 then
    L3_2 = L3_1.show
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2["guild.name_to_short"]
    L4_2.text = L5_2
    L3_2(L4_2)
    return
  end
  L3_2 = L6_1.get_name_ban_info
  L4_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = L1_2.enabled
  if L5_2 ~= false then
    L5_2 = A0_2._name_change_disabled
    if not L5_2 then
      goto lbl_32
    end
  end
  L4_2 = A0_2.clear_guild_name
  ::lbl_32::
  L5_2 = L1_2.enabled
  if L5_2 == true then
    L5_2 = A0_2._name_change_disabled
    if not L5_2 then
      L5_2 = L16_1.is_profanity
      L6_2 = L4_2
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L5_2 = L3_1.show
        L6_2 = {}
        L7_2 = TRSTR
        L7_2 = L7_2["guild.profanity_message"]
        L6_2.text = L7_2
        L5_2(L6_2)
        return
      end
    end
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "guild_description"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.enabled
  if L6_2 then
    L6_2 = A0_2._name_change_disabled
    if not L6_2 then
      L6_2 = A0_2.data
      L7_2 = L5_2.caption
      L6_2.description = L7_2
    end
  end
  L6_2 = A0_2.data
  L6_2.name = L4_2
  L6_2 = true
  L7_2 = ipairs
  L8_2 = A0_2.fields
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = A0_2.data
    L12_2 = L12_2[L11_2]
    L13_2 = A0_2.guild
    L13_2 = L13_2[L11_2]
    if L12_2 ~= L13_2 then
      L6_2 = false
    end
  end
  L7_2 = A0_2.data
  L7_2.name_changed = false
  L7_2 = MyGUI
  L7_2 = L7_2.LanguageManager
  L7_2 = L7_2.getOnlyText
  L8_2 = A0_2.data
  L8_2 = L8_2.name
  L7_2 = L7_2(L8_2)
  L8_2 = MyGUI
  L8_2 = L8_2.LanguageManager
  L8_2 = L8_2.getOnlyText
  L9_2 = A0_2.clear_guild_name
  L8_2 = L8_2(L9_2)
  if L7_2 ~= L8_2 then
    L7_2 = A0_2.data
    L7_2.name_changed = true
  end
  L7_2 = L4_1.instance
  L7_2 = L7_2.guild
  L7_2 = L7_2.model
  L7_2 = L7_2.main
  L8_2 = L7_2
  L7_2 = L7_2.get_rename_cost
  L7_2 = L7_2(L8_2)
  L8_2 = application
  L8_2 = L8_2.thread
  L9_2 = L8_2
  L8_2 = L8_2.AddThread
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = L6_2
    if not L0_3 then
      L0_3 = A0_2.data
      L0_3 = L0_3.name_changed
      if L0_3 then
        L0_3 = L4_1.instance
        L0_3 = L0_3.model
        L0_3 = L0_3.user
        L0_3 = L0_3.resources
        L0_3 = L0_3.gems
        L1_3 = L7_2
        if L0_3 < L1_3 then
          L0_3 = L14_1.need_more_gems
          L1_3 = {}
          L2_3 = L7_2
          L1_3.cost = L2_3
          L0_3(L1_3)
          return
        end
        L0_3 = L0_1.format
        L1_3 = {}
        L2_3 = L7_2
        if L2_3 == 0 then
          L2_3 = TRSTR
          L2_3 = L2_3["guild_edit.edit_name.free"]
          if L2_3 then
            goto lbl_33
          end
        end
        L2_3 = TRSTR
        L2_3 = L2_3["guild_edit.edit_name.paid"]
        ::lbl_33::
        L3_3 = A0_2.clear_guild_name
        L1_3.prev_name = L3_3
        L3_3 = A0_2.data
        L3_3 = L3_3.name
        L1_3.new_name = L3_3
        L3_3 = L2_1.settings
        L3_3 = L3_3.guild_rename_cost
        L1_3.cost = L3_3
        L1_3[1] = L2_3
        L0_3 = L0_3(L1_3)
        L1_3 = L3_1.show_and_wait
        L2_3 = {}
        L2_3.text = L0_3
        L2_3.top_layer = true
        L3_3 = {}
        L4_3 = TRSTR
        L4_3 = L4_3.yes
        L3_3.caption = L4_3
        L2_3.ok = L3_3
        L3_3 = {}
        L3_3.red = true
        L4_3 = TRSTR
        L4_3 = L4_3.cancel
        L3_3.caption = L4_3
        L2_3.cancel = L3_3
        L1_3 = L1_3(L2_3)
        if L1_3 ~= "ok" then
          L1_3 = A0_2.clear_guild_name
          L1_2.caption = L1_3
          return
        end
      end
      A0_2._saving = true
      L0_3 = L7_1.show
      L1_3 = {}
      L2_3 = TRSTR
      L2_3 = L2_3["guild.saving"]
      L1_3.text = L2_3
      L0_3 = L0_3(L1_3)
      L1_3 = A0_2.data
      L1_3 = L1_3.name
      L2_3 = A0_2.data
      L3_3 = L6_1.get_banned_name
      L4_3 = A0_2.name_banned
      L5_3 = L1_3
      L3_3 = L3_3(L4_3, L5_3)
      L2_3.name = L3_3
      L2_3 = L13_1.squad_change_settings
      L3_3 = A0_2.data
      L2_3 = L2_3(L3_3)
      L3_3 = L4_1.instance
      L4_3 = L3_3
      L3_3 = L3_3.execute
      L5_3 = L2_3
      L3_3 = L3_3(L4_3, L5_3)
      if not L3_3 then
        A0_2.save_fail = true
        L3_3 = L3_1.show_and_wait
        L4_3 = {}
        L5_3 = TRSTR
        L5_3 = L5_3.ERROR
        L4_3.title = L5_3
        L5_3 = L4_1.instance
        L5_3 = L5_3.guild
        L5_3 = L5_3.format_error_message
        L6_3 = state
        L7_3 = "guild.error_change_settings"
        L5_3 = L5_3(L6_3, L7_3)
        L4_3.text = L5_3
        L3_3(L4_3)
      else
        L3_3 = A0_2.data
        L3_3 = L3_3.name_changed
        if L3_3 then
          L3_3 = application
          L3_3 = L3_3.stat
          L4_3 = L3_3
          L3_3 = L3_3.send_event
          L5_3 = "change_name"
          L6_3 = {}
          L7_3 = "change_name"
          L6_3.k1 = "alliance_name"
          L8_3 = A0_2.clear_guild_name
          L6_3.n1 = L8_3
          L6_3.n2 = L1_3
          L8_3 = A0_2.guild
          L8_3 = L8_3.id
          L6_3.gid = L8_3
          L6_3[1] = L7_3
          L3_3(L4_3, L5_3, L6_3)
        end
      end
      L3_3 = L4_1.instance
      L4_3 = L3_3
      L3_3 = L3_3.force_commit
      L3_3(L4_3)
      L4_3 = L0_3
      L3_3 = L0_3.close
      L3_3(L4_3)
      A0_2._saving = false
    end
    A0_2.accepted = true
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.close
    L0_3(L1_3)
  end
  
  L8_2(L9_2, L10_2)
end

L17_1.on_save_changes_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2
  while true do
    L1_2 = A0_2._saving
    if not L1_2 then
      break
    end
    L1_2 = coroutine
    L1_2 = L1_2.yield
    L1_2()
  end
end

L17_1.wait_save = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._name_change_disabled
  if L2_2 then
    return
  end
  L2_2 = L4_1.instance
  L2_2 = L2_2.guild
  L2_2 = L2_2.info
  L2_2 = L2_2.role
  L3_2 = L5_1.guild_member_role
  L3_2 = L3_2.commander
  if L2_2 ~= L3_2 then
    L2_2 = A0_2.cannot_edit_popup
    L3_2 = L2_2
    L2_2 = L2_2.show_on_widget
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["guild_edit.edit_name_only_commander"]
    L2_2(L3_2, L4_2, L5_2)
  end
end

L17_1.on_guild_name_field_MouseButtonPressed = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.close
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.cannot_edit_popup
  if L1_2 then
    L1_2 = A0_2.cannot_edit_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L17_1.close = L18_1
return L17_1
