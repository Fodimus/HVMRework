local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.anim.chest"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.guild.boss_members_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.guild.guild_boss_top_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.resource_drop_label"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.actions"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.message_box"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = require
L14_1 = "window.guild.events.base"
L13_1, L14_1 = L13_1(L14_1)
L12_1 = L12_1(L13_1, L14_1)
L12_1.name = "guild_boss"

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  A0_2._layout = "ui/guild/guild_boss_cell.layout"
  L4_2 = L12_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  A0_2._time = 0
end

L12_1._init = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A1_2
  L3_2 = A1_2.has_cell
  L5_2 = L12_1.name
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L12_1.had_boss
  L4_2 = A2_2
  L3_2 = not L3_2 and L3_2
  return L3_2
end

L12_1.need_create = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  A0_2._container = A1_2
  L3_2 = L12_1.baseclass
  L3_2 = L3_2.load_ui
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.guild_boss
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "get"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.eventMouseButtonClick
  
  function L6_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.get_reward
    L0_3(L1_3)
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "big_get"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.eventMouseButtonClick
  
  function L6_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.get_reward
    L0_3(L1_3)
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "group"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.eventMouseButtonClick
  
  function L6_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.exec_boss_action
    
    function L2_3()
      local L0_4, L1_4, L2_4
      L0_4 = A0_2._window
      L0_4 = L0_4.thread
      L1_4 = L0_4
      L0_4 = L0_4.AddThread
      
      function L2_4()
        local L0_5, L1_5, L2_5, L3_5
        L0_5 = L7_1
        L1_5 = A0_2._window
        L2_5 = L1_5
        L1_5 = L1_5.get_guild_info_controller
        L1_5 = L1_5(L2_5)
        L2_5 = A0_2.save_data
        L0_5 = L0_5(L1_5, L2_5)
        L2_5 = L0_5
        L1_5 = L0_5.show
        L1_5(L2_5)
        L2_5 = L0_5
        L1_5 = L0_5.wait_close
        L1_5(L2_5)
        L1_5 = L0_5.take_boss_chest
        if L1_5 then
          L1_5 = A0_2
          L2_5 = L1_5
          L1_5 = L1_5.setup
          L3_5 = A0_2.save_data
          L3_5 = L3_5.guild
          L1_5(L2_5, L3_5)
        end
      end
      
      L0_4(L1_4, L2_4)
    end
    
    L0_3(L1_3, L2_3)
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "add_currency"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.eventMouseButtonClick
  
  function L6_2()
    local L0_3, L1_3, L2_3
    L0_3 = L10_1.add_boss_attackpoints
    L1_3 = {}
    L2_3 = A0_2.resource_label
    L1_3.drop_target = L2_3
    
    function L2_3()
      local L0_4, L1_4
      L0_4 = A0_2
      L1_4 = L0_4
      L0_4 = L0_4.update_battle_btn
      L0_4(L1_4)
    end
    
    L1_3.wait_callback = L2_3
    L0_3(L1_3)
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "resource_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.eventMouseButtonClick
  
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = TRSTR
    L1_3 = L1_3["boss_attackpoints.get_info"]
    L2_3 = A0_2._window
    L3_3 = L2_3
    L2_3 = L2_3.show_notification_popup
    L4_3 = A0_3
    L5_3 = L1_3
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "members"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.eventMouseButtonClick
  
  function L6_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.exec_boss_action
    
    function L2_3()
      local L0_4, L1_4, L2_4
      L0_4 = L6_1
      L1_4 = A0_2._window
      L2_4 = L1_4
      L1_4 = L1_4.get_guild_info_controller
      L1_4, L2_4 = L1_4(L2_4)
      L0_4 = L0_4(L1_4, L2_4)
      L2_4 = L0_4
      L1_4 = L0_4.show
      L1_4(L2_4)
    end
    
    L0_3(L1_3, L2_3)
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "go_to_battle"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.eventMouseButtonClick
  
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.exec_boss_action
    
    function L3_3()
      local L0_4, L1_4, L2_4
      L0_4 = L3_2
      L1_4 = L0_4
      L0_4 = L0_4.is_gathered
      L0_4 = L0_4(L1_4)
      if not L0_4 then
        L0_4 = L11_1.show
        L1_4 = {}
        L2_4 = TRSTR
        L2_4 = L2_4["guild_boss.gathered.wait"]
        L1_4.text = L2_4
        L0_4(L1_4)
        return
      end
      L0_4 = A0_2
      L1_4 = L0_4
      L0_4 = L0_4.show_battle
      L2_4 = A0_3
      L0_4(L1_4, L2_4)
    end
    
    L1_3(L2_3, L3_3)
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "go_to_battle_short"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.eventMouseButtonClick
  
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.exec_boss_action
    
    function L3_3()
      local L0_4, L1_4, L2_4
      L0_4 = L3_2
      L1_4 = L0_4
      L0_4 = L0_4.is_gathered
      L0_4 = L0_4(L1_4)
      if not L0_4 then
        L0_4 = L11_1.show
        L1_4 = {}
        L2_4 = TRSTR
        L2_4 = L2_4["guild_boss.gathered.wait"]
        L1_4.text = L2_4
        L0_4(L1_4)
        return
      end
      L0_4 = A0_2
      L1_4 = L0_4
      L0_4 = L0_4.show_battle
      L2_4 = A0_3
      L0_4(L1_4, L2_4)
    end
    
    L1_3(L2_3, L3_3)
  end
  
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.setup
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.setup_place
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_battle_btn
  L4_2(L5_2)
end

