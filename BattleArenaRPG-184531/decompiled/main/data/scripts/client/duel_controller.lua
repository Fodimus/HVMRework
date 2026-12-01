local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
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
L7_1 = L0_1.class
L7_1 = L7_1()
L8_1 = "[duel]"

function L9_1(A0_2, A1_2)
  local L2_2
  A0_2._ctx = A1_2
  L2_2 = A1_2.guild
  A0_2._guild = L2_2
end

L7_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._battle_room
  if L1_2 then
    L1_2 = A0_2._battle_room
    L2_2 = L1_2
    L1_2 = L1_2.close
    L3_2 = true
    L1_2(L2_2, L3_2)
    A0_2._battle_room = nil
  end
end

L7_1.close_battle_room = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.pvp_duel_battle
  if L1_2 then
    L1_2 = A0_2.pvp_duel_battle
    L2_2 = L1_2
    L1_2 = L1_2.cancel
    L1_2(L2_2)
    A0_2.pvp_duel_battle = nil
  end
  L1_2 = A0_2._join_duel_popup
  if L1_2 then
    L1_2 = A0_2._join_duel_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
    A0_2._join_duel_popup = nil
  end
end

L7_1.cancel_duel = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.pvp_duel_battle
  return L1_2
end

L7_1.is_active_request = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A1_2.battle_id
  L3_2 = A1_2.red_uid
  L4_2 = A1_2.battle_room
  L5_2 = A0_2._guild
  L6_2 = L5_2
  L5_2 = L5_2.open_duel_room
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  A0_2._battle_room = L5_2
  L5_2 = L1_1
  L6_2 = "duel"
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.show
  L6_2(L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.wait_close
  L6_2(L7_2)
  L6_2 = L5_2.accepted
  if not L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.close_battle_room
    L6_2(L7_2)
    L6_2 = "canceled"
    return L6_2
  end
  L7_2 = L5_2
  L6_2 = L5_2.get_selected_list
  L6_2 = L6_2(L7_2)
  L7_2 = #L6_2
  if L7_2 < 1 then
    L8_2 = A0_2
    L7_2 = A0_2.close_battle_room
    L7_2(L8_2)
    L7_2 = "canceled"
    return L7_2
  end
  L7_2 = A0_2._ctx
  L8_2 = L7_2
  L7_2 = L7_2.execute
  L9_2 = L2_1.set_squad
  L10_2 = {}
  L10_2.heroes = L6_2
  L10_2.type = "duel"
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L9_2(L10_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  if not L7_2 then
    L7_2 = log
    L7_2 = L7_2.error
    L8_2 = L8_1
    L9_2 = "failed set pvp heroes"
    L7_2(L8_2, L9_2)
    L8_2 = A0_2
    L7_2 = A0_2.close_battle_room
    L7_2(L8_2)
    L7_2 = "error"
    L8_2 = "failed_set_pvp_heroes"
    return L7_2, L8_2
  end
  L7_2 = false
  L8_2 = L4_1.show
  L9_2 = {}
  if L2_2 then
    L10_2 = TRSTR
    L10_2 = L10_2["duel.connect_popup"]
    if L10_2 then
      goto lbl_63
    end
  end
  L10_2 = TRSTR
  L10_2 = L10_2["duel.create_popup"]
  ::lbl_63::
  L9_2.text = L10_2
  L9_2.mute_cancel = true
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = log
    L0_3 = L0_3.debug
    L1_3 = L8_1
    L2_3 = "[duel]"
    L3_3 = "cancel"
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = true
    L7_2 = L0_3
  end
  
  L9_2.on_cancel = L10_2
  
  function L10_2(A0_3)
    local L1_3
    L1_3 = A0_2._join_duel_popup
    if L1_3 == A0_3 then
      A0_2._join_duel_popup = nil
    end
  end
  
  L9_2.on_close = L10_2
  L9_2.delay = 0.5
  L8_2 = L8_2(L9_2)
  A0_2._join_duel_popup = L8_2
  L9_2 = {}
  L9_2.cmd = "scan"
  L10_2 = {}
  L11_2 = L3_1.server_scan_type
  L11_2 = L11_2.pvp_duel
  L10_2.type = L11_2
  L10_2.battle_id = L2_2
  L9_2.params = L10_2
  L10_2 = math
  L10_2 = L10_2.floor
  L11_2 = A0_2._ctx
  L12_2 = L11_2
  L11_2 = L11_2.server_time
  L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L11_2(L12_2)
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L9_2.at = L10_2
  L10_2 = false
  L11_2 = {}
  L12_2 = log
  L12_2 = L12_2.info
  L13_2 = "[duel]"
  L14_2 = "start duel scan"
  L15_2 = L2_2
  L16_2 = L3_2
  L12_2(L13_2, L14_2, L15_2, L16_2)
  L12_2 = A0_2._ctx
  L13_2 = L12_2
  L12_2 = L12_2.exec_server_command
  L14_2 = L9_2
  L15_2 = nil
  
  function L16_2()
    local L0_3, L1_3
    L0_3 = L7_2
    return L0_3
  end
  
  L12_2, L13_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
  L14_2 = 0
  if L12_2 and L13_2 then
    if L7_2 then
      L16_2 = L8_2
      L15_2 = L8_2.close
      L15_2(L16_2)
      L15_2 = log
      L15_2 = L15_2.info
      L16_2 = L8_1
      L17_2 = "canceled scan"
      L15_2(L16_2, L17_2)
      L16_2 = A0_2
      L15_2 = A0_2.close_battle_room
      L15_2(L16_2)
      L15_2 = "canceled"
      return L15_2
    end
    L15_2 = L13_2.scan_failure
    if not L15_2 then
      L15_2 = L13_2.battle_id
      if L15_2 then
        L15_2 = L13_2.battle_id
        if L15_2 ~= 0 then
          goto lbl_136
        end
      end
    end
    L16_2 = L8_2
    L15_2 = L8_2.close
    L15_2(L16_2)
    L16_2 = A0_2
    L15_2 = A0_2.close_battle_room
    L15_2(L16_2)
    L15_2 = "error"
    L16_2 = "scan_failure"
    do return L15_2, L16_2 end
    ::lbl_136::
    L15_2 = L5_1
    L16_2 = "duel"
    L15_2 = L15_2(L16_2)
    L17_2 = L15_2
    L16_2 = L15_2.setup_battle
    L18_2 = L13_2.battle_id
    L16_2(L17_2, L18_2)
    A0_2._battle_room = nil
    L17_2 = L15_2
    L16_2 = L15_2.join_room
    L16_2(L17_2)
    A0_2.pvp_duel_battle = L15_2
    if L2_2 then
      while true do
        L17_2 = L15_2
        L16_2 = L15_2.is_opponent_ready
        L16_2 = L16_2(L17_2)
        if L16_2 then
          break
        end
        L16_2 = coroutine
        L16_2 = L16_2.yield
        L16_2()
        L17_2 = L15_2
        L16_2 = L15_2.is_error_connect
        L16_2 = L16_2(L17_2)
        if L16_2 then
          L17_2 = L8_2
          L16_2 = L8_2.close
          L16_2(L17_2)
          L16_2 = "error"
          L17_2 = "fail_join_battle"
          return L16_2, L17_2
        end
        if L7_2 then
          L17_2 = L8_2
          L16_2 = L8_2.close
          L16_2(L17_2)
          L17_2 = A0_2
          L16_2 = A0_2.cancel_duel
          L16_2(L17_2)
          L16_2 = log
          L16_2 = L16_2.debug
          L17_2 = L8_1
          L18_2 = "canceled wait_opp"
          L16_2(L17_2, L18_2)
          L16_2 = "canceled"
          return L16_2
        end
      end
    end
    L17_2 = L8_2
    L16_2 = L8_2.close
    L16_2(L17_2)
    L16_2 = "opened"
    return L16_2
  elseif L7_2 then
    L16_2 = L8_2
    L15_2 = L8_2.close
    L15_2(L16_2)
    L15_2 = log
    L15_2 = L15_2.debug
    L16_2 = L8_1
    L17_2 = "canceled scan2"
    L15_2(L16_2, L17_2)
    L15_2 = "canceled"
    return L15_2
  else
    L16_2 = L8_2
    L15_2 = L8_2.close
    L15_2(L16_2)
    L15_2 = "error"
    L16_2 = "scan_no_res_or_state"
    return L15_2, L16_2
  end
end

L7_1.open_duel = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.pvp_duel_battle
  if L2_2 then
    L2_2 = A0_2.pvp_duel_battle
    L4_2 = L2_2
    L3_2 = L2_2.is_error_connect
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.cancel_duel
      L3_2(L4_2)
    else
      L4_2 = L2_2
      L3_2 = L2_2.is_opponent_ready
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L3_2 = A0_2._join_duel_popup
        if L3_2 then
          L3_2 = A0_2._join_duel_popup
          L4_2 = L3_2
          L3_2 = L3_2.close
          L3_2(L4_2)
          A0_2._join_duel_popup = nil
        end
        L3_2 = ui_event_sound
        L4_2 = "battle_pvp"
        L3_2(L4_2)
        L3_2 = L6_1
        L4_2 = L3_2
        L3_2 = L3_2.present_delayed
        L5_2 = "PvPDuelBattleScene"
        L6_2 = {}
        L6_2.battle = L2_2
        L3_2(L4_2, L5_2, L6_2)
        L4_2 = A0_2
        L3_2 = A0_2.reset
        L3_2(L4_2)
      end
    end
    L3_2 = true
    return L3_2
  end
end

L7_1.update = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  A0_2.pvp_duel_battle = nil
  L2_2 = A0_2
  L1_2 = A0_2.cancel_duel
  L1_2(L2_2)
end

L7_1.reset = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = L8_1
  L4_2 = "on_private_message"
  L5_2 = L0_1.tostringf
  L6_2 = A1_2
  L5_2, L6_2 = L5_2(L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2._join_duel_popup
  if L2_2 then
    return
  end
  L2_2 = A1_2.data
  if L2_2 then
    L2_2 = A1_2.data
    L2_2 = L2_2.type
    if L2_2 then
      L2_2 = A1_2.data
      L2_2 = L2_2.type
      if L2_2 == "duel" then
        L3_2 = A0_2
        L2_2 = A0_2.is_active_request
        L2_2 = L2_2(L3_2)
        if L2_2 then
          L2_2 = A1_2.message
          if L2_2 == "accept" then
            L2_2 = L4_1.show
            L3_2 = {}
            L4_2 = TRSTR
            L4_2 = L4_2["chat.duel.accepted"]
            L3_2.text = L4_2
            L3_2.mute_cancel = true
            
            function L4_2()
              local L0_3, L1_3
              L0_3 = log
              L0_3 = L0_3.debug
              L1_3 = "cancel"
              L0_3(L1_3)
              L0_3 = A0_2
              L1_3 = L0_3
              L0_3 = L0_3.cancel_duel
              L0_3(L1_3)
            end
            
            L3_2.on_cancel = L4_2
            
            function L4_2(A0_3)
              local L1_3
              L1_3 = A0_2._join_duel_popup
              if L1_3 == A0_3 then
                A0_2._join_duel_popup = nil
              end
            end
            
            L3_2.on_close = L4_2
            L2_2 = L2_2(L3_2)
            A0_2._join_duel_popup = L2_2
          end
        end
      end
    end
  end
end

L7_1.on_private_message = L9_1
return L7_1
