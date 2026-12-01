local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.pvp_arena.hero_choose_pvp_arena_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "battle.pvp_battle"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.scene_manager"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.message_box"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L8_1 = L8_1()
L9_1 = "[chat popup]"

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2._ctx = A1_2
  L2_2 = A1_2.guild
  A0_2._guild = L2_2
  L2_2 = A0_2._guild
  L3_2 = L2_2
  L2_2 = L2_2.subscribe_duels
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._guild
  L3_2 = L2_2
  L2_2 = L2_2.subscribe_receive_items
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L2_2 = {}
  A0_2.guild_showed = L2_2
end

L8_1._init = L10_1

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.guild_showed
  L2_2[A1_2] = true
end

L8_1.mark_duel = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  if A1_2 == "duel" then
    L3_2 = A2_2
    L4_2 = nil
    L5_2 = log
    L5_2 = L5_2.debug
    L6_2 = "[duel popup]"
    L7_2 = "on_changed"
    L8_2 = L0_1.tostringf
    L9_2 = L3_2
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2)
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    if not L3_2 then
      goto lbl_108
    end
    L5_2 = ipairs
    L6_2 = L3_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L9_2.status
      L11_2 = L3_1.server_battle_state
      L11_2 = L11_2.RED_CONNECTED
      if L10_2 ~= L11_2 then
        L10_2 = L9_2.status
        L11_2 = L3_1.server_battle_state
        L11_2 = L11_2.CREATED
        if L10_2 ~= L11_2 then
          goto lbl_54
        end
      end
      L10_2 = L9_2.red_user
      if L10_2 then
        L10_2 = L9_2.red_user
        L10_2 = L10_2.name
        if L10_2 then
          L10_2 = L9_2.red_uid
          L11_2 = A0_2._ctx
          L11_2 = L11_2.user_id
          if L10_2 ~= L11_2 then
            L10_2 = A0_2.guild_showed
            L11_2 = L9_2.battle_id
            L10_2 = L10_2[L11_2]
            if not L10_2 then
              L10_2 = log
              L10_2 = L10_2.debug
              L11_2 = "[duel popup]"
              L12_2 = "found new duel,show popup"
              L13_2 = L9_2.battle_id
              L10_2(L11_2, L12_2, L13_2)
              L4_2 = L9_2
              break
            end
          end
        end
      end
      ::lbl_54::
    end
    if L4_2 then
      L6_2 = A0_2
      L5_2 = A0_2.prepare_show
      L7_2 = A1_2
      L8_2 = L4_2
      L5_2(L6_2, L7_2, L8_2)
    end
  elseif A1_2 == "item_received" then
    L3_2 = A2_2
    if L3_2 then
      L4_2 = A0_2._ctx
      L5_2 = L4_2
      L4_2 = L4_2.get_user_profile_data
      L6_2 = "last_chat_messages"
      L4_2 = L4_2(L5_2, L6_2)
      if not L4_2 then
        L4_2 = {}
      end
      L4_2 = L4_2.item_received
      L5_2 = L3_2.last_item_recived_time
      if L5_2 then
        if L4_2 then
          L5_2 = L3_2.last_item_recived_time
        end
        if L4_2 < L5_2 then
          L5_2 = log
          L5_2 = L5_2.debug
          L6_2 = "[item received popup]"
          L7_2 = "on_changed"
          L8_2 = "found new received item, show popup"
          L5_2(L6_2, L7_2, L8_2)
          L6_2 = A0_2
          L5_2 = A0_2.prepare_show
          L7_2 = A1_2
          L8_2 = L3_2
          L5_2(L6_2, L7_2, L8_2)
        end
      end
    end
  elseif A1_2 == "raid_message" then
    L3_2 = A2_2.data
    L3_2 = L3_2.message_params
    L3_2 = L3_2.initiator_uid
    L4_2 = A0_2._ctx
    L4_2 = L4_2.user_id
    if L3_2 ~= L4_2 then
      L4_2 = A0_2
      L3_2 = A0_2.prepare_show
      L5_2 = A1_2
      L6_2 = A2_2
      L3_2(L4_2, L5_2, L6_2)
    end
  end
  ::lbl_108::
end

