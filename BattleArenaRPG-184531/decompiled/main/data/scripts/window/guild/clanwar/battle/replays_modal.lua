local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.busy_indicator"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.player_cell"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L2_1
L8_1 = L8_1(L9_1)
L8_1.name = "clanwar_replays_modal"
L9_1 = {}
L9_1.level = 0
L9_1.vip_level = 0
L10_1 = L0_1.class
L10_1 = L10_1()

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2
  A0_2.window = A1_2
  L4_2 = A2_2 or L4_2
  if not A2_2 then
    L4_2 = {}
  end
  A0_2.replays = L4_2
  A0_2.container = A3_2
  A0_2.cell_layout = "ui/guild/clanwar/zone_replay_cell.layout"
  L4_2 = {}
  A0_2.busy_widgets = L4_2
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = A0_2.replays
  L1_2 = #L1_2
  return L1_2
end

L10_1.getItemsCount = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.replays
  L3_2 = A1_2 + 1
  L2_2 = L2_2[L3_2]
  return L2_2
end

L10_1.getItemData = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = A0_2.cell_layout
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = L2_2[1]
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "attacker"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "busy"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "defender"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "busy"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.busy_widgets
  L7_2 = {}
  L8_2 = L1_1
  L9_2 = L4_2
  L8_2 = L8_2(L9_2)
  L7_2.attacker = L8_2
  L8_2 = L1_1
  L9_2 = L5_2
  L8_2 = L8_2(L9_2)
  L7_2.defender = L8_2
  L6_2[A1_2] = L7_2
  return L3_2
end

L10_1.createWidget = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A3_2.update
  if L4_2 then
    L4_2 = A2_2.result
    L4_2 = not L4_2
    L4_2 = not L4_2
    L5_2 = A2_2.result
    if L5_2 then
      L5_2 = A2_2.result
      L6_2 = L5_1.battle_result_code
      L6_2 = L6_2.win
      L5_2 = L5_2 == L6_2
    end
    L6_2 = A2_2.attacker_uid
    L7_2 = A2_2.defender_uid
    L9_2 = A0_2
    L8_2 = A0_2.setup_attacker_user
    L10_2 = A1_2
    L11_2 = A2_2
    L12_2 = L6_2
    L13_2 = L5_2
    L14_2 = L4_2
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L9_2 = A0_2
    L8_2 = A0_2.setup_defender_user
    L10_2 = A1_2
    L11_2 = A2_2
    L12_2 = L7_2
    L13_2 = not L5_2
    L14_2 = L4_2
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L8_2 = L4_1.instance
    L10_2 = A1_2
    L9_2 = A1_2.findWidget
    L11_2 = "active_frame"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L8_2.user_id
    L10_2 = L6_2 == L10_2
    L9_2.visible = L10_2
  end
end

