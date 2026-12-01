local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.message_box"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "utils.time"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.pvp_arena"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.player_cell"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.busy_indicator"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.notification_popup"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = L1_1
L15_1 = L15_1(L16_1)
L15_1.name = "replays_modal"

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/arena/replays_window.layout"
end

L15_1._init = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = {}
  A0_2.replays = L1_2
  L1_2 = A0_2.busy
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
  L1_2 = {}
  L1_2.cmd = "load_replays"
  L2_2 = {}
  L2_2.mode = 0
  L1_2.params = L2_2
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = L5_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  L1_2.at = L2_2
  L2_2 = false
  L3_2 = {}
  L4_2 = L5_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.exec_server_command
  L6_2 = L1_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2.busy
  L7_2 = L6_2
  L6_2 = L6_2.hide
  L6_2(L7_2)
  if L4_2 and L5_2 then
    L6_2 = log
    L6_2 = L6_2.info
    L7_2 = "load_replays: "
    L8_2 = L0_1.tostringf
    L9_2 = L5_2
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L8_2(L9_2)
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
    L6_2 = A0_2.closed
    if L6_2 then
      return
    end
    L6_2 = ipairs
    L7_2 = L5_2.all_replays
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = ""
      L12_2 = ""
      L13_2 = 0
      L14_2 = 0
      L15_2 = L10_2.attacker_uid
      L16_2 = L5_1.instance
      L16_2 = L16_2.user_id
      if L15_2 == L16_2 then
        L11_2 = "defender_"
        L12_2 = "attacker_"
        L13_2 = 1
        L15_2 = L10_2.stars
        L14_2 = L15_2 or L14_2
        if not L15_2 then
          L14_2 = 0
        end
      else
        L15_2 = L10_2.defender_uid
        L16_2 = L5_1.instance
        L16_2 = L16_2.user_id
        if L15_2 == L16_2 then
          L11_2 = "attacker_"
          L12_2 = "defender_"
          L13_2 = 0
          L15_2 = L10_2.defender_stars
          L14_2 = L15_2 or L14_2
          if not L15_2 then
            L14_2 = 0
          end
        end
      end
      L15_2 = L10_2.result_code
      L16_2 = L4_1.battle_result_code
      L16_2 = L16_2.win
      L15_2 = L15_2 == L16_2
      L16_2 = L10_2.replay_owner
      if L16_2 then
        L16_2 = L10_2.replay_owner
        L17_2 = L5_1.instance
        L17_2 = L17_2.user_id
        if L16_2 ~= L17_2 then
          L16_2 = L10_2.result_code
          L17_2 = L4_1.battle_result_code
          L17_2 = L17_2.lose
          L15_2 = L16_2 == L17_2
        end
      end
      L16_2 = L10_2.result_code
      L17_2 = L4_1.battle_result_code
      L17_2 = L17_2.timeout
      L16_2 = L16_2 ~= L17_2
      L17_2 = {}
      L17_2.stars = L14_2
      L18_2 = 3 - L14_2
      L17_2.op_stars = L18_2
      L18_2 = L11_2
      L19_2 = "vip_level"
      L18_2 = L18_2 .. L19_2
      L18_2 = L10_2[L18_2]
      if not L18_2 then
        L18_2 = 0
      end
      L17_2.op_vip_level = L18_2
      L18_2 = L12_2
      L19_2 = "vip_level"
      L18_2 = L18_2 .. L19_2
      L18_2 = L10_2[L18_2]
      if not L18_2 then
        L18_2 = 0
      end
      L17_2.vip_level = L18_2
      L18_2 = L11_2
      L19_2 = "level"
      L18_2 = L18_2 .. L19_2
      L18_2 = L10_2[L18_2]
      if not L18_2 then
        L18_2 = 1
      end
      L17_2.op_level = L18_2
      L18_2 = L12_2
      L19_2 = "level"
      L18_2 = L18_2 .. L19_2
      L18_2 = L10_2[L18_2]
      if not L18_2 then
        L18_2 = 1
      end
      L17_2.level = L18_2
      L18_2 = L11_2
      L19_2 = "name"
      L18_2 = L18_2 .. L19_2
      L18_2 = L10_2[L18_2]
      if not L18_2 then
        L18_2 = TRSTR
        L18_2 = L18_2.default_user_name
      end
      L17_2.op_name = L18_2
      L18_2 = L12_2
      L19_2 = "name"
      L18_2 = L18_2 .. L19_2
      L18_2 = L10_2[L18_2]
      if not L18_2 then
        L18_2 = TRSTR
        L18_2 = L18_2.default_user_name
      end
      L17_2.name = L18_2
      L18_2 = L11_2
      L19_2 = "avatar"
      L18_2 = L18_2 .. L19_2
      L18_2 = L10_2[L18_2]
      L17_2.op_avatar = L18_2
      L18_2 = L12_2
      L19_2 = "avatar"
      L18_2 = L18_2 .. L19_2
      L18_2 = L10_2[L18_2]
      L17_2.avatar = L18_2
      L18_2 = L11_2
      L19_2 = "guild_name"
      L18_2 = L18_2 .. L19_2
      L18_2 = L10_2[L18_2]
      if not L18_2 then
        L18_2 = ""
      end
      L17_2.op_guild_name = L18_2
      L18_2 = L12_2
      L19_2 = "guild_name"
      L18_2 = L18_2 .. L19_2
      L18_2 = L10_2[L18_2]
      if not L18_2 then
        L18_2 = ""
      end
      L17_2.guild_name = L18_2
      L18_2 = L11_2
      L19_2 = "fame"
      L18_2 = L18_2 .. L19_2
      L18_2 = L10_2[L18_2]
      if not L18_2 then
        L18_2 = 0
      end
      L17_2.op_rating = L18_2
      L18_2 = L12_2
      L19_2 = "fame"
      L18_2 = L18_2 .. L19_2
      L18_2 = L10_2[L18_2]
      if not L18_2 then
        L18_2 = 0
      end
      L17_2.rating = L18_2
      L18_2 = L11_2
      L19_2 = "league"
      L18_2 = L18_2 .. L19_2
      L18_2 = L10_2[L18_2]
      if not L18_2 then
        L18_2 = 0
      end
      L17_2.op_league = L18_2
      L18_2 = L12_2
      L19_2 = "league"
      L18_2 = L18_2 .. L19_2
      L18_2 = L10_2[L18_2]
      if not L18_2 then
        L18_2 = 0
      end
      L17_2.league = L18_2
      L18_2 = L12_2
      L19_2 = "uid"
      L18_2 = L18_2 .. L19_2
      L18_2 = L10_2[L18_2]
      if not L18_2 then
        L18_2 = ""
      end
      L17_2.uid = L18_2
      L18_2 = L11_2
      L19_2 = "uid"
      L18_2 = L18_2 .. L19_2
      L18_2 = L10_2[L18_2]
      if not L18_2 then
        L18_2 = ""
      end
      L17_2.op_uid = L18_2
      L17_2.win = L15_2
      L18_2 = L10_2.id
      L17_2.id = L18_2
      L18_2 = L10_2.replay_day
      L17_2.replay_day = L18_2
      L18_2 = L10_1.timediff_tostring
      L19_2 = L1_2.at
      L20_2 = L10_2.battle_started_at
      L19_2 = L19_2 - L20_2
      L18_2 = L18_2(L19_2)
      L17_2.time = L18_2
      L17_2.attack_by_us = L13_2
      L18_2 = L10_2.replay_available
      L17_2.available = L18_2
      L17_2.battle_result = L16_2
      L18_2 = L10_2.battle_id
      L17_2.battle_id = L18_2
      L18_2 = L10_2.weak_bot
      if L18_2 then
        L18_2 = L10_2.weak_bot
        L18_2 = L18_2 == 1
      end
      L17_2.weak_bot = L18_2
      L18_2 = L10_2.clone_bot
      L17_2.clone_bot = L18_2
      L18_2 = L10_2.is_bot
      L17_2.with_bot = L18_2
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = A0_2.replays
      L20_2 = L17_2
      L18_2(L19_2, L20_2)
    end
  else
  end
  L7_2 = A0_2
  L6_2 = A0_2.fill_replays
  L6_2(L7_2)
