local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.rewards_fill"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L7_1.name = "season_battle_end"

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/season_battle/end_modal.layout"
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_loot
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_rewards
  L1_2(L2_2)
end

L7_1.on_show = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L5_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.season_battle
  L2_2 = L2_2.bank
  L3_2 = L2_2
  L2_2 = L2_2.has_resources
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "bank_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L4_2 = {}
  L5_2 = L1_2.model
  L5_2 = L5_2.season_battle
  L5_2 = L5_2.bank
  L6_2 = L5_2
  L5_2 = L5_2.collect_rewards
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "rewards_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_1.fill_loot
  L7_2 = L5_2
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L5_2.width
  L8_2 = {}
  L9_2 = L6_2
  L10_2 = L5_2.height
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L5_2.size = L8_2
  L8_2 = {}
  L9_2 = L5_2.left
  L10_2 = L7_2 - L6_2
  L10_2 = L10_2 / 2
  L9_2 = L9_2 + L10_2
  L10_2 = L5_2.top
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L5_2.position = L8_2
end

L7_1.fill_loot = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L5_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.season_battle_safe
  L4_2 = L2_2
  L3_2 = L2_2.is_unlocked
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.is_active
    L3_2 = L3_2(L4_2)
  end
  L4_2 = L1_2.model
  L4_2 = L4_2.season_rewards
  L5_2 = L4_2
  L4_2 = L4_2.has_available
  L4_2 = L4_2(L5_2)
  L5_2 = L1_2.model
  L5_2 = L5_2.season_battle
  L5_2 = L5_2.bank
  L6_2 = L5_2
  L5_2 = L5_2.has_resources
  L5_2 = L5_2(L6_2)
  L7_2 = L2_2
  L6_2 = L2_2.get_loot
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "rewards_panel"
  L7_2 = L7_2(L8_2, L9_2)
  if (not L3_2 or L6_2 <= 0) and not L4_2 then
    return
  end
  L7_2.visible = true
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "bank_panel"
  L8_2 = L8_2(L9_2, L10_2)
  if L5_2 then
    L9_2 = MyGUI
    L9_2 = L9_2.IntPoint
    L10_2 = L8_2.position
    L10_2 = L10_2.left
    L11_2 = 4
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.position = L9_2
  else
    L9_2 = MyGUI
    L9_2 = L9_2.IntPoint
    L10_2 = L7_2.position
    L10_2 = L10_2.left
    L11_2 = 14
    L9_2 = L9_2(L10_2, L11_2)
    L7_2.position = L9_2
    L10_2 = A0_2
    L9_2 = A0_2.resize
    L11_2 = MyGUI
    L11_2 = L11_2.IntSize
    L12_2 = A0_2.root
    L12_2 = L12_2.size
    L12_2 = L12_2.width
    L13_2 = 142
    L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
end

