local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.guild.guild_list_members_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L3_1.name = "guild_chest_members_modal"
L4_1 = L0_1.class
L5_1 = require
L6_1 = "window.guild.manage.guild_chest_members_delegate"
L5_1, L6_1 = L5_1(L6_1)
L4_1 = L4_1(L5_1, L6_1)

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.layout = "ui/guild/chest_members_window.layout"
end

L3_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L3_1.on_show = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "user_rating"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.user_data
  L3_2 = L3_2.guild_chest_souls
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = A0_2.user_data
  L4_2 = L4_2.guild_chest_action_active
  if L4_2 then
    L4_2 = L2_1.instance
    L4_2 = L4_2.model
    L4_2 = L4_2.actions
    L4_2 = L4_2.guild_chest
    L3_2 = L4_2.souls
  end
  if 0 < L3_2 then
    L4_2 = A0_2.user_data
    L4_2 = L4_2.guild_chest_action_active
    if L4_2 then
      L4_2 = L0_1.format
      L5_2 = {}
      L6_2 = TRSTR
      L6_2 = L6_2["guild_chest.rating_format"]
      L5_2.souls = L3_2
      L5_2[1] = L6_2
      L4_2 = L4_2(L5_2)
      L2_2.caption = L4_2
      L4_2 = MyGUI
      L4_2 = L4_2.Align
      L4_2 = L4_2.parse
      L5_2 = "Left VCenter"
      L4_2 = L4_2(L5_2)
      L2_2.textAlign = L4_2
  end
  else
    L2_2.caption = "-"
    L4_2 = MyGUI
    L4_2 = L4_2.Align
    L4_2 = L4_2.parse
    L5_2 = "Center"
    L4_2 = L4_2(L5_2)
    L2_2.textAlign = L4_2
  end
end

L3_1.setup_sp_params = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1
  L2_2 = A0_2
  L3_2 = A0_2.guild_controller
  L1_2 = L1_2(L2_2, L3_2)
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

L3_1.update_data = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.guild_controller
  L2_2 = L1_2
  L1_2 = L1_2.has_memebers_data
  L3_2 = "souls"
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
      L0_3 = A0_2.busy
      L1_3 = L0_3
      L0_3 = L0_3.show
      L0_3(L1_3)
      L0_3 = A0_2.guild_controller
      L1_3 = L0_3
      L0_3 = L0_3.sync_load_info_mode
      L2_3 = "souls"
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
    L2_2 = A0_2
    L1_2 = A0_2.update_data
    L1_2(L2_2)
  end
end

L3_1.fill_data = L5_1
return L3_1
