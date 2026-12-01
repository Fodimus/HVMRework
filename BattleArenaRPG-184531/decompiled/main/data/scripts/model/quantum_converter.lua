local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.random"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.unit_utils"
L4_1 = L4_1(L5_1)
L5_1 = {}

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2
  L5_2 = A0_2.state
  L6_2 = A1_2.id
  L5_2.last_id = L6_2
  L5_2 = A0_2.hero_info
  L5_2.hero_id = A2_2
  L5_2 = A0_2.hero_info
  L5_2.hero_tag = A3_2
  L5_2 = A0_2.hero_info
  L5_2.changes = A4_2
end

L5_1.set_info = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.inventory
  L5_2 = L4_2
  L4_2 = L4_2.get_hero_stones
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A3_2 or L5_2
  if not A3_2 then
    L5_2 = 1
  end
  L6_2 = L2_1.action_settings
  L6_2 = L6_2.quantum_converter_stone_count
  L6_2 = L5_2 * L6_2
  L7_2 = L4_2 >= L6_2
  return L7_2
end

L5_1.can_be_convert = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = pairs
  L3_2 = A0_2.tags
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if L6_2 == A1_2 then
      L7_2 = true
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end

L5_1.check_tag = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2[A2_2]
  L4_2 = A0_2[A1_2]
  A0_2[A2_2] = L4_2
  A0_2[A1_2] = L3_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L3_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = #A0_2
  while 0 < L3_2 do
    L5_2 = L2_2
    L4_2 = L2_2.random
    L6_2 = 1
    L7_2 = #A0_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = L6_1
    L6_2 = A0_2
    L7_2 = L4_2
    L8_2 = L3_2
    L5_2(L6_2, L7_2, L8_2)
    L3_2 = L3_2 - 1
  end
  return A0_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L2_1.units
  L7_2 = L7_2.by_id_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L4_1.can_be_dropped
    L12_2 = L10_2
    L13_2 = A4_2
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L11_2 = L10_2.id
      if L11_2 ~= A2_2 then
        L12_2 = A0_2
        L11_2 = A0_2.check_hero_available
        L13_2 = L10_2
        L14_2 = A1_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        if L11_2 then
          L11_2 = L5_1.check_tag
          L12_2 = L10_2
          L13_2 = A3_2
          L11_2 = L11_2(L12_2, L13_2)
          if L11_2 then
            L11_2 = table
            L11_2 = L11_2.insert
            L12_2 = L5_2
            L13_2 = L10_2.id
            L11_2(L12_2, L13_2)
          end
        end
      end
    end
  end
  return L5_2
end

L5_1.get_heroes_for_converter = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.root
  L3_2 = L3_2.heroes
  L4_2 = A1_2.id
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.is_unlocked
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = A1_2.get_level
    L4_2 = A2_2 >= L4_2
  end
  return L4_2
end

L5_1.check_hero_available = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L5_2 = L5_2.pvp_arena
  L6_2 = L5_2
  L5_2 = L5_2.get_current_league
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_heroes_for_converter
  L8_2 = L5_2
  L9_2 = A2_2
  L10_2 = A3_2
  L11_2 = A4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L7_2 = A1_2.rand
  L8_2 = L7_2
  L7_2 = L7_2.rand32
  L7_2 = L7_2(L8_2)
  L8_2 = A0_2.state
  L8_2.seed = L7_2
  L8_2 = L7_1
  L9_2 = L6_2
  L10_2 = L7_2
  return L8_2(L9_2, L10_2)
end

L5_1.get_converter_list = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = ""
  L3_2 = #A1_2
  if L3_2 == 1 then
    L3_2 = tostring
    L4_2 = A1_2[1]
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  else
    L3_2 = table
    L3_2 = L3_2.concat
    L4_2 = A1_2
    L5_2 = ";"
    L3_2 = L3_2(L4_2, L5_2)
    L2_2 = L3_2
  end
  L3_2 = A0_2.state
  L3_2.stone_list = L2_2
end

L5_1.set_converter_list = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = tostring
  L3_2 = A0_2.state
  L3_2 = L3_2.stone_list
  L2_2 = L2_2(L3_2)
  if L2_2 == "0" then
    L3_2 = nil
    return L3_2
  end
  L3_2 = string
  L3_2 = L3_2.gmatch
  L4_2 = L2_2
  L5_2 = "([^;]+)"
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = tonumber
    L10_2 = L6_2
    L9_2, L10_2 = L9_2(L10_2)
    L7_2(L8_2, L9_2, L10_2)
  end
  return L1_2
end

