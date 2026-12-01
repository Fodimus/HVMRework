local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.rewards_fill"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.anim.icon"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.season_battle.reward_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.rewards_info_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.commands"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L9_1 = L9_1()

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2.scene = A1_2
  L2_2 = A0_2.scene
  L2_2 = L2_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "complexity_road_panel"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.root = L2_2
  L2_2 = L6_1
  L3_2 = A1_2.gui
  L4_2 = "none"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.sb_popup = L2_2
end

L9_1._init = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2.complexity = A1_2
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.titans_pve
  L3_2 = L2_2
  L2_2 = L2_2.get_complexity_road
  L4_2 = A0_2.complexity
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_2.road
    if L3_2 then
      goto lbl_14
    end
  end
  L3_2 = nil
  ::lbl_14::
  A0_2.road_def = L3_2
end

L9_1.set_complexity = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L1_2 = A0_2.root
  L2_2 = L1_1.instance
  L2_2 = L2_2.titans_pve
  L3_2 = L2_2
  L2_2 = L2_2.get_complexity_progress
  L4_2 = A0_2.complexity
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "progress_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["stage_multi_raid.progress"]
  L6_2.curr = L3_2
  L6_2.max = L2_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = nil
  L5_2 = 0
  L6_2 = ipairs
  L7_2 = A0_2.road_def
  if not L7_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L5_2 = L10_2.progress_target
    L11_2 = L10_2.progress_target
    if L3_2 < L11_2 and not L4_2 then
      L11_2 = L10_2.progress_target
      L4_2 = L11_2 - L3_2
    end
  end
  L7_2 = L1_2
  L6_2 = L1_2.findWidget
  L8_2 = "trophy_rewards"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.destroyAllChilds
  L7_2(L8_2)
  L7_2 = {}
  L8_2 = pairs
  L9_2 = A0_2.road_def
  if not L9_2 then
    L9_2 = {}
  end
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L3_1.prepear_reward_data
    L14_2 = L12_2
    L13_2 = L13_2(L14_2)
    L14_2 = L12_2.id
    L13_2.item_id = L14_2
    L14_2 = L12_2.progress_target
    L13_2.progress = L14_2
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L7_2
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
  end
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "progress"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2 = L8_2.width
  L9_2 = 30
  L10_2 = #L7_2
  L10_2 = L10_2 - 1
  L10_2 = L10_2 * L9_2
  L10_2 = L8_2 - L10_2
  L10_2 = L10_2 - 20
  L11_2 = math
  L11_2 = L11_2.floor
  L12_2 = #L7_2
  L12_2 = L10_2 / L12_2
  L11_2 = L11_2(L12_2)
  L12_2 = #L7_2
  L12_2 = L11_2 * L12_2
  L12_2 = L10_2 - L12_2
  L13_2 = 0
  L14_2 = ipairs
  L15_2 = L7_2
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L19_2 = nil
    L20_2 = L13_2 + L11_2
    L21_2 = L17_2 + 1
    L21_2 = L7_2[L21_2]
    if not L21_2 then
      L20_2 = L20_2 + L12_2
      L19_2 = true
    end
    L21_2 = MyGUI
    L21_2 = L21_2.LayoutManager
    L21_2 = L21_2.getInstancePtr
    L21_2 = L21_2()
    L22_2 = L21_2
    L21_2 = L21_2.loadLayout
    L23_2 = "ui/treasure/reward_empty.layout"
    L24_2 = ""
    L25_2 = L6_2
    L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2)
    L21_2 = L21_2[1]
    L22_2 = MyGUI
    L22_2 = L22_2.IntPoint
    L23_2 = L20_2
    if L19_2 then
      L24_2 = 0
      if L24_2 then
        goto lbl_116
      end
    end
    L24_2 = 5
    ::lbl_116::
    L22_2 = L22_2(L23_2, L24_2)
    L21_2.position = L22_2
    L23_2 = A0_2
    L22_2 = A0_2.fill_trophy_reward
    L24_2 = L21_2
    L25_2 = L18_2
    L26_2 = L19_2
    L22_2(L23_2, L24_2, L25_2, L26_2)
    L22_2 = L9_2 / 2
    L22_2 = L20_2 + L22_2
    L18_2.x_coord = L22_2
    L13_2 = L20_2 + L9_2
  end
  L15_2 = A0_2
  L14_2 = A0_2.fill_progress
  L16_2 = L7_2
  L17_2 = L5_2
  L18_2 = L11_2
  L14_2(L15_2, L16_2, L17_2, L18_2)
end

