local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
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
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.commands"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.guild_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.guild.guild_choose_region_modal"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.parent_visible = true
L10_1.name = "guild_search_settings"

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/guild/search_settings_window.layout"
  L2_2 = require
  L3_2 = "window.guild.guild_base_tab"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.get_regions
  L2_2 = L2_2()
  A0_2.regions = L2_2
  L2_2 = {}
  L2_2.region = "any"
  L2_2.min_members = 1
  L3_2 = L6_1.max_guild_members
  L2_2.max_members = L3_2
  L2_2.type = nil
  L2_2.total_fame = 0
  L2_2.min_fame = 0
  A0_2.default = L2_2
  A0_2.settings = A1_2
  L2_2 = A0_2.settings
  if not L2_2 then
    L2_2 = L0_1.copy
    L3_2 = A0_2.default
    L2_2 = L2_2(L3_2)
    A0_2.settings = L2_2
  else
    L2_2 = pairs
    L3_2 = A0_2.default
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = A0_2.settings
      L7_2 = L7_2[L5_2]
      if L7_2 == nil then
        L7_2 = A0_2.settings
        L7_2[L5_2] = L6_2
      end
    end
  end
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = false
  L2_2 = pairs
  L3_2 = A0_2.settings
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.default
    L7_2 = L7_2[L5_2]
    if L6_2 == L7_2 then
      L7_2 = A0_2.settings
      L7_2[L5_2] = nil
    else
      L1_2 = true
    end
  end
  if L1_2 then
    L2_2 = A0_2.settings
    if L2_2 then
      goto lbl_22
    end
  end
  L2_2 = nil
  ::lbl_22::
  return L2_2
end

L10_1.get_settings = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = nil
  L2_2 = nil
  L3_2 = ipairs
  L4_2 = A0_2.regions
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.value
    L9_2 = A0_2.settings
    L9_2 = L9_2.region
    if L8_2 == L9_2 then
      L1_2 = L7_2.title
      L2_2 = L7_2.value
      break
    end
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "guild_region"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_2 or L4_2
  if not L1_2 then
    L4_2 = ""
  end
  L3_2.caption = L4_2
end

L10_1.update_region_title = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_region_title
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "guild_min_members"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L4_1.int_to_string
  L3_2 = A0_2.settings
  L3_2 = L3_2.min_members
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "guild_max_members"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L4_1.int_to_string
  L3_2 = A0_2.settings
  L3_2 = L3_2.max_members
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "guild_type"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L8_1.get_guild_type
  L3_2 = A0_2.settings
  L3_2 = L3_2.type
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "guild_fame"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L4_1.int_to_string
  L3_2 = A0_2.settings
  L3_2 = L3_2.total_fame
  L2_2 = L2_2(L3_2)
  L3_2 = "#ffffff"
  L4_2 = TRSTR
  L4_2 = L4_2.icon_sword
  L2_2 = L2_2 .. L3_2 .. L4_2
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "min_fame"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L4_1.int_to_string
  L3_2 = A0_2.settings
  L3_2 = L3_2.min_fame
  L2_2 = L2_2(L3_2)
  L3_2 = "#ffffff"
  L4_2 = TRSTR
  L4_2 = L4_2.icon_sword
  L2_2 = L2_2 .. L3_2 .. L4_2
  L1_2.caption = L2_2
end

L10_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L9_1
    L1_3 = A0_2.regions
    L2_3 = A0_2.settings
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
    L2_3 = A0_2.settings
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

L10_1.on_change_region_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.settings
  L1_2 = L1_2.min_members
  if 1 < L1_2 then
    L1_2 = A0_2.settings
    L2_2 = A0_2.settings
    L2_2 = L2_2.min_members
    L2_2 = L2_2 - 1
    L1_2.min_members = L2_2
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "guild_min_members"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L4_1.int_to_string
    L3_2 = A0_2.settings
    L3_2 = L3_2.min_members
    L2_2 = L2_2(L3_2)
    L1_2.caption = L2_2
  end
