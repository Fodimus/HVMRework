local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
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
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.commands"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.actions"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.guild_cell"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.guild.guild_base_tab"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.guild.guild_modal"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.guild.guild_choose_region_modal"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.guild.guild_choose_badge_modal"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "client.profanity"
L16_1 = L16_1(L17_1)
L17_1 = L0_1.class
L18_1 = L12_1
L17_1 = L17_1(L18_1)

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L17_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L12_1.get_regions
  L2_2 = L2_2()
  A0_2.regions = L2_2
  A0_2.region = "any"
  L2_2 = L15_1.get_random_badge
  L3_2 = A0_2.region
  L2_2 = L2_2(L3_2)
  A0_2.badge = L2_2
  A0_2.badge_changed = false
  L2_2 = L7_1.guild_type
  L2_2 = L2_2.open
  A0_2.type = L2_2
  A0_2.min_fame = 0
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
  L2_2 = L17_1.baseclass
  L2_2 = L2_2.on_show
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "guild_name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L7_1.guild_name_max_length
  L2_2.maxTextLength = L3_2
  L3_2 = L11_1.setup_guild_icon
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.badge
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "guild_description"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L7_1.guild_descr_max_length
  L3_2.maxTextLength = L4_2
  L4_2 = A0_2.description
  L3_2.caption = L4_2
  L4_2 = application
  L4_2 = L4_2.is_china_build
  if L4_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "region_panel"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
  else
    L5_2 = A0_2
    L4_2 = A0_2.update_region_title
    L4_2(L5_2)
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "guild_type"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L11_1.get_guild_type
  L6_2 = A0_2.type
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "guild_min_fame"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_1.int_to_string
  L6_2 = A0_2.min_fame
  L5_2 = L5_2(L6_2)
  L6_2 = "#ffffff"
  L7_2 = TRSTR
  L7_2 = L7_2.icon_sword
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2.caption = L5_2
  L5_2 = A0_2
  L4_2 = A0_2.update_window
  L4_2(L5_2)
end

L17_1.on_show = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L5_1.instance
  L1_2 = L1_2.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L1_2 = L1_2.resources
  L2_2 = L7_1.guild_create_currency
  L1_2 = L1_2[L2_2]
  L2_2 = L2_1.settings
  L2_2 = L2_2.guild_create_cost
  if L1_2 >= L2_2 then
    L2_2 = ""
    if L2_2 then
      goto lbl_17
    end
  end
  L2_2 = L6_1.colors
  L2_2 = L2_2.insufficient
  ::lbl_17::
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "create"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["guild.create_format"]
  L7_2 = L2_2
  L8_2 = L4_1.int_to_string
  L9_2 = L2_1.settings
  L9_2 = L9_2.guild_create_cost
  L8_2 = L8_2(L9_2)
  L9_2 = "#ffffff"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L5_2.cost = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
end

L17_1.update_window = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_window
  L1_2(L2_2)
end

L17_1.on_show_tab = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.region
  if L1_2 then
    L1_2 = A0_2._region_indexes
    L2_2 = A0_2.region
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
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.create_guild
  L1_2(L2_2)
end