L12_1.load_ui = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._window
  if L2_2 then
    L2_2 = A0_2._window
    L2_2 = L2_2.boss_click
    if L2_2 then
      L2_2 = A0_2._window
      L3_2 = L2_2
      L2_2 = L2_2.boss_click
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
  end
  else
    L2_2 = A1_2
    L2_2()
  end
end

L12_1.exec_boss_action = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_gui
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_battle_btn
  L1_2(L2_2)
  L1_2 = true
  return L1_2
end

L12_1.update_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "boss_place"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["guild_boss.boss_place"]
  L3_2 = "#0FE7FF"
  L4_2 = TRSTR
  L4_2 = L4_2["guild_boss.no_place"]
  L2_2 = L2_2 .. L3_2 .. L4_2
  L1_2.caption = L2_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.guild_boss
  L3_2 = A0_2._window
  L4_2 = L3_2
  L3_2 = L3_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = A0_2.save_data
    if L0_3 then
      L0_3 = A0_2.save_data
      L0_3 = L0_3.guild
    end
    if L0_3 then
      L1_3 = L0_3.id
      if L1_3 then
        goto lbl_12
      end
    end
    L1_3 = nil
    ::lbl_12::
    L2_3 = L2_2
    L3_3 = L2_3
    L2_3 = L2_3.get_top
    L4_3 = L1_3
    L2_3(L3_3, L4_3)
    while true do
      L2_3 = L2_2
      L3_3 = L2_3
      L2_3 = L2_3.get_place
      L4_3 = L1_3
      L2_3 = L2_3(L3_3, L4_3)
      if L2_3 then
        break
      end
      L2_3 = coroutine
      L2_3 = L2_3.yield
      L2_3()
    end
    L2_3 = L2_2
    L3_3 = L2_3
    L2_3 = L2_3.get_place
    L4_3 = L1_3
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = A0_2.save_data
    if L3_3 then
      L3_3 = A0_2.save_data
      L3_3 = L3_3.souls
    end
    if L2_3 and L3_3 and 0 < L3_3 then
      L4_3 = TRSTR
      L4_3 = L4_3["guild_boss.boss_place"]
      L5_3 = "#0FE7FF"
      L6_3 = L2_3
      L4_3 = L4_3 .. L5_3 .. L6_3
      L1_2.caption = L4_3
    end
  end
  
  L3_2(L4_2, L5_2)
end

L12_1.setup_place = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2 or nil
  if not A1_2 then
    L3_2 = A0_2._container
    L3_2 = L3_2.size
  end
  L4_2 = L12_1.baseclass
  L4_2 = L4_2.resize
  L5_2 = A0_2
  L6_2 = L3_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  A0_2.compact_mode = A2_2
  L5_2 = A0_2
  L4_2 = A0_2.update_layout
  L4_2(L5_2)
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "go_to_battle"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2._layout
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "go_to_battle_short"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2._layout
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "members"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2._layout
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "group"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2._layout
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "resource_panel"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2._layout
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "big_get"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2._layout
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "complete_text"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A0_2.save_layout
  if not L11_2 then
    L11_2 = {}
    A0_2.save_layout = L11_2
    L11_2 = A0_2.save_layout
    L12_2 = L8_2.coord
    L11_2.resource_panel_pos = L12_2
    L11_2 = A0_2.save_layout
    L12_2 = L10_2.coord
    L11_2.complete_text_pos = L12_2
    L11_2 = A0_2.save_layout
    L12_2 = L10_2.size
    L11_2.complete_text_size = L12_2
  end
  L11_2 = A0_2.save_layout
  L11_2 = L11_2.resource_panel_pos
  L8_2.coord = L11_2
  L11_2 = A0_2.save_layout
  L11_2 = L11_2.complete_text_pos
  L10_2.coord = L11_2
  L11_2 = A0_2.save_layout
  L11_2 = L11_2.complete_text_size
  L10_2.size = L11_2
  L11_2 = A0_2.compact_mode
  L11_2 = not L11_2
  L6_2.visible = L11_2
  L12_2 = A0_2
  L11_2 = A0_2.is_my_guild
  L11_2 = L11_2(L12_2)
  L12_2 = L11_2 or L12_2
  if L11_2 then
    L12_2 = A0_2.compact_mode
    L12_2 = not L12_2
  end
  L7_2.visible = L12_2
  L12_2 = A0_2.guild_boss_data
  if L12_2 then
    L12_2 = A0_2.guild_boss_data
    L12_2 = L12_2.action
    if L12_2 then
      L12_2 = A0_2.guild_boss_data
      L12_2 = L12_2.action
      L12_2 = L12_2.active
    end
  end
  if A2_2 then
    L13_2 = L8_2.position
    L14_2 = L13_2.left
    L14_2 = L14_2 - 170
    L13_2.left = L14_2
    L14_2 = L13_2.top
    L14_2 = L14_2 - 12
    L13_2.top = L14_2
    L8_2.position = L13_2
    L14_2 = L10_2.position
    L15_2 = L14_2.left
    L15_2 = L15_2 - 150
    L14_2.left = L15_2
    L15_2 = L14_2.top
    L15_2 = L15_2 - 7
    L14_2.top = L15_2
    L10_2.position = L14_2
    L15_2 = L10_2.size
    L15_2.width = 60
    L15_2.height = 44
    L10_2.size = L15_2
    L4_2.visible = false
    L5_2.visible = L12_2
    L9_2.size = L3_2
  else
    L4_2.visible = L12_2
    L5_2.visible = false
  end
end