end

L15_1.request_replays = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L13_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "busy"
  L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  A0_2.busy = L1_2
  L1_2 = L14_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.popup = L1_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.request_replays
    L0_3(L1_3)
  end
  
  L1_2(L2_2, L3_2)
  A0_2._time = 0
end

L15_1.on_show = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "empty_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = next
  L3_2 = A0_2.replays
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L1_2.visible = true
    return
  else
    L1_2.visible = false
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "replays_list"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L4_2 = A0_2.replays
  L3_2.replays = L4_2
  L3_2.window = A0_2
  
  function L4_2(A0_3)
    local L1_3
    L1_3 = A0_3.replays
    L1_3 = #L1_3
    return L1_3
  end
  
  L3_2.getItemsCount = L4_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.replays
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L3_2.getItemData = L4_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = "ui/arena/replay_cell.layout"
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    if not L2_3 then
      L3_3 = nil
      return L3_3
    end
    L3_3 = L2_3[1]
    L5_3 = L3_3
    L4_3 = L3_3.findWidget
    L6_3 = "details"
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = L9_1.setup_button_click
    L6_3 = L4_3
    
    function L7_3()
      local L0_4, L1_4, L2_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.on_details_click
      L2_4 = A1_3
      L0_4(L1_4, L2_4)
    end
    
    L5_3(L6_3, L7_3)
    L6_3 = L3_3
    L5_3 = L3_3.findWidget
    L7_3 = "share"
    L5_3 = L5_3(L6_3, L7_3)
    L4_3 = L5_3
    L5_3 = L9_1.setup_button_click
    L6_3 = L4_3
    
    function L7_3()
      local L0_4, L1_4, L2_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.on_share_click
      L2_4 = A1_3
      L0_4(L1_4, L2_4)
    end
    
    L5_3(L6_3, L7_3)
    return L3_3
  end
  
  L3_2.createWidget = L4_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = L2_2
    L3_3 = L2_3
    L2_3 = L2_3.getIndexByWidget
    L4_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = A0_3.window
    L3_3 = L3_3.replays
    L4_3 = L2_3 + 1
    L3_3 = L3_3[L4_3]
    if L3_3 then
      L4_3 = A0_3.window
      L5_3 = L4_3
      L4_3 = L4_3.on_details_click
      L6_3 = L3_3
      L4_3(L5_3, L6_3)
    end
  end
  
  L3_2.on_details_click = L4_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L2_3 = L2_2
    L3_3 = L2_3
    L2_3 = L2_3.getIndexByWidget
    L4_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = A0_3.window
    L3_3 = L3_3.replays
    L4_3 = L2_3 + 1
    L3_3 = L3_3[L4_3]
    if L3_3 then
      L4_3 = A0_3.window
      L5_3 = L4_3
      L4_3 = L4_3.on_share_click
      L6_3 = L3_3
      L8_3 = A1_3
      L7_3 = A1_3.findWidget
      L9_3 = "share"
      L7_3, L8_3, L9_3 = L7_3(L8_3, L9_3)
      L4_3(L5_3, L6_3, L7_3, L8_3, L9_3)
    end
  end
  
  L3_2.on_share_click = L4_2
  
  function L4_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3
    L4_3 = A3_3.update
    if L4_3 then
      L4_3 = L12_1.fill_player_cell
      L6_3 = A1_3
      L5_3 = A1_3.findWidget
      L7_3 = "user_icon"
      L5_3 = L5_3(L6_3, L7_3)
      L6_3 = {}
      L7_3 = A2_3.op_avatar
      L6_3.avatar = L7_3
      L7_3 = A2_3.op_level
      L6_3.level = L7_3
      L7_3 = A2_3.op_vip_level
      L6_3.vip_level = L7_3
      L7_3 = A2_3.op_uid
      L6_3.uid = L7_3
      L4_3(L5_3, L6_3)
      L4_3 = L9_1.get_name_or_banned_name
      L5_3 = A2_3.op_name
      L6_3 = false
      L4_3 = L4_3(L5_3, L6_3)
      L5_3 = L9_1.set_shrinked_name
      L7_3 = A1_3
      L6_3 = A1_3.findWidget
      L8_3 = "hero_name"
      L6_3 = L6_3(L7_3, L8_3)
      L7_3 = L4_3
      L5_3(L6_3, L7_3)
      L5_3 = L9_1.get_guild_name_or_banned_name
      L6_3 = A2_3.op_guild_name
      L7_3 = false
      L5_3 = L5_3(L6_3, L7_3)
      L6_3 = L12_1.setup_guild_name
      L8_3 = A1_3
      L7_3 = A1_3.findWidget
      L9_3 = "guild_name"
      L7_3 = L7_3(L8_3, L9_3)
      L8_3 = L5_3
      L6_3(L7_3, L8_3)
      L7_3 = A1_3
      L6_3 = A1_3.findWidget
      L8_3 = "time"
      L6_3 = L6_3(L7_3, L8_3)
      L7_3 = A2_3.time
      L8_3 = " "
      L9_3 = TRSTR
      L9_3 = L9_3["replays.ago"]
      L7_3 = L7_3 .. L8_3 .. L9_3
      L6_3.caption = L7_3
      L6_3 = A2_3.clone_bot
      if L6_3 then
        L6_3 = A2_3.clone_bot
        L6_3 = L6_3 ~= 0
      end
      L7_3 = A2_3.with_bot
      L7_3 = not L7_3
      L9_3 = A1_3
      L8_3 = A1_3.findWidget
      L10_3 = "offline_icon"
      L8_3 = L8_3(L9_3, L10_3)
      L9_3 = L6_3 or L9_3
      if not L6_3 then
        L9_3 = L7_3
      end
      L8_3.visible = L9_3
      if L7_3 then
        L9_3 = A1_3
        L8_3 = A1_3.findWidget
        L10_3 = "offline_icon"
        L8_3 = L8_3(L9_3, L10_3)
        L9_3 = images
        L9_3 = L9_3.icons
        L9_3 = L9_3.online
        L8_3.image = L9_3
      elseif L6_3 then
        L9_3 = A1_3
        L8_3 = A1_3.findWidget
        L10_3 = "offline_icon"
        L8_3 = L8_3(L9_3, L10_3)
        L9_3 = images
        L9_3 = L9_3.icons
        L9_3 = L9_3.offline
        L8_3.image = L9_3
      end
      L8_3 = L11_1.calc_rating_changes
      L9_3 = {}
      L10_3 = A2_3.rating
      L9_3.r = L10_3
      L10_3 = A2_3.op_rating
      L9_3.b = L10_3
      L10_3 = A2_3.league
      L9_3.league = L10_3
      L10_3 = A2_3.weak_bot
      L9_3.weak_bot = L10_3
      L8_3 = L8_3(L9_3)
      L9_3 = 0
      L10_3 = A2_3.battle_result
      if L10_3 then
        L10_3 = A2_3.win
        if L10_3 then
          L10_3 = L8_3.r
          L10_3 = L10_3.win
          L11_3 = L8_3.r
          L11_3 = L11_3.start
          L9_3 = L10_3 - L11_3
        else
          L10_3 = L8_3.r
          L10_3 = L10_3.lose
          L11_3 = L8_3.r
          L11_3 = L11_3.start
          L9_3 = L10_3 - L11_3
        end
        L10_3 = A2_3.rating
        L10_3 = L10_3 + L9_3
        if 0 <= L9_3 then
          L12_3 = A1_3
          L11_3 = A1_3.findWidget
          L13_3 = "rating"
          L11_3 = L11_3(L12_3, L13_3)
          L12_3 = TRSTR
          L12_3 = L12_3["replays.rating"]
          L13_3 = "#ffffff "
          L14_3 = L8_1.int_to_string
          L15_3 = L10_3
          L14_3 = L14_3(L15_3)
          L15_3 = "#34dd4d +"
          L16_3 = L8_1.int_to_string
          L17_3 = L9_3
          L16_3 = L16_3(L17_3)
          L17_3 = "#FFFFFF"
          L18_3 = TRSTR
          L18_3 = L18_3.icon_sword
          L12_3 = L12_3 .. L13_3 .. L14_3 .. L15_3 .. L16_3 .. L17_3 .. L18_3
          L11_3.caption = L12_3
        else
          L12_3 = A1_3
          L11_3 = A1_3.findWidget
          L13_3 = "rating"
          L11_3 = L11_3(L12_3, L13_3)
          L12_3 = TRSTR
          L12_3 = L12_3["replays.rating"]
          L13_3 = "#ffffff "
          L14_3 = L8_1.int_to_string
          L15_3 = L10_3
          L14_3 = L14_3(L15_3)
          L15_3 = "#fa4039 "
          L16_3 = L8_1.int_to_string
          L17_3 = L9_3
          L16_3 = L16_3(L17_3)
          L17_3 = "#FFFFFF"
          L18_3 = TRSTR
          L18_3 = L18_3.icon_sword
          L12_3 = L12_3 .. L13_3 .. L14_3 .. L15_3 .. L16_3 .. L17_3 .. L18_3
          L11_3.caption = L12_3
        end
      else
        L11_3 = A1_3
        L10_3 = A1_3.findWidget
        L12_3 = "rating"
        L10_3 = L10_3(L11_3, L12_3)
        L11_3 = TRSTR
        L11_3 = L11_3["replays.rating"]
        L12_3 = "#ffffff "
        L13_3 = L8_1.int_to_string
        L14_3 = A2_3.rating
        L13_3 = L13_3(L14_3)
        L14_3 = "#FFFFFF"
        L15_3 = TRSTR
        L15_3 = L15_3.icon_sword
        L11_3 = L11_3 .. L12_3 .. L13_3 .. L14_3 .. L15_3
        L10_3.caption = L11_3
      end
      L11_3 = A1_3
      L10_3 = A1_3.findWidget
      L12_3 = "win_lose"
      L10_3 = L10_3(L11_3, L12_3)
      L11_3 = A2_3.battle_result
      if L11_3 then
        L11_3 = A2_3.win
      end
      L10_3.enabled = L11_3
      L11_3 = 1
      L12_3 = 3
      L13_3 = 1
      for L14_3 = L11_3, L12_3, L13_3 do
        L16_3 = A1_3
        L15_3 = A1_3.findWidget
        L17_3 = "star_"
        L18_3 = L14_3
        L17_3 = L17_3 .. L18_3
        L15_3 = L15_3(L16_3, L17_3)
        L16_3 = A2_3.battle_result
        if L16_3 then
          L16_3 = A2_3.win
        end
        L15_3.visible = L16_3
      end
      L11_3 = 1
      L12_3 = A2_3.stars
      L13_3 = 1
      for L14_3 = L11_3, L12_3, L13_3 do
        L16_3 = A1_3
        L15_3 = A1_3.findWidget
        L17_3 = "star_"
        L18_3 = L14_3
        L17_3 = L17_3 .. L18_3
        L15_3 = L15_3(L16_3, L17_3)
        L15_3.enabled = true
      end
      L11_3 = A2_3.stars
      L11_3 = L11_3 + 1
      L12_3 = 3
      L13_3 = 1
      for L14_3 = L11_3, L12_3, L13_3 do
        L16_3 = A1_3
        L15_3 = A1_3.findWidget
        L17_3 = "star_"
        L18_3 = L14_3
        L17_3 = L17_3 .. L18_3
        L15_3 = L15_3(L16_3, L17_3)
        L15_3.enabled = false
      end
      L11_3 = A2_3.battle_result
      if L11_3 then
        L11_3 = A2_3.win
        if L11_3 then
          L11_3 = "#ffe21d"
          L12_3 = TRSTR
          L12_3 = L12_3.YOU_WIN
          L11_3 = L11_3 .. L12_3
          L10_3.caption = L11_3
        else
          L11_3 = "#BBBBBB"
          L12_3 = TRSTR
          L12_3 = L12_3.YOU_LOSE
          L11_3 = L11_3 .. L12_3
          L10_3.caption = L11_3
        end
      else
        L11_3 = "#29FF4D"
        L12_3 = TRSTR
        L12_3 = L12_3.DRAW
        L11_3 = L11_3 .. L12_3
        L10_3.caption = L11_3
      end
      L12_3 = A1_3
      L11_3 = A1_3.findWidget
      L13_3 = "details"
      L11_3 = L11_3(L12_3, L13_3)
      L12_3 = A2_3.available
      L11_3.enabled = L12_3
      L12_3 = A1_3
      L11_3 = A1_3.findWidget
      L13_3 = "share"
      L11_3 = L11_3(L12_3, L13_3)
      L12_3 = A2_3.available
      if L12_3 then
        L12_3 = A2_3.battle_id
      end
      L11_3.enabled = L12_3
      L12_3 = A1_3
      L11_3 = A1_3.findWidget
      L13_3 = "share"
      L11_3 = L11_3(L12_3, L13_3)
      L12_3 = A0_3.window
      L12_3 = L12_3.share_disabled
      L12_3 = L12_3()
      L12_3 = not L12_3
      L11_3.stateSelected = L12_3
    end
  end
  
  L3_2.updateWidget = L4_2
  
  function L4_2(A0_3, A1_3, A2_3)
  end
  
  L3_2.onItemClick = L4_2
  L2_2.delegate = L3_2
