local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.campaign.stage_raid_rewards_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.item_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.modifiers"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.parent_visible = true
L10_1.name = "stage_multi_raid_reward_modal"
L11_1 = 0.2
L12_1 = 0.05
L13_1 = 0.05
L14_1 = 0
L15_1 = 10
L16_1 = 5
L17_1 = 318

function L18_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = L10_1.baseclass
  L5_2 = L5_2._init
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
end

L10_1._init = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L2_2
    L10_2 = L7_2.loot
    L8_2(L9_2, L10_2)
  end
  L3_2 = L3_1.combine_rewards
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.id
    L1_2[L9_2] = L8_2
  end
  return L1_2
end

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2.total_rewards
  L2_2.exp = 0
  L2_2 = A0_2.total_rewards
  L2_2.gold = 0
  L2_2 = ipairs
  L3_2 = A0_2.rewards
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = ipairs
    L8_2 = L6_2.loot
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = next
      L13_2 = A0_2.total_rewards
      L12_2 = L12_2(L13_2)
      if L12_2 then
        L12_2 = false
        L13_2 = ipairs
        L14_2 = A0_2.total_rewards
        L13_2, L14_2, L15_2 = L13_2(L14_2)
        for L16_2, L17_2 in L13_2, L14_2, L15_2 do
          L18_2 = L17_2.id
          L19_2 = L11_2.id
          if L18_2 == L19_2 then
            L18_2 = L17_2.amount
            L19_2 = L11_2.amount
            L18_2 = L18_2 + L19_2
            L17_2.amount = L18_2
            L12_2 = true
            break
          end
        end
        if L12_2 == false then
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = A0_2.total_rewards
          L15_2 = L0_1.copy
          L16_2 = L11_2
          L15_2, L16_2, L17_2, L18_2, L19_2 = L15_2(L16_2)
          L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
        end
      else
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = A0_2.total_rewards
        L14_2 = L0_1.copy
        L15_2 = L11_2
        L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L14_2(L15_2)
        L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
      end
    end
    L7_2 = A0_2.total_rewards
    L8_2 = A0_2.total_rewards
    L8_2 = L8_2.exp
    L9_2 = L6_2.exp
    L8_2 = L8_2 + L9_2
    L7_2.exp = L8_2
    L7_2 = A0_2.total_rewards
    L8_2 = A0_2.total_rewards
    L8_2 = L8_2.gold
    L9_2 = L6_2.money
    L8_2 = L8_2 + L9_2
    L7_2.gold = L8_2
    L7_2 = ipairs
    L8_2 = L6_2.bonus
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2.id
      L12_2 = A1_2[L12_2]
      if L12_2 then
        L12_2 = L11_2.id
        L12_2 = A1_2[L12_2]
        L13_2 = L11_2.id
        L13_2 = A1_2[L13_2]
        L13_2 = L13_2.amount
        L14_2 = L11_2.amount
        L13_2 = L13_2 + L14_2
        L12_2.amount = L13_2
      else
        L12_2 = L11_2.id
        L13_2 = L0_1.copy
        L14_2 = L11_2
        L13_2 = L13_2(L14_2)
        A1_2[L12_2] = L13_2
      end
    end
  end
end

L10_1.count_total_rewards = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  if A0_2 <= 1 then
    L1_2 = 1
    return L1_2
  end
  L1_2 = 1
  L2_2 = math
  L2_2 = L2_2.max
  L3_2 = A0_2 - L1_2
  L4_2 = L15_1
  L3_2 = L3_2 / L4_2
  L4_2 = 1
  return L2_2(L3_2, L4_2)