L12_1.resize = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = L2_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.guild_boss
  L7_2 = L5_2
  L6_2 = L5_2.get_chest_info
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A3_2
  L11_2 = A4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L8_2 = L5_2
  L7_2 = L5_2.get_boss_config
  L9_2 = A1_2
  L10_2 = A4_2 or L10_2
  if not (0 < A4_2) or not A4_2 then
    L10_2 = nil
  end
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L6_2.boss_config = L7_2
  return L6_2
end

L12_1.get_info = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "boss_cell_container"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.findWidget
    L4_2 = "events_list"
    L2_2 = L2_2(L3_2, L4_2)
  end
  return L2_2
end

L12_1.get_container = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L2_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.is_my_guild
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2.guild_boss_souls
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = L2_2.model
  L6_2 = L6_2.actions
  L6_2 = L6_2.guild_boss
  L8_2 = L6_2
  L7_2 = L6_2.get_active_action_id
  L9_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L8_2.souls = L5_2
  L8_2.action_id = L7_2
  L8_2.is_my = L4_2
  L8_2.guild = A1_2
  A0_2.save_data = L8_2
  L8_2 = A0_2.resource_label
  if not L8_2 then
    L8_2 = L8_1
    L9_2 = A0_2._layout
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "resource_panel"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = A0_2
    L8_2 = L8_2(L9_2, L10_2)
    A0_2.resource_label = L8_2
    L8_2 = L10_1.configure_boss_attackpoints_label
    L9_2 = A0_2.resource_label
    L8_2(L9_2)
  end
  L9_2 = A0_2
  L8_2 = A0_2.get_info
  L10_2 = L3_2
  L11_2 = L5_2
  L12_2 = L4_2
  L13_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  A0_2.guild_boss_data = L8_2
  L9_2 = L8_2.state
  A0_2.chest_state = L9_2
  L9_2 = L8_2.action
  if L9_2 then
    L9_2 = log
    L9_2 = L9_2.info
    L10_2 = "action:"
    L11_2 = L8_2.action
    L11_2 = L11_2.active
    L12_2 = L8_2.action
    L12_2 = L12_2.start_at
    L9_2(L10_2, L11_2, L12_2)
  end
  L9_2 = L3_1
  L9_2 = L9_2()
  L10_2 = A0_2.save_data
  L10_2.chest = L9_2
  L10_2 = A0_2.save_data
  L11_2 = L8_2.state
  L10_2.state = L11_2
  L10_2 = L8_2.chest
  if L10_2 then
    L10_2 = A0_2.save_data
    L11_2 = L8_2.chest
    L11_2 = L11_2.type
    L10_2.chest_type = L11_2
    L10_2 = A0_2.save_data
    L11_2 = L8_2.chest
    L11_2 = L11_2.stage
    L10_2.stage_idx = L11_2
  else
    L10_2 = L8_2.stage
    if L10_2 then
      L10_2 = A0_2.save_data
      L11_2 = L8_2.stage
      L11_2 = L11_2.chest
      L10_2.chest_type = L11_2
      L10_2 = A0_2.save_data
      L11_2 = L8_2.stage
      L11_2 = L11_2.idx
      L10_2.stage_idx = L11_2
    end
  end
  L11_2 = A0_2
  L10_2 = A0_2.update_layout
  L10_2(L11_2)
  L11_2 = A0_2
  L10_2 = A0_2.check_update_time
  L12_2 = L8_2
  L10_2(L11_2, L12_2)
  L11_2 = A0_2
  L10_2 = A0_2.load_boss_soul_data
  L10_2(L11_2)
  return L8_2
end

L12_1.setup = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.guild_boss
  L4_2 = L2_2
  L3_2 = L2_2.is_active
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if not L3_2 then
    return
  end
  L3_2 = A0_2.save_data
  if L3_2 then
    L3_2 = A0_2.save_data
    L3_2 = L3_2.is_my
    if L3_2 then
      L3_2 = A0_2._window
      L3_2 = L3_2.guild_info_controller
      if L3_2 then
        L3_2 = A0_2._window
        L3_2 = L3_2.guild_info_controller
        L4_2 = L3_2
        L3_2 = L3_2.has_memebers_data
        L5_2 = "boss_souls"
        L3_2 = L3_2(L4_2, L5_2)
        if not L3_2 then
          L3_2 = A0_2._window
          L4_2 = L3_2
          L3_2 = L3_2.start_thread
          
          function L5_2()
            local L0_3, L1_3, L2_3, L3_3
            L0_3 = A0_2._window
            L0_3 = L0_3.guild_info_controller
            L1_3 = L0_3
            L0_3 = L0_3.sync_load_info_mode
            L2_3 = "boss_souls"
            L3_3 = true
            L0_3(L1_3, L2_3, L3_3)
          end
          
          L3_2(L4_2, L5_2)
        end
      end
    end
  end
end