L17_1.on_create_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  if not A1_2 then
    L2_2 = {}
    A1_2 = L2_2
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "guild_name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.caption
  if not L3_2 then
    L3_2 = ""
  end
  L4_2 = L2_2.textLength
  L5_2 = L7_1.guild_name_min_length
  if L4_2 < L5_2 then
    L4_2 = L3_1.show
    L5_2 = {}
    L6_2 = TRSTR
    L6_2 = L6_2["guild.name_to_short"]
    L5_2.text = L6_2
    L4_2(L5_2)
    return
  end
  L4_2 = L16_1.is_profanity
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = L3_1.show
    L5_2 = {}
    L6_2 = TRSTR
    L6_2 = L6_2["guild.profanity_message"]
    L5_2.text = L6_2
    L4_2(L5_2)
    return
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "guild_description"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = L4_2.caption
  if not L4_2 then
    L4_2 = ""
  end
  L5_2 = L5_1.instance
  L5_2 = L5_2.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.resources
  L6_2 = L7_1.guild_create_currency
  L5_2 = L5_2[L6_2]
  L6_2 = L2_1.settings
  L6_2 = L6_2.guild_create_cost
  if L5_2 < L6_2 then
    L6_2 = A1_2.check_resource
    if L6_2 then
      return
    end
    A1_2.check_resource = true
    L6_2 = "need_more_"
    L7_2 = L7_1.guild_create_currency
    L6_2 = L6_2 .. L7_2
    L6_2 = L10_1[L6_2]
    L7_2 = {}
    L7_2.text_format = "guild.alert.error_create_need_more_gems"
    L8_2 = L2_1.settings
    L8_2 = L8_2.guild_create_cost
    L7_2.cost = L8_2
    
    function L8_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.create_guild
      L2_3 = A1_2
      L0_3(L1_3, L2_3)
    end
    
    L7_2.wait_callback = L8_2
    L6_2(L7_2)
    return
  end
  L6_2 = A0_2.region
  L7_2 = A0_2.type
  L8_2 = A0_2.min_fame
  L9_2 = A0_2.badge
  L10_2 = application
  L10_2 = L10_2.thread
  L11_2 = L10_2
  L10_2 = L10_2.AddThread
  
  function L12_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = L9_1.show
    L1_3 = {}
    L2_3 = TRSTR
    L2_3 = L2_3["guild.creating"]
    L1_3.text = L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = L8_1.squad_create
    L2_3 = {}
    L3_3 = L3_2
    L2_3.name = L3_3
    L3_3 = L4_2
    L2_3.description = L3_3
    L3_3 = L7_2
    L2_3.type = L3_3
    L3_3 = L8_2
    L2_3.min_fame = L3_3
    L3_3 = L9_2
    L2_3.badge = L3_3
    L3_3 = L6_2
    L2_3.region = L3_3
    L3_3 = math
    L3_3 = L3_3.floor
    L4_3 = L5_1.instance
    L5_3 = L4_3
    L4_3 = L4_3.server_time
    L4_3, L5_3, L6_3, L7_3, L8_3 = L4_3(L5_3)
    L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3, L8_3)
    L2_3.at = L3_3
    L1_3 = L1_3(L2_3)
    L2_3 = L5_1.instance
    L3_3 = L2_3
    L2_3 = L2_3.exec_sync_command
    L4_3 = L1_3
    L2_3, L3_3 = L2_3(L3_3, L4_3)
    L5_3 = L0_3
    L4_3 = L0_3.close
    L4_3(L5_3)
    if L2_3 then
      L4_3 = type
      L5_3 = L3_3
      L4_3 = L4_3(L5_3)
      if L4_3 == "table" then
        L4_3 = L3_3.squad
        if L4_3 then
          L4_3 = application
          L4_3 = L4_3.stat
          L5_3 = L4_3
          L4_3 = L4_3.spent
          L6_3 = {}
          L6_3.currency = "gems"
          L7_3 = L2_1.settings
          L7_3 = L7_3.guild_create_cost
          L6_3.amount = L7_3
          L6_3.put = "buy"
          L7_3 = {}
          L8_3 = "guild_create"
          L7_3[1] = L8_3
          L6_3.mechanics = L7_3
          L7_3 = L5_1.instance
          L7_3 = L7_3.model
          L7_3 = L7_3.user
          L7_3 = L7_3.resources
          L7_3 = L7_3.gems
          L6_3.value = L7_3
          L4_3(L5_3, L6_3)
          L4_3 = application
          L4_3 = L4_3.stat
          L5_3 = L4_3
          L4_3 = L4_3.send_event
          L6_3 = "alliance"
          L7_3 = {}
          L7_3.k1 = "alliance_create"
          L8_3 = L3_2
          L7_3.type = L8_3
          L8_3 = L8_2
          L7_3.value = L8_3
          L7_3.count = 1
          L4_3(L5_3, L6_3, L7_3)
          L4_3 = L13_1
          L5_3 = "guild"
          L4_3 = L4_3(L5_3)
          L5_3 = L4_3
          L4_3 = L4_3.show
          L4_3(L5_3)
          L4_3 = A0_2.window
          L5_3 = L4_3
          L4_3 = L4_3.close
          L4_3(L5_3)
      end
    end
    else
      L4_3 = L3_1.show
      L5_3 = {}
      L6_3 = TRSTR
      L6_3 = L6_3.ERROR
      L5_3.title = L6_3
      L6_3 = L5_1.instance
      L6_3 = L6_3.guild
      L6_3 = L6_3.format_error_message
      L7_3 = L3_3
      L8_3 = "guild.error_create"
      L6_3 = L6_3(L7_3, L8_3)
      L5_3.text = L6_3
      L4_3(L5_3)
    end
  end
  
  L10_2(L11_2, L12_2)