end

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWindowButtonWidget
  L3_2 = "close"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  A0_2.lock_btns = true
  L1_2 = Sandbox
  L1_2 = L1_2.LuaThread
  
  function L2_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3
    L0_3 = A0_2.root
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "container"
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = A0_2.root
    L2_3 = L1_3
    L1_3 = L1_3.findWidget
    L3_3 = "raid_panel"
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.create_updater
    L4_3 = L0_3
    L2_3 = L2_3(L3_3, L4_3)
    A0_2.scroll_updater = L2_3
    L0_3.visibleVScroll = false
    L0_3.needMouse = false
    L0_3.manualScroll = false
    A0_2.position_y = 0
    L2_3 = {}
    L3_3 = L18_1
    L4_3 = A0_2.rewards
    L3_3 = L3_3(L4_3)
    L4_3 = A0_2.single_raid
    if not L4_3 then
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.update_progress_item
      L6_3 = 0
      L7_3 = A0_2.rewards
      L7_3 = #L7_3
      L8_3 = L0_3
      L9_3 = L1_3
      L4_3(L5_3, L6_3, L7_3, L8_3, L9_3)
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.pause
      L6_3 = 0.1
      L4_3(L5_3, L6_3)
    end
    L4_3 = 1
    L5_3 = 1
    L6_3 = ipairs
    L7_3 = A0_2.rewards
    L6_3, L7_3, L8_3 = L6_3(L7_3)
    for L9_3, L10_3 in L6_3, L7_3, L8_3 do
      L11_3 = A0_2.single_raid
      if L11_3 then
        A0_2.cell_type = "raid"
      else
        A0_2.cell_type = "total_rewards"
      end
      L10_3.raid_number = L9_3
      L11_3 = A0_2.single_raid
      if not L11_3 then
        L11_3 = A0_2
        L12_3 = L11_3
        L11_3 = L11_3.update_spent_counter
        L13_3 = L9_3
        L11_3(L12_3, L13_3)
        if L9_3 ~= L4_3 then
          L11_3 = A0_2.rewards
          L11_3 = #L11_3
        end
        if L9_3 == L11_3 then
          L11_3 = A0_2
          L12_3 = L11_3
          L11_3 = L11_3.pause
          L13_3 = L12_1
          L11_3(L12_3, L13_3)
          L11_3 = A0_2
          L12_3 = L11_3
          L11_3 = L11_3.update_progress_item
          L13_3 = L9_3
          L14_3 = A0_2.rewards
          L14_3 = #L14_3
          L15_3 = L0_3
          L16_3 = L1_3
          L11_3(L12_3, L13_3, L14_3, L15_3, L16_3)
          L11_3 = math
          L11_3 = L11_3.ceil
          L12_3 = L15_1
          L12_3 = L9_3 / L12_3
          L11_3 = L11_3(L12_3)
          L4_3 = L4_3 + L11_3
          L5_3 = L5_3 + 1
        end
      else
        L11_3 = A0_2
        L12_3 = L11_3
        L11_3 = L11_3.start_anim
        L11_3(L12_3)
        L11_3 = A0_2
        L12_3 = L11_3
        L11_3 = L11_3.fill_cell
        L13_3 = L10_3
        L14_3 = L0_3
        L15_3 = L1_3
        L16_3 = L3_3
        L11_3(L12_3, L13_3, L14_3, L15_3, L16_3)
      end
    end
    L6_3 = A0_2
    L7_3 = L6_3
    L6_3 = L6_3.count_total_rewards
    L8_3 = L2_3
    L6_3(L7_3, L8_3)
    L6_3 = {}
    L7_3 = A0_2.stage_info
    L7_3 = L7_3.type
    L8_3 = "_raid"
    L7_3 = L7_3 .. L8_3
    L8_3 = tostring
    L9_3 = A0_2.stage_info
    L9_3 = L9_3.stage_def
    L9_3 = L9_3.chapter_id
    if not L9_3 then
      L9_3 = A0_2.stage_info
      L9_3 = L9_3.stage_def
      L9_3 = L9_3.exercise_id
    end
    L8_3 = L8_3(L9_3)
    L6_3.k1 = L8_3
    L8_3 = tostring
    L9_3 = A0_2.stage_info
    L9_3 = L9_3.stage_def
    L9_3 = L9_3.id
    L8_3 = L8_3(L9_3)
    L6_3.k2 = L8_3
    L8_3 = tostring
    L9_3 = A0_2.stage_info
    L9_3 = L9_3.stage_def
    L9_3 = L9_3.level
    if not L9_3 then
      L9_3 = A0_2.stage_info
      L9_3 = L9_3.stage_def
      L9_3 = L9_3.stage_level
    end
    L8_3 = L8_3(L9_3)
    L6_3.k3 = L8_3
    L6_3[1] = L7_3
    L7_3 = A0_2.total_rewards
    L7_3 = L7_3.gold
    if 0 < L7_3 then
      L7_3 = application
      L7_3 = L7_3.stat
      L8_3 = L7_3
      L7_3 = L7_3.receive
      L9_3 = {}
      L9_3.currency = "gold"
      L10_3 = A0_2.total_rewards
      L10_3 = L10_3.gold
      L9_3.amount = L10_3
      L9_3.mechanics = L6_3
      L10_3 = L2_1.instance
      L10_3 = L10_3.model
      L10_3 = L10_3.user
      L10_3 = L10_3.resources
      L10_3 = L10_3.gold
      L9_3.value = L10_3
      L7_3(L8_3, L9_3)
    end
    L7_3 = A0_2.total_rewards
    L7_3 = L7_3.exp
    if 0 < L7_3 then
      L7_3 = application
      L7_3 = L7_3.stat
      L8_3 = L7_3
      L7_3 = L7_3.receive
      L9_3 = {}
      L9_3.currency = "exp"
      L10_3 = A0_2.total_rewards
      L10_3 = L10_3.exp
      L9_3.amount = L10_3
      L9_3.mechanics = L6_3
      L7_3(L8_3, L9_3)
    end
    L7_3 = A0_2.total_rewards
    L7_3 = L7_3[1]
    if L7_3 then
      L7_3 = L3_1.stat_rewards
      L8_3 = A0_2.total_rewards
      L9_3 = L6_3
      L7_3(L8_3, L9_3)
    end
    L7_3 = A0_2.single_raid
    if not L7_3 then
      L7_3 = A0_2
      L8_3 = L7_3
      L7_3 = L7_3.pause
      L9_3 = 0.05
      L7_3(L8_3, L9_3)
      A0_2.cell_type = "total_rewards"
      L7_3 = A0_2
      L8_3 = L7_3
      L7_3 = L7_3.start_anim
      L7_3(L8_3)
      L7_3 = A0_2
      L8_3 = L7_3
      L7_3 = L7_3.fill_cell
      L9_3 = A0_2.total_rewards
      L10_3 = L0_3
      L11_3 = L1_3
      L7_3(L8_3, L9_3, L10_3, L11_3)
    end
    L7_3 = {}
    L8_3 = pairs
    L9_3 = L2_3
    L8_3, L9_3, L10_3 = L8_3(L9_3)
    for L11_3, L12_3 in L8_3, L9_3, L10_3 do
      L13_3 = L12_3.exp
      if not L13_3 then
        L13_3 = 0
      end
      L12_3.exp = L13_3
      L13_3 = table
      L13_3 = L13_3.insert
      L14_3 = L7_3
      L15_3 = L12_3
      L13_3(L14_3, L15_3)
    end
    L8_3 = table
    L8_3 = L8_3.sort
    L9_3 = L7_3
    
    function L10_3(A0_4, A1_4)
      local L2_4, L3_4
      L2_4 = A0_4.exp
      L3_4 = A1_4.exp
      L2_4 = L2_4 > L3_4
      return L2_4
    end
    
    L8_3(L9_3, L10_3)
    L8_3 = L7_3[1]
    if L8_3 then
      L8_3 = L3_1.stat_rewards
      L9_3 = L7_3
      L10_3 = L6_3
      L8_3(L9_3, L10_3)
    end
    A0_2.cell_type = "bonus"
    L8_3 = A0_2
    L9_3 = L8_3
    L8_3 = L8_3.start_anim
    L8_3(L9_3)
    L8_3 = A0_2
    L9_3 = L8_3
    L8_3 = L8_3.fill_cell
    L10_3 = L7_3
    L11_3 = L0_3
    L12_3 = L1_3
    L8_3(L9_3, L10_3, L11_3, L12_3)
    L8_3 = A0_2
    L9_3 = L8_3
    L8_3 = L8_3.start_anim
    L8_3(L9_3)
    L8_3 = A0_2
    L9_3 = L8_3
    L8_3 = L8_3.pause
    L10_3 = L14_1
    L8_3(L9_3, L10_3)
    L8_3 = A0_2
    L9_3 = L8_3
    L8_3 = L8_3.update_continue_btns
    L10_3 = L0_3
    L8_3(L9_3, L10_3)
    L8_3 = MyGUI
    L8_3 = L8_3.IntSize
    L9_3 = L0_3.canvasSize
    L9_3 = L9_3.width
    L10_3 = math
    L10_3 = L10_3.max
    L11_3 = L0_3.canvasSize
    L11_3 = L11_3.height
    L12_3 = A0_2.position_y
    L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3 = L10_3(L11_3, L12_3)
    L8_3 = L8_3(L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3)
    L0_3.canvasSize = L8_3
    L8_3 = A0_2
    L9_3 = L8_3
    L8_3 = L8_3.scroll_to_next
    L10_3 = A0_2.position_y
    L8_3(L9_3, L10_3)
    L8_3 = A0_2.root
    L9_3 = L8_3
    L8_3 = L8_3.findWindowButtonWidget
    L10_3 = "close"
    L8_3 = L8_3(L9_3, L10_3)
    L8_3.visible = true
    L0_3.visibleVScroll = true
    A0_2.scroll_updater = nil
    A0_2.lock_btns = false
    L0_3.needMouse = true
    L0_3.manualScroll = true
    A0_2._anim_thread = nil
  end
  
  L1_2 = L1_2(L2_2)
  A0_2._anim_thread = L1_2