L7_1.setup_rewards = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2._animate_open_thread
  if L1_2 then
    return
  end
  L1_2 = L5_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.season_battle
  L3_2 = L2_2
  L2_2 = L2_2.current_week
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.season_id
    if L3_2 then
      goto lbl_16
    end
  end
  L3_2 = 0
  ::lbl_16::
  L4_2 = L1_2.model
  L4_2 = L4_2.season_battle
  L4_2 = L4_2.state
  L4_2 = L4_2.progress
  L5_2 = L6_1.get_stat_battle_pass_level
  L5_2 = L5_2()
  L6_2 = L2_1.finish_season
  L7_2 = {}
  L6_2 = L6_2(L7_2)
  L8_2 = L1_2
  L7_2 = L1_2.execute_drop
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = {}
    L9_2 = "battle_pass"
    L8_2.k1 = L3_2
    L8_2.n1 = L5_2
    L8_2[1] = L9_2
    L9_2 = L6_1.stat_rewards
    L10_2 = L6_2.rewards
    L11_2 = L8_2
    L12_2 = {}
    L12_2.mechanics = "battle_pass"
    L9_2(L10_2, L11_2, L12_2)
    L9_2 = Sandbox
    L9_2 = L9_2.LuaThread
    
    function L10_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
      L0_3 = L7_2
      A0_2._drop = L0_3
      L0_3 = L6_2.bank_rewards
      if L0_3 then
        L0_3 = next
        L1_3 = L6_2.bank_rewards
        L0_3 = L0_3(L1_3)
        if L0_3 then
          L0_3 = L7_2
          L1_3 = L0_3
          L0_3 = L0_3.extract
          L2_3 = L6_2.bank_rewards
          L0_3 = L0_3(L1_3, L2_3)
          L1_3 = L4_1.drop_rewards
          L2_3 = A0_2.root
          L3_3 = L2_3
          L2_3 = L2_3.findWidget
          L4_3 = "rewards_container"
          L2_3 = L2_3(L3_3, L4_3)
          L3_3 = L0_3
          L1_3(L2_3, L3_3)
        end
      end
      L0_3 = L6_2.force_checker
      if L0_3 then
        L0_3 = L1_2
        L1_3 = L0_3
        L0_3 = L0_3.get_checker
        L2_3 = L6_2.force_checker
        L0_3 = L0_3(L1_3, L2_3)
        while L0_3 do
          L1_3 = L0_3.triggered
          if not L1_3 then
            break
          end
          L1_3 = L1_2
          L2_3 = L1_3
          L1_3 = L1_3.force_checker
          L3_3 = L6_2.force_checker
          L1_3(L2_3, L3_3)
          L2_3 = L0_3
          L1_3 = L0_3.process
          L3_3 = L1_2
          L1_3(L2_3, L3_3)
        end
      end
      L0_3 = A0_2.root
      L1_3 = L0_3
      L0_3 = L0_3.findWidget
      L2_3 = "rewards_panel"
      L0_3 = L0_3(L1_3, L2_3)
      L1_3 = {}
      L2_3 = L0_3.absolutePosition
      L2_3 = L2_3.left
      L3_3 = L0_3.absolutePosition
      L3_3 = L3_3.top
      L1_3[1] = L2_3
      L1_3[2] = L3_3
      L2_3 = L6_2.safe_rewards
      if L2_3 then
        L2_3 = require
        L3_3 = "window.season_battle.safe_opening_modal"
        L2_3 = L2_3(L3_3)
        L3_3 = L1_2.model
        L3_3 = L3_3.user
        L3_3 = L3_3.pvp_arena
        L4_3 = L3_3
        L3_3 = L3_3.get_current_league_level
        L5_3 = L1_2.exec_time
        L3_3, L4_3 = L3_3(L4_3, L5_3)
        L5_3 = {}
        L5_3.type = "battle_pass_safe"
        L5_3.level = L4_3
        L5_3.mechanics = "season_battle"
        L6_3 = {}
        L7_3 = L6_2.safe_rewards
        L7_3 = L7_3[1]
        L6_3[1] = L7_3
        L7_3 = L7_2
        L8_3 = L7_3
        L7_3 = L7_3.extract
        L9_3 = L6_3[1]
        L7_3 = L7_3(L8_3, L9_3)
        L8_3 = L2_3
        L9_3 = {}
        L10_3 = L5_3.type
        L9_3.type = L10_3
        L10_3 = L5_3.level
        L9_3.league = L10_3
        L9_3.chest_pos = L1_3
        L9_3.scale = 0.3
        L10_3 = L6_3
        L11_3 = L7_3
        L8_3 = L8_3(L9_3, L10_3, L11_3)
        L10_3 = L8_3
        L9_3 = L8_3.show
        L9_3(L10_3)
        L10_3 = L8_3
        L9_3 = L8_3.wait_close
        L9_3(L10_3)
      end
      L2_3 = L6_2.chests
      if L2_3 then
        L2_3 = next
        L3_3 = L6_2.chests
        L2_3 = L2_3(L3_3)
        if L2_3 then
          L2_3 = {}
          L3_3 = {}
          L4_3 = ipairs
          L5_3 = L6_2.chests
          L4_3, L5_3, L6_3 = L4_3(L5_3)
          for L7_3, L8_3 in L4_3, L5_3, L6_3 do
            L9_3 = L8_3.rewards
            L10_3 = {}
            L10_3.scale = 0.3
            L10_3.chest_pos = L1_3
            L11_3 = L8_3.type
            L10_3.type = L11_3
            L11_3 = L8_3.level
            L10_3.league = L11_3
            L11_3 = table
            L11_3 = L11_3.insert
            L12_3 = L2_3
            L13_3 = L10_3
            L11_3(L12_3, L13_3)
            L11_3 = table
            L11_3 = L11_3.insert
            L12_3 = L3_3
            L13_3 = L9_3
            L11_3(L12_3, L13_3)
          end
          L4_3 = require
          L5_3 = "window.season_battle.multy_chest_opening_modal"
          L4_3 = L4_3(L5_3)
          L5_3 = L4_3
          L6_3 = L2_3
          L7_3 = L3_3
          L8_3 = L7_2
          L5_3 = L5_3(L6_3, L7_3, L8_3)
          L7_3 = L5_3
          L6_3 = L5_3.show
          L6_3(L7_3)
          L7_3 = L5_3
          L6_3 = L5_3.wait_close
          L6_3(L7_3)
        end
      end
      L2_3 = L6_2.drop_rune_rnd
      if L2_3 then
        L2_3 = L6_2.drop_rune_rnd
        L2_3 = #L2_3
        if 0 < L2_3 then
          L2_3 = require
          L3_3 = "window.rune.random_rune_modal"
          L2_3 = L2_3(L3_3)
          L3_3 = L2_3
          L4_3 = L6_2.drop_rune_rnd
          L5_3 = L7_2
          L3_3 = L3_3(L4_3, L5_3)
          L5_3 = L3_3
          L4_3 = L3_3.show
          L4_3(L5_3)
          L5_3 = L3_3
          L4_3 = L3_3.wait_close
          L4_3(L5_3)
        end
      end
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.drop_rewards
      L4_3 = L7_2
      L5_3 = L6_2.rewards
      L2_3(L3_3, L4_3, L5_3)
      A0_2._animate_open_thread = nil
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.close
      L2_3(L3_3)
    end
    
    L9_2 = L9_2(L10_2)
    A0_2._animate_open_thread = L9_2
  end
