local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.player_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.message_box"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.busy_indicator"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L8_1.name = "bastion_battle_start"
L8_1.parent_visible = true
L9_1 = L0_1.class
L10_1 = require
L11_1 = "window.bastion.defenders_list"
L10_1, L11_1, L12_1, L13_1 = L10_1(L11_1)
L9_1 = L9_1(L10_1, L11_1, L12_1, L13_1)
L10_1 = L0_1.class
L11_1 = require
L12_1 = "window.bastion.defender_class"
L11_1, L12_1, L13_1 = L11_1(L12_1)
L10_1 = L10_1(L11_1, L12_1, L13_1)
L10_1.hero_layout = "ui/hero_cell/nano.layout"
L10_1.pet_layout = "ui/pets/nano.layout"
L9_1.slot_class = L10_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.fill_layout
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "name"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L0_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["islands.heroes_slot"]
  L5_2 = A0_2.idx
  L3_2.idx = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
end

L10_1.fill_layout = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.tab
  L1_2 = L1_2.commands_order
  L2_2 = A0_2.idx
  L1_2 = L1_2[L2_2]
  L2_2 = L2_1.instance
  L2_2 = L2_2.bastion
  L3_2 = L2_2
  L2_2 = L2_2.get_save_command
  L4_2 = L1_2
  return L2_2(L3_2, L4_2)
end

L10_1.get_defenders = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L3_1.int_to_string
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = A2_2
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  A1_2.caption = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "power_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.textSize
  L4_2 = L4_2.width
  L5_2 = A1_2.left
  L5_2 = L5_2 + L4_2
  L5_2 = L5_2 + 2
  L6_2 = L3_2.left
  if L5_2 < L6_2 then
    L6_2 = MyGUI
    L6_2 = L6_2.IntPoint
    L7_2 = L5_2
    L8_2 = L3_2.height
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.position = L6_2
  end
end

L10_1.set_power_percent_caption = L11_1
L11_1 = L0_1.class
L12_1 = require
L13_1 = "window.bastion.defenders_list"
L12_1, L13_1 = L12_1(L13_1)
L11_1 = L11_1(L12_1, L13_1)
L12_1 = L0_1.class
L13_1 = L10_1
L12_1 = L12_1(L13_1)
L11_1.slot_class = L12_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = A0_2.slots
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "power_line"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = false
  end
end

L11_1.hide_power_panel = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.tab
  L1_2 = L1_2.opponent
  L2_2 = L1_2.heroes
  L3_2 = A0_2.idx
  L2_2 = L2_2[L3_2]
  return L2_2
end

L12_1.get_defenders = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/bastion/battle_start_window.layout"
  A0_2._phase = A1_2
  A0_2._opponent_uid = A2_2
  L4_2 = A0_2
  L3_2 = A0_2.get_all_commands
  L3_2 = L3_2(L4_2)
  A0_2.commands_order = L3_2
end

L8_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  L2_2 = 1
  L3_2 = L7_1.bastion_battles_count
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L1_2[L5_2] = L5_2
  end
  return L1_2
end

L8_1.get_all_commands = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L6_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "busy"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2.busy = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_players
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_btn
  L1_2(L2_2)
end

L8_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.get_me
  L2_2 = L2_2(L3_2)
  A0_2.player_info = L2_2
  L2_2 = L1_2.bastion
  L3_2 = L2_2
  L2_2 = L2_2.get_player
  L4_2 = A0_2._opponent_uid
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.opponent_info = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.setup_player
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "player_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = "ui/player_cell/player_cell.layout"
  L6_2 = A0_2.player_info
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_player
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "opponent_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = "ui/player_cell/opponent_player_cell.layout"
  L6_2 = A0_2.opponent_info
  L2_2(L3_2, L4_2, L5_2, L6_2)
end

L8_1.setup_players = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_my_units
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_opponent_units
  L1_2(L2_2)
end

L8_1.setup_window = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "player_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L9_1
  L3_2 = L1_2
  L4_2 = A0_2
  L5_2 = "ui/bastion/start_defender_slot.layout"
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.defenders_list = L2_2
  L2_2 = A0_2.defenders_list
  L3_2 = L2_2
  L2_2 = L2_2.fill
  L2_2(L3_2)
end