end

L10_1.fill_items = L20_1

function L20_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = MyGUI
  L5_2 = L5_2.LayoutManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.loadLayout
  L7_2 = "ui/battle_end/multi_raid_reward_entry.layout"
  L8_2 = ""
  L9_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  L6_2 = A0_2.cell_type
  if L6_2 == "total_rewards" then
    A0_2.total_rewards_w = L5_2
  end
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = L5_2.position
  L7_2 = L7_2.left
  L8_2 = A0_2.position_y
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.position = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.update_cell_size
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.position_y
  L7_2 = L5_2.size
  L7_2 = L7_2.height
  L6_2 = L6_2 + L7_2
  L7_2 = L16_1
  L6_2 = L6_2 + L7_2
  A0_2.position_y = L6_2
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "progress_container"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = false
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = A2_2.canvasSize
  L7_2 = L7_2.width
  L8_2 = math
  L8_2 = L8_2.max
  L9_2 = A2_2.canvasSize
  L9_2 = L9_2.height
  L10_2 = A0_2.position_y
  L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  A2_2.canvasSize = L6_2
  L6_2 = A2_2.canvasSize
  A3_2.size = L6_2
  L6_2 = A0_2.cell_type
  if L6_2 == "raid" then
    L7_2 = L5_2
    L6_2 = L5_2.findWidget
    L8_2 = "raid_number"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["map.stage_raid_reward.raid_num_format"]
    L10_2 = A0_2.single_raid
    if L10_2 then
    end
    L10_2 = A1_2.raid_number
    L8_2.raid_num = L10_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L6_2.caption = L7_2
  else
    L6_2 = A0_2.cell_type
    if L6_2 == "total_rewards" then
      L7_2 = L5_2
      L6_2 = L5_2.findWidget
      L8_2 = "raid_number"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = TRSTR
      L7_2 = L7_2["map.total_raid_reward"]
      L6_2.caption = L7_2
    else
      L6_2 = A0_2.cell_type
      if L6_2 == "bonus" then
        L7_2 = L5_2
        L6_2 = L5_2.findWidget
        L8_2 = "raid_number"
        L6_2 = L6_2(L7_2, L8_2)
        L7_2 = TRSTR
        L7_2 = L7_2.BONUS
        L6_2.caption = L7_2
      end
    end
  end
  L6_2 = A0_2.single_raid
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.pause
    L8_2 = L13_1
    L6_2(L7_2, L8_2)
  end
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "resources_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = true
  L7_2 = A0_2
  L6_2 = A0_2.scroll_to_next
  L8_2 = A0_2.position_y
  L6_2(L7_2, L8_2)
  L6_2 = ui_event_sound
  L7_2 = "snd_throw_projectile_weapons_1"
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.update_reward_texts
  L8_2 = L5_2
  L9_2 = A1_2
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "loot_list"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2 = L6_2.clientWidget
  L7_2 = L6_2
  L6_2 = L6_2.eventMouseButtonClick
  
  function L8_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_container_MouseButtonClick
    L0_3(L1_3)
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.cell_type
  if L6_2 == "raid" then
    L7_2 = A0_2
    L6_2 = A0_2.fill_reward
    L8_2 = L5_2
    L9_2 = A1_2.loot
    L10_2 = A4_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
  else
    L7_2 = A0_2
    L6_2 = A0_2.fill_reward
    L8_2 = L5_2
    L9_2 = A1_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