L5_1.get_rewards = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_rewards
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = L1_2[1]
  L3_2 = A0_2.hero_info
  L3_2 = L3_2.changes
  L4_2 = L2_1.action_settings
  L4_2 = L4_2.quantum_converter_stone_out
  L3_2 = L3_2 * L4_2
  return L2_2, L3_2
end

L5_1.get_actual_reward = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2.stone_list = 0
  L1_2 = A0_2.state
  L1_2.replace_count = 0
  L1_2 = A0_2.hero_info
  L1_2.hero_id = 0
  L1_2 = A0_2.hero_info
  L1_2.hero_tag = 0
  L1_2 = A0_2.hero_info
  L1_2.changes = 0
end

L5_1.reset = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2
  L3_2 = A0_2.get_rewards
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L3_2[1]
  L5_2 = table
  L5_2 = L5_2.remove
  L6_2 = L3_2
  L7_2 = 1
  L5_2(L6_2, L7_2)
  L5_2 = next
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L5_2 = A0_2.hero_info
    L5_2 = L5_2.hero_id
    L6_2 = A0_2.hero_info
    L6_2 = L6_2.hero_tag
    L8_2 = A0_2
    L7_2 = A0_2.get_converter_list
    L9_2 = A1_2
    L10_2 = L5_2
    L11_2 = L6_2
    L12_2 = A2_2
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    L3_2 = L7_2
    L7_2 = L3_2[1]
    if L7_2 == L4_2 then
      L7_2 = #L3_2
      if 1 < L7_2 then
        L7_2 = A0_2.state
        L7_2 = L7_2.seed
        L8_2 = L3_1
        L9_2 = L7_2
        L8_2 = L8_2(L9_2)
        L10_2 = L8_2
        L9_2 = L8_2.random
        L11_2 = 2
        L12_2 = #L3_2
        L9_2 = L9_2(L10_2, L11_2, L12_2)
        L10_2 = L6_1
        L11_2 = L3_2
        L12_2 = L9_2
        L13_2 = 1
        L10_2(L11_2, L12_2, L13_2)
      end
    end
  end
  L5_2 = A0_2.state
  L6_2 = A0_2.state
  L6_2 = L6_2.replace_count
  L6_2 = L6_2 + 1
  L5_2.replace_count = L6_2
  L6_2 = A0_2
  L5_2 = A0_2.set_converter_list
  L7_2 = L3_2
  L5_2(L6_2, L7_2)
  L5_2 = true
  return L5_2
end

L5_1.replace_reward = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.exec_time
  L4_2 = A0_2
  L3_2 = A0_2.get_actual_reward
  L3_2, L4_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.actions
  L6_2 = L5_2
  L5_2 = L5_2.get
  L7_2 = "quantum_converter"
  L8_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L5_2.active
  if L6_2 then
    L6_2 = A0_2.state
    L6_2 = L6_2.last_id
    if L6_2 == 0 then
      goto lbl_61
    end
    L6_2 = L5_2.def
    L6_2 = L6_2.id
    L7_2 = A0_2.state
    L7_2 = L7_2.last_id
    if L6_2 == L7_2 then
      goto lbl_61
    end
  end
  L6_2 = L2_1.units
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L3_2]
  L6_2 = L6_2.soul_stone_id
  L7_2 = {}
  L8_2 = {}
  L8_2.id = L6_2
  L9_2 = L1_1.reward_type
  L9_2 = L9_2.item
  L8_2.type = L9_2
  L8_2.amount = L4_2
  L7_2[1] = L8_2
  L8_2 = A1_2.ds
  L8_2 = L8_2.inbox
  L9_2 = L8_2
  L8_2 = L8_2.add_mail
  L10_2 = {}
  L11_2 = L1_1.mail_type
  L11_2 = L11_2.default_reward
  L10_2.type = L11_2
  L11_2 = {}
  L11_2.button = "take"
  L11_2.quantum_converter = true
  L11_2.mechanics = "quantum_converter"
  L10_2.text_params = L11_2
  L10_2.title = "quantum_converter.mail.last_reward_title"
  L10_2.text = "quantum_converter.mail.last_reward_text"
  L10_2.rewards = L7_2
  L10_2.accept_action = "get_mail_reward"
  L11_2 = L2_1.settings
  L11_2 = L11_2.quantum_converter_mail_lifetime
  L11_2 = L2_2 + L11_2
  L10_2.remove_at = L11_2
  L8_2(L9_2, L10_2)
  L9_2 = A0_2
  L8_2 = A0_2.reset
  L8_2(L9_2)
  ::lbl_61::
end

L5_1.process_login = L8_1
return L5_1