L8_1.fill_my_units = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "opponent_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L11_1
  L3_2 = L1_2
  L4_2 = A0_2
  L5_2 = "ui/bastion/start_opponent_slot.layout"
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.opponent_list = L2_2
  L2_2 = A0_2.opponent_list
  L3_2 = L2_2
  L2_2 = L2_2.hide_power_panel
  L2_2(L3_2)
  L2_2 = Sandbox
  L2_2 = L2_2.LuaThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L2_1.instance
    L1_3 = L0_3.bastion
    L3_3 = L1_3
    L2_3 = L1_3.get_player
    L4_3 = A0_2._opponent_uid
    L2_3 = L2_3(L3_3, L4_3)
    if not L2_3 then
      A0_2._loading_thread = nil
      L3_3 = L5_1.show
      L4_3 = {}
      L5_3 = TRSTR
      L5_3 = L5_3["islands.find_failed"]
      L4_3.text = L5_3
      L3_3(L4_3)
      return
    end
    L3_3 = L2_3.heroes
    if L3_3 then
      L3_3 = L1_3.check_opponent_heroes
      L4_3 = L2_3.heroes
      L3_3 = L3_3(L4_3)
      if L3_3 then
        goto lbl_33
      end
    end
    A0_2._loading_thread = nil
    L3_3 = L5_1.show
    L4_3 = {}
    L5_3 = TRSTR
    L5_3 = L5_3["islands.find_failed"]
    L4_3.text = L5_3
    L3_3(L4_3)
    do return end
    goto lbl_34
    ::lbl_33::
    A0_2.opponent = L2_3
    ::lbl_34::
    A0_2._loading_thread = nil
    L3_3 = A0_2.opponent_list
    L4_3 = L3_3
    L3_3 = L3_3.fill
    L3_3(L4_3)
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.setup_btn
    L3_3(L4_3)
  end
  
  L2_2 = L2_2(L3_2)
  A0_2._loading_thread = L2_2
  L2_2 = A0_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A0_2._loading_thread
  L2_2(L3_2, L4_2)
end

L8_1.fill_opponent_units = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = A2_2
  L7_2 = ""
  L8_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "flag"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L6_2 = L4_2
  L5_2 = L4_2.getUserString
  L7_2 = "mirror"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2 = L5_2 == "true"
  if L5_2 then
    L6_2 = {}
    L7_2 = A1_2.width
    L8_2 = L4_2.width
    L7_2 = L7_2 - L8_2
    L7_2 = L7_2 - 6
    L8_2 = 6
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L4_2.position = L6_2
  else
    L6_2 = {}
    L7_2 = 6
    L8_2 = 6
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L4_2.position = L6_2
  end
  L6_2 = L4_1.fill_info
  L7_2 = A3_2
  L8_2 = A1_2
  L9_2 = false
  L6_2(L7_2, L8_2, L9_2)
end

L8_1.setup_player = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "do_attack"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["bastion.battle_start.title"]
  L1_2.caption = L2_2
  L2_2 = A0_2.opponent
  L2_2 = not L2_2
  L2_2 = not L2_2
  L1_2.stateSelected = L2_2
end

L8_1.setup_btn = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.defenders_list
  if L1_2 then
    L1_2 = A0_2.defenders_list
    L2_2 = L1_2
    L1_2 = L1_2.on_close
    L1_2(L2_2)
  end
  L1_2 = A0_2.opponent_list
  if L1_2 then
    L1_2 = A0_2.opponent_list
    L2_2 = L1_2
    L1_2 = L1_2.on_close
    L1_2(L2_2)
  end
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L8_1.on_close = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = A0_2.opponent_list
    if not L0_3 then
      L0_3 = L5_1.show
      L1_3 = {}
      L2_3 = TRSTR
      L2_3 = L2_3["bastion.battle_start.wait_opponent"]
      L1_3.text = L2_3
      L0_3(L1_3)
      return
    end
    L0_3 = A1_2
    L1_3 = A0_2.commands_order
    L1_3 = L1_3[L0_3]
    L2_3 = L0_3 - 1
    if L2_3 <= 0 then
      L3_3 = A0_2.commands_order
      L2_3 = #L3_3
    end
    L3_3 = A0_2.commands_order
    L3_3 = L3_3[L2_3]
    L4_3 = A0_2.commands_order
    L4_3[L2_3] = L1_3
    L4_3 = A0_2.commands_order
    L4_3[L0_3] = L3_3
    L4_3 = A0_2.defenders_list
    L5_3 = L4_3
    L4_3 = L4_3.fill
    L4_3(L5_3)
  end
  
  L3_2(L4_2, L5_2)
end

L8_1.on_setup_defenders_click = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.opponent
  if not L2_2 then
    L2_2 = L5_1.show
    L3_2 = {}
    L4_2 = TRSTR
    L4_2 = L4_2["bastion.battle_start.wait_opponent"]
    L3_2.text = L4_2
    L2_2(L3_2)
    return
  end
  L2_2 = L2_1.instance
  L3_2 = L2_2.bastion
  L5_2 = L3_2
  L4_2 = L3_2.try_start_battle
  L6_2 = A0_2._phase
  L7_2 = A0_2._opponent_uid
  L8_2 = A0_2.commands_order
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  if not L4_2 then
    L6_2 = L5_1.show
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["guild_expedition.failed_start"]
    L7_2.caption = L8_2
    L8_2 = tostring
    L9_2 = L5_2
    L8_2 = L8_2(L9_2)
    L7_2.text = L8_2
    L6_2(L7_2)
    return
  end
  L7_2 = L3_2
  L6_2 = L3_2.create_battle
  L8_2 = A0_2._phase
  L9_2 = A0_2._opponent_uid
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L3_2.battle_info
  L8_2 = {}
  L9_2 = L7_2.opponent
  L8_2.opponent = L9_2
  L8_2.battle = L6_2
  L9_2 = L6_2.start_time
  L8_2.battle_at = L9_2
  A0_2.accepted_data = L8_2
  L10_2 = A0_2
  L9_2 = A0_2.close
  L9_2(L10_2)
end

L8_1.on_do_attack_MouseButtonClick = L13_1
return L8_1