end

L17_1.create_guild = L18_1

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
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.window
  L1_2 = L1_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L15_1
    L1_3 = A0_2.badge
    L0_3 = L0_3(L1_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.accepted
    if L1_3 then
      L2_3 = L0_3
      L1_3 = L0_3.get_badge
      L1_3 = L1_3(L2_3)
      A0_2.badge = L1_3
      A0_2.badge_changed = true
      L1_3 = L11_1.setup_guild_icon
      L2_3 = A0_2.root
      L3_3 = L2_3
      L2_3 = L2_3.findWidget
      L4_3 = "icon"
      L2_3 = L2_3(L3_3, L4_3)
      L3_3 = A0_2.badge
      L1_3(L2_3, L3_3)
    end
  end
  
  L1_2(L2_2, L3_2)
end

L17_1.on_change_badge_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.window
  L1_2 = L1_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = A0_2.root
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "change_region"
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = L14_1
    L2_3 = A0_2.regions
    L3_3 = A0_2.region
    L1_3 = L1_3(L2_3, L3_3)
    
    function L2_3(A0_4)
      local L1_4, L2_4, L3_4, L4_4, L5_4
      L1_4 = A0_4.root
      L2_4 = MyGUI
      L2_4 = L2_4.IntPoint
      L3_4 = L0_3.absolutePosition
      L3_4 = L3_4.left
      L4_4 = L0_3.absolutePosition
      L4_4 = L4_4.top
      L5_4 = L0_3.size
      L5_4 = L5_4.height
      L4_4 = L4_4 + L5_4
      L2_4 = L2_4(L3_4, L4_4)
      L1_4.position = L2_4
    end
    
    L1_3.center_root = L2_3
    L3_3 = L1_3
    L2_3 = L1_3.show
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.wait_close
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.get_region
    L2_3 = L2_3(L3_3)
    A0_2.region = L2_3
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.update_region_title
    L2_3(L3_3)
    L2_3 = A0_2.badge_changed
    if L2_3 then
      return
    end
    L2_3 = L15_1.update_badge
    L3_3 = A0_2.badge
    L4_3 = A0_2.region
    L2_3(L3_3, L4_3)
    L2_3 = L11_1.setup_guild_icon
    L3_3 = A0_2.root
    L4_3 = L3_3
    L3_3 = L3_3.findWidget
    L5_3 = "icon"
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = A0_2.badge
    L2_3(L3_3, L4_3)
  end
  
  L1_2(L2_2, L3_2)
end

L17_1.on_change_region_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._region_indexes
  L2_2 = A0_2.region
  L1_2 = L1_2[L2_2]
  L1_2 = L1_2 - 1
  if L1_2 < 1 then
    L2_2 = A0_2.regions
    L1_2 = #L2_2
  end
  L2_2 = A0_2.regions
  L2_2 = L2_2[L1_2]
  L2_2 = L2_2.value
  A0_2.region = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_region_title
  L2_2(L3_2)
  L2_2 = A0_2.badge_changed
  if L2_2 then
    return
  end
  L2_2 = L15_1.update_badge
  L3_2 = A0_2.badge
  L4_2 = A0_2.region
  L2_2(L3_2, L4_2)
  L2_2 = L11_1.setup_guild_icon
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.badge
  L2_2(L3_2, L4_2)
end

L17_1.on_region_prev_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._region_indexes
  L2_2 = A0_2.region
  L1_2 = L1_2[L2_2]
  L1_2 = L1_2 + 1
  L2_2 = A0_2.regions
  L2_2 = #L2_2
  if L1_2 > L2_2 then
    L1_2 = 1
  end
  L2_2 = A0_2.regions
  L2_2 = L2_2[L1_2]
  L2_2 = L2_2.value
  A0_2.region = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_region_title
  L2_2(L3_2)
  L2_2 = A0_2.badge_changed
  if L2_2 then
    return
  end
  L2_2 = L15_1.update_badge
  L3_2 = A0_2.badge
  L4_2 = A0_2.region
  L2_2(L3_2, L4_2)
  L2_2 = L11_1.setup_guild_icon
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.badge
  L2_2(L3_2, L4_2)
end

L17_1.on_region_next_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.type
  L2_2 = L7_1.guild_type
  L2_2 = L2_2.open
  if L1_2 == L2_2 then
    L1_2 = L7_1.guild_type
    L1_2 = L1_2.close
    A0_2.type = L1_2
  else
    L1_2 = A0_2.type
    L2_2 = L7_1.guild_type
    L2_2 = L2_2.invite
    if L1_2 == L2_2 then
      L1_2 = L7_1.guild_type
      L1_2 = L1_2.open
      A0_2.type = L1_2
    else
      L1_2 = L7_1.guild_type
      L1_2 = L1_2.invite
      A0_2.type = L1_2
    end
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "guild_type"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L11_1.get_guild_type
  L3_2 = A0_2.type
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
end

L17_1.on_type_prev_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.type
  L2_2 = L7_1.guild_type
  L2_2 = L2_2.open
  if L1_2 == L2_2 then
    L1_2 = L7_1.guild_type
    L1_2 = L1_2.invite
    A0_2.type = L1_2
  else
    L1_2 = A0_2.type
    L2_2 = L7_1.guild_type
    L2_2 = L2_2.invite
    if L1_2 == L2_2 then
      L1_2 = L7_1.guild_type
      L1_2 = L1_2.close
      A0_2.type = L1_2
    else
      L1_2 = L7_1.guild_type
      L1_2 = L1_2.open
      A0_2.type = L1_2
    end
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "guild_type"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L11_1.get_guild_type
  L3_2 = A0_2.type
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
end

L17_1.on_type_next_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.min_fame
  L1_2 = L1_2 - 100
  A0_2.min_fame = L1_2
  L1_2 = A0_2.min_fame
  if L1_2 < 0 then
    L1_2 = L7_1.guild_max_min_fame
    A0_2.min_fame = L1_2
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "guild_min_fame"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L4_1.int_to_string
  L3_2 = A0_2.min_fame
  L2_2 = L2_2(L3_2)
  L3_2 = "#ffffff"
  L4_2 = TRSTR
  L4_2 = L4_2.icon_sword
  L2_2 = L2_2 .. L3_2 .. L4_2
  L1_2.caption = L2_2
end

L17_1.on_fame_minus_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.min_fame
  L1_2 = L1_2 + 100
  A0_2.min_fame = L1_2
  L1_2 = A0_2.min_fame
  L2_2 = L7_1.guild_max_min_fame
  if L1_2 > L2_2 then
    A0_2.min_fame = 0
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "guild_min_fame"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L4_1.int_to_string
  L3_2 = A0_2.min_fame
  L2_2 = L2_2(L3_2)
  L3_2 = "#ffffff"
  L4_2 = TRSTR
  L4_2 = L4_2.icon_sword
  L2_2 = L2_2 .. L3_2 .. L4_2
  L1_2.caption = L2_2
end

L17_1.on_fame_plus_MouseButtonClick = L18_1
return L17_1