L10_1.updateWidget = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  if A1_2 then
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "attacker"
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = A0_2
    L7_2 = A0_2.hide_boss
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
    L7_2 = nil
    L8_2 = pairs
    L9_2 = A0_2.busy_widgets
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      if L11_2 == A1_2 then
        L7_2 = L12_2
        break
      end
    end
    L8_2 = L7_2.attacker
    L9_2 = A2_2.attacker_info
    if L9_2 then
      L10_2 = L8_2
      L9_2 = L8_2.hide
      L9_2(L10_2)
      L9_2 = L3_1.fill_player_cell
      L10_2 = L6_2
      L11_2 = A2_2.attacker_info
      L9_2(L10_2, L11_2)
      L9_2 = L4_1.instance
      L10_2 = L9_2.user_id
      if A3_2 == L10_2 then
        L10_2 = "#0fe7ff"
        if L10_2 then
          goto lbl_38
        end
      end
      L10_2 = "#ffffff"
      ::lbl_38::
      L12_2 = L6_2
      L11_2 = L6_2.findSkinWidget
      L13_2 = "user_name"
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L10_2
      L13_2 = A2_2.attacker_info
      L13_2 = L13_2.name
      L12_2 = L12_2 .. L13_2
      L11_2.caption = L12_2
    else
      L10_2 = L8_2
      L9_2 = L8_2.show
      L9_2(L10_2)
      L9_2 = L3_1.fill_player_cell
      L10_2 = L6_2
      L11_2 = {}
      L12_2 = L9_1.level
      L11_2.level = L12_2
      L12_2 = L9_1.vip_level
      L11_2.vip_level = L12_2
      L11_2.uid = A3_2
      L9_2(L10_2, L11_2)
    end
    L10_2 = L6_2
    L9_2 = L6_2.findSkinWidget
    L11_2 = "win_lose"
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L6_2
    L10_2 = L6_2.findSkinWidget
    L12_2 = "rating"
    L10_2 = L10_2(L11_2, L12_2)
    if A5_2 then
      L11_2 = "#ffe21d"
      L12_2 = TRSTR
      L12_2 = L12_2.YOU_WIN
      L11_2 = L11_2 .. L12_2
      if not A4_2 then
        L12_2 = "#BBBBBB"
        L13_2 = TRSTR
        L13_2 = L13_2.YOU_LOSE
        L11_2 = L12_2 .. L13_2
      end
      L9_2.caption = L11_2
      L10_2.visible = true
      L12_2 = L0_1.format
      L13_2 = {}
      L14_2 = TRSTR
      L14_2 = L14_2["bastion.repeats.battle_scores"]
      L15_2 = A2_2.points
      if not L15_2 then
        L15_2 = 0
      end
      L13_2.scores = L15_2
      L13_2[1] = L14_2
      L12_2 = L12_2(L13_2)
      L10_2.caption = L12_2
    else
      L11_2 = TRSTR
      L11_2 = L11_2.FIGHT
      L9_2.caption = L11_2
      L10_2.visible = false
    end
  end
end

