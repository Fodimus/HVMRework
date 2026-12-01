local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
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
L5_1 = "utils.load_ui"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.scene_manager"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.context"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.commands"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.guild.guild_info"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.guild.guild_base_tab"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.guild.guild_search_settings_modal"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L11_1
L13_1 = L13_1(L14_1)

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.guilds = nil
  A0_2.settings = nil
end

L13_1._init = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2.on_show
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "guild_list"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.container = L2_2
end

L13_1.on_show = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if A1_2 == nil or A1_2 == "" then
    L2_2 = L3_1.show
    L3_2 = {}
    L4_2 = TRSTR
    L4_2 = L4_2["guild.alert_need_search_keyword"]
    L3_2.text = L4_2
    L2_2(L3_2)
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.exec_request
  L4_2 = TRSTR
  L4_2 = L4_2.LOADING
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L1_3 = "any"
    L2_3 = {}
    L3_3 = A1_2
    L2_3.name_search = L3_3
    L2_3.region = L1_3
    L3_3 = A0_2.settings
    if L3_3 then
      L3_3 = pairs
      L4_3 = A0_2.settings
      L3_3, L4_3, L5_3 = L3_3(L4_3)
      for L6_3, L7_3 in L3_3, L4_3, L5_3 do
        L2_3[L6_3] = L7_3
      end
    end
    L3_3 = L2_3.region
    if L3_3 == "any" then
      L2_3.region = nil
    end
    L3_3 = {}
    L3_3.cmd = "squad_search"
    L3_3.params = L2_3
    L4_3 = math
    L4_3 = L4_3.floor
    L5_3 = L7_1.instance
    L6_3 = L5_3
    L5_3 = L5_3.server_time
    L5_3, L6_3, L7_3, L8_3, L9_3, L10_3 = L5_3(L6_3)
    L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
    L3_3.at = L4_3
    L4_3 = L7_1.instance
    L5_3 = L4_3
    L4_3 = L4_3.exec_server_command
    L6_3 = L3_3
    L7_3 = nil
    L8_3 = A0_3
    L4_3, L5_3 = L4_3(L5_3, L6_3, L7_3, L8_3)
    if not L4_3 then
      L6_3 = type
      L7_3 = L5_3
      L6_3 = L6_3(L7_3)
      if L6_3 == "string" and L5_3 == "canceled" then
        L6_3 = false
        return L6_3
      end
    end
    if L4_3 then
      L6_3 = L5_3.squad_search_results
      if L6_3 then
        L6_3 = A0_2
        L7_3 = L6_3
        L6_3 = L6_3.parse_guilds
        L8_3 = L5_3.squad_search_results
        L6_3 = L6_3(L7_3, L8_3)
        A0_2.guilds = L6_3
        L6_3 = A0_2
        L7_3 = L6_3
        L6_3 = L6_3.set_guilds
        L8_3 = A0_2.root
        L9_3 = L8_3
        L8_3 = L8_3.findWidget
        L10_3 = "guild_list"
        L8_3 = L8_3(L9_3, L10_3)
        L9_3 = A0_2.guilds
        L6_3(L7_3, L8_3, L9_3)
        L6_3 = A0_2.guilds
        L6_3 = #L6_3
        if L6_3 == 0 then
          L6_3 = L3_1.show
          L7_3 = {}
          L8_3 = TRSTR
          L8_3 = L8_3["guild.change_search_parameters"]
          L7_3.text = L8_3
          L6_3(L7_3)
        end
    end
    else
      L6_3 = L3_1.show
      L7_3 = {}
      L8_3 = TRSTR
      L8_3 = L8_3.ERROR
      L7_3.title = L8_3
      L8_3 = L7_1.instance
      L8_3 = L8_3.guild
      L8_3 = L8_3.format_error_message
      L9_3 = L5_3
      L10_3 = "guild.error_get_info"
      L8_3 = L8_3(L9_3, L10_3)
      L7_3.text = L8_3
      L6_3(L7_3)
    end
  end
  
  L2_2(L3_2, L4_2, L5_2)
end

L13_1.search_guilds = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.search_guilds
  L4_2 = A1_2.caption
  L2_2(L3_2, L4_2)
end

L13_1.on_search_edit_EditSelectAccept = L14_1

function L14_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.search_guilds
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "search_edit"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2.caption
  L1_2(L2_2, L3_2)
end

L13_1.on_search_MouseButtonClick = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = application
  L1_2 = L1_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L12_1
    L1_3 = A0_2.settings
    L0_3 = L0_3(L1_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.success
    if L1_3 then
      L2_3 = L0_3
      L1_3 = L0_3.get_settings
      L1_3 = L1_3(L2_3)
      A0_2.settings = L1_3
      L1_3 = A0_2.root
      L2_3 = L1_3
      L1_3 = L1_3.findWidget
      L3_3 = "search_edit"
      L1_3 = L1_3(L2_3, L3_3)
      L1_3 = L1_3.caption
      if L1_3 and L1_3 ~= "" then
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.search_guilds
        L4_3 = L1_3
        L2_3(L3_3, L4_3)
      end
    end
  end
  
  L1_2(L2_2, L3_2)
end

L13_1.on_parameters_MouseButtonClick = L14_1
return L13_1