L12_1.load_boss_soul_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2
  L1_2 = A0_2.save_data
  if L1_2 then
    L1_2 = A0_2.guild_boss_data
    if L1_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.is_my_guild
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.save_data
  L4_2 = L4_2.souls
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = L1_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.guild_boss
  L6_2 = A0_2.guild_boss_data
  L8_2 = L5_2
  L7_2 = L5_2.is_active_for_me
  L9_2 = L2_2
  L7_2, L8_2 = L7_2(L8_2, L9_2)
  L9_2 = A0_2._layout
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "active"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2._layout
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "passive"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A0_2._layout
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "bg"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A0_2._layout
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "boss_icon"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = A0_2._layout
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "boss_name"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = A0_2._layout
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "boss_soul"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = A0_2._layout
  L16_2 = L15_2
  L15_2 = L15_2.findWidget
  L17_2 = "get"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = A0_2._layout
  L17_2 = L16_2
  L16_2 = L16_2.findWidget
  L18_2 = "big_get"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = A0_2._layout
  L18_2 = L17_2
  L17_2 = L17_2.findWidget
  L19_2 = "members"
  L17_2 = L17_2(L18_2, L19_2)
  L18_2 = A0_2._layout
  L19_2 = L18_2
  L18_2 = L18_2.findWidget
  L20_2 = "group"
  L18_2 = L18_2(L19_2, L20_2)
  L19_2 = A0_2._layout
  L20_2 = L19_2
  L19_2 = L19_2.findWidget
  L21_2 = "resource_panel"
  L19_2 = L19_2(L20_2, L21_2)
  L20_2 = A0_2._layout
  L21_2 = L20_2
  L20_2 = L20_2.findWidget
  L22_2 = "go_to_battle"
  L20_2 = L20_2(L21_2, L22_2)
  L21_2 = A0_2._layout
  L22_2 = L21_2
  L21_2 = L21_2.findWidget
  L23_2 = "go_to_battle_short"
  L21_2 = L21_2(L22_2, L23_2)
  L23_2 = L18_2
  L22_2 = L18_2.findWidget
  L24_2 = "red_dot"
  L22_2 = L22_2(L23_2, L24_2)
  L23_2 = A0_2._layout
  L24_2 = L23_2
  L23_2 = L23_2.findWidget
  L25_2 = "complete_text"
  L23_2 = L23_2(L24_2, L25_2)
  L24_2 = A0_2._layout
  L25_2 = L24_2
  L24_2 = L24_2.findWidget
  L26_2 = "boss_place"
  L24_2 = L24_2(L25_2, L26_2)
  L25_2 = A0_2.base_layout
  if not L25_2 then
    L25_2 = {}
    A0_2.base_layout = L25_2
    L25_2 = A0_2.base_layout
    L26_2 = L18_2.coord
    L25_2.group_btn_pos = L26_2
    L25_2 = A0_2.base_layout
    L26_2 = L17_2.coord
    L25_2.members_btn_pos = L26_2
    L25_2 = A0_2.base_layout
    L26_2 = L18_2.size
    L25_2.group_btn_size = L26_2
    L25_2 = A0_2.base_layout
    L26_2 = L17_2.size
    L25_2.members_btn_size = L26_2
  end
  L25_2 = L1_1.units
  L25_2 = L25_2.by_id
  L26_2 = L6_2.boss_config
  L26_2 = L26_2.boss_id
  L25_2 = L25_2[L26_2]
  L26_2 = L9_1.get_avatar_image
  if L25_2 then
    L27_2 = L25_2.name
    if L27_2 then
      goto lbl_117
    end
  end
  L27_2 = "BossHydra"
  ::lbl_117::
  L26_2 = L26_2(L27_2)
  L12_2.image = L26_2
  L26_2 = nil
  L27_2 = L3_1
  L27_2 = L27_2()
  L28_2 = A0_2.save_data
  L28_2.chest = L27_2
  L28_2 = A0_2.save_data
  L29_2 = L6_2.state
  L28_2.state = L29_2
  L28_2 = L6_2.chest
  if L28_2 then
    L28_2 = A0_2.save_data
    L29_2 = L6_2.chest
    L29_2 = L29_2.type
    L28_2.chest_type = L29_2
    L28_2 = A0_2.save_data
    L29_2 = L6_2.chest
    L29_2 = L29_2.stage
    L28_2.stage_idx = L29_2
  else
    L28_2 = L6_2.stage
    if L28_2 then
      L28_2 = A0_2.save_data
      L29_2 = L6_2.stage
      L29_2 = L29_2.chest
      L28_2.chest_type = L29_2
      L28_2 = A0_2.save_data
      L29_2 = L6_2.stage
      L29_2 = L29_2.idx
      L28_2.stage_idx = L29_2
    end
  end
  L28_2 = L5_2.get_battle_join_price
  L28_2 = L28_2()
  L29_2 = TRSTR
  L29_2 = L29_2["guild_expedition.locking"]
  L30_2 = ": "
  L31_2 = L28_2
  L32_2 = TRSTR
  L32_2 = L32_2.icon_boss_attackpoints
  L29_2 = L29_2 .. L30_2 .. L31_2 .. L32_2
  L21_2.caption = L29_2
  L29_2 = L1_1.guild_boss_chest_stages
  L29_2 = L29_2.by_stage_sorted
  L29_2 = L29_2[1]
  L29_2 = L29_2.chest_type_name
  if not L29_2 then
    L29_2 = "silver"
  end
  
  function L30_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L4_3 = L27_2
    L5_3 = L4_3
    L4_3 = L4_3.load
    L6_3 = {}
    L7_3 = A3_3 or L7_3
    if not A3_3 then
      L7_3 = L29_2
    end
    L6_3.type = L7_3
    L6_3.shadow = true
    L6_3.scale = A1_3
    L6_3.widget = A0_3
    L7_3 = {}
    L8_3 = A0_3.width
    L8_3 = L8_3 / 2
    L9_3 = A0_3.height
    L10_3 = 15 * A1_3
    L9_3 = L9_3 - L10_3
    L7_3[1] = L8_3
    L7_3[2] = L9_3
    L6_3.pos = L7_3
    L4_3(L5_3, L6_3)
    L4_3 = L27_2
    L5_3 = L4_3
    L4_3 = L4_3.play
    L6_3 = A2_3
    L7_3 = true
    L4_3(L5_3, L6_3, L7_3)
  end
  
  L31_2 = 1
  L32_2 = 2
  L33_2 = 1
  for L34_2 = L31_2, L32_2, L33_2 do
    L35_2 = A0_2._layout
    L36_2 = L35_2
    L35_2 = L35_2.findWidget
    L37_2 = "scene_"
    L38_2 = L34_2
    L37_2 = L37_2 .. L38_2
    L35_2 = L35_2(L36_2, L37_2)
    L35_2.object = nil
  end
  L11_2.visible = true
  L11_2.enabled = true
  L9_2.visible = true
  L10_2.visible = false
  L13_2.visible = true
  L14_2.visible = true
  L31_2 = TRSTR
  L31_2 = L31_2["guild_boss.souls"]
  L32_2 = "#0FE7FF "
  L33_2 = L4_2
  L34_2 = "#ffffff"
  L35_2 = TRSTR
  L35_2 = L35_2.icon_boss_soul
  L31_2 = L31_2 .. L32_2 .. L33_2 .. L34_2 .. L35_2
  L14_2.caption = L31_2
  L15_2.visible = false
  L16_2.visible = false
  L31_2 = L6_2.state
  L32_2 = L5_1.guild_chest_state
  L32_2 = L32_2.ready
  L31_2 = L31_2 == L32_2
  L22_2.visible = L31_2
  L23_2.visible = false
  L21_2.visible = false
  L24_2.visible = true
  L31_2 = L1_2.model
  L31_2 = L31_2.user
  L31_2 = L31_2.stats
  L31_2 = L31_2.guild_join_time
  L33_2 = L5_2
  L32_2 = L5_2.can_attack
  L34_2 = L31_2
  L36_2 = L1_2
  L35_2 = L1_2.server_time
  L35_2, L36_2, L37_2, L38_2 = L35_2(L36_2)
  L32_2 = L32_2(L33_2, L34_2, L35_2, L36_2, L37_2, L38_2)
  L33_2 = A0_2.base_layout
  L33_2 = L33_2.group_btn_pos
  L18_2.coord = L33_2
  L33_2 = A0_2.base_layout
  L33_2 = L33_2.members_btn_pos
  L17_2.coord = L33_2
  L33_2 = A0_2.base_layout
  L33_2 = L33_2.group_btn_size
  L18_2.size = L33_2
  L33_2 = A0_2.base_layout
  L33_2 = L33_2.members_btn_size
  L17_2.size = L33_2
  if not L3_2 then
    L33_2 = L18_2.position
    L34_2 = L33_2.left
    L34_2 = L34_2 + 146
    L33_2.left = L34_2
    L34_2 = L33_2.top
    L34_2 = L34_2 - 1
    L33_2.top = L34_2
    L18_2.position = L33_2
    L34_2 = L17_2.position
    L35_2 = L34_2.left
    L35_2 = L35_2 + 166
    L34_2.left = L35_2
    L35_2 = L34_2.top
    L35_2 = L35_2 - 1
    L34_2.top = L35_2
    L17_2.position = L34_2
    L35_2 = L17_2.size
    L35_2.width = 80
    L35_2.height = 28
    L17_2.size = L35_2
    L18_2.size = L35_2
  end
  if L7_2 then
    L33_2 = A0_2.compact_mode
    L33_2 = not L33_2
    L17_2.visible = L33_2
    L33_2 = A0_2.compact_mode
    L33_2 = not L33_2
    L18_2.visible = L33_2
    L33_2 = L3_2 or L33_2
    if L3_2 then
      L33_2 = L32_2
    end
    L19_2.visible = L33_2
    L33_2 = L3_2 or L33_2
    if L3_2 then
      L33_2 = A0_2.compact_mode
      L33_2 = not L33_2
    end
    L20_2.visible = L33_2
    L33_2 = L3_2 or L33_2
    if L3_2 then
      L33_2 = A0_2.compact_mode
    end
    L21_2.visible = L33_2
  else
    L33_2 = L6_2.state
    L34_2 = L5_1.guild_chest_state
    L34_2 = L34_2.none
    if L33_2 ~= L34_2 then
      L33_2 = L6_2.state
      L34_2 = L5_1.guild_chest_state
      L34_2 = L34_2.anonce
      if L33_2 ~= L34_2 then
        goto lbl_291
      end
    end
    L11_2.enabled = false
    L9_2.visible = false
    L13_2.visible = false
    L10_2.visible = true
    L24_2.visible = false
    L14_2.visible = false
    goto lbl_415
    ::lbl_291::
    L33_2 = L6_2.state
    L34_2 = L5_1.guild_chest_state
    L34_2 = L34_2.ready
    if L33_2 == L34_2 then
      L33_2 = A0_2.compact_mode
      L33_2 = not L33_2
      L17_2.visible = L33_2
      L33_2 = L3_2 or L33_2
      if L3_2 then
        L33_2 = A0_2.compact_mode
        L33_2 = not L33_2
      end
      L18_2.visible = L33_2
      L19_2.visible = false
      L20_2.visible = false
      L33_2 = A0_2.compact_mode
      if L33_2 then
        L15_2.visible = false
        L16_2.visible = true
        L33_2 = L6_2.chest
        if L33_2 then
          L33_2 = A0_2._layout
          L34_2 = L33_2
          L33_2 = L33_2.findWidget
          L35_2 = "scene_2"
          L33_2 = L33_2(L34_2, L35_2)
          L26_2 = L33_2
          L33_2 = L30_2
          L34_2 = L26_2
          L35_2 = 0.25
          L36_2 = "jamp"
          L37_2 = L6_2.chest
          L37_2 = L37_2.type
          L33_2(L34_2, L35_2, L36_2, L37_2)
        end
      else
        L15_2.visible = true
        L16_2.visible = false
        L33_2 = L6_2.chest
        if L33_2 then
          L33_2 = A0_2._layout
          L34_2 = L33_2
          L33_2 = L33_2.findWidget
          L35_2 = "scene_1"
          L33_2 = L33_2(L34_2, L35_2)
          L26_2 = L33_2
          L33_2 = L30_2
          L34_2 = L26_2
          L35_2 = 0.25
          L36_2 = "jamp"
          L37_2 = L6_2.chest
          L37_2 = L37_2.type
          L33_2(L34_2, L35_2, L36_2, L37_2)
        end
      end
    else
      L33_2 = A0_2.compact_mode
      L33_2 = not L33_2
      L17_2.visible = L33_2
      L33_2 = A0_2.compact_mode
      L33_2 = not L33_2
      L18_2.visible = L33_2
      L19_2.visible = false
      L33_2 = L3_2 or L33_2
      if L3_2 then
        L33_2 = L6_2.state
        L34_2 = L5_1.guild_chest_state
        L34_2 = L34_2.collect_souls
        L33_2 = L33_2 == L34_2
      end
      L20_2.visible = L33_2
      L15_2.visible = false
      L16_2.visible = false
      L33_2 = L3_2 or L33_2
      if L3_2 then
        L33_2 = L6_2.state
        L34_2 = L5_1.guild_chest_state
        L34_2 = L34_2.collect_souls
        L33_2 = L33_2 ~= L34_2
      end
      L23_2.visible = L33_2
      if L3_2 then
        L34_2 = A0_2
        L33_2 = A0_2.wait_challenge_calciulate
        L33_2 = L33_2(L34_2)
        if L33_2 then
          L33_2 = TRSTR
          L33_2 = L33_2["challenge_guild.wait_text"]
          L23_2.caption = L33_2
      end
      else
        L33_2 = TRSTR
        L33_2 = L33_2["guild_chest.finished"]
        L23_2.caption = L33_2
      end
      L33_2 = L6_2.state
      L34_2 = L5_1.guild_chest_state
      L34_2 = L34_2.wait
      if L33_2 ~= L34_2 then
        L33_2 = L6_2.state
        L34_2 = L5_1.guild_chest_state
        L34_2 = L34_2.taken
        if L33_2 ~= L34_2 then
          goto lbl_399
        end
      end
      L11_2.enabled = true
      goto lbl_415
      ::lbl_399::
      L33_2 = L6_2.state
      L34_2 = L5_1.guild_chest_state
      L34_2 = L34_2.last
      if L33_2 == L34_2 then
        L11_2.enabled = false
      else
        L33_2 = L6_2.state
        L34_2 = L5_1.guild_chest_state
        L34_2 = L34_2.not_collected
        if L33_2 == L34_2 then
          L33_2 = L6_2.action
          L33_2 = L33_2.active
          L11_2.enabled = L33_2
        else
        end
      end
    end
  end
  ::lbl_415::
