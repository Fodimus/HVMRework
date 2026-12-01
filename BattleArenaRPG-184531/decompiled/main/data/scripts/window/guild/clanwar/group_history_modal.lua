local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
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
L4_1 = "ui.message_box"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.guild_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.modal_base"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L6_1
L7_1 = L7_1(L8_1)
L7_1.name = "clanwar_history_modal"
L8_1 = {}
L8_1.attacker = ""
L8_1.defender = "op_"
L9_1 = L0_1.class
L9_1 = L9_1()
L9_1.widgetType = 1
L9_1.size = 63

function L10_1(A0_2, A1_2, A2_2)
  A0_2.window = A2_2
  A0_2.data = A1_2
end

L9_1._init = L10_1

function L10_1(A0_2, A1_2)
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
  L4_2 = "ui/guild/clanwar/group_history_cell.layout"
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

L9_1.createWidget = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if A3_2 then
    L4_2 = "attacker"
    L5_2 = "defender"
    L7_2 = A0_2
    L6_2 = A0_2.setup_guild
    L8_2 = A1_2
    L9_2 = L4_2
    L6_2(L7_2, L8_2, L9_2)
    L7_2 = A0_2
    L6_2 = A0_2.setup_guild
    L8_2 = A1_2
    L9_2 = L5_2
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = L1_1.instance
    L6_2 = L6_2.guild
    L6_2 = L6_2.id
    L7_2 = A0_2.data
    L7_2 = L7_2.squad_id
    L6_2 = L6_2 == L7_2
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "active_frame"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = L6_2
  end
end

L9_1.updateWidget = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  if A1_2 then
    L4_2 = A0_2.data
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L8_1[A2_2]
    L7_2 = L1_1.instance
    L7_2 = L7_2.guild
    L7_2 = L7_2.id
    L8_2 = L6_2
    L9_2 = "squad_id"
    L8_2 = L8_2 .. L9_2
    L8_2 = L4_2[L8_2]
    L7_2 = L7_2 == L8_2
    L8_2 = L5_1.fill_layout
    L9_2 = L5_2
    L10_2 = {}
    L11_2 = L6_2
    L12_2 = "guild_name"
    L11_2 = L11_2 .. L12_2
    L11_2 = L4_2[L11_2]
    L10_2.name = L11_2
    L11_2 = L6_2
    L12_2 = "squad_badge"
    L11_2 = L11_2 .. L12_2
    L11_2 = L4_2[L11_2]
    L10_2.badge = L11_2
    L11_2 = L6_2
    L12_2 = "squad_id"
    L11_2 = L11_2 .. L12_2
    L11_2 = L4_2[L11_2]
    L10_2.id = L11_2
    L11_2 = L7_2
    L8_2(L9_2, L10_2, L11_2)
    L8_2 = L6_2
    L9_2 = "scores"
    L8_2 = L8_2 .. L9_2
    L8_2 = L4_2[L8_2]
    if not L8_2 then
      L8_2 = 0
    end
    L9_2 = " +"
    L10_2 = L8_2
    L9_2 = L9_2 .. L10_2
    L11_2 = L5_2
    L10_2 = L5_2.findSkinWidget
    L12_2 = "rating"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L0_1.format
    L12_2 = {}
    L13_2 = TRSTR
    L13_2 = L13_2["bastion.repeats.battle_scores"]
    L12_2.scores = L9_2
    L12_2[1] = L13_2
    L11_2 = L11_2(L12_2)
    L10_2.caption = L11_2
    L11_2 = L5_2
    L10_2 = L5_2.findSkinWidget
    L12_2 = "rating"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = A2_2 ~= "defender"
    L10_2.visible = L11_2
  end
end

L9_1.setup_guild = L10_1
L10_1 = L0_1.class
L10_1 = L10_1()
L10_1.widgetType = 2
L10_1.size = 24

function L11_1(A0_2, A1_2)
  A0_2.phase_num = A1_2
end

L10_1._init = L11_1

function L11_1(A0_2, A1_2)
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

L10_1.createWidget = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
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

L10_1.updateWidget = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/guild/clanwar/group_history_modal.layout"
  L1_2 = {}
  A0_2.replays_item = L1_2
end

L7_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L7_1.baseclass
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