L9_1.update_data = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = L1_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L1_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.titans_pve
  L6_2 = {}
  L7_2 = not A3_2
  L6_2.is_mini_30 = L7_2
  L6_2.is_small = A3_2
  L8_2 = L5_2
  L7_2 = L5_2.is_trophy_reward_taken
  L9_2 = A0_2.complexity
  L10_2 = A2_2.item_id
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L6_2.disabled = L7_2
  L7_2 = L1_1.instance
  L7_2 = L7_2.titans_pve
  L8_2 = L7_2
  L7_2 = L7_2.get_complexity_progress
  L9_2 = A0_2.complexity
  L7_2, L8_2 = L7_2(L8_2, L9_2)
  L10_2 = L5_2
  L9_2 = L5_2.is_complexity_reward_available
  L11_2 = A0_2.complexity
  L12_2 = A2_2.item_id
  L13_2 = L4_2
  L14_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L10_2 = {}
  L10_2.need_pulse = L9_2
  L11_2 = L3_1.fill_event_reward
  L12_2 = A1_2
  L13_2 = A2_2
  L14_2 = L6_2
  L11_2, L12_2 = L11_2(L12_2, L13_2, L14_2)
  if L11_2 then
    L14_2 = A0_2
    L13_2 = A0_2.add_anim
    L15_2 = L10_2
    L16_2 = L11_2
    L13_2(L14_2, L15_2, L16_2)
    L13_2 = L4_1.setup_button_click
    L14_2 = A1_2
    
    function L15_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.trophy_reward_click
      L3_3 = L12_2
      L4_3 = A2_2
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L13_2(L14_2, L15_2)
  end
end

L9_1.fill_trophy_reward = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "progress"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L1_1.instance
  L5_2 = L5_2.titans_pve
  L6_2 = L5_2
  L5_2 = L5_2.get_complexity_progress
  L7_2 = A0_2.complexity
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  L7_2 = L4_2.width
  L4_2.progressRange = L7_2
  L4_2.progressPosition = 0
  if L6_2 == 0 then
    L4_2.progressPosition = 0
  elseif A2_2 <= L6_2 then
    L7_2 = L4_2.progressRange
    L4_2.progressPosition = L7_2
  else
    L7_2 = nil
    L8_2 = ipairs
    L9_2 = A1_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.progress
      if L6_2 < L13_2 then
        if L7_2 then
          L13_2 = L7_2.x_coord
          if L13_2 then
            goto lbl_36
          end
        end
        L13_2 = 0
        ::lbl_36::
        if L7_2 then
          L14_2 = L7_2.progress
          if L14_2 then
            goto lbl_42
          end
        end
        L14_2 = 0
        ::lbl_42::
        L15_2 = L6_2 - L14_2
        L16_2 = L12_2.x_coord
        L16_2 = L16_2 - L13_2
        L17_2 = L12_2.progress
        L17_2 = L17_2 - L14_2
        L17_2 = L15_2 / L17_2
        L18_2 = L17_2 * L16_2
        L19_2 = L13_2 + L18_2
        L4_2.progressPosition = L19_2
        break
      else
        L7_2 = L12_2
      end
    end
  end
end

