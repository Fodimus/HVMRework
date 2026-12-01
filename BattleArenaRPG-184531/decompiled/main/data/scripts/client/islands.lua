local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.data_storage"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.structured_data_storage"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.random"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.battle.islands_battle"
L7_1 = L7_1(L8_1)
L8_1 = "gamedata/specs/islands_storage_structure.lua"
L9_1 = L0_1.class
L9_1 = L9_1()
L10_1 = "[islands]"
L11_1 = "baha2019"

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2._ctx = A1_2
  L2_2 = {}
  A0_2._state = L2_2
  L2_2 = L3_1
  L3_2 = A0_2
  L4_2 = false
  L5_2 = L8_1
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2._enemy_model = L2_2
  L2_2 = L4_1
  L2_2 = L2_2()
  A0_2.rand = L2_2
end

L9_1._init = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2._enemy_model
  return L1_2
end

L9_1.get_model = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = L10_1
  L3_2 = "store_state"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._state
  L2_2 = A0_2.rand
  L2_2 = L2_2.seed
  L1_2.seed = L2_2
  L1_2 = A0_2._state
  L2_2 = A0_2._ctx
  L2_2 = L2_2.user_id
  L1_2.my_uid = L2_2
  L1_2 = json
  L1_2 = L1_2.encode
  L2_2 = A0_2._state
  L1_2 = L1_2(L2_2)
  L2_2 = Sandbox
  L2_2 = L2_2.utils
  L2_2 = L2_2.MD5
  L3_2 = L11_1
  L4_2 = L1_2
  L3_2 = L3_2 .. L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = application
  L3_2 = L3_2.app
  L4_2 = L3_2
  L3_2 = L3_2.StoreProfileFile
  L5_2 = "islands.json"
  L6_2 = L1_2
  L7_2 = [[

[]]
  L8_2 = L2_2
  L9_2 = "]"
  L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.store_state = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = {}
  A0_2._state = L1_2
  L1_2 = application
  L1_2 = L1_2.app
  L2_2 = L1_2
  L1_2 = L1_2.LoadProfileFile
  L3_2 = "islands.json"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = string
    L2_2 = L2_2.match
    L3_2 = L1_2
    L4_2 = [[
^(.+)
%[(.+)%]$]]
    L2_2, L3_2 = L2_2(L3_2, L4_2)
    if L2_2 and L3_2 then
      L4_2 = Sandbox
      L4_2 = L4_2.utils
      L4_2 = L4_2.MD5
      L5_2 = L11_1
      L6_2 = L2_2
      L5_2 = L5_2 .. L6_2
      L4_2 = L4_2(L5_2)
      if L4_2 == L3_2 then
        L4_2 = json
        L4_2 = L4_2.decode
        L5_2 = L2_2
        L4_2 = L4_2(L5_2)
        if not L4_2 then
          L4_2 = {}
        end
        A0_2._state = L4_2
        L4_2 = A0_2._state
        L4_2 = L4_2.seed
        if L4_2 then
          L4_2 = A0_2.rand
          L5_2 = A0_2._state
          L5_2 = L5_2.seed
          L4_2.seed = L5_2
        end
        L4_2 = log
        L4_2 = L4_2.info
        L5_2 = L10_1
        L6_2 = "found islands with hash: "
        L7_2 = L3_2
        L4_2(L5_2, L6_2, L7_2)
      else
        L4_2 = log
        L4_2 = L4_2.warning
        L5_2 = L10_1
        L6_2 = "invalid islands hash: "
        L7_2 = L3_2
        L4_2(L5_2, L6_2, L7_2)
      end
    else
      L4_2 = log
      L4_2 = L4_2.warning
      L5_2 = L10_1
      L6_2 = "invalid islands format"
      L4_2(L5_2, L6_2)
    end
  else
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = L10_1
    L4_2 = "not found islands.json"
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2._state
  L2_2 = L2_2.my_uid
  if L2_2 then
    L2_2 = A0_2._state
    L2_2 = L2_2.my_uid
    L3_2 = A0_2._ctx
    L3_2 = L3_2.user_id
    if L2_2 ~= L3_2 then
      L2_2 = log
      L2_2 = L2_2.info
      L3_2 = L10_1
      L4_2 = "different user, dnt load state"
      L2_2(L3_2, L4_2)
      L2_2 = {}
      A0_2._state = L2_2
    end
  end
  L2_2 = A0_2._state
  L2_2 = L2_2.current_world
  if L2_2 then
    L2_2 = A0_2._state
    L2_2 = L2_2.mine_for_attack
    if L2_2 then
      L3_2 = A0_2._ctx
      L3_2 = L3_2.model
      L3_2 = L3_2.islands
      L3_2 = L3_2.attack
      L3_2 = L3_2.uid
      L4_2 = A0_2._state
      L4_2 = L4_2.current_user
      L4_2 = L4_2.uid
      if L3_2 == L4_2 then
        L4_2 = A0_2
        L3_2 = A0_2.load_world
        L5_2 = A0_2._state
        L5_2 = L5_2.current_world
        L3_2(L4_2, L5_2)
    end
    else
      L3_2 = A0_2._state
      L3_2.mine_for_attack = nil
      L4_2 = A0_2
      L3_2 = A0_2.is_revenge_started
      L3_2 = L3_2(L4_2)
      L2_2 = L3_2
      if L2_2 then
        L3_2 = A0_2._ctx
        L3_2 = L3_2.model
        L3_2 = L3_2.islands
        L3_2 = L3_2.attack
        L3_2 = L3_2.uid
        L4_2 = A0_2._state
        L4_2 = L4_2.current_user
        L4_2 = L4_2.uid
        if L3_2 == L4_2 then
          L4_2 = A0_2
          L3_2 = A0_2.load_world
          L5_2 = A0_2._state
          L5_2 = L5_2.current_world
          L3_2(L4_2, L5_2)
      end
      else
        L3_2 = A0_2._state
        L3_2.history_id = nil
      end
    end
  end
end

L9_1.load_state = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2._state
  L1_2 = L1_2.mine_search
  if not L1_2 then
    L1_2 = {}
  end
  return L1_2
end

L9_1.get_selected_mines = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._state
  L2_2 = {}
  L1_2.mine_search = L2_2
end

L9_1.reset_selected_mines = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._state
  L2_2 = L2_2.mine_search
  if not L2_2 then
    L2_2 = A0_2._state
    L3_2 = {}
    L2_2.mine_search = L3_2
  end
  L2_2 = A0_2._state
  L2_2 = L2_2.mine_search
  L2_2 = L2_2[A1_2]
  L3_2 = A0_2._state
  L3_2 = L3_2.mine_search
  L4_2 = not L2_2
  L3_2[A1_2] = L4_2
end

L9_1.change_mine_select = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = L6_1.islands_mines
  L2_2 = L2_2.by_type
  L4_2 = A0_2
  L3_2 = A0_2.get_selected_mines
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = next
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = pairs
      L5_2 = L3_2
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        if L8_2 then
          L9_2 = table
          L9_2 = L9_2.insert
          L10_2 = L1_2
          L11_2 = L2_2[L7_2]
          L11_2 = L11_2.id
          L9_2(L10_2, L11_2)
        end
      end
  end
  else
    L4_2 = pairs
    L5_2 = L2_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L1_2
      L11_2 = L8_2.id
      L9_2(L10_2, L11_2)
    end
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L1_2
  L4_2(L5_2)
  return L1_2
end

L9_1.search_selected_mines = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2._ctx
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = L10_1
  L4_2 = "find_attack"
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.has_user
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2._state
    L2_2 = L2_2.next_attacks
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.select_next_attack
      L4_2 = L1_2
      L2_2 = L2_2(L3_2, L4_2)
      if L2_2 then
        L3_2 = true
        return L3_2
      end
    end
  end
  L2_2 = nil
  L4_2 = A0_2
  L3_2 = A0_2.has_user
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_current_user_is_bot
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = A0_2._state
      L3_2 = L3_2.server_place_id
      if L3_2 then
        L3_2 = A0_2._state
        L3_2 = L3_2.locked_at
        if L3_2 then
          L3_2 = A0_2._state
          L3_2 = L3_2.locked_at
          L3_2 = L1_2 - L3_2
          L4_2 = L6_1.islands_settings
          L4_2 = L4_2.attack_time
          if L3_2 < L4_2 then
            L3_2 = {}
            L5_2 = A0_2
            L4_2 = A0_2.get_current_user_id
            L4_2 = L4_2(L5_2)
            L3_2.uid = L4_2
            L4_2 = A0_2._state
            L4_2 = L4_2.server_place_id
            L3_2.place_id = L4_2
            L2_2 = L3_2
          end
        end
      end
    end
  end
  L3_2 = {}
  L3_2.cmd = "islands_find_to_attack"
  L4_2 = {}
  L4_2.unlock = L2_2
  L5_2 = A0_2._state
  L5_2 = L5_2.exclude
  if L5_2 then
    L5_2 = next
    L6_2 = A0_2._state
    L6_2 = L6_2.exclude
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = A0_2._state
      L5_2 = L5_2.exclude
    end
  end
  L4_2.exclude = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.search_selected_mines
  L5_2 = L5_2(L6_2)
  L4_2.type = L5_2
  L3_2.params = L4_2
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = L1_2
  L4_2 = L4_2(L5_2)
  L3_2.at = L4_2
  L4_2 = A0_2._ctx
  L5_2 = L4_2
  L4_2 = L4_2.exec_server_command
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = A0_2._state
    L6_2.locked_at = nil
  end
  if L4_2 and L5_2 then
    L6_2 = L5_2.enemies
    if L6_2 then
      L6_2 = A0_2._state
      L6_2.server_place_id = nil
      L6_2 = L5_2.enemies
      L7_2 = table
      L7_2 = L7_2.remove
      L8_2 = L6_2
      L9_2 = 1
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L8_2 = log
        L8_2 = L8_2.info
        L9_2 = L10_1
        L10_2 = "loaded"
        L11_2 = #L6_2
        L12_2 = "users"
        L13_2 = "attack to"
        L14_2 = L7_2.uid
        L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
        L8_2 = A0_2._state
        L8_2.next_attacks = L6_2
        L8_2 = A0_2._state
        L8_2.locked_at = L1_2
        L9_2 = A0_2
        L8_2 = A0_2.select_mine
        L10_2 = L7_2
        L11_2 = L1_2
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        if L8_2 then
          L9_2 = true
          return L9_2
        end
        L9_2 = false
        L10_2 = "select_mine"
        return L9_2, L10_2
      else
        L9_2 = A0_2
        L8_2 = A0_2.report_error
        L10_2 = "cmd_err"
        L11_2 = "islands_find_to_attack"
        L12_2 = {}
        L12_2.error = "enemies_empty"
        L8_2(L9_2, L10_2, L11_2, L12_2)
        L9_2 = A0_2
        L8_2 = A0_2.reset_selected_mines
        L8_2(L9_2)
        L8_2 = false
        L9_2 = "enemies_empty"
        return L8_2, L9_2
      end
  end
  else
    L7_2 = A0_2
    L6_2 = A0_2.report_error
    L8_2 = "cmd_err"
    L9_2 = "islands_find_to_attack"
    L10_2 = L5_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
  end
  if L4_2 then
    L6_2 = false
    L7_2 = "state_failed"
    return L6_2, L7_2
  end
  L6_2 = false
  L7_2 = "network"
  return L6_2, L7_2
end

L9_1.find_attack_impl = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = 0
  while true do
    L1_2 = L1_2 + 1
    L3_2 = A0_2
    L2_2 = A0_2.find_attack_impl
    L2_2, L3_2 = L2_2(L3_2)
    if L2_2 then
      L4_2 = application
      L4_2 = L4_2.stat
      L5_2 = L4_2
      L4_2 = L4_2.send_event
      L6_2 = "find_attack"
      L7_2 = {}
      L7_2.mechanics = "islands"
      L7_2.k1 = "success"
      L7_2.value = L1_2
      L4_2(L5_2, L6_2, L7_2)
      L4_2 = true
      return L4_2
    end
    if L3_2 ~= "select_mine" then
      L4_2 = false
      L5_2 = L3_2
      return L4_2, L5_2
    end
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = L10_1
    L6_2 = "select_mine failed, try load new"
    L4_2(L5_2, L6_2)
    if 10 <= L1_2 then
      L5_2 = A0_2
      L4_2 = A0_2.report_error
      L6_2 = "cmd_err"
      L7_2 = "islands_find_to_attack"
      L8_2 = {}
      L8_2.error = "iterations_limit"
      L4_2(L5_2, L6_2, L7_2, L8_2)
      L4_2 = false
      L5_2 = "select_mine"
      return L4_2, L5_2
    end
  end
end

L9_1.find_attack = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L2_2 = A0_2.store_state
  L2_2(L3_2)
  L2_2 = A0_2._ctx
  L2_2 = L2_2.model
  L2_2 = L2_2.islands_history
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2.type
  L4_2 = L5_1.islands_record
  L4_2 = L4_2.save
  if L3_2 ~= L4_2 then
    L3_2 = L2_2.type
    L4_2 = L5_1.islands_record
    L4_2 = L4_2.looted
    if L3_2 ~= L4_2 then
      L3_2 = log
      L3_2 = L3_2.error
      L4_2 = "history record not attack"
      L3_2(L4_2)
      L3_2 = false
      return L3_2
    end
  end
  L3_2 = nil
  L4_2 = A0_2._ctx
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.has_user
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.get_current_user_is_bot
    L5_2 = L5_2(L6_2)
    if not L5_2 then
      L5_2 = A0_2._state
      L5_2 = L5_2.server_place_id
      if L5_2 then
        L5_2 = A0_2._state
        L5_2 = L5_2.locked_at
        if L5_2 then
          L5_2 = A0_2._state
          L5_2 = L5_2.locked_at
          L5_2 = L4_2 - L5_2
          L6_2 = L6_1.islands_settings
          L6_2 = L6_2.attack_time
          if L5_2 < L6_2 then
            L5_2 = {}
            L7_2 = A0_2
            L6_2 = A0_2.get_current_user_id
            L6_2 = L6_2(L7_2)
            L5_2.uid = L6_2
            L6_2 = A0_2._state
            L6_2 = L6_2.server_place_id
            L5_2.place_id = L6_2
            L3_2 = L5_2
          end
        end
      end
    end
  end
  L5_2 = L2_2.user_uid
  L6_2 = {}
  L6_2.cmd = "islands_get_world"
  L7_2 = {}
  L7_2.uid = L5_2
  L7_2.unlock = L3_2
  L6_2.params = L7_2
  L7_2 = math
  L7_2 = L7_2.floor
  L8_2 = L4_2
  L7_2 = L7_2(L8_2)
  L6_2.at = L7_2
  L7_2 = A0_2._ctx
  L8_2 = L7_2
  L7_2 = L7_2.exec_server_command
  L9_2 = L6_2
  L7_2, L8_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L9_2 = A0_2._state
    L9_2.locked_at = nil
  end
  if L7_2 and L8_2 then
    L9_2 = L8_2.enemies
    if L9_2 then
      L9_2 = A0_2._state
      L9_2.server_place_id = nil
      L9_2 = L8_2.enemies
      L10_2 = table
      L10_2 = L10_2.remove
      L11_2 = L9_2
      L12_2 = 1
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 then
        L11_2 = A0_2._state
        L11_2.history_id = A1_2
        L12_2 = A0_2
        L11_2 = A0_2.select_revenge
        L13_2 = L10_2
        L14_2 = L4_2
        return L11_2(L12_2, L13_2, L14_2)
      end
  end
  else
    L10_2 = A0_2
    L9_2 = A0_2.report_error
    L11_2 = "cmd_err"
    L12_2 = "islands_find_to_attack"
    L13_2 = L8_2
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
  L9_2 = false
  return L9_2
end

L9_1.revenge = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._state
  L3_2 = {}
  L4_2 = A1_2.name
  L3_2.name = L4_2
  L4_2 = A1_2.level
  L3_2.level = L4_2
  L4_2 = A1_2.vip_level
  L3_2.vip_level = L4_2
  L4_2 = A1_2.uid
  L3_2.uid = L4_2
  L4_2 = A1_2.squad_name
  L3_2.squad_name = L4_2
  L4_2 = A1_2.avatar
  L3_2.avatar = L4_2
  L4_2 = A1_2.fame
  L3_2.fame = L4_2
  L2_2.current_user = L3_2
  L2_2 = A1_2.uid
  if L2_2 then
    L2_2 = A0_2._state
    L2_2 = L2_2.exclude
    if not L2_2 then
      L2_2 = {}
    end
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = L2_2
    L5_2 = A1_2.uid
    L3_2(L4_2, L5_2)
    L3_2 = #L2_2
    L4_2 = L6_1.islands_settings
    L4_2 = L4_2.exclude_history_len
    if L3_2 > L4_2 then
      L3_2 = table
      L3_2 = L3_2.remove
      L4_2 = L2_2
      L5_2 = 1
      L3_2(L4_2, L5_2)
    end
    L3_2 = A0_2._state
    L3_2.exclude = L2_2
  end
  L2_2 = A0_2._state
  L3_2 = A1_2.mine_id
  L2_2.server_place_id = L3_2
end

L9_1.load_user = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_current_user_id
  L1_2 = L1_2(L2_2)
  L1_2 = not L1_2
  L1_2 = not L1_2
  return L1_2
end

L9_1.has_user = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2._state
  L1_2 = L1_2.current_user
  return L1_2
end

L9_1.get_current_user = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._state
  L1_2 = L1_2.current_user
  if not L1_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = A0_2._ctx
  L2_2 = L2_2.is_bot
  L3_2 = L1_2.uid
  return L2_2(L3_2)
end

L9_1.get_current_user_is_bot = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2._state
  L1_2 = L1_2.current_user
  if L1_2 then
    L1_2 = A0_2._state
    L1_2 = L1_2.current_user
    L1_2 = L1_2.uid
  end
  return L1_2
end

L9_1.get_current_user_id = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2._state
  L1_2 = L1_2.current_user
  if L1_2 then
    L1_2 = A0_2._state
    L1_2 = L1_2.current_user
    L1_2 = L1_2.level
  end
  return L1_2
end

L9_1.get_current_user_level = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2._state
  L1_2 = L1_2.current_user
  if L1_2 then
    L1_2 = A0_2._state
    L1_2 = L1_2.current_user
    L1_2 = L1_2.fame
  end
  return L1_2
end

L9_1.get_current_user_rating = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._state
  L2_2.current_world = A1_2
  L2_2 = L1_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A0_2._data_storage = L2_2
  L2_2 = A0_2._enemy_model
  L3_2 = L2_2
  L2_2 = L2_2.set_ds
  L4_2 = A0_2._data_storage
  L2_2(L3_2, L4_2)
end

L9_1.load_world = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = {}
  L5_2.mechanics = A2_2
  L6_2 = tostring
  L7_2 = type
  L8_2 = A3_2
  L7_2 = L7_2(L8_2)
  L7_2 = A3_2 or L7_2
  if L7_2 ~= "string" or not A3_2 then
    L7_2 = type
    L8_2 = A3_2
    L7_2 = L7_2(L8_2)
    L7_2 = L7_2 == "table" and L7_2
  end
  L6_2 = L6_2(L7_2)
  L5_2.k1 = L6_2
  if A4_2 then
    L6_2 = pairs
    L7_2 = A4_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L5_2[L9_2] = L10_2
    end
  end
  L6_2 = application
  L6_2 = L6_2.stat
  L7_2 = L6_2
  L6_2 = L6_2.send_event
  L8_2 = A1_2
  L9_2 = L5_2
  L6_2(L7_2, L8_2, L9_2)
end

L9_1.report_error = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A1_2.world
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.report_error
    L5_2 = "logic_err"
    L6_2 = "islands_user_world"
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.load_user
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.load_world
  L5_2 = A1_2.world
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._state
  L3_2.mine_for_attack = nil
  L3_2 = A0_2._ctx
  L3_2 = L3_2.is_bot
  L5_2 = A0_2
  L4_2 = A0_2.get_current_user_id
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L4_2(L5_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  if L3_2 then
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = L10_1
    L5_2 = "make bot islands for attack at"
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = A0_2._enemy_model
    L3_2 = L3_2.islands
    L4_2 = L3_2
    L3_2 = L3_2.make_bot_mines
    L5_2 = A0_2.rand
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
  end
  L3_2 = A0_2._enemy_model
  L3_2 = L3_2.islands
  L4_2 = L3_2
  L3_2 = L3_2.get_mine_for_attack
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L5_2 = table
    L5_2 = L5_2.concat
    L6_2 = L4_2
    L7_2 = ";"
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 and L5_2 == "too_early" then
      L6_2 = A0_2._state
      L6_2.locked_at = nil
    end
    L6_2 = log
    L6_2 = L6_2.info
    L7_2 = "failed select mine"
    L8_2 = A0_2._state
    L8_2 = L8_2.server_place_id
    L9_2 = L5_2
    L6_2(L7_2, L8_2, L9_2)
    L7_2 = A0_2
    L6_2 = A0_2.report_error
    L8_2 = "logic_error"
    L9_2 = "get_mine_for_attack"
    L10_2 = {}
    L10_2.error = L5_2
    L11_2 = {}
    L12_2 = A1_2.uid
    L11_2.type = L12_2
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
    L6_2 = false
    return L6_2
  end
  L5_2 = A0_2._ctx
  L5_2 = L5_2.model
  L5_2 = L5_2.heroes
  L6_2 = L5_2
  L5_2 = L5_2.get_top15_power
  L5_2 = L5_2(L6_2)
  L7_2 = L3_2
  L6_2 = L3_2.calc_reward_chest
  L8_2 = L5_2
  L9_2 = A0_2._ctx
  L9_2 = L9_2.model
  L9_2 = L9_2.user
  L9_2 = L9_2.team
  L9_2 = L9_2.level
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A0_2._data_storage
  L7_2 = L6_2
  L6_2 = L6_2.commit
  L6_2(L7_2)
  L6_2 = A0_2._state
  L7_2 = L0_1.copy
  L8_2 = A0_2._data_storage
  L8_2 = L8_2.root
  L7_2 = L7_2(L8_2)
  L6_2.current_world = L7_2
  L6_2 = log
  L6_2 = L6_2.info
  L7_2 = L10_1
  L8_2 = "attackable_loot:"
  L10_2 = L3_2
  L9_2 = L3_2.get_attackable_loot
  L11_2 = A2_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = "robbery_loot:"
  L12_2 = L3_2
  L11_2 = L3_2.get_robbery_loot
  L13_2 = A2_2
  L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L6_2 = L2_1.select_attack_mine
  L7_2 = {}
  L9_2 = A0_2
  L8_2 = A0_2.get_current_user_id
  L8_2 = L8_2(L9_2)
  L7_2.user_id = L8_2
  L8_2 = L3_2.id
  L7_2.place_id = L8_2
  L7_2.attacked_at = A2_2
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2._ctx
  L8_2 = L7_2
  L7_2 = L7_2.execute
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L7_2 = false
    return L7_2
  end
  L7_2 = A0_2._state
  L8_2 = L3_2.def
  L8_2 = L8_2.id
  L7_2.mine_for_attack = L8_2
  L7_2 = log
  L7_2 = L7_2.info
  L8_2 = L10_1
  L9_2 = "selected mine:"
  L10_2 = A0_2._state
  L10_2 = L10_2.mine_for_attack
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = A0_2
  L7_2 = A0_2.store_state
  L7_2(L8_2)
  L7_2 = true
  return L7_2
end

L9_1.select_mine = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.world
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.report_error
    L4_2 = "logic_err"
    L5_2 = "revenge_user_world"
    L2_2(L3_2, L4_2, L5_2)
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.load_user
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_world
  L4_2 = A1_2.world
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._state
  L3_2 = A1_2.uid
  L2_2.revenge_uid = L3_2
  L2_2 = A0_2._state
  L2_2.mine_for_attack = nil
  L2_2 = A0_2._data_storage
  L3_2 = L2_2
  L2_2 = L2_2.commit
  L2_2(L3_2)
  L2_2 = A0_2._state
  L3_2 = L0_1.copy
  L4_2 = A0_2._data_storage
  L4_2 = L4_2.root
  L3_2 = L3_2(L4_2)
  L2_2.current_world = L3_2
  L2_2 = true
  return L2_2
end

L9_1.select_revenge = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = L10_1
  L3_2 = "reset_next_attack"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._state
  L1_2.next_attacks = nil
end

L9_1.reset_next_attack = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = L10_1
  L4_2 = "select_next_attack"
  L2_2(L3_2, L4_2)
  while true do
    L2_2 = A0_2._state
    L2_2 = L2_2.next_attacks
    L2_2 = L2_2[1]
    if not L2_2 then
      break
    end
    L2_2 = table
    L2_2 = L2_2.remove
    L3_2 = A0_2._state
    L3_2 = L3_2.next_attacks
    L4_2 = 1
    L2_2 = L2_2(L3_2, L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.attack_to_next
    L5_2 = L2_2
    L6_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.select_mine
      L5_2 = L2_2
      L6_2 = A1_2
      return L3_2(L4_2, L5_2, L6_2)
    end
  end
  L2_2 = false
  return L2_2
end

L9_1.select_next_attack = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = {}
  L3_2 = "name"
  L4_2 = "level"
  L5_2 = "squad_name"
  L6_2 = "avatar"
  L7_2 = "vip_level"
  L8_2 = "fame"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L2_2[4] = L6_2
  L2_2[5] = L7_2
  L2_2[6] = L8_2
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A1_2[L7_2]
    if L8_2 then
      L8_2 = A1_2[L7_2]
      A0_2[L7_2] = L8_2
    end
  end
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = L10_1
  L5_2 = "attack_to_next"
  L6_2 = A1_2.uid
  L7_2 = A1_2.active_till
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = type
  L4_2 = A1_2.active_till
  L3_2 = L3_2(L4_2)
  if L3_2 == "number" then
    L3_2 = A1_2.active_till
    if A2_2 > L3_2 then
      L3_2 = A0_2._ctx
      L3_2 = L3_2.is_bot
      L4_2 = A1_2.uid
      L3_2 = L3_2(L4_2)
      if not L3_2 then
        L3_2 = log
        L3_2 = L3_2.info
        L4_2 = L10_1
        L5_2 = "skip, active_till"
        L6_2 = A1_2.active_till
        L3_2(L4_2, L5_2, L6_2)
        L3_2 = false
        return L3_2
      end
    end
  end
  L3_2 = A1_2.world
  L4_2 = nil
  if not L3_2 then
    L5_2 = {}
    L6_2 = A1_2.uid
    L5_2.uid = L6_2
    L6_2 = A1_2.mine_id
    L5_2.place_id = L6_2
    L4_2 = L5_2
  end
  L5_2 = nil
  L7_2 = A0_2
  L6_2 = A0_2.has_user
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.get_current_user_is_bot
    L6_2 = L6_2(L7_2)
    if not L6_2 then
      L6_2 = A0_2._state
      L6_2 = L6_2.server_place_id
      if L6_2 then
        L6_2 = A0_2._state
        L6_2 = L6_2.locked_at
        if L6_2 then
          L6_2 = A0_2._state
          L6_2 = L6_2.locked_at
          L6_2 = A2_2 - L6_2
          L7_2 = L6_1.islands_settings
          L7_2 = L7_2.attack_time
          if L6_2 < L7_2 then
            L6_2 = {}
            L8_2 = A0_2
            L7_2 = A0_2.get_current_user_id
            L7_2 = L7_2(L8_2)
            L6_2.uid = L7_2
            L7_2 = A0_2._state
            L7_2 = L7_2.server_place_id
            L6_2.place_id = L7_2
            L5_2 = L6_2
          end
        end
      end
    end
  end
  if L5_2 or L4_2 then
    L6_2 = {}
    L6_2.cmd = "islands_get_and_lock"
    L7_2 = {}
    L7_2.unlock = L5_2
    L7_2.current = L4_2
    L6_2.params = L7_2
    L7_2 = math
    L7_2 = L7_2.floor
    L8_2 = A2_2
    L7_2 = L7_2(L8_2)
    L6_2.at = L7_2
    L7_2 = A0_2._ctx
    L8_2 = L7_2
    L7_2 = L7_2.exec_server_command
    L9_2 = L6_2
    L7_2, L8_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L9_2 = A0_2._state
      L9_2.locked_at = nil
    end
    if L4_2 then
      if L7_2 and L8_2 then
        L9_2 = L8_2.enemies
        if L9_2 then
          L9_2 = A0_2._state
          L9_2.server_place_id = nil
          L9_2 = L8_2.enemies
          L10_2 = table
          L10_2 = L10_2.remove
          L11_2 = L9_2
          L12_2 = 1
          L10_2 = L10_2(L11_2, L12_2)
          if L10_2 then
            L11_2 = A0_2._state
            L11_2.locked_at = A2_2
            L11_2 = log
            L11_2 = L11_2.info
            L12_2 = L10_1
            L13_2 = "attack_to_next success"
            L11_2(L12_2, L13_2)
            L11_2 = L10_2.world
            A1_2.world = L11_2
            L11_2 = L12_1
            L12_2 = A1_2
            L13_2 = L10_2
            L11_2(L12_2, L13_2)
            L11_2 = true
            return L11_2
          end
          L11_2 = log
          L11_2 = L11_2.info
          L12_2 = L10_1
          L13_2 = "attack_to_next failed"
          L11_2(L12_2, L13_2)
          L11_2 = false
          return L11_2
      end
      else
        L10_2 = A0_2
        L9_2 = A0_2.report_error
        L11_2 = "cmd_err"
        L12_2 = "islands_get_and_lock"
        L13_2 = L8_2
        L14_2 = L4_2 or L14_2
        if L4_2 then
          L14_2 = {}
          L15_2 = L4_2.uid
          L14_2.type = L15_2
        end
        L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
      end
    end
  end
  if L3_2 then
    L6_2 = true
    return L6_2
  end
end

L9_1.attack_to_next = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2._state
  L1_2 = L1_2.mine_for_attack
  L1_2 = not L1_2
  L1_2 = not L1_2
  return L1_2
end

L9_1.has_current_mine = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.has_current_mine
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_attacked_at
  L1_2 = L1_2(L2_2)
  L2_2 = L6_1.islands_settings
  L2_2 = L2_2.attack_time
  L2_2 = L1_2 + L2_2
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  if L1_2 < L3_2 and L2_2 > L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.has_alive_enemies
    L4_2 = L4_2(L5_2)
    L5_2 = L2_2 - L3_2
    return L4_2, L5_2
  end
  L4_2 = false
  return L4_2
end

L9_1.has_active_mine = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = assert
  L2_2 = A0_2._state
  L2_2 = L2_2.mine_for_attack
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._enemy_model
  L2_2 = L2_2.islands
  L2_2 = L2_2[L1_2]
  return L2_2
end

L9_1.get_mine = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2._state
  L1_2 = L1_2.mine_for_attack
  return L1_2
end

L9_1.get_current_mine_id = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.islands
  L1_2 = L1_2.attack
  L1_2 = L1_2.start_at
  return L1_2
end

L9_1.get_attacked_at = L13_1

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._enemy_model
  L2_2 = L2_2.islands
  L2_2 = L2_2[A1_2]
  return L2_2
end

L9_1.get_revenge_mine = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._state
  L1_2 = L1_2.history_id
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.islands_history
  L2_2 = A0_2._state
  L2_2 = L2_2.history_id
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2.type
  L3_2 = L5_1.islands_record
  L3_2 = L3_2.save
  if L2_2 ~= L3_2 then
    L2_2 = L1_2.type
    L3_2 = L5_1.islands_record
    L3_2 = L3_2.looted
    if L2_2 ~= L3_2 then
      L2_2 = log
      L2_2 = L2_2.error
      L3_2 = "history record not attack"
      L2_2(L3_2)
      L2_2 = false
      return L2_2
    end
  end
  L2_2 = L1_2.answered
  L2_2 = L2_2 ~= 0
  return L2_2
end

L9_1.is_revenge_started = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2._state
  L1_2.history_id = nil
end

L9_1.finish_revenge = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L7_2.selected_at = L2_2
  end
end

L9_1.load_enemy_data = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = assert
  L4_2 = A0_2
  L3_2 = A0_2.get_mine
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_alive_enemies
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.load_enemy_data
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  return L3_2
end

L9_1.get_enemies = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = assert
  L3_2 = A0_2
  L2_2 = A0_2.get_mine
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L2_2(L3_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L2_2 = 1
  L3_2 = L5_1.islands_mine_slots
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L7_2 = L1_2
    L6_2 = L1_2.get_units
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = ipairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2.is_dead
      if not L12_2 then
        L12_2 = true
        return L12_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

L9_1.has_alive_enemies = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = assert
  L5_2 = A0_2
  L4_2 = A0_2.get_revenge_mine
  L6_2 = A1_2
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_alive_enemies
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.load_enemy_data
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  return L4_2
end

L9_1.get_revenge_enemies = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = assert
  L5_2 = A1_2
  L4_2(L5_2)
  L4_2 = assert
  L5_2 = next
  L6_2 = A1_2
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L5_2(L6_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L4_2 = assert
  L5_2 = A2_2
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_mine
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_enemies
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2._ctx
  L7_2 = L6_2
  L6_2 = L6_2.server_time
  L6_2 = L6_2(L7_2)
  L8_2 = L4_2
  L7_2 = L4_2.attack
  L7_2(L8_2)
  L7_2 = assert
  L8_2 = L5_2
  L7_2(L8_2)
  L7_2 = assert
  L8_2 = next
  L9_2 = L5_2
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L8_2(L9_2)
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L7_2 = assert
  L8_2 = A3_2
  L7_2(L8_2)
  L7_2 = {}
  L8_2 = ipairs
  L9_2 = A1_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = nil
    L14_2 = L12_2.type
    L15_2 = L5_1.unit_type
    L15_2 = L15_2.hero
    if L14_2 == L15_2 then
      L14_2 = A0_2._ctx
      L14_2 = L14_2.model
      L14_2 = L14_2.islands_heroes
      L15_2 = L12_2.id
      L14_2 = L14_2[L15_2]
      L15_2 = L14_2
      L14_2 = L14_2.dump
      L14_2 = L14_2(L15_2)
      L13_2 = L14_2
    else
      L14_2 = L12_2.type
      L15_2 = L5_1.unit_type
      L15_2 = L15_2.pet
      if L14_2 == L15_2 then
        L14_2 = A0_2._ctx
        L14_2 = L14_2.model
        L14_2 = L14_2.pets
        L15_2 = L12_2.id
        L14_2 = L14_2[L15_2]
        L15_2 = L14_2
        L14_2 = L14_2.dump
        L14_2 = L14_2(L15_2)
        L13_2 = L14_2
      else
        L14_2 = L12_2.type
        L15_2 = L5_1.unit_type
        L15_2 = L15_2.mercenary
        if L14_2 == L15_2 then
          L14_2 = A0_2._ctx
          L14_2 = L14_2.model
          L14_2 = L14_2.mercenaries
          L14_2 = L14_2.islands_attack
          L15_2 = L14_2
          L14_2 = L14_2.dump
          L14_2 = L14_2(L15_2)
          L13_2 = L14_2
        end
      end
    end
    if L13_2 then
      L14_2 = L12_2.type
      L13_2.type = L14_2
      L13_2.selected_at = L6_2
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L7_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    end
  end
  L8_2 = L7_1.create
  L9_2 = L7_2
  L10_2 = L5_2
  L11_2 = A3_2
  L12_2 = A0_2._ctx
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  return L8_2
end

L9_1.create_battle = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L5_2 = assert
  L6_2 = A1_2
  L5_2(L6_2)
  L5_2 = assert
  L6_2 = next
  L7_2 = A1_2
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L6_2(L7_2)
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_revenge_mine
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_revenge_enemies
  L8_2 = A2_2
  L9_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = A0_2._ctx
  L8_2 = L7_2
  L7_2 = L7_2.server_time
  L7_2 = L7_2(L8_2)
  L9_2 = L5_2
  L8_2 = L5_2.attack
  L8_2(L9_2)
  L8_2 = assert
  L9_2 = L6_2
  L8_2(L9_2)
  L8_2 = assert
  L9_2 = next
  L10_2 = L6_2
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L9_2(L10_2)
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L8_2 = assert
  L9_2 = A4_2
  L8_2(L9_2)
  L8_2 = {}
  L9_2 = ipairs
  L10_2 = A1_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = nil
    L15_2 = L13_2.type
    L16_2 = L5_1.unit_type
    L16_2 = L16_2.hero
    if L15_2 == L16_2 then
      L15_2 = A0_2._ctx
      L15_2 = L15_2.model
      L15_2 = L15_2.islands_heroes
      L16_2 = L13_2.id
      L15_2 = L15_2[L16_2]
      L16_2 = L15_2
      L15_2 = L15_2.dump
      L15_2 = L15_2(L16_2)
      L14_2 = L15_2
    else
      L15_2 = L13_2.type
      L16_2 = L5_1.unit_type
      L16_2 = L16_2.pet
      if L15_2 == L16_2 then
        L15_2 = A0_2._ctx
        L15_2 = L15_2.model
        L15_2 = L15_2.pets
        L16_2 = L13_2.id
        L15_2 = L15_2[L16_2]
        L16_2 = L15_2
        L15_2 = L15_2.dump
        L15_2 = L15_2(L16_2)
        L14_2 = L15_2
      else
        L15_2 = L13_2.type
        L16_2 = L5_1.unit_type
        L16_2 = L16_2.mercenary
        if L15_2 == L16_2 then
          L15_2 = A0_2._ctx
          L15_2 = L15_2.model
          L15_2 = L15_2.mercenaries
          L15_2 = L15_2.islands_attack
          L16_2 = L15_2
          L15_2 = L15_2.dump
          L15_2 = L15_2(L16_2)
          L14_2 = L15_2
        end
      end
    end
    if L14_2 then
      L15_2 = L13_2.type
      L14_2.type = L15_2
      L14_2.selected_at = L7_2
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = L8_2
      L17_2 = L14_2
      L15_2(L16_2, L17_2)
    end
  end
  L9_2 = L7_1.create
  L10_2 = L8_2
  L11_2 = L6_2
  L12_2 = A4_2
  L13_2 = A0_2._ctx
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  L9_2.revenge = true
  L9_2.place_id = A2_2
  return L9_2
end

L9_1.create_revenge_battle = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = assert
  L5_2 = A3_2
  L4_2(L5_2)
  L4_2 = log
  L4_2 = L4_2.info
  L5_2 = "islands:get_revenge_params"
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A0_2._state
  L4_2 = L4_2.history_id
  if not L4_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "not found history_record"
    L4_2(L5_2)
    L4_2 = nil
    return L4_2
  end
  L4_2 = A0_2._ctx
  L4_2 = L4_2.model
  L4_2 = L4_2.islands_history
  L5_2 = A0_2._state
  L5_2 = L5_2.history_id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.type
  L6_2 = L5_1.islands_record
  L6_2 = L6_2.save
  if L5_2 ~= L6_2 then
    L5_2 = L4_2.type
    L6_2 = L5_1.islands_record
    L6_2 = L6_2.looted
    if L5_2 ~= L6_2 then
      L5_2 = log
      L5_2 = L5_2.error
      L6_2 = "history record not attack"
      L5_2(L6_2)
      L5_2 = nil
      return L5_2
    end
  end
  L5_2 = nil
  L6_2 = L4_2.answered
  if L6_2 == 0 then
    L6_2 = log
    L6_2 = L6_2.info
    L7_2 = L10_1
    L8_2 = "lock place for revenge"
    L9_2 = A2_2
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = {}
    L6_2.cmd = "islands_lock_revenge"
    L7_2 = {}
    L9_2 = A0_2
    L8_2 = A0_2.get_current_user_id
    L8_2 = L8_2(L9_2)
    L7_2.uid = L8_2
    L7_2.place_id = A2_2
    L6_2.params = L7_2
    L7_2 = math
    L7_2 = L7_2.floor
    L8_2 = A3_2
    L7_2 = L7_2(L8_2)
    L6_2.at = L7_2
    L7_2 = A0_2._ctx
    L8_2 = L7_2
    L7_2 = L7_2.exec_server_command
    L9_2 = L6_2
    L7_2, L8_2 = L7_2(L8_2, L9_2)
    if L7_2 and L8_2 then
      L9_2 = L8_2.locked_mines
      if L9_2 then
        L9_2 = false
        L10_2 = ipairs
        L11_2 = L8_2.locked_mines
        L10_2, L11_2, L12_2 = L10_2(L11_2)
        for L13_2, L14_2 in L10_2, L11_2, L12_2 do
          if L14_2 == A2_2 then
            L9_2 = true
          end
          L15_2 = A0_2._enemy_model
          L15_2 = L15_2.islands
          L15_2 = L15_2[L14_2]
          L15_2.locked_for_revenge = 1
        end
        if not L9_2 then
          L10_2 = log
          L10_2 = L10_2.info
          L11_2 = L10_1
          L12_2 = "failed lock mine"
          L10_2(L11_2, L12_2)
          L10_2 = nil
          return L10_2
        end
        L11_2 = A0_2
        L10_2 = A0_2.get_revenge_total_enemies
        L12_2 = A3_2
        L10_2 = L10_2(L11_2, L12_2)
        L5_2 = L10_2
    end
    else
      L10_2 = A0_2
      L9_2 = A0_2.report_error
      L11_2 = "cmd_err"
      L12_2 = "islands_lock_revenge"
      L13_2 = L8_2
      L14_2 = {}
      L16_2 = A0_2
      L15_2 = A0_2.get_current_user_id
      L15_2 = L15_2(L16_2)
      L14_2.type = L15_2
      L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
      L9_2 = nil
      return L9_2
    end
  else
    L7_2 = A0_2
    L6_2 = A0_2.get_attacked_at
    L6_2 = L6_2(L7_2)
    A3_2 = L6_2
  end
  L6_2 = {}
  L6_2.heroes = A1_2
  L6_2.place_id = A2_2
  L7_2 = A0_2._state
  L7_2 = L7_2.history_id
  L6_2.history_id = L7_2
  L6_2.attacked_at = A3_2
  L6_2.teams_count = L5_2
  return L6_2
end

L9_1.get_revenge_params = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = {}
  L2_2.heroes = A1_2
  L4_2 = A0_2
  L3_2 = A0_2.get_mine
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.is_attacked
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = {}
    L6_2 = A0_2
    L5_2 = A0_2.get_current_user_id
    L5_2 = L5_2(L6_2)
    L4_2.uid = L5_2
    L5_2 = L3_2.id
    L4_2.place_id = L5_2
    L6_2 = A0_2
    L5_2 = A0_2.get_attacked_at
    L5_2 = L5_2(L6_2)
    L4_2.attacked_at = L5_2
    L5_2 = A0_2._ctx
    L6_2 = L5_2
    L5_2 = L5_2.get_me
    L5_2 = L5_2(L6_2)
    L4_2.user = L5_2
    L2_2.attacked_mine = L4_2
  end
  L4_2 = L3_2.id
  L2_2.mine_place_id = L4_2
  return L2_2
end

L9_1.get_attack_params = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L6_1.units
  L2_2 = L2_2.by_id
  L3_2 = tonumber
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.unit_type
  L4_2 = L5_1.unit_type
  L4_2 = L4_2.pet
  if L3_2 == L4_2 then
    L3_2 = A0_2._enemy_model
    L3_2 = L3_2.pets
    L3_2 = L3_2[A1_2]
    return L3_2
  else
    L3_2 = A0_2._enemy_model
    L3_2 = L3_2.heroes
    L3_2 = L3_2[A1_2]
    return L3_2
  end
end

L9_1.get_enemy_unit_model = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L4_2 = A1_2
  L3_2 = A1_2.get_log
  L3_2 = L3_2(L4_2)
  L2_2.log = L3_2
  L3_2 = A1_2.start_id
  L2_2.start_id = L3_2
  L3_2 = L2_2.log
  L3_2 = L3_2.result
  L2_2.result_code = L3_2
  L3_2 = A1_2.revenge
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_revenge_mine
    L5_2 = A1_2.place_id
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      goto lbl_20
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_mine
  L3_2 = L3_2(L4_2)
  ::lbl_20::
  L4_2 = L2_2.log
  L4_2 = L4_2.result
  L5_2 = L5_1.battle_result_code
  L5_2 = L5_2.draw
  if L4_2 ~= L5_2 then
    L4_2 = ipairs
    L5_2 = L2_2.log
    L5_2 = L5_2.enemies
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L10_2 = A0_2
      L9_2 = A0_2.get_enemy_unit_model
      L11_2 = L8_2.id
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = L8_2.is_dead
      if L10_2 then
        L9_2.is_dead = 1
        L9_2.hp_percent = 0
      else
        L10_2 = L8_2.hp_percent
        L9_2.hp_percent = L10_2
        L10_2 = L8_2.mp_percent
        L9_2.mp_percent = L10_2
      end
    end
  end
  L4_2 = A0_2._data_storage
  L5_2 = L4_2
  L4_2 = L4_2.get_changes
  L4_2 = L4_2(L5_2)
  L2_2.enemy_changes = L4_2
  L5_2 = L3_2
  L4_2 = L3_2.is_looted
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_attacked_at
    L4_2 = L4_2(L5_2)
    L5_2 = {}
    L7_2 = A0_2
    L6_2 = A0_2.get_current_user_id
    L6_2 = L6_2(L7_2)
    L5_2.uid = L6_2
    L7_2 = A0_2
    L6_2 = A0_2.get_current_user
    L6_2 = L6_2(L7_2)
    L5_2.user = L6_2
    L6_2 = L3_2.id
    L5_2.place_id = L6_2
    L5_2.attacked_at = L4_2
    L7_2 = L3_2
    L6_2 = L3_2.get_currency
    L6_2 = L6_2(L7_2)
    L5_2.currency = L6_2
    L7_2 = L3_2
    L6_2 = L3_2.dump
    L6_2 = L6_2(L7_2)
    L5_2.mine = L6_2
    L6_2 = A0_2._ctx
    L7_2 = L6_2
    L6_2 = L6_2.get_me
    L6_2 = L6_2(L7_2)
    L5_2.attacker = L6_2
    L7_2 = L3_2
    L6_2 = L3_2.get_locked_conquere_time
    L8_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.locked_conquere_to = L6_2
    L2_2.looted_mine = L5_2
    L5_2 = L3_2.reward_chest
    L2_2.reward_chest = L5_2
    L5_2 = A0_2._state
    L5_2.server_place_id = nil
  end
  L4_2 = L3_2.id
  L2_2.mine_place_id = L4_2
  L4_2 = A0_2._data_storage
  L5_2 = L4_2
  L4_2 = L4_2.commit
  L4_2(L5_2)
  L4_2 = A0_2._state
  L5_2 = L0_1.copy
  L6_2 = A0_2._data_storage
  L6_2 = L6_2.root
  L5_2 = L5_2(L6_2)
  L4_2.current_world = L5_2
  L5_2 = A0_2
  L4_2 = A0_2.store_state
  L4_2(L5_2)
  return L2_2
end

L9_1.process_battle_result = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = nil
  L2_2 = nil
  L4_2 = A0_2
  L3_2 = A0_2.is_revenge_started
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = A0_2._ctx
    L4_2 = L3_2
    L3_2 = L3_2.server_time
    L3_2 = L3_2(L4_2)
    L5_2 = A0_2
    L4_2 = A0_2.get_revenge_total_enemies
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    L1_2 = L4_2
    L2_2 = 0
  else
    L3_2 = A0_2._ctx
    L3_2 = L3_2.model
    L3_2 = L3_2.islands
    L4_2 = L3_2
    L3_2 = L3_2.get_revenge_total_enemies
    L3_2 = L3_2(L4_2)
    L1_2 = L3_2
    L3_2 = A0_2._ctx
    L3_2 = L3_2.model
    L3_2 = L3_2.islands
    L4_2 = L3_2
    L3_2 = L3_2.get_revenge_current_wins
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  end
  L3_2 = L1_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L9_1.get_revenge_progress = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_revenge_started
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2._ctx
    L1_2 = L1_2.model
    L1_2 = L1_2.islands
    L2_2 = L1_2
    L1_2 = L1_2.get_revenge_chest_taken
    L1_2 = L1_2(L2_2)
    if L1_2 then
      goto lbl_13
    end
  end
  L1_2 = 0
  ::lbl_13::
  return L1_2
end

L9_1.get_revenge_chest_taken = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = 0
  L3_2 = pairs
  L4_2 = A0_2._enemy_model
  L4_2 = L4_2.islands
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.get_state
    L10_2 = A1_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L5_1.islands_mining_state
    L9_2 = L9_2.active
    if L8_2 == L9_2 then
      L9_2 = L7_2
      L8_2 = L7_2.get_revenge_alow
      L10_2 = A1_2
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L9_2 = L7_2
        L8_2 = L7_2.is_revenge_looted
        L10_2 = A1_2
        L8_2 = L8_2(L9_2, L10_2)
        if L8_2 then
          L8_2 = L7_2.locked_for_revenge
          if L8_2 == 0 then
            goto lbl_30
          end
        end
        L9_2 = L7_2
        L8_2 = L7_2.get_wins_progress
        L8_2, L9_2 = L8_2(L9_2)
        L2_2 = L2_2 + L8_2
      end
    end
    ::lbl_30::
  end
  return L2_2
end

L9_1.get_revenge_total_enemies = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.is_revenge_started
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = ipairs
  L3_2 = A0_2._enemy_model
  L3_2 = L3_2.islands
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.get_state
    L9_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L5_1.islands_mining_state
    L8_2 = L8_2.active
    if L7_2 == L8_2 then
      L8_2 = L6_2
      L7_2 = L6_2.is_revenge_looted
      L9_2 = A1_2
      L7_2 = L7_2(L8_2, L9_2)
      if not L7_2 then
        L7_2 = L6_2.locked_for_revenge
        if L7_2 ~= 0 then
          L7_2 = false
          return L7_2
        end
      end
    end
  end
  L2_2 = true
  return L2_2
end

L9_1.revenge_completed = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = 0
  L2_2 = A0_2._ctx
  L2_2 = L2_2.model
  L2_2 = L2_2.islands
  L4_2 = L2_2
  L3_2 = L2_2.get_revenge_total_enemies
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_revenge_current_wins
  L4_2 = L4_2(L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.get_revenge_chest_taken
  L5_2 = L5_2(L6_2)
  L6_2 = L6_1.revenge_chests
  L6_2 = L6_2.by_teams
  L6_2 = L6_2[L3_2]
  if L6_2 then
    L6_2 = L6_1.revenge_chests
    L6_2 = L6_2.by_teams
    L6_2 = L6_2[L3_2]
    L6_2 = L6_2.chests
  end
  if L6_2 then
    L7_2 = #L6_2
    if L5_2 ~= L7_2 then
      goto lbl_26
    end
  end
  do return L1_2 end
  ::lbl_26::
  L7_2 = L5_2 + 1
  L8_2 = #L6_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L6_2[L10_2]
    L11_2 = L11_2.target_wins
    if L4_2 >= L11_2 then
      L1_2 = L1_2 + 1
    else
      break
    end
  end
  return L1_2
end

L9_1.check_not_opened_revenge_chests = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2._ctx
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = ipairs
  L3_2 = A0_2._enemy_model
  L3_2 = L3_2.islands
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.get_state
    L9_2 = L1_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L5_1.islands_mining_state
    L8_2 = L8_2.active
    if L7_2 == L8_2 then
      L9_2 = L6_2
      L8_2 = L6_2.get_revenge_alow
      L10_2 = L1_2
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L8_2 = true
        return L8_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

L9_1.can_start_revenge = L13_1
return L9_1