end

L10_1.on_min_members_minus_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.settings
  L1_2 = L1_2.min_members
  L2_2 = A0_2.settings
  L2_2 = L2_2.max_members
  if L1_2 < L2_2 then
    L1_2 = A0_2.settings
    L2_2 = A0_2.settings
    L2_2 = L2_2.min_members
    L2_2 = L2_2 + 1
    L1_2.min_members = L2_2
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "guild_min_members"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L4_1.int_to_string
    L3_2 = A0_2.settings
    L3_2 = L3_2.min_members
    L2_2 = L2_2(L3_2)
    L1_2.caption = L2_2
  end
end

L10_1.on_min_members_plus_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.settings
  L1_2 = L1_2.min_members
  L2_2 = A0_2.settings
  L2_2 = L2_2.max_members
  if L1_2 < L2_2 then
    L1_2 = A0_2.settings
    L2_2 = A0_2.settings
    L2_2 = L2_2.max_members
    L2_2 = L2_2 - 1
    L1_2.max_members = L2_2
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "guild_max_members"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L4_1.int_to_string
    L3_2 = A0_2.settings
    L3_2 = L3_2.max_members
    L2_2 = L2_2(L3_2)
    L1_2.caption = L2_2
  end
end

L10_1.on_max_members_minus_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.settings
  L1_2 = L1_2.max_members
  L2_2 = L6_1.max_guild_members
  if L1_2 < L2_2 then
    L1_2 = A0_2.settings
    L2_2 = A0_2.settings
    L2_2 = L2_2.max_members
    L2_2 = L2_2 + 1
    L1_2.max_members = L2_2
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "guild_max_members"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L4_1.int_to_string
    L3_2 = A0_2.settings
    L3_2 = L3_2.max_members
    L2_2 = L2_2(L3_2)
    L1_2.caption = L2_2
  end
end

L10_1.on_max_members_plus_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.settings
  L1_2 = L1_2.type
  L2_2 = L6_1.guild_type
  L2_2 = L2_2.open
  if L1_2 == L2_2 then
    L1_2 = A0_2.settings
    L1_2.type = nil
  else
    L1_2 = A0_2.settings
    L1_2 = L1_2.type
    if L1_2 == nil then
      L1_2 = A0_2.settings
      L2_2 = L6_1.guild_type
      L2_2 = L2_2.close
      L1_2.type = L2_2
    else
      L1_2 = A0_2.settings
      L1_2 = L1_2.type
      L2_2 = L6_1.guild_type
      L2_2 = L2_2.invite
      if L1_2 == L2_2 then
        L1_2 = A0_2.settings
        L2_2 = L6_1.guild_type
        L2_2 = L2_2.open
        L1_2.type = L2_2
      else
        L1_2 = A0_2.settings
        L2_2 = L6_1.guild_type
        L2_2 = L2_2.invite
        L1_2.type = L2_2
      end
    end
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "guild_type"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L8_1.get_guild_type
  L3_2 = A0_2.settings
  L3_2 = L3_2.type
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
end

L10_1.on_type_prev_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.settings
  L1_2 = L1_2.type
  if L1_2 == nil then
    L1_2 = A0_2.settings
    L2_2 = L6_1.guild_type
    L2_2 = L2_2.open
    L1_2.type = L2_2
  else
    L1_2 = A0_2.settings
    L1_2 = L1_2.type
    L2_2 = L6_1.guild_type
    L2_2 = L2_2.open
    if L1_2 == L2_2 then
      L1_2 = A0_2.settings
      L2_2 = L6_1.guild_type
      L2_2 = L2_2.invite
      L1_2.type = L2_2
    else
      L1_2 = A0_2.settings
      L1_2 = L1_2.type
      L2_2 = L6_1.guild_type
      L2_2 = L2_2.invite
      if L1_2 == L2_2 then
        L1_2 = A0_2.settings
        L2_2 = L6_1.guild_type
        L2_2 = L2_2.close
        L1_2.type = L2_2
      else
        L1_2 = A0_2.settings
        L1_2.type = nil
      end
    end
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "guild_type"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L8_1.get_guild_type
  L3_2 = A0_2.settings
  L3_2 = L3_2.type
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
end

