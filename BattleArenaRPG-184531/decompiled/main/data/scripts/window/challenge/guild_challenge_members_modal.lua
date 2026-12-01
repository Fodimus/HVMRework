local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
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
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.message_box"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.challenge.all_rewards_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.notification_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.guild.manage.guild_info_controller"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.challenge.guild_challenge_members_delegate"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "guild_challenge_members_modal"

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2
  L5_2 = L7_1
  L6_2 = A0_2
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.guild_controller = L5_2
  L5_2 = L9_1.baseclass
  L5_2 = L5_2._init
  L6_2 = A0_2
  L7_2 = A0_2.guild_controller
  L5_2(L6_2, L7_2)
  A0_2.layout = "ui/challenge/guild_members.layout"
  A0_2.task_icon = A2_2
  A0_2.challenge_def = A3_2
  A0_2.challenge_rewards = A4_2
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L5_1
  L2_2 = A0_2.root
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.all_rewards_popup = L1_2
  L1_2 = L6_1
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
  A0_2.item_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L9_1.on_show = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.guild_controller
  L1_2 = L1_2.guild
  if L1_2 then
    L1_2 = A0_2.participants
    if L1_2 then
      L1_2 = L8_1
      L2_2 = A0_2
      L3_2 = A0_2.guild_controller
      L4_2 = A0_2.participants
      L5_2 = A0_2.task_icon
      L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
      A0_2.members_delegate = L1_2
      L1_2 = A0_2.root
      L2_2 = L1_2
      L1_2 = L1_2.findWidget
      L3_2 = "member_list"
      L1_2 = L1_2(L2_2, L3_2)
      L2_2 = A0_2.members_delegate
      L1_2.delegate = L2_2
      L2_2 = A0_2
      L1_2 = A0_2.setup_user_panel
      L1_2(L2_2)
    end
  end
end

L9_1.update_data = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.guild_controller
  L1_2 = L1_2.guild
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
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
      L0_3 = A0_2.busy
      L1_3 = L0_3
      L0_3 = L0_3.show
      L0_3(L1_3)
      L0_3 = A0_2.guild_controller
      L0_3 = L0_3.guild_id
      if L0_3 then
        L1_3 = A0_2.root
        L2_3 = L1_3
        L1_3 = L1_3.findWidget
        L3_3 = "empty_message"
        L1_3 = L1_3(L2_3, L3_3)
        L1_3.visible = false
        L1_3 = L2_1.instance
        L1_3 = L1_3.guild
        L2_3 = L1_3
        L1_3 = L1_3.get_guild_info
        L3_3 = A0_2.guild_controller
        L3_3 = L3_3.guild_id
        L1_3 = L1_3(L2_3, L3_3)
        L2_3 = A0_2.guild_controller
        L2_3.guild = L1_3
        L2_3 = {}
        L2_3.cmd = "get_squad_challenge_participants"
        L3_3 = L2_1.instance
        L4_3 = L3_3
        L3_3 = L3_3.exec_server_command
        L5_3 = L2_3
        L3_3, L4_3 = L3_3(L4_3, L5_3)
        L5_3 = L4_3.challenge_participants
        if not L5_3 then
          L3_3 = nil
        end
        if not L3_3 then
          L5_3 = L4_1.show
          L6_3 = {}
          L7_3 = TRSTR
          L7_3 = L7_3.ERROR
          L6_3.title = L7_3
          L7_3 = TRSTR
          L7_3 = L7_3["top.load_error.player"]
          L6_3.text = L7_3
          L5_3(L6_3)
          L5_3 = log
          L5_3 = L5_3.info
          L6_3 = "not res in challange_paritcipant: "
          L7_3 = L0_1.tostringf
          L8_3 = L4_3
          L7_3, L8_3 = L7_3(L8_3)
          L5_3(L6_3, L7_3, L8_3)
        else
          L5_3 = L4_3.challenge_participants
          A0_2.participants = L5_3
        end
      else
        L1_3 = A0_2.root
        L2_3 = L1_3
        L1_3 = L1_3.findWidget
        L3_3 = "empty_message"
        L1_3 = L1_3(L2_3, L3_3)
        L1_3.visible = true
      end
      A0_2._loading_thread = nil
      L1_3 = A0_2.closed
      if not L1_3 then
        L1_3 = A0_2.busy
        L2_3 = L1_3
        L1_3 = L1_3.hide
        L1_3(L2_3)
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.update_data
        L1_3(L2_3)
      end
    end
    
    L1_2 = L1_2(L2_2)
    A0_2._loading_thread = L1_2
    L1_2 = A0_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.AddThread
    L3_2 = A0_2._loading_thread
    L1_2(L2_2, L3_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.update_data
    L1_2(L2_2)
  end
end

L9_1.fill_data = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.user_data
  L2_2 = L2_2.challenge_scores
  if not L2_2 then
    L2_2 = 0
  end
  if 0 < L2_2 then
    L4_2 = A1_2
    L3_2 = A1_2.findWidget
    L5_2 = "points"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L3_1.int_to_string
    L5_2 = L2_2
    L4_2 = L4_2(L5_2)
    L3_2.caption = L4_2
  else
    L4_2 = A1_2
    L3_2 = A1_2.findWidget
    L5_2 = "points"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.caption = "-"
  end
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "task_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.task_icon
  L3_2.image = L4_2
end

L9_1.setup_sp_params = L10_1
return L9_1
