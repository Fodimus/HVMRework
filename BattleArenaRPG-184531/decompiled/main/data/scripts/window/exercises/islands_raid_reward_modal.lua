local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.campaign.stage_multi_raid_reward_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L6_1.parent_visible = true
L6_1.name = "islands_raid_reward_modal"

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = L6_1.baseclass
  L5_2 = L5_2._init
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  if not A1_2 then
    return
  end
  L2_2 = L3_1.exercises
  L2_2 = L2_2.by_id
  L3_2 = A0_2.stage_info
  L3_2 = L3_2.stage_def
  L3_2 = L3_2.exercise_id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.special_stages
  L5_2 = L4_2
  L4_2 = L4_2.get_day_starts
  L6_2 = L3_2
  L7_2 = A0_2.stage_info
  L7_2 = L7_2.stage_def
  L7_2 = L7_2.exercise_id
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "try_amount"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["map.stage_raid_reward.try_amount"]
  L10_2 = L5_2 - L4_2
  L11_2 = A0_2.raid_count
  L10_2 = L10_2 + L11_2
  L10_2 = L10_2 - A1_2
  L8_2.try_amount = L10_2
  L10_2 = L5_2 or L10_2
  if not L5_2 then
    L10_2 = 0
  end
  L8_2.total_try_amount = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
end

L6_1.update_spent_counter = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.exercises
  L3_2 = L3_2.by_id
  L4_2 = A0_2.stage_info
  L4_2 = L4_2.stage_def
  L4_2 = L4_2.exercise_id
  L3_2 = L3_2[L4_2]
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.special_stages
  L5_2 = L4_2
  L4_2 = L4_2.get_day_starts
  L6_2 = L2_2
  L7_2 = L3_2.id
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if 0 < L5_2 and L5_2 <= L4_2 then
    L7_2 = A0_2
    L6_2 = A0_2.show_msg_popup
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "raid"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = TRSTR
    L9_2 = L9_2["stagedetail.need_more_chaces_for_raid"]
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = false
    return L6_2
  end
  L6_2 = L6_1.baseclass
  L6_2 = L6_2.check_raid
  L7_2 = A0_2
  L8_2 = A1_2
  return L6_2(L7_2, L8_2)
end

L6_1.check_raid = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.single_raid
  if L2_2 then
    L2_2 = L3_1.exercises
    L2_2 = L2_2.by_id
    L3_2 = A0_2.stage_info
    L3_2 = L3_2.stage_def
    L3_2 = L3_2.exercise_id
    L2_2 = L2_2[L3_2]
    L3_2 = L2_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.special_stages
    L4_2 = L3_2
    L3_2 = L3_2.get_day_starts
    L5_2 = now
    L6_2 = A0_2.stage_info
    L6_2 = L6_2.stage_def
    L6_2 = L6_2.exercise_id
    L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
    L5_2 = L4_2 - L3_2
    A0_2.chances_left = L5_2
  end
  L2_2 = L6_1.baseclass
  L2_2 = L2_2.update_continue_btns
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L6_1.update_continue_btns = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "common_energy_label"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "try_amount_label"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L2_2 = A0_2
  L1_2 = A0_2.update_spent_counter
  L3_2 = 0
  L1_2(L2_2, L3_2)
end

L6_1.configure_spend_lables = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2.cell_type
  if L3_2 ~= "bonus" then
    L4_2 = A1_2
    L3_2 = A1_2.findWidget
    L5_2 = "gold"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = false
    L4_2 = A1_2
    L3_2 = A1_2.findWidget
    L5_2 = "exp"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L5_1.setup_exp_color
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "exp"
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L5_2(L6_2, L7_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "energy"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "reward_label"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = TRSTR
    L5_2 = L5_2["map.stage_raid_reward.got"]
    L4_2.caption = L5_2
    L5_2 = A0_2.cell_type
    if L5_2 == "raid" then
      L5_2 = "+"
      L6_2 = L4_1.int_to_string
      L7_2 = A2_2.exp
      L6_2 = L6_2(L7_2)
      L7_2 = "#ffffff"
      L8_2 = TRSTR
      L8_2 = L8_2.icon_exp
      L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
      L3_2.caption = L5_2
      L5_2 = L3_1.exercises
      L5_2 = L5_2.by_id
      L6_2 = A0_2.stage_info
      L6_2 = L6_2.stage_def
      L6_2 = L6_2.exercise_id
      L5_2 = L5_2[L6_2]
      L6_2 = L2_1.instance
      L7_2 = L6_2
      L6_2 = L6_2.server_time
      L6_2 = L6_2(L7_2)
      L7_2 = L2_1.instance
      L7_2 = L7_2.model
      L7_2 = L7_2.special_stages
      L8_2 = L7_2
      L7_2 = L7_2.get_day_starts
      L9_2 = L6_2
      L10_2 = A0_2.stage_info
      L10_2 = L10_2.stage_def
      L10_2 = L10_2.exercise_id
      L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "try_amount"
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = L0_1.format
      L11_2 = {}
      L12_2 = TRSTR
      L12_2 = L12_2["map.stage_raid_reward.try_amount"]
      L13_2 = L8_2 - L7_2
      L14_2 = A0_2.raid_count
      L13_2 = L13_2 + L14_2
      L14_2 = A2_2.raid_number
      L13_2 = L13_2 - L14_2
      L11_2.try_amount = L13_2
      L13_2 = L8_2 or L13_2
      if not L8_2 then
        L13_2 = 0
      end
      L11_2.total_try_amount = L13_2
      L11_2[1] = L12_2
      L10_2 = L10_2(L11_2)
      L9_2.caption = L10_2
    end
    L5_2 = A0_2.cell_type
    if L5_2 ~= "total_rewards" then
      L5_2 = A0_2.single_raid
    end
    if L5_2 then
      L6_2 = L3_2
      L5_2 = L3_2.setUserString
      L7_2 = "create_fireworks"
      L8_2 = "exp"
      L5_2(L6_2, L7_2, L8_2)
      L6_2 = L3_2
      L5_2 = L3_2.setUserString
      L7_2 = "item_amount"
      L8_2 = A0_2.total_rewards
      L8_2 = L8_2.exp
      if not L8_2 then
        L8_2 = A2_2.exp
      end
      L5_2(L6_2, L7_2, L8_2)
      L5_2 = "+"
      L6_2 = L4_1.int_to_string
      L7_2 = A0_2.total_rewards
      L7_2 = L7_2.exp
      if not L7_2 then
        L7_2 = A2_2.exp
      end
      L6_2 = L6_2(L7_2)
      L7_2 = "#ffffff"
      L8_2 = TRSTR
      L8_2 = L8_2.icon_exp
      L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
      L3_2.caption = L5_2
      L5_2 = A0_2.total_rewards
      L7_2 = A1_2
      L6_2 = A1_2.findWidget
      L8_2 = "resources_panel"
      L6_2 = L6_2(L7_2, L8_2)
      L5_2.resource_widget = L6_2
    end
  else
    L3_2 = A0_2.baseclass
    L3_2 = L3_2.update_reward_texts
    L4_2 = A0_2
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
end

L6_1.update_reward_texts = L7_1
return L6_1