end

L12_1.update_layout = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.state
  L3_2 = L5_1.guild_chest_state
  L3_2 = L3_2.ready
  if L2_2 ~= L3_2 then
    L2_2 = A1_2.state
    L3_2 = L5_1.guild_chest_state
    L3_2 = L3_2.taken
    if L2_2 ~= L3_2 then
      goto lbl_35
    end
  end
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.guild_boss
  L3_2 = A1_2.action
  L4_2 = 0
  L5_2 = L3_2.active
  if L5_2 then
    L5_2 = L2_2.get_reward_ready_time
    L6_2 = L3_2
    L5_2 = L5_2(L6_2)
    L6_2 = A1_2.next_at
    if not L6_2 then
      L6_2 = 0
    end
    L4_2 = L6_2 + L5_2
  else
    L5_2 = A1_2.next_at
    L4_2 = L5_2 or L4_2
    if not L5_2 then
      L4_2 = 0
    end
  end
  A0_2._time_for_updatde = L4_2
  goto lbl_62
  ::lbl_35::
  L2_2 = A1_2.state
  L3_2 = L5_1.guild_chest_state
  L3_2 = L3_2.collect_souls
  if L2_2 == L3_2 then
    L2_2 = A1_2.next_at
    A0_2._time_for_updatde = L2_2
  else
    L2_2 = A1_2.state
    L3_2 = L5_1.guild_chest_state
    L3_2 = L3_2.last
    if L2_2 == L3_2 then
      A0_2._time_for_updatde = nil
      L2_2 = A1_2.local_action_id
      if L2_2 then
        L3_2 = L2_2 + 1
        L4_2 = L1_1.guild_boss
        L4_2 = L4_2.by_id
        L4_2 = L4_2[L3_2]
        if L4_2 then
          L5_2 = L4_2.start_at
          A0_2._time_for_updatde = L5_2
        end
      end
    else
      A0_2._time_for_updatde = nil
    end
  end
  ::lbl_62::