L9_1.fill_progress = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = L1_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.titans_pve
  L6_2 = L1_1.instance
  L6_2 = L6_2.titans_pve
  L7_2 = L6_2
  L6_2 = L6_2.get_complexity_progress
  L8_2 = A0_2.complexity
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  L9_2 = L5_2
  L8_2 = L5_2.is_complexity_reward_available
  L10_2 = A0_2.complexity
  L11_2 = A2_2.item_id
  L12_2 = L4_2
  L13_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  if L8_2 then
    L9_2 = L8_1.titans_take_complexity_reward
    L10_2 = {}
    L11_2 = A0_2.complexity
    L10_2.complexity = L11_2
    L11_2 = A2_2.item_id
    L10_2.reward_id = L11_2
    L9_2 = L9_2(L10_2)
    L11_2 = L3_2
    L10_2 = L3_2.execute_drop
    L12_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L11_2 = A0_2.road_def
      L12_2 = A2_2.item_id
      L11_2 = L11_2[L12_2]
      L12_2 = {}
      L12_2.mechanics = "titans_complexity_road"
      L13_2 = L11_2.id
      L12_2.k1 = L13_2
      L13_2 = A0_2.complexity
      L12_2.k2 = L13_2
      L13_2 = L9_2.chests
      if L13_2 then
        L13_2 = L9_2.chests
        L13_2 = L13_2[1]
        if L13_2 then
          L14_2 = A0_2
          L13_2 = A0_2.show_chest_open
          L15_2 = A1_2
          L16_2 = L10_2
          L17_2 = L9_2
          L13_2(L14_2, L15_2, L16_2, L17_2)
      end
      else
        L13_2 = L9_2.drop_titan_fragment_rnd
        if L13_2 then
          L13_2 = {}
          L14_2 = A1_2.absolutePosition
          L14_2 = L14_2.left
          L15_2 = A1_2.absolutePosition
          L15_2 = L15_2.top
          L13_2[1] = L14_2
          L13_2[2] = L15_2
          L14_2 = {}
          L14_2.chest_pos = L13_2
          L14_2.scale = 0.3
          L15_2 = L1_1.instance
          L15_2 = L15_2.model
          L15_2 = L15_2.user
          L16_2 = L15_2
          L15_2 = L15_2.get_chest_level
          L17_2 = L1_1.instance
          L15_2 = L15_2(L16_2, L17_2)
          L14_2.league = L15_2
          L14_2.type = "titans_advanced"
          L15_2 = require
          L16_2 = "window.titans.chest_opening_modal"
          L15_2 = L15_2(L16_2)
          L16_2 = L15_2
          L17_2 = L14_2
          L18_2 = {}
          L19_2 = L9_2.drop_titan_fragment_rnd
          L18_2[1] = L19_2
          L19_2 = L10_2
          L16_2 = L16_2(L17_2, L18_2, L19_2)
          L18_2 = L16_2
          L17_2 = L16_2.show
          L17_2(L18_2)
        else
          L13_2 = L4_1.drop_rewards_widget
          L14_2 = A1_2
          L15_2 = L10_2
          L13_2(L14_2, L15_2)
        end
      end
      L13_2 = L2_1.stat_rewards
      L14_2 = L9_2.rewards
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
      L14_2 = A0_2
      L13_2 = A0_2.update_data
      L13_2(L14_2)
    end
  else
    L9_2 = A2_2.progress
    L9_2 = L9_2 - L7_2
    L10_2 = nil
    if 0 < L9_2 then
      L11_2 = L0_1.format
      L12_2 = {}
      L13_2 = TRSTR
      L13_2 = L13_2["titans_pve.complexity.trophy_road_hint"]
      L14_2 = L9_2
      L15_2 = "#0fe7ff"
      L14_2 = L14_2 .. L15_2
      L12_2.count = L14_2
      L12_2[1] = L13_2
      L11_2 = L11_2(L12_2)
      L10_2 = L11_2
    end
    L11_2 = L7_1.get_reward_info
    L12_2 = A2_2
    L11_2 = L11_2(L12_2)
    if L10_2 then
      L12_2 = "#0fe7ff"
      L13_2 = L10_2
      L12_2 = L12_2 .. L13_2
      L11_2.status = L12_2
    end
    L12_2 = A0_2.sb_popup
    L13_2 = L12_2
    L12_2 = L12_2.update_info
    L14_2 = L11_2
    L15_2 = {}
    L12_2(L13_2, L14_2, L15_2)
    L12_2 = A0_2.sb_popup
    L12_2 = L12_2.root
    L13_2 = L12_2
    L12_2 = L12_2.show_on_widget
    L14_2 = A1_2
    L12_2(L13_2, L14_2)
  end
end

L9_1.trophy_reward_click = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  if A2_2 then
    L3_2 = A2_2.Thread
    L4_2 = L3_2
    L3_2 = L3_2.Clear
    L3_2(L4_2)
    L3_2 = A1_2.need_pulse
    if L3_2 then
      L3_2 = L5_1.pulse_widget
      L4_2 = A2_2
      L5_2 = nil
      L6_2 = 1.1
      L7_2 = 2
      L3_2(L4_2, L5_2, L6_2, L7_2)
    end
  end
end

L9_1.add_anim = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = {}
  L7_2 = A1_2.absolutePosition
  L7_2 = L7_2.left
  L8_2 = A1_2.absolutePosition
  L8_2 = L8_2.top
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = ipairs
  L8_2 = A3_2.chests
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.rewards
    L13_2 = {}
    L13_2.scale = 0.18
    L13_2.chest_pos = L6_2
    L14_2 = L11_2.type
    L13_2.type = L14_2
    L14_2 = L11_2.level
    L13_2.league = L14_2
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L4_2
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L5_2
    L16_2 = L12_2
    L14_2(L15_2, L16_2)
  end
  L7_2 = require
  L8_2 = "window.offers_shop.multy_chest_opening_modal"
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2
  L9_2 = L4_2
  L10_2 = L5_2
  L11_2 = A2_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L10_2 = L8_2
  L9_2 = L8_2.show
  L9_2(L10_2)
end

L9_1.show_chest_open = L10_1
return L9_1
