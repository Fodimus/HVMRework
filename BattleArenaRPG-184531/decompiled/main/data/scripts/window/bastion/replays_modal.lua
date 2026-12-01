local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.busy_indicator"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.player_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.message_box"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.modal_base"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L7_1
L8_1 = L8_1(L9_1)
L8_1.name = "bastion_replays_modal"
L9_1 = {}
L9_1.attacker = ""
L9_1.defender = "op_"
L10_1 = L0_1.class
L10_1 = L10_1()
L10_1.widgetType = 1
L10_1.size = 63

function L11_1(A0_2, A1_2, A2_2)
  A0_2.window = A2_2
  A0_2.data = A1_2
end

L10_1._init = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2
  L2_2 = A1_2.destroyAllChilds
  L2_2(L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/bastion/replay_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = L2_2[1]
  return L3_2
end

L10_1.createWidget = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  if A3_2 then
    L4_2 = A0_2.data
    L4_2 = L4_2.result_code
    L5_2 = L3_1.battle_result_code
    L5_2 = L5_2.win
    L4_2 = L4_2 == L5_2
    L5_2 = "attacker"
    L6_2 = "defender"
    L8_2 = A0_2
    L7_2 = A0_2.setup_user
    L9_2 = A1_2
    L10_2 = L5_2
    L11_2 = L4_2
    L7_2(L8_2, L9_2, L10_2, L11_2)
    L8_2 = A0_2
    L7_2 = A0_2.setup_user
    L9_2 = A1_2
    L10_2 = L6_2
    L11_2 = not L4_2
    L7_2(L8_2, L9_2, L10_2, L11_2)
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "results"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A0_2.data
    L8_2 = L8_2.wins
    L9_2 = " : "
    L10_2 = A0_2.data
    L10_2 = L10_2.losses
    L8_2 = L8_2 .. L9_2 .. L10_2
    L7_2.caption = L8_2
    L7_2 = L1_1.instance
    L8_2 = L9_1[L5_2]
    L10_2 = A1_2
    L9_2 = A1_2.findWidget
    L11_2 = "active_frame"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = A0_2.data
    L11_2 = L8_2
    L12_2 = "uid"
    L11_2 = L11_2 .. L12_2
    L10_2 = L10_2[L11_2]
    L11_2 = L7_2.user_id
    L10_2 = L10_2 == L11_2
    L9_2.visible = L10_2
  end
end

L10_1.updateWidget = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  if A1_2 then
    L4_2 = A0_2.data
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L9_1[A2_2]
    L7_2 = L4_1.fill_player_cell
    L8_2 = L5_2
    L9_2 = {}
    L10_2 = L6_2
    L11_2 = "avatar"
    L10_2 = L10_2 .. L11_2
    L10_2 = L4_2[L10_2]
    L9_2.avatar = L10_2
    L10_2 = L6_2
    L11_2 = "level"
    L10_2 = L10_2 .. L11_2
    L10_2 = L4_2[L10_2]
    L9_2.level = L10_2
    L10_2 = L6_2
    L11_2 = "vip_level"
    L10_2 = L10_2 .. L11_2
    L10_2 = L4_2[L10_2]
    L9_2.vip_level = L10_2
    L10_2 = L6_2
    L11_2 = "uid"
    L10_2 = L10_2 .. L11_2
    L10_2 = L4_2[L10_2]
    L9_2.uid = L10_2
    L7_2(L8_2, L9_2)
    L7_2 = L1_1.instance
    L8_2 = L6_2
    L9_2 = "uid"
    L8_2 = L8_2 .. L9_2
    L8_2 = L4_2[L8_2]
    L9_2 = L7_2.user_id
    if L8_2 == L9_2 then
      L8_2 = "#0fe7ff"
      if L8_2 then
        goto lbl_44
      end
    end
    L8_2 = "#ffffff"
    ::lbl_44::
    L10_2 = L5_2
    L9_2 = L5_2.findSkinWidget
    L11_2 = "user_name"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L8_2
    L11_2 = L6_2
    L12_2 = "name"
    L11_2 = L11_2 .. L12_2
    L11_2 = L4_2[L11_2]
    L10_2 = L10_2 .. L11_2
    L9_2.caption = L10_2
    L9_2 = L4_2.diff_scores
    if not L9_2 then
      L9_2 = 0
    end
    L10_2 = A2_2 ~= "defender" and 0 < L9_2
    L11_2 = L6_2
    L12_2 = "scores"
    L11_2 = L11_2 .. L12_2
    L11_2 = L4_2[L11_2]
    L12_2 = " "
    L13_2 = L11_2
    L12_2 = L12_2 .. L13_2
    L13_2 = "#ffe21d"
    L14_2 = TRSTR
    L14_2 = L14_2.YOU_WIN
    L13_2 = L13_2 .. L14_2
    if L10_2 then
      L14_2 = " "
      L15_2 = L11_2
      L16_2 = "#91ff1c + "
      L17_2 = L4_2.diff_scores
      L18_2 = "#ffffff"
      L12_2 = L14_2 .. L15_2 .. L16_2 .. L17_2 .. L18_2
    end
    if not A3_2 then
      L14_2 = "#BBBBBB"
      L15_2 = TRSTR
      L15_2 = L15_2.YOU_LOSE
      L13_2 = L14_2 .. L15_2
    end
    L15_2 = L5_2
    L14_2 = L5_2.findSkinWidget
    L16_2 = "win_lose"
    L14_2 = L14_2(L15_2, L16_2)
    L14_2.caption = L13_2
    L15_2 = L5_2
    L14_2 = L5_2.findSkinWidget
    L16_2 = "rating"
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = L0_1.format
    L16_2 = {}
    L17_2 = TRSTR
    L17_2 = L17_2["bastion.repeats.battle_scores"]
    L16_2.scores = L12_2
    L16_2[1] = L17_2
    L15_2 = L15_2(L16_2)
    L14_2.caption = L15_2
  end
end

L10_1.setup_user = L11_1
L11_1 = L0_1.class
L11_1 = L11_1()
L11_1.widgetType = 2
L11_1.size = 24

function L12_1(A0_2, A1_2)
  A0_2.phase_num = A1_2
end

L11_1._init = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2
  L2_2 = A1_2.createWidget
  L4_2 = "TextBox"
  L5_2 = "nx_label_h2"
  L6_2 = MyGUI
  L6_2 = L6_2.IntCoord
  L7_2 = 6
  L8_2 = 0
  L9_2 = A1_2.size
  L9_2 = L9_2.width
  L9_2 = L9_2 - 6
  L10_2 = A1_2.size
  L10_2 = L10_2.height
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = MyGUI
  L7_2 = L7_2.Align
  L7_2 = L7_2.parse
  L8_2 = "Center"
  L7_2 = L7_2(L8_2)
  L8_2 = "text"
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = MyGUI
  L3_2 = L3_2.Align
  L3_2 = L3_2.parse
  L4_2 = "Left VCenter"
  L3_2 = L3_2(L4_2)
  L2_2.textAlign = L3_2
  return L2_2
end

L11_1.createWidget = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "text"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["tournament.repeats.phase_num"]
  L8_2 = A0_2.phase_num
  L6_2.phase = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
end

L11_1.updateWidget = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "bastion"
  L1_2(L2_2, L3_2)
  A0_2.layout = "ui/bastion/replays_modal.layout"
  L1_2 = {}
  A0_2.replays_item = L1_2
end

L8_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "busy"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2.busy = L1_2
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
end

L8_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  A0_2.replays = L1_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.bastion
  L3_2 = L1_2
  L2_2 = L1_2.get_active_id
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = L5_1.show
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2.ERROR
    L4_2.caption = L5_2
    L5_2 = TRSTR
    L5_2 = L5_2["bastion.all_repeats.error_finished"]
    L4_2.text = L5_2
    L3_2(L4_2)
    return
  end
  L3_2 = A0_2.busy
  L4_2 = L3_2
  L3_2 = L3_2.show
  L3_2(L4_2)
  L3_2 = {}
  L3_2.cmd = "bastion_get_battles"
  L4_2 = {}
  L4_2.bastion_id = L2_2
  L3_2.params = L4_2
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = L1_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L3_2.at = L4_2
  L4_2 = L1_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.exec_server_command
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2.busy
  L7_2 = L6_2
  L6_2 = L6_2.hide
  L6_2(L7_2)
  if L4_2 and L5_2 then
    L6_2 = L5_2.bastion_battles
    if L6_2 then
      L6_2 = log
      L6_2 = L6_2.info
      L7_2 = "[bastion] load_replays: "
      L8_2 = L0_1.tostringf
      L9_2 = L5_2
      L8_2, L9_2 = L8_2(L9_2)
      L6_2(L7_2, L8_2, L9_2)
      L6_2 = A0_2.closed
      if L6_2 then
        return
      end
      L7_2 = A0_2
      L6_2 = A0_2.parse_replays
      L8_2 = L5_2.bastion_battles
      L6_2(L7_2, L8_2)
  end
  else
    L6_2 = L5_1.show
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2.ERROR
    L7_2.caption = L8_2
    L8_2 = TRSTR
    L8_2 = L8_2["tournament.all_repeats.failed"]
    L7_2.text = L8_2
    L6_2(L7_2)
    return
  end
  L7_2 = A0_2
  L6_2 = A0_2.fill_replays_data
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.fill_replays
  L6_2(L7_2)
end

L8_1.request_replays = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = ipairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = {}
    L8_2 = L6_2.attacker_avatar
    L7_2.avatar = L8_2
    L8_2 = L6_2.attacker_squad_name
    if not L8_2 then
      L8_2 = ""
    end
    L7_2.guild_name = L8_2
    L8_2 = L6_2.attacker_level
    if not L8_2 then
      L8_2 = 1
    end
    L7_2.level = L8_2
    L8_2 = L6_2.attacker_name
    if not L8_2 then
      L8_2 = ""
    end
    L7_2.name = L8_2
    L8_2 = L6_2.attacker_squad_badge
    L7_2.squad_badge = L8_2
    L8_2 = L6_2.attacker_squad_id
    L7_2.squad_id = L8_2
    L8_2 = L6_2.attacker_uid
    L7_2.uid = L8_2
    L8_2 = L6_2.attacker_vip_level
    if not L8_2 then
      L8_2 = 0
    end
    L7_2.vip_level = L8_2
    L8_2 = L6_2.attacker_scores_before
    if not L8_2 then
      L8_2 = 0
    end
    L7_2.scores = L8_2
    L8_2 = L6_2.defender_squad_name
    if not L8_2 then
      L8_2 = ""
    end
    L7_2.op_guild_name = L8_2
    L8_2 = L6_2.defender_avatar
    L7_2.op_avatar = L8_2
    L8_2 = L6_2.defender_level
    if not L8_2 then
      L8_2 = 1
    end
    L7_2.op_level = L8_2
    L8_2 = L6_2.defender_name
    if not L8_2 then
      L8_2 = ""
    end
    L7_2.op_name = L8_2
    L8_2 = L6_2.defender_squad_badge
    L7_2.op_squad_badge = L8_2
    L8_2 = L6_2.defender_squad_id
    L7_2.op_squad_id = L8_2
    L8_2 = L6_2.defender_uid
    L7_2.op_uid = L8_2
    L8_2 = L6_2.defender_vip_level
    if not L8_2 then
      L8_2 = 0
    end
    L7_2.op_vip_level = L8_2
    L8_2 = L6_2.defender_scores_before
    if not L8_2 then
      L8_2 = 0
    end
    L7_2.op_scores = L8_2
    L8_2 = L3_1.battle_result_code
    L8_2 = L8_2.lose
    L7_2.result_code = L8_2
    L8_2 = L6_2.phase_num
    if not L8_2 then
      L8_2 = 1
    end
    L7_2.phase_num = L8_2
    L8_2 = L6_2.scores
    if not L8_2 then
      L8_2 = 0
    end
    L7_2.diff_scores = L8_2
    L7_2.available = true
    L8_2 = L6_2.losses
    if not L8_2 then
      L8_2 = 0
    end
    L7_2.losses = L8_2
    L8_2 = L6_2.wins
    if not L8_2 then
      L8_2 = 0
    end
    L7_2.wins = L8_2
    L7_2.type = "bastion"
    L8_2 = L7_2.wins
    L9_2 = L6_2.losses
    if L8_2 > L9_2 then
      L8_2 = L3_1.battle_result_code
      L8_2 = L8_2.win
      L7_2.result_code = L8_2
    end
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2.replays
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = A0_2.replays
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.phase_num
    L3_3 = A1_3.phase_num
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L2_2(L3_2, L4_2)
end

L8_1.parse_replays = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  A0_2.replays_item = L1_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.bastion
  L3_2 = L1_2
  L2_2 = L1_2.get_active_phase
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L4_2 = L1_2
    L3_2 = L1_2.is_completed
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L4_2 = L1_2
      L3_2 = L1_2.wait_completed
      L3_2 = L3_2(L4_2)
      if not L3_2 then
        goto lbl_19
      end
    end
    L3_2 = L6_1.bastion_settings
    L2_2 = L3_2.phases
  end
  ::lbl_19::
  if not L2_2 then
    return
  end
  L3_2 = L11_1
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A0_2.replays_item
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = ipairs
  L5_2 = A0_2.replays
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.phase_num
    if L9_2 == L2_2 then
      L9_2 = L10_1
      L10_2 = L8_2
      L11_2 = A0_2
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A0_2.replays_item
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    else
      while true do
        L9_2 = L8_2.phase_num
        if L9_2 == L2_2 then
          break
        end
        L2_2 = L2_2 - 1
        L9_2 = L11_1
        L10_2 = L2_2
        L9_2 = L9_2(L10_2)
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = A0_2.replays_item
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      end
      L9_2 = L10_1
      L10_2 = L8_2
      L11_2 = A0_2
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A0_2.replays_item
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
end

L8_1.fill_replays_data = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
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
  L2_2 = {}
  L3_2 = A0_2.replays_item
  L2_2.items = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "replays_list"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.replays_container = L3_2
  L3_2 = A0_2.replays_container
  L3_2.delegate = L2_2
end

L8_1.fill_replays = L12_1
return L8_1