end

L15_1.fill_replays = L16_1

function L16_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
  L0_2 = L5_1.instance
  L1_2 = L0_2.guild
  L2_2 = L1_2
  L1_2 = L1_2.is_joined
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = "noguild"
    return L1_2
  end
  L2_2 = L0_2
  L1_2 = L0_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L0_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L3_2 = L2_2
  L2_2 = L2_2.can_share_replay
  L4_2 = L1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L4_2 = "cooldown"
    L5_2 = L3_2
    return L4_2, L5_2
  end
  L4_2 = nil
  return L4_2
end

L15_1.share_disabled = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = false
  L3_2 = L7_1.show
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2.LOADING
  L4_2.text = L5_2
  
  function L5_2()
    local L0_3, L1_3
    L0_3 = log
    L0_3 = L0_3.debug
    L1_3 = "cancel"
    L0_3(L1_3)
    L0_3 = true
    L2_2 = L0_3
  end
  
  L4_2.on_cancel = L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L4_2.cmd = "get_replay"
  L5_2 = {}
  L6_2 = A0_2.replay_day
  L5_2.replay_day = L6_2
  L6_2 = A0_2.id
  L5_2.replay_id = L6_2
  L6_2 = A0_2.attack_by_us
  L5_2.mode = L6_2
  L4_2.params = L5_2
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = L5_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.server_time
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L6_2(L7_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L4_2.at = L5_2
  L5_2 = false
  L6_2 = {}
  L7_2 = L5_1.instance
  L8_2 = L7_2
  L7_2 = L7_2.exec_server_command
  L9_2 = L4_2
  L7_2, L8_2 = L7_2(L8_2, L9_2)
  if L7_2 and L8_2 then
    L10_2 = L3_2
    L9_2 = L3_2.close
    L9_2(L10_2)
    L9_2 = log
    L9_2 = L9_2.info
    L10_2 = "get_replay:"
    L11_2 = L0_1.tostringf
    L12_2 = L8_2
    L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2)
    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    if L2_2 then
      return
    end
    L9_2 = json
    L9_2 = L9_2.decode
    L10_2 = L8_2.battle_log
    L9_2 = L9_2(L10_2)
    if L9_2 then
      L10_2 = _G
      L10_2 = L10_2.log
      L10_2 = L10_2.debug
      L11_2 = "replay log"
      L12_2 = L0_1.tostringf
      L13_2 = L9_2
      L12_2, L13_2, L14_2 = L12_2(L13_2)
      L10_2(L11_2, L12_2, L13_2, L14_2)
      L10_2 = {}
      L11_2 = A0_2.type
      if not L11_2 then
        L11_2 = "pvp_arena"
      end
      L10_2.type = L11_2
      L10_2.log = L9_2
      L11_2 = L9_2.heroes
      L10_2.heroes = L11_2
      L11_2 = L9_2.enemies
      L10_2.enemies = L11_2
      L10_2.my_log = true
      L11_2 = L9_2.weak_bot
      L10_2.weak_bot = L11_2
      L11_2 = L8_2.replay_owner
      if L11_2 then
        L11_2 = L8_2.replay_owner
        L12_2 = A0_2.uid
        L11_2 = L11_2 == L12_2
        L10_2.my_log = L11_2
      end
      L11_2 = L10_2.my_log
      if not L11_2 then
        L11_2 = L9_2.enemies
        L10_2.heroes = L11_2
        L11_2 = L9_2.heroes
        L10_2.enemies = L11_2
      end
      L11_2 = {}
      L12_2 = A0_2.name
      L11_2.name = L12_2
      L12_2 = A0_2.level
      L11_2.level = L12_2
      L12_2 = A0_2.rating
      L11_2.rating = L12_2
      L12_2 = A0_2.league
      L11_2.league = L12_2
      L12_2 = A0_2.stars
      if not L12_2 then
        L12_2 = L9_2.player_stars
      end
      L11_2.stars = L12_2
      L12_2 = A0_2.vip_level
      L11_2.vip_level = L12_2
      L12_2 = A0_2.guild_name
      L11_2.guild_name = L12_2
      L12_2 = A0_2.avatar
      L11_2.avatar = L12_2
      L12_2 = A0_2.uid
      L11_2.uid = L12_2
      L10_2.hero_info = L11_2
      L11_2 = {}
      L12_2 = A0_2.op_name
      L11_2.name = L12_2
      L12_2 = A0_2.op_level
      L11_2.level = L12_2
      L12_2 = A0_2.op_rating
      L11_2.rating = L12_2
      L12_2 = A0_2.op_league
      L11_2.league = L12_2
      L12_2 = A0_2.op_stars
      if not L12_2 then
        L12_2 = L9_2.enemy_stars
      end
      L11_2.stars = L12_2
      L12_2 = A0_2.op_vip_level
      L11_2.vip_level = L12_2
      L12_2 = A0_2.op_guild_name
      L11_2.guild_name = L12_2
      L12_2 = A0_2.op_avatar
      L11_2.avatar = L12_2
      L12_2 = A0_2.op_uid
      L11_2.uid = L12_2
      L10_2.enemy_info = L11_2
      L11_2 = L10_2.hero_info
      L12_2 = L10_2.hero_info
      L12_2 = L12_2.rating
      L11_2.start_rating = L12_2
      L11_2 = L10_2.enemy_info
      L12_2 = L10_2.enemy_info
      L12_2 = L12_2.rating
      L11_2.start_rating = L12_2
      L11_2 = L10_2.hero_info
      L11_2 = L11_2.rating
      if L11_2 then
        L11_2 = L10_2.enemy_info
        L11_2 = L11_2.rating
        if L11_2 then
          L11_2 = L11_1.calc_rating_changes
          L12_2 = {}
          L13_2 = L10_2.hero_info
          L13_2 = L13_2.rating
          L12_2.r = L13_2
          L13_2 = L10_2.enemy_info
          L13_2 = L13_2.rating
          L12_2.b = L13_2
          L13_2 = L10_2.hero_info
          L13_2 = L13_2.league
          L12_2.league = L13_2
          L13_2 = L10_2.weak_bot
          L12_2.weak_bot = L13_2
          L11_2 = L11_2(L12_2)
          L12_2 = A0_2.win
          if L12_2 then
            L12_2 = L10_2.hero_info
            L13_2 = L11_2.r
            L13_2 = L13_2.win
            L12_2.rating = L13_2
            L12_2 = L10_2.enemy_info
            L13_2 = L11_2.b
            L13_2 = L13_2.lose
            L12_2.rating = L13_2
          else
            L12_2 = L10_2.hero_info
            L13_2 = L11_2.r
            L13_2 = L13_2.lose
            L12_2.rating = L13_2
            L12_2 = L10_2.enemy_info
            L13_2 = L11_2.b
            L13_2 = L13_2.win
            L12_2.rating = L13_2
          end
        end
      end
      L11_2 = _G
      L11_2 = L11_2.log
      L11_2 = L11_2.debug
      L12_2 = "replay data:"
      L13_2 = L0_1.tostringf
      L14_2 = L10_2
      L13_2, L14_2 = L13_2(L14_2)
      L11_2(L12_2, L13_2, L14_2)
      L11_2 = A1_2
      L12_2 = L10_2
      L11_2(L12_2)
      return
    end
  end
  L10_2 = L3_2
  L9_2 = L3_2.close
  L9_2(L10_2)
  L9_2 = L6_1.show
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2.ERROR
  L10_2.caption = L11_2
  L11_2 = TRSTR
  L11_2 = L11_2["pvp_arena.raplay.failed"]
  L10_2.text = L11_2
  L9_2(L10_2)