L10_1.setup_attacker_user = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  if A1_2 then
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "defender"
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = A0_2
    L7_2 = A0_2.hide_boss
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
    L7_2 = nil
    L8_2 = pairs
    L9_2 = A0_2.busy_widgets
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      if L11_2 == A1_2 then
        L7_2 = L12_2
        break
      end
    end
    L8_2 = L7_2.defender
    if A3_2 == "boss" then
      L10_2 = L8_2
      L9_2 = L8_2.hide
      L9_2(L10_2)
      L10_2 = A0_2
      L9_2 = A0_2.show_boss
      L11_2 = L6_2
      L9_2(L10_2, L11_2)
      L9_2 = L6_1.clanwar_map_configs
      L9_2 = L9_2.by_id
      L10_2 = A2_2.zone_id
      L9_2 = L9_2[L10_2]
      L10_2 = L9_2.boss_config
      L10_2 = L10_2.boss_id
      L11_2 = L9_2.boss_config
      L11_2 = L11_2.unit_def
      L12_2 = L7_1.get_avatar_image
      L13_2 = L11_2.name
      L12_2 = L12_2(L13_2)
      if L12_2 then
        L14_2 = L12_2
        L13_2 = L12_2.SetTextureRect
        L15_2 = L12_2.TextureX
        L16_2 = L12_2.TextureW
        L15_2 = L15_2 + L16_2
        L16_2 = L12_2.TextureY
        L17_2 = L12_2.TextureW
        L17_2 = -L17_2
        L18_2 = L12_2.TextureH
        L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
      end
      L14_2 = L6_2
      L13_2 = L6_2.findSkinWidget
      L15_2 = "boss_icon"
      L13_2 = L13_2(L14_2, L15_2)
      L13_2.image = L12_2
      L14_2 = L6_2
      L13_2 = L6_2.findSkinWidget
      L15_2 = "user_name"
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = TRSTR
      L15_2 = "hero."
      L16_2 = L10_2
      L17_2 = ".name"
      L15_2 = L15_2 .. L16_2 .. L17_2
      L14_2 = L14_2[L15_2]
      L13_2.caption = L14_2
    else
      L9_2 = A2_2.defender_info
      if L9_2 then
        L10_2 = L8_2
        L9_2 = L8_2.hide
        L9_2(L10_2)
        L9_2 = L3_1.fill_player_cell
        L10_2 = L6_2
        L11_2 = A2_2.defender_info
        L9_2(L10_2, L11_2)
        L9_2 = L4_1.instance
        L10_2 = L9_2.user_id
        if A3_2 == L10_2 then
          L10_2 = "#0fe7ff"
          if L10_2 then
            goto lbl_82
          end
        end
        L10_2 = "#ffffff"
        ::lbl_82::
        L12_2 = L6_2
        L11_2 = L6_2.findSkinWidget
        L13_2 = "user_name"
        L11_2 = L11_2(L12_2, L13_2)
        L12_2 = L10_2
        L13_2 = A2_2.defender_info
        L13_2 = L13_2.name
        L12_2 = L12_2 .. L13_2
        L11_2.caption = L12_2
      else
        L10_2 = L8_2
        L9_2 = L8_2.show
        L9_2(L10_2)
        L9_2 = L3_1.fill_player_cell
        L10_2 = L6_2
        L11_2 = {}
        L12_2 = L9_1.level
        L11_2.level = L12_2
        L12_2 = L9_1.vip_level
        L11_2.vip_level = L12_2
        L11_2.uid = A3_2
        L9_2(L10_2, L11_2)
      end
    end
    L10_2 = L6_2
    L9_2 = L6_2.findSkinWidget
    L11_2 = "rating"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.visible = false
    L10_2 = L6_2
    L9_2 = L6_2.findSkinWidget
    L11_2 = "win_lose"
    L9_2 = L9_2(L10_2, L11_2)
    if A5_2 then
      L10_2 = "#ffe21d"
      L11_2 = TRSTR
      L11_2 = L11_2.YOU_WIN
      L10_2 = L10_2 .. L11_2
      if not A4_2 then
        L11_2 = "#BBBBBB"
        L12_2 = TRSTR
        L12_2 = L12_2.YOU_LOSE
        L10_2 = L11_2 .. L12_2
      end
      L9_2.caption = L10_2
    else
      L10_2 = TRSTR
      L10_2 = L10_2.FIGHT
      L9_2.caption = L10_2
    end
  end
end

L10_1.setup_defender_user = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.findSkinWidget
  L4_2 = "boss_frame"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  L3_2 = A1_2
  L2_2 = A1_2.findSkinWidget
  L4_2 = "user_icon"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
end

L10_1.hide_boss = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.findSkinWidget
  L4_2 = "boss_frame"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L3_2 = A1_2
  L2_2 = A1_2.findSkinWidget
  L4_2 = "user_icon"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
end

L10_1.show_boss = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/guild/clanwar/replays_modal.layout"
  L2_2 = {}
  A0_2.replays = L2_2
  L2_2 = A1_2.division_id
  A0_2.division_id = L2_2
  L2_2 = A1_2.zone_id
  A0_2.zone_id = L2_2
end

L8_1._init = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2, L4_2, L5_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = L4_1.instance
  L1_2 = L1_2.clanwar
  L3_2 = L1_2
  L2_2 = L1_2.action_update
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.fill_replays
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.fill_list
  L3_2(L4_2)
  L3_2 = Sandbox
  L3_2 = L3_2.LuaThread
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.load_players_data
    L0_3(L1_3)
    A0_2._loading_thread = nil
  end
  
  L3_2 = L3_2(L4_2)
  A0_2._loading_thread = L3_2
  L3_2 = A0_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = A0_2._loading_thread
  L3_2(L4_2, L5_2)
end