L10_1.fill_cell = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.single_raid
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.pause
    L3_2 = 0.3
    L1_2(L2_2, L3_2)
  end
end

L10_1.pause_after_spent_animation = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.cell_type
  if L3_2 == "bonus" then
    L4_2 = A1_2
    L3_2 = A1_2.findWidget
    L5_2 = "gold"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = false
    L4_2 = A1_2
    L3_2 = A1_2.findWidget
    L5_2 = "exp"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = false
    L4_2 = A1_2
    L3_2 = A1_2.findWidget
    L5_2 = "reward_label"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = false
    L4_2 = A1_2
    L3_2 = A1_2.findWidget
    L5_2 = "loot_list"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = {}
    L5_2 = 6
    L6_2 = 3
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L3_2.position = L4_2
  else
    L3_2 = A0_2.cell_type
    if L3_2 == "raid" then
      L3_2 = A0_2.energy_cost
      if L3_2 then
        L4_2 = A1_2
        L3_2 = A1_2.findWidget
        L5_2 = "energy"
        L3_2 = L3_2(L4_2, L5_2)
        L4_2 = "-"
        L5_2 = A0_2.energy_cost
        L6_2 = TRSTR
        L6_2 = L6_2.icon_energy
        L4_2 = L4_2 .. L5_2 .. L6_2
        L3_2.caption = L4_2
        L3_2 = A0_2.energy_label
        L4_2 = L3_2
        L3_2 = L3_2.animate_spent
        L3_2(L4_2)
        L3_2 = A0_2.energy_locker
        if L3_2 then
          L3_2 = A0_2.energy_locker
          L4_2 = L3_2
          L3_2 = L3_2.accept_spent
          L5_2 = A0_2.energy_cost
          L5_2 = -L5_2
          L3_2(L4_2, L5_2)
        end
      end
    end
    L4_2 = A0_2
    L3_2 = A0_2.pause_after_spent_animation
    L3_2(L4_2)
    L3_2 = L8_1.has_modifier
    L4_2 = L2_1.instance
    L5_2 = "campaign_exp"
    L6_2 = L2_1.instance
    L7_2 = L6_2
    L6_2 = L6_2.server_time
    L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L4_2 = L9_1.setup_exp_color
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "exp"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "reward_label"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = TRSTR
    L5_2 = L5_2["map.stage_raid_reward.got"]
    L4_2.caption = L5_2
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "gold"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = "+"
    L6_2 = L7_1.int_to_string
    L7_2 = A2_2.money
    if not L7_2 then
      L7_2 = A2_2.gold
    end
    L6_2 = L6_2(L7_2)
    L7_2 = TRSTR
    L7_2 = L7_2.icon_gold
    L5_2 = L5_2 .. L6_2 .. L7_2
    L4_2.caption = L5_2
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "exp"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = "+"
    L6_2 = L7_1.int_to_string
    L7_2 = A2_2.exp
    L6_2 = L6_2(L7_2)
    L7_2 = "#FFFFFF"
    L8_2 = TRSTR
    L8_2 = L8_2.icon_exp
    L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
    L4_2.caption = L5_2
    L4_2 = A0_2.cell_type
    if L4_2 ~= "total_rewards" then
      L4_2 = A0_2.single_raid
      if not L4_2 then
        goto lbl_139
      end
    end
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "exp"
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = L4_2
    L5_2 = L4_2.setUserString
    L7_2 = "create_fireworks"
    L8_2 = "exp"
    L5_2(L6_2, L7_2, L8_2)
    L6_2 = L4_2
    L5_2 = L4_2.setUserString
    L7_2 = "item_amount"
    L8_2 = A0_2.total_rewards
    L8_2 = L8_2.exp
    if not L8_2 then
      L8_2 = A2_2.exp
    end
    L5_2(L6_2, L7_2, L8_2)
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "gold"
    L5_2 = L5_2(L6_2, L7_2)
    L7_2 = L5_2
    L6_2 = L5_2.setUserString
    L8_2 = "create_fireworks"
    L9_2 = "money"
    L6_2(L7_2, L8_2, L9_2)
    L7_2 = L5_2
    L6_2 = L5_2.setUserString
    L8_2 = "item_amount"
    L9_2 = A0_2.total_rewards
    L9_2 = L9_2.gold
    if not L9_2 then
      L9_2 = A2_2.money
    end
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = A0_2.total_rewards
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "resources_panel"
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.resource_widget = L7_2
  end
  ::lbl_139::