L7_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  A0_2.replays = L1_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.clanwar
  L2_2 = L1_2._season_id
  if L2_2 then
    L2_2 = L1_1.instance
    L2_2 = L2_2.guild
    L3_2 = L2_2
    L2_2 = L2_2.is_valid
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_24
    end
  end
  L2_2 = L3_1.show
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2.ERROR
  L3_2.caption = L4_2
  L4_2 = TRSTR
  L4_2 = L4_2["tournament.all_repeats.failed"]
  L3_2.text = L4_2
  L2_2(L3_2)
  do return end
  ::lbl_24::
  L2_2 = A0_2.busy
  L3_2 = L2_2
  L2_2 = L2_2.show
  L2_2(L3_2)
  L2_2 = {}
  L2_2.cmd = "get_clanwar_group_history"
  L3_2 = {}
  L2_2.params = L3_2
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = L1_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L2_2.at = L3_2
  L3_2 = L1_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.exec_server_command
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2.busy
  L6_2 = L5_2
  L5_2 = L5_2.hide
  L5_2(L6_2)
  if L3_2 and L4_2 then
    L5_2 = L4_2.clanwar_group_history
    if L5_2 then
      L5_2 = log
      L5_2 = L5_2.info
      L6_2 = "[clanwar] load_replays: "
      L7_2 = L0_1.tostringf
      L8_2 = L4_2.clanwar_group_history
      L7_2, L8_2 = L7_2(L8_2)
      L5_2(L6_2, L7_2, L8_2)
      L6_2 = A0_2
      L5_2 = A0_2.parse_replays
      L7_2 = L4_2.clanwar_group_history
      L5_2(L6_2, L7_2)
  end
  else
    L5_2 = L3_1.show
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2.ERROR
    L6_2.caption = L7_2
    L7_2 = TRSTR
    L7_2 = L7_2["tournament.all_repeats.failed"]
    L6_2.text = L7_2
    L5_2(L6_2)
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.fill_replays_data
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.fill_replays
  L5_2(L6_2)
end

L7_1.request_replays = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = ipairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = {}
    L8_2 = L6_2.attacker_squad_name
    if not L8_2 then
      L8_2 = ""
    end
    L7_2.guild_name = L8_2
    L8_2 = L6_2.attacker_squad_badge
    if L8_2 then
      L8_2 = json
      L8_2 = L8_2.decode
      L9_2 = L6_2.attacker_squad_badge
      L8_2 = L8_2(L9_2)
      if L8_2 then
        goto lbl_21
      end
    end
    L8_2 = {}
    ::lbl_21::
    L7_2.squad_badge = L8_2
    L8_2 = L6_2.attacker_squad_id
    L7_2.squad_id = L8_2
    L8_2 = L6_2.scores
    if not L8_2 then
      L8_2 = 0
    end
    L7_2.scores = L8_2
    L8_2 = L6_2.defender_squad_name
    if not L8_2 then
      L8_2 = ""
    end
    L7_2.op_guild_name = L8_2
    L8_2 = L6_2.defender_squad_badge
    if L8_2 then
      L8_2 = json
      L8_2 = L8_2.decode
      L9_2 = L6_2.defender_squad_badge
      L8_2 = L8_2(L9_2)
      if L8_2 then
        goto lbl_44
      end
    end
    L8_2 = {}
    ::lbl_44::
    L7_2.op_squad_badge = L8_2
    L8_2 = L6_2.defender_squad_id
    L7_2.op_squad_id = L8_2
    L8_2 = L6_2.defender_scores
    if not L8_2 then
      L8_2 = 0
    end
    L7_2.op_scores = L8_2
    L8_2 = L6_2.phase
    if not L8_2 then
      L8_2 = 1
    end
    L7_2.phase_num = L8_2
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

L7_1.parse_replays = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  A0_2.replays_item = L1_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.clanwar
  L3_2 = L1_2
  L2_2 = L1_2.action_update
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.phase
  if not L3_2 then
    L3_2 = L4_1.clanwar_settings
    L3_2 = L3_2.battles_count
  end
  if not L3_2 then
    return
  end
  L4_2 = L10_1
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = A0_2.replays_item
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = ipairs
  L6_2 = A0_2.replays
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.phase_num
    if L10_2 == L3_2 then
      L10_2 = L9_1
      L11_2 = L9_2
      L12_2 = A0_2
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A0_2.replays_item
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    else
      while true do
        L10_2 = L9_2.phase_num
        if L10_2 == L3_2 then
          break
        end
        L3_2 = L3_2 - 1
        L10_2 = L10_1
        L11_2 = L3_2
        L10_2 = L10_2(L11_2)
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = A0_2.replays_item
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
      end
      L10_2 = L9_1
      L11_2 = L9_2
      L12_2 = A0_2
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A0_2.replays_item
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
end

L7_1.fill_replays_data = L11_1

function L11_1(A0_2)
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

L7_1.fill_replays = L11_1
return L7_1
