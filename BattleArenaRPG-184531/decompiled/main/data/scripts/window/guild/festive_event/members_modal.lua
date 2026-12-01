local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.guild.guild_list_members_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L5_1.name = "guild_members_modal"
L6_1 = L0_1.class
L7_1 = require
L8_1 = "window.guild.festive_event.members_delegate"
L7_1, L8_1, L9_1 = L7_1(L8_1)
L6_1 = L6_1(L7_1, L8_1, L9_1)
L7_1 = {}
L7_1.halloween = "ui/guild/festive_event/halloween_memeber_item.layout"
L7_1.cyberd = "ui/guild/festive_event/memeber_item_common.layout"
L8_1 = {}
L8_1.halloween = "ui/guild/festive_event/halloween_members_window.layout"
L8_1.cyberd = "ui/guild/festive_event/members_window_common.layout"

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.festive_controller
  A0_2._controller = L2_2
  L2_2 = L3_1.festive_event
  L2_2 = L2_2.by_id
  L3_2 = A0_2._controller
  L3_2 = L3_2._season_id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.reskin
  A0_2.reskin = L3_2
  L3_2 = A0_2.reskin
  L3_2 = L8_1[L3_2]
  if not L3_2 then
    L3_2 = L8_1.cyberd
  end
  A0_2.layout = L3_2
  L3_2 = A0_2.reskin
  L3_2 = L7_1[L3_2]
  if not L3_2 then
    L3_2 = L7_1.cyberd
  end
  A0_2.cell_layout = L3_2
end

L5_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = TRSTR
  L3_2 = "action.festive_event_"
  L4_2 = A0_2.reskin
  L5_2 = ".title"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L2_2 = L2_2[L3_2]
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L5_1.on_show = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A1_2.multistate = 0
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "user_rating"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._controller
  L3_2 = L3_2.user_points
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.festive_event
  L5_2 = L4_2.participation_id
  L6_2 = A0_2._controller
  L6_2 = L6_2._season_id
  L5_2 = L5_2 == L6_2
  if not L5_2 then
    L6_2 = A0_2._controller
    L6_2 = L6_2._current_action
    if L6_2 then
      L6_2 = A0_2._controller
      L6_2 = L6_2._current_action
      L6_2 = L6_2.state
      L7_2 = L4_1.challenge_action_state
      L7_2 = L7_2.finished
      if L6_2 == L7_2 then
        L5_2 = 0 < L3_2
      end
    end
  end
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "rating_text"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = TRSTR
  L8_2 = "festive_event.members_rating_title."
  L9_2 = A0_2.reskin
  L8_2 = L8_2 .. L9_2
  L7_2 = L7_2[L8_2]
  L6_2.caption = L7_2
  if 0 < L3_2 and L5_2 then
    L2_2.caption = L3_2
    L6_2 = MyGUI
    L6_2 = L6_2.Align
    L6_2 = L6_2.parse
    L7_2 = "Left VCenter"
    L6_2 = L6_2(L7_2)
    L2_2.textAlign = L6_2
  else
    L2_2.caption = "-"
    L6_2 = MyGUI
    L6_2 = L6_2.Align
    L6_2 = L6_2.parse
    L7_2 = "Center"
    L6_2 = L6_2(L7_2)
    L2_2.textAlign = L6_2
  end
end

L5_1.setup_sp_params = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L6_1
  L2_2 = A0_2
  L3_2 = A0_2.guild_controller
  L4_2 = A0_2.cell_layout
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2.members_delegate = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "member_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.members_delegate
  L1_2.delegate = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.setup_user_panel
  L2_2(L3_2)
end

L5_1.update_data = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._controller
  L1_2 = L1_2.members_top
  if not L1_2 then
    L1_2 = A0_2._loading_top_thread
    if L1_2 then
      L1_2 = A0_2.thread
      L2_2 = L1_2
      L1_2 = L1_2.RemoveThread
      L3_2 = A0_2._loading_top_thread
      L1_2(L2_2, L3_2)
      A0_2._loading_top_thread = nil
      A0_2.members_delegate = nil
    end
    L1_2 = Sandbox
    L1_2 = L1_2.LuaThread
    
    function L2_2()
      local L0_3, L1_3
      L0_3 = A0_2.busy
      L1_3 = L0_3
      L0_3 = L0_3.show
      L0_3(L1_3)
      L0_3 = A0_2._controller
      L1_3 = L0_3
      L0_3 = L0_3.load_guild_members
      L0_3(L1_3)
      while true do
        L0_3 = A0_2._controller
        L0_3 = L0_3.members_top
        if L0_3 then
          L0_3 = A0_2._controller
          L0_3 = L0_3._load_guild_members
          if not L0_3 then
            break
          end
        end
        L0_3 = coroutine
        L0_3 = L0_3.yield
        L0_3()
      end
      L0_3 = A0_2.busy
      L1_3 = L0_3
      L0_3 = L0_3.hide
      L0_3(L1_3)
      A0_2._loading_top_thread = nil
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update_data
      L0_3(L1_3)
    end
    
    L1_2 = L1_2(L2_2)
    A0_2._loading_top_thread = L1_2
    L1_2 = A0_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.AddThread
    L3_2 = A0_2._loading_top_thread
    L1_2(L2_2, L3_2)
  end
  L1_2 = A0_2.guild_controller
  L2_2 = L1_2
  L1_2 = L1_2.has_memebers_data
  L3_2 = "main"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L1_2 = A0_2._loading_thread
    if L1_2 then
      L1_2 = A0_2.thread
      L2_2 = L1_2
      L1_2 = L1_2.RemoveThread
      L3_2 = A0_2._loading_thread
      L1_2(L2_2, L3_2)
      A0_2._loading_thread = nil
      A0_2.members_delegate = nil
    end
    L1_2 = Sandbox
    L1_2 = L1_2.LuaThread
    
    function L2_2()
      local L0_3, L1_3, L2_3, L3_3
      while true do
        L0_3 = A0_2._controller
        L0_3 = L0_3.members_top
        if L0_3 then
          L0_3 = A0_2._controller
          L0_3 = L0_3._load_guild_members
          if not L0_3 then
            break
          end
        end
        L0_3 = coroutine
        L0_3 = L0_3.yield
        L0_3()
      end
      L0_3 = A0_2.busy
      L1_3 = L0_3
      L0_3 = L0_3.show
      L0_3(L1_3)
      L0_3 = A0_2.guild_controller
      L1_3 = L0_3
      L0_3 = L0_3.sync_load_info_mode
      L2_3 = "main"
      L3_3 = true
      L0_3(L1_3, L2_3, L3_3)
      L0_3 = A0_2.busy
      L1_3 = L0_3
      L0_3 = L0_3.hide
      L0_3(L1_3)
      A0_2._loading_thread = nil
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update_data
      L0_3(L1_3)
    end
    
    L1_2 = L1_2(L2_2)
    A0_2._loading_thread = L1_2
    L1_2 = A0_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.AddThread
    L3_2 = A0_2._loading_thread
    L1_2(L2_2, L3_2)
  else
    L1_2 = A0_2._loading_top_thread
    if not L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.update_data
      L1_2(L2_2)
    end
  end
end

L5_1.fill_data = L9_1
return L5_1