end

L15_1.request_replay_data = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L15_1.request_replay_data
  L2_2 = A0_2
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = require
    L2_3 = "window.fight_stat.fight_stat_controller"
    L1_3 = L1_3(L2_3)
    L2_3 = L1_3.show_stat_wnd
    L3_3 = A0_3
    L2_3(L3_3)
  end
  
  L1_2(L2_2, L3_2)
end

L15_1.request_and_show_replay = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L15_1.request_replay_data
  L2_2 = A0_2
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L1_3 = require
    L2_3 = "ui.scene_manager"
    L1_3 = L1_3(L2_3)
    L3_3 = L1_3
    L2_3 = L1_3.present
    L4_3 = "ReplayBattle"
    L5_3 = {}
    L6_3 = A0_3.type
    L5_3.type = L6_3
    L6_3 = A0_3.log
    L5_3.log = L6_3
    L6_3 = A0_3.hero_info
    L5_3.player = L6_3
    L6_3 = A0_3.enemy_info
    L5_3.opponent = L6_3
    L6_3 = A0_3.my_log
    L5_3.my_log = L6_3
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L1_2(L2_2, L3_2)
end

L15_1.request_and_show_replay_battle = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A0_2.request_and_show_replay
    L1_3 = A1_2
    L0_3(L1_3)
  end
  
  L2_2(L3_2, L4_2)