L8_1.on_show = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L4_1.instance
  L3_2 = L2_2.guild
  L3_2 = L3_2.model
  L3_2 = L3_2.clanwar_history
  L5_2 = L3_2
  L4_2 = L3_2.get_for_zone
  L6_2 = A0_2.division_id
  L7_2 = A0_2.zone_id
  L9_2 = L2_2
  L8_2 = L2_2.server_time
  L8_2, L9_2 = L8_2(L9_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  A0_2.replays = L4_2
end

L8_1.fill_replays = L11_1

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
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "replays_list"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.replays_list = L2_2
  L2_2 = L10_1
  L3_2 = A0_2
  L4_2 = A0_2.replays
  L5_2 = A0_2.replays_list
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2.replays_list
  L3_2.delegate = L2_2
  A0_2.replays_delegate = L2_2
end

L8_1.fill_list = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.clanwar
  L2_2 = ipairs
  L3_2 = A0_2.replays
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.attacker_info
    if not L7_2 then
      L8_2 = L1_2
      L7_2 = L1_2.get_player_info
      L9_2 = L6_2.attacker_uid
      L7_2 = L7_2(L8_2, L9_2)
      L6_2.attacker_info = L7_2
      L8_2 = A0_2
      L7_2 = A0_2.merge_info
      L9_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L7_2 = A0_2.replays_delegate
        L7_2 = L7_2.container
        L8_2 = L7_2
        L7_2 = L7_2.updateData
        L7_2(L8_2)
      end
    end
    L7_2 = L6_2.defender_info
    if not L7_2 then
      L8_2 = L1_2
      L7_2 = L1_2.get_player_info
      L9_2 = L6_2.defender_uid
      L7_2 = L7_2(L8_2, L9_2)
      L6_2.defender_info = L7_2
      L8_2 = A0_2
      L7_2 = A0_2.merge_info
      L9_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L7_2 = A0_2.replays_delegate
        L7_2 = L7_2.container
        L8_2 = L7_2
        L7_2 = L7_2.updateData
        L7_2(L8_2)
      end
    end
  end
end

L8_1.load_players_data = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if not A1_2 then
    return
  end
  L2_2 = ipairs
  L3_2 = A0_2.replays
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A1_2.attacker_info
    if L7_2 then
      L7_2 = L6_2.attacker_info
      if not L7_2 then
        L7_2 = L6_2.attacker_uid
        L8_2 = A1_2.attacker_uid
        if L7_2 == L8_2 then
          L7_2 = A1_2.attacker_info
          L6_2.attacker_info = L7_2
      end
      else
        L7_2 = L6_2.defender_info
        if not L7_2 then
          L7_2 = L6_2.defender_uid
          L8_2 = A1_2.attacker_uid
          if L7_2 == L8_2 then
            L7_2 = A1_2.attacker_info
            L6_2.defender_info = L7_2
          end
        end
      end
    end
    L7_2 = A1_2.defender_info
    if L7_2 then
      L7_2 = L6_2.attacker_info
      if not L7_2 then
        L7_2 = L6_2.attacker_uid
        L8_2 = A1_2.defender_uid
        if L7_2 == L8_2 then
          L7_2 = A1_2.defender_info
          L6_2.attacker_info = L7_2
      end
      else
        L7_2 = L6_2.defender_info
        if not L7_2 then
          L7_2 = L6_2.defender_uid
          L8_2 = A1_2.defender_uid
          if L7_2 == L8_2 then
            L7_2 = A1_2.defender_info
            L6_2.defender_info = L7_2
          end
        end
      end
    end
  end
  L2_2 = true
  return L2_2
end

L8_1.merge_info = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.replays_delegate
  if L1_2 then
    L1_2 = pairs
    L2_2 = A0_2.replays_delegate
    L2_2 = L2_2.busy_widgets
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L6_2 = L5_2.attacker
      L7_2 = L6_2
      L6_2 = L6_2.hide
      L6_2(L7_2)
      L6_2 = L5_2.defender
      L7_2 = L6_2
      L6_2 = L6_2.hide
      L6_2(L7_2)
    end
  end
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L8_1.on_close = L11_1
return L8_1