end

L7_1.on_take_MouseButtonClick = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L3_2 = require
  L4_2 = "ui.item_cell"
  L3_2 = L3_2(L4_2)
  L4_2 = require
  L5_2 = "ui.relic_cell"
  L4_2 = L4_2(L5_2)
  L5_2 = require
  L6_2 = "model.defs"
  L5_2 = L5_2(L6_2)
  L6_2 = require
  L7_2 = "model.constants"
  L6_2 = L6_2(L7_2)
  L7_2 = require
  L8_2 = "ui.scene_manager"
  L7_2 = L7_2(L8_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "rewards_panel"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = {}
  L10_2 = L8_2.absolutePosition
  L10_2 = L10_2.left
  L11_2 = L8_2.width
  L11_2 = L11_2 / 2
  L10_2 = L10_2 + L11_2
  L11_2 = L8_2.absolutePosition
  L11_2 = L11_2.top
  L12_2 = L8_2.height
  L12_2 = L12_2 / 2
  L11_2 = L11_2 + L12_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L10_2 = ipairs
  L11_2 = A2_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2.type
    L16_2 = L6_2.reward_type
    L16_2 = L16_2.item
    if L15_2 == L16_2 then
      L15_2 = {}
      L16_2 = L5_2.items
      L16_2 = L16_2.by_id
      L17_2 = L14_2.id
      L16_2 = L16_2[L17_2]
      L17_2 = L16_2 or L17_2
      if L16_2 then
        L17_2 = L16_2.category
        L18_2 = L6_2.item_category_types
        L18_2 = L18_2.soul_stone
        L17_2 = L17_2 == L18_2
      end
      if L17_2 then
        L18_2 = "heroes"
        if L18_2 then
          goto lbl_61
        end
      end
      L18_2 = "items"
      ::lbl_61::
      L15_2.drop_to = L18_2
      L18_2 = MyGUI
      L18_2 = L18_2.LayoutManager
      L18_2 = L18_2.getInstancePtr
      L18_2 = L18_2()
      L19_2 = L18_2
      L18_2 = L18_2.loadLayout
      L20_2 = "ui/chests/medium_item_cell.layout"
      L21_2 = ""
      L22_2 = L8_2
      L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
      L18_2 = L18_2[1]
      L19_2 = L3_2.fill_layout
      L20_2 = L18_2
      L21_2 = L14_2
      L19_2(L20_2, L21_2)
      L19_2 = L4_1.widget_to_sprite
      L21_2 = L18_2
      L20_2 = L18_2.findWidget
      L22_2 = "item_container"
      L20_2, L21_2, L22_2 = L20_2(L21_2, L22_2)
      L19_2 = L19_2(L20_2, L21_2, L22_2)
      L15_2.image = L19_2
      L15_2.from = L9_2
      L15_2.image_scale = 0.5
      L19_2 = L4_1.drop_item
      L20_2 = L15_2
      L21_2 = A0_2
      L19_2(L20_2, L21_2)
    else
      L15_2 = L14_2.type
      L16_2 = L6_2.reward_type
      L16_2 = L16_2.relic
      if L15_2 == L16_2 then
        L15_2 = {}
        L15_2.drop_to = "items"
        L16_2 = MyGUI
        L16_2 = L16_2.LayoutManager
        L16_2 = L16_2.getInstancePtr
        L16_2 = L16_2()
        L17_2 = L16_2
        L16_2 = L16_2.loadLayout
        L18_2 = "ui/chests/big_relic_cell.layout"
        L19_2 = ""
        L20_2 = L8_2
        L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
        L16_2 = L16_2[1]
        L17_2 = L4_2.fill_layout
        L18_2 = L16_2
        L19_2 = {}
        L20_2 = L14_2.id
        L19_2.id = L20_2
        L20_2 = L14_2.tag
        L19_2.tag = L20_2
        L17_2(L18_2, L19_2)
        L17_2 = L4_1.widget_to_sprite
        L19_2 = L16_2
        L18_2 = L16_2.findWidget
        L20_2 = "item_container"
        L18_2, L19_2, L20_2, L21_2, L22_2 = L18_2(L19_2, L20_2)
        L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2)
        L15_2.image = L17_2
        L15_2.from = L9_2
        L15_2.image_scale = 0.5
        L17_2 = L4_1.drop_item
        L18_2 = L15_2
        L19_2 = A0_2
        L17_2(L18_2, L19_2)
      else
        L15_2 = L3_1.get_reward_icon
        L16_2 = L14_2.type
        L15_2 = L15_2(L16_2)
        L17_2 = A1_2
        L16_2 = A1_2.get_locker
        L18_2 = L15_2
        L16_2 = L16_2(L17_2, L18_2)
        if L16_2 then
          if L16_2 then
            L18_2 = L16_2
            L17_2 = L16_2.get_diff
            L17_2 = L17_2(L18_2)
            if L17_2 then
              goto lbl_142
            end
          end
          L17_2 = 0
          ::lbl_142::
          L18_2 = L7_2.current_scene
          L19_2 = L18_2
          L18_2 = L18_2.drop_resource
          L20_2 = {}
          L20_2.locker = L16_2
          L20_2.start_pos = L9_2
          L20_2.count = L17_2
          L18_2(L19_2, L20_2)
          L19_2 = A1_2
          L18_2 = A1_2.remove_locker
          L20_2 = L16_2
          L18_2(L19_2, L20_2)
        end
      end
    end
  end
  A0_2._drop = nil
  L11_2 = A1_2
  L10_2 = A1_2.free
  L10_2(L11_2)
end

L7_1.drop_rewards = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._animate_open_thread
  if L2_2 then
    L2_2 = A0_2._animate_open_thread
    L3_2 = L2_2
    L2_2 = L2_2.Update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L7_1.update = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._drop
  if L1_2 then
    L1_2 = A0_2._drop
    L2_2 = L1_2
    L1_2 = L1_2.free
    L1_2(L2_2)
  end
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L7_1.on_close = L8_1
return L7_1