L8_1.on_changed = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = {}
  L3_2.data = A2_2
  L3_2.mechanics = "guild"
  L3_2.type = A1_2
  if A1_2 == "duel" then
    L4_2 = A2_2
    L5_2 = L4_2.battle_id
    A0_2._battle_id = L5_2
    L5_2 = TRSTR
    L5_2 = L5_2["chat.duel.duel_open_message"]
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["chat.duel.duel_open_popup_msg"]
    L9_2 = "#0000ff"
    L10_2 = L4_2.red_user
    L10_2 = L10_2.name
    L11_2 = "#000000"
    L9_2 = L9_2 .. L10_2 .. L11_2
    L7_2.user_name = L9_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L3_2.description_text = L5_2
    L3_2.name = L6_2
    L8_2 = A0_2
    L7_2 = A0_2.show
    L9_2 = L3_2
    L7_2(L8_2, L9_2)
  elseif A1_2 == "item_received" then
    L4_2 = A2_2
    L5_2 = application
    L5_2 = L5_2.thread
    L6_2 = L5_2
    L5_2 = L5_2.AddThread
    
    function L7_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L0_3 = L0_1.format
      L1_3 = {}
      L2_3 = TRSTR
      L2_3 = L2_3["chat.item_received_popup_msg"]
      L3_3 = L8_1.get_item_received_count
      L4_3 = L4_2
      L3_3 = L3_3(L4_3)
      L1_3.count = L3_3
      L3_3 = "#0000ff"
      L4_3 = TRSTR
      L5_3 = "item."
      L6_3 = L4_2[1]
      L6_3 = L6_3.data
      L6_3 = L6_3.message_params
      L6_3 = L6_3.item_id
      L7_3 = ".name"
      L5_3 = L5_3 .. L6_3 .. L7_3
      L4_3 = L4_3[L5_3]
      L5_3 = "#000000"
      L3_3 = L3_3 .. L4_3 .. L5_3
      L1_3.item = L3_3
      L3_3 = "#0000ff"
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.get_item_reciever_names
      L6_3 = L4_2
      L4_3 = L4_3(L5_3, L6_3)
      L5_3 = "#000000"
      L3_3 = L3_3 .. L4_3 .. L5_3
      L1_3.user_name = L3_3
      L1_3[1] = L2_3
      L0_3 = L0_3(L1_3)
      L3_2.description_text = L0_3
      L1_3 = TRSTR
      L1_3 = L1_3["chat.ask_item_popup_header"]
      L3_2.name = L1_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show
      L3_3 = L3_2
      L1_3(L2_3, L3_3)
    end
    
    L5_2(L6_2, L7_2)
  elseif A1_2 == "raid_message" then
    L4_2 = L0_1.format
    L5_2 = TRSTR
    L6_2 = "guild."
    L7_2 = A2_2.message
    L8_2 = ".text"
    L6_2 = L6_2 .. L7_2 .. L8_2
    L5_2 = L5_2[L6_2]
    L6_2 = A2_2.data
    L6_2 = L6_2.message_params
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.description_text = L4_2
    L5_2 = A0_2
    L4_2 = A0_2.show
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
end

L8_1.prepare_show = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L6_1.current_scene
  L1_2 = L1_2.top_modal
  if L1_2 then
    L1_2 = L6_1.current_scene
    L1_2 = L1_2.top_modal
    L2_2 = L1_2
    L1_2 = L1_2.is_fullscreen
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = log
      L1_2 = L1_2.debug
      L2_2 = "[chat popup]"
      L3_2 = "skip show, top modal is_fullscreen"
      L1_2(L2_2, L3_2)
      L1_2 = true
      return L1_2
    end
  end
  L1_2 = L6_1.current_scene
  L1_2 = L1_2.top_modal
  if L1_2 then
    L1_2 = L6_1.current_scene
    L1_2 = L1_2.top_modal
    L1_2 = L1_2.name
    if L1_2 == "guild_modal" then
      L1_2 = log
      L1_2 = L1_2.debug
      L2_2 = "[chat popup]"
      L3_2 = "skip show, top modal is chat"
      L1_2(L2_2, L3_2)
      L1_2 = true
      return L1_2
    end
  end
  L1_2 = false
  return L1_2
end

L8_1.check_need_hide = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = nil
  L4_2 = A0_2
  L3_2 = A0_2.check_need_hide
  L3_2 = L3_2(L4_2)
  if L3_2 then
    return
  end
  L3_2 = L6_1.current_scene
  if L3_2 then
    L3_2 = L6_1.current_scene
    L3_2 = L3_2.scene_popup
    if L3_2 then
      L3_2 = L6_1.current_scene
      L3_2 = L3_2.scene_popup
      L4_2 = L3_2
      L3_2 = L3_2.show
      L5_2 = A1_2
      L3_2 = L3_2(L4_2, L5_2)
      L2_2 = L3_2
    end
  end
  if not L2_2 then
    return
  end
  L3_2 = A1_2.type
  if L3_2 == "duel" then
    L4_2 = A0_2
    L3_2 = A0_2.mark_duel
    L5_2 = A1_2.data
    L5_2 = L5_2.battle_id
    L3_2(L4_2, L5_2)
  else
    L3_2 = A1_2.type
    if L3_2 == "item_received" then
      L3_2 = A0_2.mark_item_transfer
      L4_2 = A0_2._ctx
      L5_2 = A1_2.data
      L5_2 = L5_2.last_item_recived_time
      L3_2(L4_2, L5_2)
    end
  end
end