end

L15_1.on_details_click = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 + A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if L2_2 < 1 then
    return
  end
  L2_2 = A0_2._time
  L2_2 = L2_2 - 1
  A0_2._time = L2_2
  L2_2 = L15_1.share_disabled
  L2_2, L3_2 = L2_2()
  if L2_2 == "cooldown" then
    L4_2 = A0_2.popup
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "descr"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["replays.share.cooldown"]
    L8_2 = L10_1.timediff_tostring
    L9_2 = L3_2
    L10_2 = true
    L8_2 = L8_2(L9_2, L10_2)
    L6_2.time = L8_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
    A0_2._redraw = true
    return
  elseif not L2_2 then
    L4_2 = A0_2.popup
    L5_2 = L4_2
    L4_2 = L4_2.hide
    L4_2(L5_2)
  end
  L4_2 = A0_2._redraw
  if L4_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "replays_list"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2
    L4_2 = L4_2.redrawAllItems
    L4_2(L5_2)
    A0_2._redraw = false
  end
end

L15_1.update = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L15_1.on_close = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L15_1.share_disabled
  L3_2, L4_2 = L3_2()
  if L3_2 then
    L5_2 = A0_2.popup
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "descr"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L9_2 = "replays.share."
    L10_2 = L3_2
    L9_2 = L9_2 .. L10_2
    L8_2 = L8_2[L9_2]
    L9_2 = L4_2 or L9_2
    if L4_2 then
      L9_2 = L10_1.timediff_tostring
      L10_2 = L4_2
      L11_2 = true
      L9_2 = L9_2(L10_2, L11_2)
    end
    L7_2.time = L9_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L5_2.caption = L6_2
    L5_2 = A0_2.popup
    L6_2 = L5_2
    L5_2 = L5_2.show_on_widget
    L7_2 = A2_2
    L5_2(L6_2, L7_2)
  else
    L5_2 = require
    L6_2 = "window.pvp_arena.share_replay_modal"
    L5_2 = L5_2(L6_2)
    L6_2 = {}
    L7_2 = A1_2.battle_id
    L6_2.battle_id = L7_2
    L5_2 = L5_2(L6_2)
    L7_2 = L5_2
    L6_2 = L5_2.show
    L6_2(L7_2)
    L6_2 = A0_2.thread
    L7_2 = L6_2
    L6_2 = L6_2.AddThread
    
    function L8_2()
      local L0_3, L1_3, L2_3
      L0_3 = L5_2
      L1_3 = L0_3
      L0_3 = L0_3.wait_close
      L0_3(L1_3)
      L0_3 = L5_2.accepted
      if L0_3 then
        L0_3 = A0_2.popup
        L1_3 = L0_3
        L0_3 = L0_3.findWidget
        L2_3 = "descr"
        L0_3 = L0_3(L1_3, L2_3)
        L1_3 = TRSTR
        L1_3 = L1_3["replays.share.sended"]
        L0_3.caption = L1_3
        L0_3 = A0_2.popup
        L1_3 = L0_3
        L0_3 = L0_3.show_on_widget
        L2_3 = A2_2
        L0_3(L1_3, L2_3)
        L0_3 = A0_2.root
        L1_3 = L0_3
        L0_3 = L0_3.findWidget
        L2_3 = "replays_list"
        L0_3 = L0_3(L1_3, L2_3)
        L1_3 = L0_3
        L0_3 = L0_3.redrawAllItems
        L0_3(L1_3)
        A0_2._time = -5
      end
    end
    
    L6_2(L7_2, L8_2)
  end
end

L15_1.on_share_click = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L15_1.on_window_back_pressed = L16_1
return L15_1
