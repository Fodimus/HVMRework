local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.player_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.guild_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.rewards_fill"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.guild.manage.guild_members_delegate"
L9_1 = L9_1(L10_1)

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.type
  if L1_2 == "quantums_chest" then
    L1_2 = A0_2.id
    if L1_2 then
      L1_2 = L8_1.get_pairs_chest_descr
      L2_2 = A0_2
      return L1_2(L2_2)
    end
  end
  return
end

L11_1 = L0_1.class
L11_1 = L11_1()
L11_1.widgetType = 1
L11_1.size = 36

function L12_1(A0_2, A1_2, A2_2, A3_2)
  A0_2.index = A2_2
  A0_2.data = A1_2
  A0_2.window = A3_2
end

L11_1._init = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "base_container"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "separator_container"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L2_2.visible = true
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "index"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.index
  if L5_2 then
    L5_2 = L5_1.int_to_string
    L6_2 = A0_2.index
    L5_2 = L5_2(L6_2)
    if L5_2 then
      goto lbl_21
    end
  end
  L5_2 = "-"
  ::lbl_21::
  L4_2.caption = L5_2
  L4_2 = L2_1.fill_player_cell
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "user_icon"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.data
  L4_2(L5_2, L6_2)
  L4_2 = L3_1.set_shrinked_name
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "user_name"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.data
  L6_2 = L6_2.name
  L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "user_role"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_1.get_hq_member_role
  L6_2 = A0_2.data
  L6_2 = L6_2.role
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "user_rating"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.data
  L5_2 = L5_2.challenge_scores
  if not L5_2 then
    L5_2 = 0
  end
  if 0 < L5_2 then
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "points"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L5_1.int_to_string
    L8_2 = L5_2
    L7_2 = L7_2(L8_2)
    L6_2.caption = L7_2
  else
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "points"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.caption = "-"
  end
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "task_icon"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.window
  L7_2 = L7_2.task_icon
  L6_2.image = L7_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "bg"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L3_1.setup_top_element_bg
  L8_2 = L6_2
  L9_2 = A0_2.data
  L9_2 = L9_2.uid
  L10_2 = L1_1.instance
  L10_2 = L10_2.user_id
  L9_2 = L9_2 == L10_2
  L7_2(L8_2, L9_2)
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "user_donate_label"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.visible = false
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "info"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2
  L7_2 = L7_2.eventMouseButtonClick
  
  function L9_2(...)
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.onItemClick
    L2_3 = A0_2.data
    L3_3 = -1
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.data
  L7_2 = L7_2.left
  if L7_2 then
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "user_left_label"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = true
  else
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "user_left_label"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = false
  end
  L8_2 = A0_2
  L7_2 = A0_2.fill_list_rewards
  L9_2 = A1_2
  L7_2(L8_2, L9_2)
end

L11_1.updateWidget = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = require
  L4_2 = "window.player_info_modal"
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.load_and_show
  L4_2 = A0_2.data
  L4_2 = L4_2.uid
  L5_2 = {}
  L5_2.edit_guild = true
  L5_2.skip_guild_info = true
  L3_2(L4_2, L5_2)
end