end

L10_1.update_reward_texts = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if not A2_2 then
    return
  end
  L3_2 = A2_2.items
  L4_2 = A1_2
  L5_2 = A0_2.single_raid
  if L5_2 then
    L5_2 = table
    L5_2 = L5_2.sort
    L6_2 = L3_2
    
    function L7_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3
      L2_3 = L4_1.items
      L2_3 = L2_3.by_id
      L3_3 = A0_3.id
      L2_3 = L2_3[L3_3]
      L3_3 = L4_1.items
      L3_3 = L3_3.by_id
      L4_3 = A1_3.id
      L3_3 = L3_3[L4_3]
      L4_3 = L2_3.category
      L5_3 = L5_1.item_category_types
      L5_3 = L5_3.soul_stone
      if L4_3 == L5_3 then
        L4_3 = true
        return L4_3
      else
        L4_3 = L3_3.category
        L5_3 = L5_1.item_category_types
        L5_3 = L5_3.soul_stone
        if L4_3 == L5_3 then
          L4_3 = false
          return L4_3
        else
          L4_3 = L2_3.quality
          L5_3 = L3_3.quality
          L4_3 = L4_3 > L5_3
          return L4_3
        end
      end
    end
    
    L5_2(L6_2, L7_2)
  end
  L5_2 = L6_1.addable_delegate
  L6_2 = L3_2
  L7_2 = A0_2
  L8_2 = "ui/battle_end/item_reward.layout"
  L9_2 = L4_2
  L10_2 = A0_2.item_popup
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L4_2.delegate = L5_2
  while true do
    L7_2 = L5_2
    L6_2 = L5_2.is_completed
    L6_2 = L6_2(L7_2)
    if L6_2 then
      break
    end
    L6_2 = A0_2._need_wait
    if L6_2 then
      L6_2 = coroutine
      L6_2 = L6_2.yield
      L6_2()
    else
      L7_2 = L5_2
      L6_2 = L5_2.force
      L6_2(L7_2)
    end
  end
  return L5_2