end

L12_1.check_update_time = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._window
  L1_2 = L1_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3
    L0_3 = L2_1.instance
    L0_3 = L0_3.guild_boss
    L1_3 = L0_3
    L0_3 = L0_3.take_chest_reward
    L2_3 = A0_2.save_data
    L0_3(L1_3, L2_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.setup
    L2_3 = A0_2.save_data
    L2_3 = L2_3.guild
    L0_3(L1_3, L2_3)
  end
  
  L1_2(L2_2, L3_2)
end

L12_1.get_reward = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._time
  L2_2 = L2_2 - A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if L2_2 < 0 then
    A0_2._time = 1
    L3_2 = A0_2
    L2_2 = A0_2.timer_update
    L2_2(L3_2)
    L2_2 = A0_2.resource_label
    if L2_2 then
      L2_2 = A0_2.resource_label
      L3_2 = L2_2
      L2_2 = L2_2.update_value
      L2_2(L3_2)
    end
    L3_2 = A0_2
    L2_2 = A0_2.update_battle_btn
    L2_2(L3_2)
  end
end

L12_1.update = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._time_for_updatde
  if L2_2 then
    L2_2 = A0_2._time_for_updatde
    if L1_2 > L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.update_data
      L2_2(L3_2)
    end
  end
end

L12_1.timer_update = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.save_data
  if not L1_2 then
    return
  end
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = L1_2
  L5_2 = A0_2.save_data
  L5_2 = L5_2.souls
  L6_2 = A0_2.save_data
  L6_2 = L6_2.is_my
  L7_2 = A0_2.save_data
  L7_2 = L7_2.action_id
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  L3_2 = L2_2.state
  L4_2 = A0_2.save_data
  L4_2 = L4_2.state
  if L3_2 ~= L4_2 then
    L4_2 = A0_2
    L3_2 = A0_2.setup
    L5_2 = A0_2.save_data
    L5_2 = L5_2.guild
    L3_2(L4_2, L5_2)
    L3_2 = true
    return L3_2
  end
  L3_2 = L2_1.instance
  L3_2 = L3_2.guild_boss
  L4_2 = A0_2.save_data
  if L4_2 then
    L4_2 = A0_2.save_data
    L4_2 = L4_2.guild
  end
  if L4_2 then
    L5_2 = L4_2.id
    if L5_2 then
      goto lbl_41
    end
  end
  L5_2 = nil
  ::lbl_41::
  L7_2 = L3_2
  L6_2 = L3_2.get_place
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = A0_2._layout
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "boss_place"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = TRSTR
    L8_2 = L8_2["guild_boss.boss_place"]
    L9_2 = "#0FE7FF"
    L10_2 = L6_2
    L8_2 = L8_2 .. L9_2 .. L10_2
    L7_2.caption = L8_2
  end
end

L12_1.setup_gui = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.setup
  L4_2 = A1_2.guild
  L2_2(L3_2, L4_2)
end

L12_1.on_guild_boss_souls_changed = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.resource_label
  if L1_2 then
    L1_2 = A0_2.resource_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2.resource_label = nil
  end
end

L12_1.on_close = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.resource_label
  if L1_2 then
    L1_2 = pairs
    L2_2 = A0_2.resource_label
    L2_2 = L2_2._lockers
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L7_2 = L4_2
      L6_2 = L4_2.free
      L6_2(L7_2)
    end
    L1_2 = {}
    A0_2._lockers = L1_2
  end
end

L12_1.on_hide = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.guild_boss
  L4_2 = L2_2
  L3_2 = L2_2.update_network_state
  L3_2(L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_model
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.get_battle_join_price
  L4_2 = L4_2()
  L5_2 = L1_2.model
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.get_boss_attackpoints
  L8_2 = L1_2
  L7_2 = L1_2.server_time
  L7_2, L8_2, L9_2, L10_2, L11_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L6_2 = L1_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.stats
  L6_2 = L6_2.guild_join_time
  L8_2 = L3_2
  L7_2 = L3_2.can_attack
  L9_2 = L6_2
  L11_2 = L1_2
  L10_2 = L1_2.server_time
  L10_2, L11_2 = L10_2(L11_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L8_2 = A0_2._layout
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "go_to_battle"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L7_2 or L9_2
  if L7_2 then
    L10_2 = L2_2
    L9_2 = L2_2.is_online
    L9_2 = L9_2(L10_2)
    L9_2 = L9_2 and L4_2 <= L5_2
  end
  L8_2.stateSelected = L9_2
  L8_2 = A0_2._layout
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "go_to_battle_short"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L7_2 or L9_2
  if L7_2 then
    L10_2 = L2_2
    L9_2 = L2_2.is_online
    L9_2 = L9_2(L10_2)
    L9_2 = L9_2 and L4_2 <= L5_2
  end
  L8_2.stateSelected = L9_2
end

L12_1.update_battle_btn = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.update_battle_btn
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.check_online
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.check_can_attack
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A1_2.stateSelected
  if L4_2 then
    L4_2 = require
    L5_2 = "window.guild.guild_boss_select_heroes_modal"
    L4_2 = L4_2(L5_2)
    L4_2 = L4_2()
    L5_2 = application
    L5_2 = L5_2.thread
    L6_2 = L5_2
    L5_2 = L5_2.AddThread
    
    function L7_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
      L0_3 = L4_2
      L1_3 = L0_3
      L0_3 = L0_3.show
      L0_3(L1_3)
      L0_3 = L4_2
      L1_3 = L0_3
      L0_3 = L0_3.wait_close
      L0_3(L1_3)
      L0_3 = L4_2.accepted
      if not L0_3 then
        return
      end
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.check_online
      L0_3 = L0_3(L1_3)
      L2_2 = L0_3
      L0_3 = L2_2
      if not L0_3 then
        return
      end
      L0_3 = L4_2
      L1_3 = L0_3
      L0_3 = L0_3.get_selected_list
      L0_3 = L0_3(L1_3)
      L1_3 = L4_1.start_guild_boss_battle
      L2_3 = {}
      L2_3.heroes = L0_3
      L1_3 = L1_3(L2_3)
      L2_3 = require
      L3_3 = "ui.popup"
      L2_3 = L2_3(L3_3)
      L3_3 = L2_3.show
      L4_3 = {}
      L5_3 = TRSTR
      L5_3 = L5_3["guild_expedition.locking"]
      L4_3.text = L5_3
      L3_3 = L3_3(L4_3)
      L4_3 = L2_1.instance
      L5_3 = L4_3
      L4_3 = L4_3.exec_sync_command
      L6_3 = L1_3
      L7_3 = true
      L4_3, L5_3 = L4_3(L5_3, L6_3, L7_3)
      L7_3 = L3_3
      L6_3 = L3_3.close
      L6_3(L7_3)
      if not L4_3 then
        L6_3 = L11_1.show
        L7_3 = {}
        L8_3 = TRSTR
        L8_3 = L8_3.ERROR
        L7_3.title = L8_3
        L8_3 = L2_1.instance
        L9_3 = L8_3
        L8_3 = L8_3.format_error_message
        L10_3 = L5_3
        L11_3 = "guild_expedition.failed_start"
        L8_3 = L8_3(L9_3, L10_3, L11_3)
        L7_3.text = L8_3
        L6_3(L7_3)
        return
      end
      L6_3 = L2_1.instance
      L6_3 = L6_3.model
      L6_3 = L6_3.actions
      L6_3 = L6_3.guild_boss
      L7_3 = L6_3
      L6_3 = L6_3.get_last_battle
      L6_3 = L6_3(L7_3)
      L7_3 = require
      L8_3 = "scenes.guild_boss_battle_scene"
      L7_3 = L7_3(L8_3)
      L8_3 = L7_3.send_start_stat
      L9_3 = L1_3
      L8_3(L9_3)
      L8_3 = L4_2.auto_battle
      if L8_3 then
        L8_3 = A0_2
        L9_3 = L8_3
        L8_3 = L8_3.play_boss_auto_battle
        L10_3 = {}
        L10_3.heroes = L0_3
        L11_3 = {}
        L10_3.enemies = L11_3
        L10_3.seed = L6_3
        L11_3 = L2_1.instance
        L12_3 = L11_3
        L11_3 = L11_3.server_time
        L11_3 = L11_3(L12_3)
        L10_3.battle_at = L11_3
        L8_3(L9_3, L10_3)
      else
        L8_3 = require
        L9_3 = "ui.scene_manager"
        L8_3 = L8_3(L9_3)
        L10_3 = L8_3
        L9_3 = L8_3.present
        L11_3 = L7_3.name
        L12_3 = {}
        L12_3.heroes = L0_3
        L12_3.seed = L6_3
        L9_3(L10_3, L11_3, L12_3)
      end
    end
    
    L5_2(L6_2, L7_2)
  else
    L4_2 = L10_1.add_boss_attackpoints
    L5_2 = {}
    L6_2 = A0_2.resource_label
    L5_2.drop_target = L6_2
    
    function L6_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update_battle_btn
      L0_3(L1_3)
    end
    
    L5_2.wait_callback = L6_2
    L4_2(L5_2)
  end
end

L12_1.show_battle = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = require
  L3_2 = "battle.guild_boss_headless_battle"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.start
  L4_2(L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.process
  L4_2(L5_2)
  L4_2 = L2_1.instance
  L5_2 = L4_2.guild_boss
  L6_2 = L5_2
  L5_2 = L5_2.exec_battle_result
  L7_2 = L3_2.model
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L8_2 = log
    L8_2 = L8_2.info
    L9_2 = "failed "
    L10_2 = "set_guild_boss_battle_result"
    L9_2 = L9_2 .. L10_2
    L8_2(L9_2)
    return
  end
  L8_2 = require
  L9_2 = "window.guild.boss_battle_end_modal"
  L8_2 = L8_2(L9_2)
  L9_2 = L8_2
  L10_2 = L7_2
  L11_2 = L5_2
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.show
  L10_2(L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.wait_close
  L10_2(L11_2)
  L11_2 = L5_2
  L10_2 = L5_2.free
  L10_2(L11_2)
end

L12_1.play_boss_auto_battle = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.guild_boss
  L4_2 = L2_2
  L3_2 = L2_2.get_active_action_id
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_1.guild_boss
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  if 1 < L3_2 and L4_2 then
    L5_2 = A0_2.created_at
    L6_2 = L4_2.start_at
    L7_2 = L5_2 or L7_2
    L7_2 = L6_2 or L7_2
    L7_2 = L5_2 and L6_2 and L5_2 < L6_2
    return L7_2
  end
  L5_2 = false
  return L5_2
end

L12_1.had_boss = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.guild_boss
  L2_2 = L1_2
  L1_2 = L1_2.update_network_state
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L1_2 = L1_2.guild_boss
  L2_2 = L1_2
  L1_2 = L1_2.is_online
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = L11_1.show
    L2_2 = {}
    L3_2 = TRSTR
    L3_2 = L3_2["network.error.offline"]
    L2_2.text = L3_2
    L1_2(L2_2)
    L1_2 = false
    return L1_2
  end
  L1_2 = true
  return L1_2
end

L12_1.check_online = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.guild_join_time
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.guild_boss
  L4_2 = L3_2
  L3_2 = L3_2.can_attack
  L5_2 = L2_2
  L7_2 = L1_2
  L6_2 = L1_2.server_time
  L6_2, L7_2 = L6_2(L7_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  if not L3_2 then
    L3_2 = L11_1.show
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2["guild_boss.you_are_not_in_current_game"]
    L4_2.text = L5_2
    L3_2(L4_2)
    L3_2 = false
    return L3_2
  end
  L3_2 = true
  return L3_2
end

L12_1.check_can_attack = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.guild_boss
  L2_2 = L1_2
  L1_2 = L1_2.wait_challenge_calciulate
  L3_2 = A0_2.save_data
  L3_2 = L3_2.action_id
  return L1_2(L2_2, L3_2)
end

L12_1.wait_challenge_calciulate = L13_1
return L12_1