L8_1.show = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.on_changed
  L3_2 = "duel"
  L4_2 = A0_2._guild
  L5_2 = L4_2
  L4_2 = L4_2.get_active_duels
  L4_2, L5_2 = L4_2(L5_2)
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.on_changed
  L3_2 = "item_received"
  L4_2 = A0_2._guild
  L5_2 = L4_2
  L4_2 = L4_2.get_unshown_item_transfers
  L4_2, L5_2 = L4_2(L5_2)
  L1_2(L2_2, L3_2, L4_2, L5_2)
end

L8_1.recheck = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 == "duel" then
    L2_2 = A0_2._battle_id
    if not L2_2 then
      return
    end
    L2_2 = application
    L2_2 = L2_2.thread
    L3_2 = L2_2
    L2_2 = L2_2.AddThread
    
    function L4_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
      L0_3 = A0_2._ctx
      L0_3 = L0_3.duel_controller
      L2_3 = L0_3
      L1_3 = L0_3.open_duel
      L3_3 = {}
      L4_3 = A0_2._battle_id
      L3_3.battle_id = L4_3
      L1_3, L2_3 = L1_3(L2_3, L3_3)
      if L1_3 == "opened" then
        A0_2._battle_id = nil
        L3_3 = L0_3.pvp_duel_battle
        if not L3_3 then
          L4_3 = log
          L4_3 = L4_3.debug
          L5_3 = L9_1
          L6_3 = "pvp_duel_battle delete now"
          L4_3(L5_3, L6_3)
          return
        end
        L5_3 = L0_3
        L4_3 = L0_3.reset
        L4_3(L5_3)
        L4_3 = ui_event_sound
        L5_3 = "battle_pvp"
        L4_3(L5_3)
        L4_3 = L6_1
        L5_3 = L4_3
        L4_3 = L4_3.present
        L6_3 = "PvPDuelBattleScene"
        L7_3 = {}
        L7_3.battle = L3_3
        L4_3(L5_3, L6_3, L7_3)
      elseif L1_3 == "error" then
        L4_3 = L0_3
        L3_3 = L0_3.cancel_duel
        L3_3(L4_3)
        L3_3 = L7_1.show
        L4_3 = {}
        L5_3 = TRSTR
        L5_3 = L5_3.ERROR
        L4_3.caption = L5_3
        L5_3 = TRSTR
        L5_3 = L5_3["chat.duel_accept_failed"]
        L4_3.text = L5_3
        L3_3(L4_3)
        L3_3 = application
        L3_3 = L3_3.stat
        L4_3 = L3_3
        L3_3 = L3_3.report_error
        L5_3 = "pvp_duel_failed"
        L6_3 = L2_3
        L7_3 = application
        L7_3 = L7_3.parse_backtrace
        L8_3 = debug
        L8_3 = L8_3.traceback
        L9_3 = nil
        L10_3 = 2
        L8_3, L9_3, L10_3 = L8_3(L9_3, L10_3)
        L7_3, L8_3, L9_3, L10_3 = L7_3(L8_3, L9_3, L10_3)
        L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
      end
    end
    
    L2_2(L3_2, L4_2)
  elseif A1_2 == "item_received" then
    L2_2 = require
    L3_2 = "window.guild.guild_modal"
    L2_2 = L2_2(L3_2)
    L2_2 = L2_2.check_and_show_window
    L2_2()
  end
end

L8_1.on_click_action = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 0
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.data
    L7_2 = L7_2.message_params
    L7_2 = L7_2.count
    L1_2 = L1_2 + L7_2
  end
  return L1_2
end

L8_1.get_item_received_count = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = ""
  L4_2 = ipairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.data
    L9_2 = L9_2.message_params
    L9_2 = L9_2.sender_uid
    if L9_2 then
      L10_2 = L2_2[L9_2]
      if not L10_2 then
        L2_2[L9_2] = true
      end
    end
  end
  L4_2 = pairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    while true do
      L9_2 = A0_2._guild
      L9_2 = L9_2._get_guild_info_wait
      if not L9_2 then
        break
      end
      L9_2 = coroutine
      L9_2 = L9_2.yield
      L9_2()
    end
    L9_2 = A0_2._guild
    L10_2 = L9_2
    L9_2 = L9_2.get_member
    L11_2 = L7_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      if L3_2 ~= "" then
        L10_2 = L3_2
        L11_2 = ", "
        L12_2 = L9_2.name
        L3_2 = L10_2 .. L11_2 .. L12_2
      else
        L3_2 = L9_2.name
      end
    end
  end
  return L3_2
end

L8_1.get_item_reciever_names = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_user_profile_data
  L4_2 = "last_chat_messages"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = math
  L3_2 = L3_2.max
  L4_2 = A1_2
  L5_2 = L2_2.item_received
  if not L5_2 then
    L5_2 = 0
  end
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.item_received = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.set_user_profile_data
  L5_2 = "last_chat_messages"
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end

L8_1.mark_item_transfer = L10_1
return L8_1