end

L10_1.fill_loot = L20_1

function L20_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A0_2.progress_w
  if not L5_2 then
    L5_2 = MyGUI
    L5_2 = L5_2.LayoutManager
    L5_2 = L5_2.getInstancePtr
    L5_2 = L5_2()
    L6_2 = L5_2
    L5_2 = L5_2.loadLayout
    L7_2 = "ui/battle_end/multi_raid_reward_entry.layout"
    L8_2 = ""
    L9_2 = A4_2
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    L5_2 = L5_2[1]
    L7_2 = L5_2
    L6_2 = L5_2.findWidget
    L8_2 = "raid_number"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["battle.start.single_raid"]
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L6_2.caption = L7_2
    L6_2 = MyGUI
    L6_2 = L6_2.IntPoint
    L7_2 = L5_2.position
    L7_2 = L7_2.left
    L8_2 = A0_2.position_y
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.position = L6_2
    L6_2 = {}
    L7_2 = 336
    L8_2 = 49
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L5_2.size = L6_2
    L6_2 = A0_2.position_y
    L7_2 = L5_2.size
    L7_2 = L7_2.height
    L6_2 = L6_2 + L7_2
    L7_2 = L16_1
    L6_2 = L6_2 + L7_2
    A0_2.position_y = L6_2
    L6_2 = MyGUI
    L6_2 = L6_2.IntSize
    L7_2 = A3_2.canvasSize
    L7_2 = L7_2.width
    L8_2 = math
    L8_2 = L8_2.max
    L9_2 = A3_2.canvasSize
    L9_2 = L9_2.height
    L10_2 = A0_2.position_y
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    A3_2.canvasSize = L6_2
    L6_2 = A3_2.canvasSize
    A4_2.size = L6_2
    A0_2.progress_w = L5_2
  end
  L5_2 = A0_2.progress_w
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "progress_label"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["stage_multi_raid.progress"]
  L9_2 = A0_2.single_raid
  if L9_2 then
  end
  L7_2.curr = A1_2
  L7_2.max = A2_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L5_2 = A0_2.progress_w
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "progress_container"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "progress"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.progressRange = A2_2
  L6_2.progressPosition = A1_2
  L5_2.visible = true
end

L10_1.update_progress_item = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.align_size
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.single_raid
  if not L1_2 then
    L1_2 = A0_2.root
    L1_2 = L1_2.position
    L2_2 = A0_2.root
    L2_2 = L2_2.size
    L3_2 = L1_2.top
    L4_2 = L2_2.height
    L5_2 = L17_1
    L4_2 = L4_2 - L5_2
    L4_2 = L4_2 / 2
    L3_2 = L3_2 + L4_2
    L1_2.top = L3_2
    L3_2 = L17_1
    L2_2.height = L3_2
    L3_2 = A0_2.root
    L3_2.position = L1_2
    L3_2 = A0_2.root
    L3_2.size = L2_2
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "container"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = MyGUI
    L4_2 = L4_2.IntSize
    L5_2 = L3_2.canvasSize
    L5_2 = L5_2.width
    L6_2 = L3_2.height
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.canvasSize = L4_2
  end
end

L10_1.align_size = L20_1
return L10_1