L11_1.onItemClick = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "reward_container"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.destroyAllChilds
  L3_2(L4_2)
  L2_2.visible = false
  L3_2 = A0_2.index
  if L3_2 then
    L3_2 = A0_2.window
    L3_2 = L3_2.challenge_def
    if L3_2 then
      L3_2 = A0_2.window
      L3_2 = L3_2.challenge_rewards
      if L3_2 then
        L2_2.visible = true
        L3_2 = A0_2.window
        L3_2 = L3_2.challenge_rewards
        L4_2 = {}
        L5_2 = L3_2.rewards
        if L5_2 then
          L5_2 = L3_2.rewards
          L5_2 = #L5_2
          if 0 < L5_2 then
            L5_2 = table
            L5_2 = L5_2.insert
            L6_2 = L4_2
            L7_2 = {}
            L7_2.type = "all_rewards"
            L8_2 = L3_2.rewards
            L7_2.rewards = L8_2
            L8_2 = A0_2.window
            L8_2 = L8_2.window
            L8_2 = L8_2.all_rewards_popup
            L7_2.popup = L8_2
            L5_2(L6_2, L7_2)
          end
        end
        L5_2 = L3_2.chest_id
        if not L5_2 then
          L6_2 = L3_2.chests_ids
          L5_2 = L6_2 or L5_2
          if L6_2 then
            L6_2 = L3_2.chests_ids
            L7_2 = A0_2.index
            L5_2 = L6_2[L7_2]
          end
        end
        if L5_2 and 0 < L5_2 then
          L6_2 = L1_1.instance
          L6_2 = L6_2.ds
          L6_2 = L6_2.pair_chests
          L6_2 = L6_2[L5_2]
          L7_2 = L6_2
          L6_2 = L6_2.get_quantums_configuration
          L6_2, L7_2, L8_2 = L6_2(L7_2)
          L9_2 = table
          L9_2 = L9_2.insert
          L10_2 = L4_2
          L11_2 = {}
          L11_2.type = "quantums_chest"
          L12_2 = L6_2 * L7_2
          L11_2.count = L12_2
          L11_2.id = L5_2
          L11_2.chest_id = L5_2
          L9_2(L10_2, L11_2)
        end
        L6_2 = L7_1.fill_reawrds_with_cup
        L7_2 = L2_2
        L8_2 = L4_2
        L9_2 = {}
        L10_2 = A0_2.window
        L10_2 = L10_2.window
        L10_2 = L10_2.item_popup
        L9_2.popup = L10_2
        L10_2 = L10_1
        L9_2.get_popup_text = L10_2
        L6_2(L7_2, L8_2, L9_2)
      end
    end
  end
end

L11_1.fill_list_rewards = L12_1
L12_1 = L0_1.class
L12_1 = L12_1()
L12_1.widgetType = 2
L12_1.size = 36

function L13_1(A0_2, A1_2)
  A0_2.window = A1_2
end

L12_1._init = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "base_container"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "separator_container"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L2_2.visible = false
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "separator_text"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = TRSTR
    L5_2 = L5_2["guild_expedition.no_participate"]
    L4_2.caption = L5_2
  end
end

L12_1.updateWidget = L13_1

function L13_1(A0_2, A1_2, A2_2)
end

L12_1.onItemClick = L13_1
L13_1 = L0_1.class
L14_1 = L9_1
L13_1 = L13_1(L14_1)

function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2
  A0_2.task_icon = A4_2
  A0_2.participants = A3_2
  L5_2 = A1_2.challenge_def
  A0_2.challenge_def = L5_2
  L5_2 = A1_2.challenge_rewards
  A0_2.challenge_rewards = L5_2
  A0_2.window = A1_2
  L5_2 = L13_1.baseclass
  L5_2 = L5_2._init
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
  A0_2.cell_layout = "ui/challenge/guild_member_cell.layout"
end

L13_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.fill_members
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = {}
  A0_2.items = L1_2
  L1_2 = true
  L2_2 = ipairs
  L3_2 = A0_2.participants
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = nil
    L8_2 = L6_2.challenge_scores
    if 0 < L8_2 then
      L8_2 = L11_1
      L9_2 = L6_2
      L10_2 = L5_2
      L11_2 = A0_2
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      L7_2 = L8_2
    else
      if L1_2 then
        L1_2 = false
        L8_2 = table
        L8_2 = L8_2.insert
        L9_2 = A0_2.items
        L10_2 = L12_1
        L11_2 = A0_2
        L10_2, L11_2 = L10_2(L11_2)
        L8_2(L9_2, L10_2, L11_2)
      end
      L8_2 = L11_1
      L9_2 = L6_2
      L10_2 = nil
      L11_2 = A0_2
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      L7_2 = L8_2
    end
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2.items
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
end

L13_1.fill_members = L14_1

function L14_1(A0_2, A1_2)
end

L13_1.update_online = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = A0_2.items
  L1_2 = #L1_2
  return L1_2
end

L13_1.getItemsCount = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.items
  L3_2 = A1_2 + 1
  L2_2 = L2_2[L3_2]
  return L2_2
end

L13_1.getItemData = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = A3_2.update
  if L4_2 then
    L5_2 = A2_2
    L4_2 = A2_2.updateWidget
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
end

L13_1.updateWidget = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A1_2
  L3_2 = A1_2.onItemClick
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L13_1.onItemClick = L14_1
return L13_1