L10_1.on_type_next_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.settings
  L2_2 = A0_2.settings
  L2_2 = L2_2.total_fame
  L2_2 = L2_2 - 500
  L1_2.total_fame = L2_2
  L1_2 = math
  L1_2 = L1_2.floor
  L2_2 = L6_1.guild_max_total_fame
  L2_2 = L2_2 / 500
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2 * 500
  L2_2 = A0_2.settings
  L2_2 = L2_2.total_fame
  if L2_2 < 0 then
    L2_2 = A0_2.settings
    L2_2.total_fame = L1_2
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "guild_fame"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L4_1.int_to_string
  L4_2 = A0_2.settings
  L4_2 = L4_2.total_fame
  L3_2 = L3_2(L4_2)
  L4_2 = "#ffffff"
  L5_2 = TRSTR
  L5_2 = L5_2.icon_sword
  L3_2 = L3_2 .. L4_2 .. L5_2
  L2_2.caption = L3_2
end

L10_1.on_guild_fame_minus_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.settings
  L2_2 = A0_2.settings
  L2_2 = L2_2.total_fame
  L2_2 = L2_2 + 500
  L1_2.total_fame = L2_2
  L1_2 = math
  L1_2 = L1_2.floor
  L2_2 = L6_1.guild_max_total_fame
  L2_2 = L2_2 / 500
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2 * 500
  L2_2 = A0_2.settings
  L2_2 = L2_2.total_fame
  if L1_2 < L2_2 then
    L2_2 = A0_2.settings
    L2_2.total_fame = 0
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "guild_fame"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L4_1.int_to_string
  L4_2 = A0_2.settings
  L4_2 = L4_2.total_fame
  L3_2 = L3_2(L4_2)
  L4_2 = "#ffffff"
  L5_2 = TRSTR
  L5_2 = L5_2.icon_sword
  L3_2 = L3_2 .. L4_2 .. L5_2
  L2_2.caption = L3_2
end

L10_1.on_guild_fame_plus_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.settings
  L2_2 = A0_2.settings
  L2_2 = L2_2.min_fame
  L2_2 = L2_2 - 100
  L1_2.min_fame = L2_2
  L1_2 = A0_2.settings
  L1_2 = L1_2.min_fame
  if L1_2 < 0 then
    L1_2 = A0_2.settings
    L2_2 = L6_1.guild_max_min_fame
    L1_2.min_fame = L2_2
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "min_fame"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L4_1.int_to_string
  L3_2 = A0_2.settings
  L3_2 = L3_2.min_fame
  L2_2 = L2_2(L3_2)
  L3_2 = "#ffffff"
  L4_2 = TRSTR
  L4_2 = L4_2.icon_sword
  L2_2 = L2_2 .. L3_2 .. L4_2
  L1_2.caption = L2_2
end

L10_1.on_min_fame_minus_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.settings
  L2_2 = A0_2.settings
  L2_2 = L2_2.min_fame
  L2_2 = L2_2 + 100
  L1_2.min_fame = L2_2
  L1_2 = A0_2.settings
  L1_2 = L1_2.min_fame
  L2_2 = L6_1.guild_max_min_fame
  if L1_2 > L2_2 then
    L1_2 = A0_2.settings
    L1_2.min_fame = 0
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "min_fame"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L4_1.int_to_string
  L3_2 = A0_2.settings
  L3_2 = L3_2.min_fame
  L2_2 = L2_2(L3_2)
  L3_2 = "#ffffff"
  L4_2 = TRSTR
  L4_2 = L4_2.icon_sword
  L2_2 = L2_2 .. L3_2 .. L4_2
  L1_2.caption = L2_2
end

L10_1.on_min_fame_plus_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  A0_2.success = true
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L10_1.on_search_MouseButtonClick = L11_1
return L10_1
