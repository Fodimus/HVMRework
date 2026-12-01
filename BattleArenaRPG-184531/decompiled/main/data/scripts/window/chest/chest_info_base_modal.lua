local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.notification_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.item_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.relic_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.string"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.anim.chest"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.rewards_fill"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.titan_cell"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L1_1
L14_1 = L14_1(L15_1)
L14_1.parent_visible = true
L14_1.name = "chest_info_base_modal"

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.chest_def = A1_2
end

L14_1._init = L15_1
L15_1 = {}
L15_1.item = 1
L15_1.money = 2
L15_1.hero = 3
L15_1.relic = 4
L15_1.unic_hero = 5.5
L15_1.legend_hero = 5
L15_1.synergy = 6
L15_1.collection = 7
L15_1.cyber = 7
L15_1.titan = 10
L15_1.legend_titan = 11

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L14_1.coins_priority
  if not L2_2 then
    L2_2 = {}
    L3_2 = L4_1.reward_type
    L3_2 = L3_2.expedition_coins
    L2_2[L3_2] = 5
    L3_2 = L4_1.reward_type
    L3_2 = L3_2.gems
    L2_2[L3_2] = 4
    L3_2 = L4_1.reward_type
    L3_2 = L3_2.money
    L2_2[L3_2] = 3
    L3_2 = L4_1.reward_type
    L3_2 = L3_2.arena_coins
    L2_2[L3_2] = 2
    L3_2 = L4_1.reward_type
    L3_2 = L3_2.spaceport_coins
    L2_2[L3_2] = 2
    L3_2 = L4_1.reward_type
    L3_2 = L3_2.relic_coins
    L2_2[L3_2] = 2
    L3_2 = L4_1.reward_type
    L3_2 = L3_2.energy
    L2_2[L3_2] = 6
    L3_2 = L4_1.reward_type
    L3_2 = L3_2.tournament_coins
    L2_2[L3_2] = 2
    L3_2 = L4_1.reward_type
    L3_2 = L3_2.dungeon_coins
    L2_2[L3_2] = 2
    L3_2 = L4_1.reward_type
    L3_2 = L3_2.sign_chaos
    L2_2[L3_2] = 2
    L3_2 = L4_1.reward_type
    L3_2 = L3_2.sign_order
    L2_2[L3_2] = 2
    L3_2 = L4_1.reward_type
    L3_2 = L3_2.sign_nature
    L2_2[L3_2] = 2
    L3_2 = L4_1.reward_type
    L3_2 = L3_2.sign_darkness
    L2_2[L3_2] = 2
    L3_2 = L4_1.reward_type
    L3_2 = L3_2.sign_soul
    L2_2[L3_2] = 2
    L3_2 = L4_1.reward_type
    L3_2 = L3_2.skin_coins_rnd3
    L2_2[L3_2] = 2
    L3_2 = L4_1.reward_type
    L3_2 = L3_2.fortune_coins
    L2_2[L3_2] = 1
    L3_2 = L4_1.reward_type
    L3_2 = L3_2.boss_attackpoints
    L2_2[L3_2] = 1
    L3_2 = L4_1.reward_type
    L3_2 = L3_2.titans_sign_chaos
    L2_2[L3_2] = 2
    L3_2 = L4_1.reward_type
    L3_2 = L3_2.titans_sign_order
    L2_2[L3_2] = 2
    L3_2 = L4_1.reward_type
    L3_2 = L3_2.titans_sign_nature
    L2_2[L3_2] = 2
    L3_2 = L4_1.reward_type
    L3_2 = L3_2.titans_sign_coins_rnd
    L2_2[L3_2] = 2
    L3_2 = L4_1.reward_type
    L3_2 = L3_2.elemental_stone_rnd
    L2_2[L3_2] = 1
    L14_1.coins_priority = L2_2
  end
  L2_2 = A0_2.type
  L2_2 = L15_1[L2_2]
  L3_2 = A1_2.type
  L3_2 = L15_1[L3_2]
  if L2_2 == L3_2 then
    L2_2 = A0_2.type
    if L2_2 == "money" then
      L2_2 = L14_1.coins_priority
      L3_2 = A0_2.reward_type
      L2_2 = L2_2[L3_2]
      if not L2_2 then
        L3_2 = error
        L4_2 = "dnt defined priority for "
        L5_2 = A0_2.reward_type
        L4_2 = L4_2 .. L5_2
        L3_2(L4_2)
      end
      L3_2 = L14_1.coins_priority
      L4_2 = A1_2.reward_type
      L3_2 = L3_2[L4_2]
      if not L3_2 then
        L4_2 = error
        L5_2 = "dnt defined priority for "
        L6_2 = A1_2.reward_type
        L5_2 = L5_2 .. L6_2
        L4_2(L5_2)
      end
      L4_2 = L2_2 < L3_2
      return L4_2
    end
    L2_2 = A0_2.def
    L2_2 = L2_2.drop
    L2_2 = L2_2.by_drop_id
    L2_2 = L2_2[1]
    L2_2 = L2_2.drop_type
    L3_2 = L4_1.drop_type
    L3_2 = L3_2.fragment_item
    L2_2 = L2_2 == L3_2
    L3_2 = A1_2.def
    L3_2 = L3_2.drop
    L3_2 = L3_2.by_drop_id
    L3_2 = L3_2[1]
    L3_2 = L3_2.drop_type
    L4_2 = L4_1.drop_type
    L4_2 = L4_2.fragment_item
    L3_2 = L3_2 == L4_2
    if (L2_2 or L3_2) and (not L2_2 or not L3_2) then
      return L3_2
    end
    L4_2 = A0_2.def
    L4_2 = L4_2.min_quality
    L5_2 = A1_2.def
    L5_2 = L5_2.min_quality
    L4_2 = L4_2 > L5_2
    return L4_2
  end
  L2_2 = A0_2.type
  L2_2 = L15_1[L2_2]
  L3_2 = A1_2.type
  L3_2 = L15_1[L3_2]
  L2_2 = L2_2 > L3_2
  return L2_2
end

L14_1.sort_items = L16_1

function L16_1(A0_2, ...)
  local L1_2
end

L14_1.init_gui = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "chest_pos"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2 = L1_2.absolutePosition
  return L1_2
end

L14_1.get_chest_pos = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.init_gui
  L1_2(L2_2)
  L1_2 = L11_1
  L1_2 = L1_2()
  L3_2 = A0_2
  L2_2 = A0_2.get_effects_scene
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_chest_pos
  L3_2 = L3_2(L4_2)
  L5_2 = L1_2
  L4_2 = L1_2.load
  L6_2 = {}
  L7_2 = A0_2.chest_def
  L7_2 = L7_2.type
  L6_2.type = L7_2
  L6_2.container = L2_2
  L7_2 = A0_2.thread
  L6_2.thread = L7_2
  L6_2.scale = 0.4
  L7_2 = {}
  L8_2 = L3_2.left
  L9_2 = L3_2.top
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.pos = L7_2
  L4_2(L5_2, L6_2)
  L5_2 = L1_2
  L4_2 = L1_2.play
  L6_2 = "static"
  L7_2 = true
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "chest_name"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L6_2 = "chest."
  L7_2 = A0_2.chest_def
  L7_2 = L7_2.type
  L8_2 = ".name"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2 = L5_2[L6_2]
  L4_2.caption = L5_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "arena_level"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L10_1.format_chest_level
  L7_2 = A0_2.level
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.final_generate_slots
  L8_2 = A0_2.chest_def
  L9_2 = A0_2.level
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L2_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.actions
  L8_2 = L7_2
  L7_2 = L7_2.get
  L9_2 = "fortune_action"
  L10_2 = L2_1.instance
  L11_2 = L10_2
  L10_2 = L10_2.server_time
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L10_2(L11_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
  L8_2 = L7_2.active
  if L8_2 then
    L8_2 = L7_2.def
    L8_2 = L8_2.season_def
    L8_2 = L8_2.type
    L9_2 = L2_1.instance
    L9_2 = L9_2.model
    L9_2 = L9_2.fortune
    L10_2 = L9_2
    L9_2 = L9_2.get_reward_coins
    L11_2 = L8_2
    L12_2 = A0_2.chest_def
    L12_2 = L12_2.type
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = L2_1.instance
    L10_2 = L10_2.model
    L10_2 = L10_2.fortune
    L11_2 = L10_2
    L10_2 = L10_2.have_pass
    L12_2 = L2_1.instance
    L13_2 = L12_2
    L12_2 = L12_2.server_time
    L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L12_2(L13_2)
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
    if L10_2 then
      L11_2 = 2
      if L11_2 then
        goto lbl_93
      end
    end
    L11_2 = 1
    ::lbl_93::
    if L9_2 and 0 < L9_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L6_2
      L14_2 = {}
      L15_2 = L9_2 * L11_2
      L14_2.amount = L15_2
      L15_2 = L9_2 * L11_2
      L14_2.min_amount = L15_2
      L15_2 = L4_1.reward_type
      L15_2 = L15_2.fortune_coins
      L14_2.reward_type = L15_2
      L14_2.type = "money"
      L14_2.has_bonus = L10_2
      L12_2(L13_2, L14_2)
    end
  end
  L8_2 = table
  L8_2 = L8_2.sort
  L9_2 = L6_2
  L10_2 = A0_2.sort_items
  L8_2(L9_2, L10_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "item_container"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = 2
  L10_2 = tonumber
  L12_2 = L8_2
  L11_2 = L8_2.getUserString
  L13_2 = "VerticalSpace"
  L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L11_2(L12_2, L13_2)
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
  if not L10_2 then
    L10_2 = 0
  end
  L11_2 = tonumber
  L13_2 = L8_2
  L12_2 = L8_2.getUserString
  L14_2 = "MaxHeight"
  L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L12_2(L13_2, L14_2)
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
  if not L11_2 then
    L11_2 = 80
  end
  L12_2 = ipairs
  L13_2 = L6_2
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    if L9_2 ~= 2 then
      L9_2 = L9_2 + L10_2
    end
    L17_2 = L14_1
    L18_2 = L17_2
    L17_2 = L17_2.create_item_widget
    L19_2 = L8_2
    L20_2 = L16_2
    L21_2 = L9_2
    L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
    L9_2 = L17_2
  end
  L9_2 = L9_2 + 2
  L12_2 = A0_2.root
  L13_2 = MyGUI
  L13_2 = L13_2.IntSize
  L14_2 = A0_2.root
  L14_2 = L14_2.width
  L15_2 = A0_2.root
  L15_2 = L15_2.height
  L16_2 = math
  L16_2 = L16_2.min
  L17_2 = L9_2
  L18_2 = L11_2
  L16_2 = L16_2(L17_2, L18_2)
  L15_2 = L15_2 + L16_2
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.size = L13_2
  L12_2 = {}
  L13_2 = L8_2.canvasSize
  L13_2 = L13_2.width
  L14_2 = L9_2
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L8_2.canvasSize = L12_2
  L13_2 = A0_2
  L12_2 = A0_2.center_root
  L12_2(L13_2)
  L13_2 = A0_2
  L12_2 = A0_2.setup_window
  L12_2(L13_2)
end

L14_1.on_show = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = L14_1.generate_slots
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.rewards
  if L4_2 and A2_2 then
    L4_2 = L5_1.get_level_rewards
    L5_2 = A1_2.rewards
    L6_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = ipairs
    L6_2 = L4_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = {}
      L10_2.type = "money"
      L11_2 = L9_2.amount
      L10_2.amount = L11_2
      L11_2 = L9_2.type
      L10_2.reward_type = L11_2
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L3_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  return L3_2
end

L14_1.final_generate_slots = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  if A0_2 then
    L1_2 = L2_1.instance
    L2_2 = L1_2.model
    L2_2 = L2_2.actions
    L2_2 = L2_2[A0_2]
    if L2_2 then
      L3_2 = L2_2.is_active
      if L3_2 then
        L4_2 = L2_2
        L3_2 = L2_2.is_active
        L6_2 = L1_2
        L5_2 = L1_2.server_time
        L5_2 = L5_2(L6_2)
        L6_2 = L1_2
        return L3_2(L4_2, L5_2, L6_2)
      end
    end
  end
  L1_2 = false
  return L1_2
end

L14_1.slot_action_active = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = {}
  L3_2 = nil
  L4_2 = nil
  L5_2 = nil
  L6_2 = 0
  L7_2 = 0
  L8_2 = 0
  L9_2 = {}
  L10_2 = {}
  L11_2 = L5_1.get_level
  L12_2 = A0_2.levels
  L13_2 = A1_2
  L14_2 = true
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  if L11_2 then
    L12_2 = ipairs
    L13_2 = L11_2.slots
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = L5_1.chest_slots
      L17_2 = L17_2.by_id
      L17_2 = L17_2[L16_2]
      L18_2 = L17_2.action
      if L18_2 then
        L18_2 = L14_1.slot_action_active
        L19_2 = L17_2.action
        L18_2 = L18_2(L19_2)
        if not L18_2 then
          goto lbl_132
        end
      end
      L18_2 = L14_1.prepare_slot
      L19_2 = L17_2
      L20_2 = A1_2
      L18_2 = L18_2(L19_2, L20_2)
      L19_2 = L18_2.type
      if L19_2 == "hero" then
        L19_2 = L3_2 or L19_2
        if not L3_2 then
          L19_2 = 0
        end
        L20_2 = L18_2.amount
        L3_2 = L19_2 + L20_2
        L19_2 = L0_1.ifind
        L20_2 = L18_2.def
        L20_2 = L20_2.drop
        L20_2 = L20_2.by_drop_id
        
        function L21_2(A0_3)
          local L1_3, L2_3
          L1_3 = A0_3.drop_type
          L2_3 = L4_1.drop_type
          L2_3 = L2_3.empty
          L1_3 = L1_3 == L2_3
          return L1_3
        end
        
        L19_2 = L19_2(L20_2, L21_2)
        if not L19_2 then
          L20_2 = L18_2.min_amount
          L6_2 = L6_2 + L20_2
        end
      else
        L19_2 = L18_2.type
        if L19_2 == "legend_hero" then
          L19_2 = L4_2 or L19_2
          if not L4_2 then
            L19_2 = 0
          end
          L20_2 = L18_2.amount
          L4_2 = L19_2 + L20_2
          L19_2 = L0_1.ifind
          L20_2 = L18_2.def
          L20_2 = L20_2.drop
          L20_2 = L20_2.by_drop_id
          
          function L21_2(A0_3)
            local L1_3, L2_3
            L1_3 = A0_3.drop_type
            L2_3 = L4_1.drop_type
            L2_3 = L2_3.empty
            L1_3 = L1_3 == L2_3
            return L1_3
          end
          
          L19_2 = L19_2(L20_2, L21_2)
          if not L19_2 then
            L20_2 = L18_2.min_amount
            L7_2 = L7_2 + L20_2
          end
        else
          L19_2 = L18_2.type
          if L19_2 == "pet" then
            L19_2 = L5_2 or L19_2
            if not L5_2 then
              L19_2 = 0
            end
            L20_2 = L18_2.amount
            L5_2 = L19_2 + L20_2
            L19_2 = L0_1.ifind
            L20_2 = L18_2.def
            L20_2 = L20_2.drop
            L20_2 = L20_2.by_drop_id
            
            function L21_2(A0_3)
              local L1_3, L2_3
              L1_3 = A0_3.drop_type
              L2_3 = L4_1.drop_type
              L2_3 = L2_3.empty
              L1_3 = L1_3 == L2_3
              return L1_3
            end
            
            L19_2 = L19_2(L20_2, L21_2)
            if not L19_2 then
              L20_2 = L18_2.min_amount
              L8_2 = L8_2 + L20_2
            end
          else
            L19_2 = L18_2.type
            if L19_2 ~= "titan" then
              L19_2 = L18_2.type
              if L19_2 ~= "legend_titan" then
                goto lbl_125
              end
            end
            L19_2 = L18_2.type
            L19_2 = L9_2[L19_2]
            if not L19_2 then
              L19_2 = L18_2.type
              L9_2[L19_2] = 0
              L19_2 = L18_2.type
              L10_2[L19_2] = 0
            end
            L19_2 = L18_2.type
            L20_2 = L18_2.type
            L20_2 = L9_2[L20_2]
            L21_2 = L18_2.amount
            L20_2 = L20_2 + L21_2
            L9_2[L19_2] = L20_2
            L19_2 = L0_1.ifind
            L20_2 = L18_2.def
            L20_2 = L20_2.drop
            L20_2 = L20_2.by_drop_id
            
            function L21_2(A0_3)
              local L1_3, L2_3
              L1_3 = A0_3.drop_type
              L2_3 = L4_1.drop_type
              L2_3 = L2_3.empty
              L1_3 = L1_3 == L2_3
              return L1_3
            end
            
            L19_2 = L19_2(L20_2, L21_2)
            if not L19_2 then
              L20_2 = L18_2.type
              L21_2 = L18_2.type
              L21_2 = L10_2[L21_2]
              L22_2 = L18_2.min_amount
              L21_2 = L21_2 + L22_2
              L10_2[L20_2] = L21_2
            end
          end
        end
      end
      ::lbl_125::
      if L18_2 then
        L19_2 = table
        L19_2 = L19_2.insert
        L20_2 = L2_2
        L21_2 = L18_2
        L19_2(L20_2, L21_2)
      end
      ::lbl_132::
    end
  end
  L12_2 = L14_1.check_bonus
  L13_2 = A0_2
  L12_2 = L12_2(L13_2)
  L13_2 = L2_1.instance
  L13_2 = L13_2.model
  L13_2 = L13_2.actions
  L13_2 = L13_2.first_donate_bonus
  L14_2 = ipairs
  L15_2 = L2_2
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L19_2 = L18_2.type
    if L19_2 == "hero" and L3_2 then
      if L12_2 then
        L20_2 = L13_2
        L19_2 = L13_2.apply_bonus
        L21_2 = L3_2
        L19_2 = L19_2(L20_2, L21_2)
        L3_2 = L19_2
        L20_2 = L13_2
        L19_2 = L13_2.apply_bonus
        L21_2 = L6_2
        L19_2 = L19_2(L20_2, L21_2)
        L6_2 = L19_2
        L20_2 = L13_2
        L19_2 = L13_2.apply_bonus
        L21_2 = L18_2.amount
        L19_2 = L19_2(L20_2, L21_2)
        L18_2.amount = L19_2
        L18_2.has_bonus = true
      end
      L18_2.max_hero_amount = L3_2
      L18_2.min_hero_amount = L6_2
    else
      L19_2 = L18_2.type
      if L19_2 == "legend_hero" and L4_2 then
        L18_2.max_hero_amount = L4_2
        L18_2.min_hero_amount = L7_2
      else
        L19_2 = L18_2.type
        if L19_2 == "pet" and L5_2 then
          L18_2.max_pet_amount = L5_2
          L18_2.min_pet_amount = L8_2
        else
          L19_2 = L18_2.type
          if L19_2 ~= "titan" then
            L19_2 = L18_2.type
            if L19_2 ~= "legend_titan" then
              goto lbl_202
            end
          end
          L19_2 = L18_2.type
          L19_2 = L9_2[L19_2]
          if L19_2 and 0 < L19_2 then
            L20_2 = L18_2.type
            L20_2 = L9_2[L20_2]
            L18_2.max_hero_amount = L20_2
            L20_2 = L18_2.type
            L20_2 = L10_2[L20_2]
            L18_2.min_hero_amount = L20_2
          end
        end
      end
    end
    ::lbl_202::
  end
  return L2_2
end

L14_1.generate_slots = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L2_2 = {}
  L2_2.def = A0_2
  L3_2 = A0_2.drop
  L3_2 = L3_2.by_drop_id
  L3_2 = L3_2[1]
  L4_2 = log
  L4_2 = L4_2.debug
  L5_2 = "first_drop:"
  L6_2 = L4_1.drop_type
  L6_2 = L6_2._tostring
  L7_2 = L3_2.drop_type
  L6_2 = L6_2[L7_2]
  L4_2(L5_2, L6_2)
  L4_2 = L3_2.drop_type
  L5_2 = L4_1.drop_type
  L5_2 = L5_2.soul_stone
  L4_2 = L4_2 == L5_2
  L5_2 = L3_2.drop_type
  L6_2 = L4_1.drop_type
  L6_2 = L6_2.pet_soul_stone
  L5_2 = L5_2 == L6_2
  L6_2 = L3_2.drop_type
  L7_2 = L4_1.drop_type
  L7_2 = L7_2.legend_soul_stone
  L6_2 = L6_2 == L7_2
  L7_2 = L3_2.drop_type
  L8_2 = L4_1.drop_type
  L8_2 = L8_2.common_soul_stone
  L7_2 = L7_2 == L8_2
  L8_2 = L3_2.drop_type
  L9_2 = L4_1.drop_type
  L9_2 = L9_2.titan_soul_stone
  L8_2 = L8_2 == L9_2
  L9_2 = L3_2.drop_type
  L10_2 = L4_1.drop_type
  L10_2 = L10_2.legend_titan_soul_stone
  L9_2 = L9_2 == L10_2
  L10_2 = L3_2.drop_type
  L11_2 = L4_1.drop_type
  L11_2 = L11_2.synergy
  L10_2 = L10_2 == L11_2
  L11_2 = L3_2.drop_type
  L12_2 = L4_1.drop_type
  L12_2 = L12_2.relic
  L11_2 = L11_2 == L12_2
  L12_2 = L3_2.drop_type
  L13_2 = L4_1.drop_type
  L13_2 = L13_2.collection_item
  L12_2 = L12_2 == L13_2
  L13_2 = L3_2.drop_type
  L14_2 = L4_1.drop_type
  L14_2 = L14_2.cyber_item
  L13_2 = L13_2 == L14_2
  L14_2 = L3_2.drop_type
  L15_2 = L4_1.drop_type
  L15_2 = L15_2.boss_attackpoints
  L14_2 = L14_2 == L15_2
  if L11_2 then
    L2_2.type = "relic"
  elseif L4_2 then
    L2_2.type = "hero"
  elseif L6_2 then
    L2_2.type = "legend_hero"
  elseif L5_2 then
    L2_2.type = "pet"
  elseif L12_2 then
    L2_2.type = "collection"
  elseif L13_2 then
    L2_2.type = "cyber"
  elseif L14_2 then
    L2_2.type = "money"
    L15_2 = L4_1.drop_type
    L15_2 = L15_2._tostring
    L16_2 = L3_2.drop_type
    L15_2 = L15_2[L16_2]
    L16_2 = L4_1.reward_type
    L16_2 = L16_2[L15_2]
    L2_2.reward_type = L16_2
  elseif L7_2 then
    L2_2.type = "common_soul"
  elseif L8_2 then
    L2_2.type = "titan"
  elseif L9_2 then
    L2_2.type = "legend_titan"
  elseif L10_2 then
    L2_2.type = "synergy"
  else
    L2_2.type = "item"
  end
  L15_2 = L0_1.at_index_or_last
  L16_2 = A0_2.level_count
  L17_2 = math
  L17_2 = L17_2.max
  L18_2 = 1
  L19_2 = A1_2
  L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2 = L17_2(L18_2, L19_2)
  L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
  L16_2 = nil
  L17_2 = nil
  L18_2 = ipairs
  L19_2 = A0_2.drop
  L18_2, L19_2, L20_2 = L18_2(L19_2)
  for L21_2, L22_2 in L18_2, L19_2, L20_2 do
    L23_2 = L22_2.drop_type
    L24_2 = L4_1.drop_type
    L24_2 = L24_2.empty
    if L23_2 == L24_2 then
      L2_2.min_amount = 0
    else
      if L17_2 then
        L23_2 = math
        L23_2 = L23_2.max
        L24_2 = L17_2
        L25_2 = L22_2.count
        L23_2 = L23_2(L24_2, L25_2)
        if L23_2 then
          goto lbl_208
          L17_2 = L23_2 or L17_2
        end
      end
      L17_2 = L22_2.count
      ::lbl_208::
      if L16_2 then
        L23_2 = math
        L23_2 = L23_2.min
        L24_2 = L16_2
        L25_2 = L22_2.count
        L23_2 = L23_2(L24_2, L25_2)
        if L23_2 then
          goto lbl_218
          L16_2 = L23_2 or L16_2
        end
      end
      L16_2 = L22_2.count
    end
    ::lbl_218::
  end
  L18_2 = math
  L18_2 = L18_2.max
  L19_2 = L15_2
  L20_2 = L17_2
  L18_2 = L18_2(L19_2, L20_2)
  if L16_2 ~= L17_2 then
    L19_2 = L2_2.min_amount
    if not L19_2 then
      L19_2 = L16_2
    end
    L2_2.min_amount = L19_2
  else
    L19_2 = L2_2.min_amount
    if not L19_2 then
      L19_2 = L18_2
    end
    L2_2.min_amount = L19_2
  end
  L2_2.amount = L18_2
  return L2_2
end

L14_1.prepare_slot = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = nil
  L5_2 = A2_2.type
  if L5_2 == "hero" then
    L5_2 = MyGUI
    L5_2 = L5_2.LayoutManager
    L5_2 = L5_2.getInstancePtr
    L5_2 = L5_2()
    L6_2 = L5_2
    L5_2 = L5_2.loadLayout
    L7_2 = "ui/chest_info/big_item_cell.layout"
    L8_2 = ""
    L9_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    L4_2 = L5_2[1]
    L5_2 = L14_1.setup_item_hero
    L6_2 = L4_2
    L7_2 = A2_2
    L5_2(L6_2, L7_2)
  else
    L5_2 = A2_2.type
    if L5_2 == "money" then
      L5_2 = MyGUI
      L5_2 = L5_2.LayoutManager
      L5_2 = L5_2.getInstancePtr
      L5_2 = L5_2()
      L6_2 = L5_2
      L5_2 = L5_2.loadLayout
      L7_2 = "ui/chest_info/big_item_cell.layout"
      L8_2 = ""
      L9_2 = A1_2
      L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
      L4_2 = L5_2[1]
      L5_2 = L14_1.setup_item_money
      L6_2 = L4_2
      L7_2 = A2_2
      L5_2(L6_2, L7_2)
    else
      L5_2 = A2_2.type
      if L5_2 == "relic" then
        L5_2 = MyGUI
        L5_2 = L5_2.LayoutManager
        L5_2 = L5_2.getInstancePtr
        L5_2 = L5_2()
        L6_2 = L5_2
        L5_2 = L5_2.loadLayout
        L7_2 = "ui/chest_info/big_relic_cell.layout"
        L8_2 = ""
        L9_2 = A1_2
        L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
        L4_2 = L5_2[1]
        L5_2 = L14_1.setup_item_relic
        L6_2 = L4_2
        L7_2 = A2_2
        L5_2(L6_2, L7_2)
      else
        L5_2 = A2_2.type
        if L5_2 == "legend_hero" then
          L5_2 = MyGUI
          L5_2 = L5_2.LayoutManager
          L5_2 = L5_2.getInstancePtr
          L5_2 = L5_2()
          L6_2 = L5_2
          L5_2 = L5_2.loadLayout
          L7_2 = "ui/chest_info/avatar_icons_cell.layout"
          L8_2 = ""
          L9_2 = A1_2
          L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
          L4_2 = L5_2[1]
          L5_2 = L14_1.setup_avatars
          L6_2 = L4_2
          L7_2 = A2_2
          L8_2 = A0_2
          L5_2(L6_2, L7_2, L8_2)
          L5_2 = MyGUI
          L5_2 = L5_2.IntPoint
          L6_2 = 0
          L7_2 = A3_2
          L5_2 = L5_2(L6_2, L7_2)
          L4_2.position = L5_2
          L5_2 = L4_2.size
          L5_2 = L5_2.height
          L5_2 = A3_2 + L5_2
          A3_2 = L5_2 + 6
          L5_2 = MyGUI
          L5_2 = L5_2.LayoutManager
          L5_2 = L5_2.getInstancePtr
          L5_2 = L5_2()
          L6_2 = L5_2
          L5_2 = L5_2.loadLayout
          L7_2 = "ui/chest_info/big_item_cell.layout"
          L8_2 = ""
          L9_2 = A1_2
          L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
          L4_2 = L5_2[1]
          L5_2 = L14_1.setup_item_hero
          L6_2 = L4_2
          L7_2 = A2_2
          L5_2(L6_2, L7_2)
        else
          L5_2 = A2_2.type
          if L5_2 == "collection" then
            L5_2 = MyGUI
            L5_2 = L5_2.LayoutManager
            L5_2 = L5_2.getInstancePtr
            L5_2 = L5_2()
            L6_2 = L5_2
            L5_2 = L5_2.loadLayout
            L7_2 = "ui/chest_info/big_item_cell.layout"
            L8_2 = ""
            L9_2 = A1_2
            L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
            L4_2 = L5_2[1]
            L5_2 = L14_1.setup_item_collection
            L6_2 = L4_2
            L7_2 = A2_2
            L5_2(L6_2, L7_2)
          else
            L5_2 = A2_2.type
            if L5_2 == "cyber" then
              L5_2 = MyGUI
              L5_2 = L5_2.LayoutManager
              L5_2 = L5_2.getInstancePtr
              L5_2 = L5_2()
              L6_2 = L5_2
              L5_2 = L5_2.loadLayout
              L7_2 = "ui/chest_info/big_item_cell.layout"
              L8_2 = ""
              L9_2 = A1_2
              L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
              L4_2 = L5_2[1]
              L5_2 = L14_1.setup_item_cyber
              L6_2 = L4_2
              L7_2 = A2_2
              L5_2(L6_2, L7_2)
            else
              L5_2 = A2_2.type
              if L5_2 == "synergy" then
                L5_2 = MyGUI
                L5_2 = L5_2.LayoutManager
                L5_2 = L5_2.getInstancePtr
                L5_2 = L5_2()
                L6_2 = L5_2
                L5_2 = L5_2.loadLayout
                L7_2 = "ui/chest_info/big_item_cell.layout"
                L8_2 = ""
                L9_2 = A1_2
                L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
                L4_2 = L5_2[1]
                L5_2 = L14_1.setup_item_synergy
                L6_2 = L4_2
                L7_2 = A2_2
                L5_2(L6_2, L7_2)
              else
                L5_2 = A2_2.type
                if L5_2 == "common_soul" then
                  L5_2 = MyGUI
                  L5_2 = L5_2.LayoutManager
                  L5_2 = L5_2.getInstancePtr
                  L5_2 = L5_2()
                  L6_2 = L5_2
                  L5_2 = L5_2.loadLayout
                  L7_2 = "ui/chest_info/big_item_cell.layout"
                  L8_2 = ""
                  L9_2 = A1_2
                  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
                  L4_2 = L5_2[1]
                  L5_2 = L14_1.setup_item_common_soul
                  L6_2 = L4_2
                  L7_2 = A2_2
                  L5_2(L6_2, L7_2)
                else
                  L5_2 = A2_2.type
                  if L5_2 == "pet" then
                    L5_2 = MyGUI
                    L5_2 = L5_2.LayoutManager
                    L5_2 = L5_2.getInstancePtr
                    L5_2 = L5_2()
                    L6_2 = L5_2
                    L5_2 = L5_2.loadLayout
                    L7_2 = "ui/chest_info/big_item_cell.layout"
                    L8_2 = ""
                    L9_2 = A1_2
                    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
                    L4_2 = L5_2[1]
                    L5_2 = L14_1.setup_item_pet
                    L6_2 = L4_2
                    L7_2 = A2_2
                    L5_2(L6_2, L7_2)
                  else
                    L5_2 = A2_2.type
                    if L5_2 == "titan" then
                      L5_2 = MyGUI
                      L5_2 = L5_2.LayoutManager
                      L5_2 = L5_2.getInstancePtr
                      L5_2 = L5_2()
                      L6_2 = L5_2
                      L5_2 = L5_2.loadLayout
                      L7_2 = "ui/chest_info/big_item_cell.layout"
                      L8_2 = ""
                      L9_2 = A1_2
                      L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
                      L4_2 = L5_2[1]
                      L5_2 = L14_1.setup_item_titan
                      L6_2 = L4_2
                      L7_2 = A2_2
                      L5_2(L6_2, L7_2)
                    else
                      L5_2 = A2_2.type
                      if L5_2 == "legend_titan" then
                        L5_2 = MyGUI
                        L5_2 = L5_2.LayoutManager
                        L5_2 = L5_2.getInstancePtr
                        L5_2 = L5_2()
                        L6_2 = L5_2
                        L5_2 = L5_2.loadLayout
                        L7_2 = "ui/chest_info/avatar_icons_cell.layout"
                        L8_2 = ""
                        L9_2 = A1_2
                        L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
                        L4_2 = L5_2[1]
                        L5_2 = MyGUI
                        L5_2 = L5_2.IntPoint
                        L6_2 = 0
                        L7_2 = A3_2
                        L5_2 = L5_2(L6_2, L7_2)
                        L4_2.position = L5_2
                        L5_2 = L4_2.size
                        L5_2 = L5_2.height
                        L5_2 = A3_2 + L5_2
                        A3_2 = L5_2 + 6
                        L5_2 = MyGUI
                        L5_2 = L5_2.LayoutManager
                        L5_2 = L5_2.getInstancePtr
                        L5_2 = L5_2()
                        L6_2 = L5_2
                        L5_2 = L5_2.loadLayout
                        L7_2 = "ui/chest_info/big_item_cell.layout"
                        L8_2 = ""
                        L9_2 = A1_2
                        L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
                        L4_2 = L5_2[1]
                        L5_2 = L14_1.setup_item_titan
                        L6_2 = L4_2
                        L7_2 = A2_2
                        L5_2(L6_2, L7_2)
                      else
                        L5_2 = MyGUI
                        L5_2 = L5_2.LayoutManager
                        L5_2 = L5_2.getInstancePtr
                        L5_2 = L5_2()
                        L6_2 = L5_2
                        L5_2 = L5_2.loadLayout
                        L7_2 = "ui/chest_info/big_item_cell.layout"
                        L8_2 = ""
                        L9_2 = A1_2
                        L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
                        L4_2 = L5_2[1]
                        L5_2 = L14_1.setup_item_other
                        L6_2 = L4_2
                        L7_2 = A2_2
                        L5_2(L6_2, L7_2)
                      end
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = 0
  L7_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.position = L5_2
  L5_2 = L4_2.size
  L5_2 = L5_2.height
  L5_2 = A3_2 + L5_2
  return L5_2
end

L14_1.create_item_widget = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.item_popup
  if not L3_2 then
    L3_2 = L6_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/baloon_title.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.item_popup = L3_2
  end
  L3_2 = A0_2.item_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L14_1.show_baloon_popup = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.item_popup
  if L1_2 then
    L1_2 = A0_2.item_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L14_1.on_close = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L3_2 = L3_1.get_legend_hero_color
  L3_2 = L3_2()
  L4_2 = A1_2.type
  L4_2 = L3_2 or L4_2
  if L4_2 ~= "legend_hero" or not L3_2 then
    L4_2 = ""
  end
  L6_2 = A0_2
  L5_2 = A0_2.findWidget
  L7_2 = "name"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L4_2
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L10_2 = "chest_info.label_avatars_"
    L11_2 = A1_2.type
    L10_2 = L10_2 .. L11_2
    L9_2 = L9_2[L10_2]
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L6_2 = L6_2 .. L7_2
    L5_2.caption = L6_2
  end
  L7_2 = A0_2
  L6_2 = A0_2.findWidget
  L8_2 = "container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L2_1.instance
  L8_2 = L7_2
  L7_2 = L7_2.server_time
  L7_2 = L7_2(L8_2)
  L8_2 = require
  L9_2 = "utils.unit_utils"
  L8_2 = L8_2(L9_2)
  L9_2 = L8_2.get_legend_list
  L10_2 = L7_2
  L9_2 = L9_2(L10_2)
  if L9_2 then
    L10_2 = next
    L11_2 = L9_2
    L10_2 = L10_2(L11_2)
    if L10_2 then
      goto lbl_47
    end
  end
  L6_2.visible = false
  goto lbl_114
  ::lbl_47::
  L10_2 = 34
  L11_2 = 40
  L12_2 = 0
  L13_2 = 3
  L14_2 = #L9_2
  L15_2 = 1
  L16_2 = -1
  for L17_2 = L14_2, L15_2, L16_2 do
    L18_2 = L12_2 + L10_2
    L19_2 = L6_2.size
    L19_2 = L19_2.width
    if L18_2 > L19_2 then
      L12_2 = 0
      L13_2 = L13_2 + L11_2
      L20_2 = A0_2
      L19_2 = A0_2.findWidget
      L21_2 = "hero_cell"
      L19_2 = L19_2(L20_2, L21_2)
      L20_2 = MyGUI
      L20_2 = L20_2.IntSize
      L21_2 = 232
      L22_2 = 70 + L13_2
      L20_2 = L20_2(L21_2, L22_2)
      L19_2.size = L20_2
      L20_2 = A0_2
      L19_2 = A0_2.findWidget
      L21_2 = "container"
      L19_2 = L19_2(L20_2, L21_2)
      L20_2 = MyGUI
      L20_2 = L20_2.IntSize
      L21_2 = 226
      L22_2 = 70 + L13_2
      L20_2 = L20_2(L21_2, L22_2)
      L19_2.size = L20_2
    end
    L19_2 = L5_1.units
    L19_2 = L19_2.by_id
    L20_2 = L9_2[L17_2]
    L19_2 = L19_2[L20_2]
    L19_2 = L19_2.soul_stone_id
    L21_2 = L6_2
    L20_2 = L6_2.createWidget
    L22_2 = "ItemWidget"
    L23_2 = "nx_item_38x33"
    L24_2 = MyGUI
    L24_2 = L24_2.IntCoord
    L25_2 = L12_2
    L26_2 = L13_2
    L27_2 = 41
    L28_2 = 40
    L24_2 = L24_2(L25_2, L26_2, L27_2, L28_2)
    L25_2 = MyGUI
    L25_2 = L25_2.Align
    L25_2 = L25_2()
    L26_2 = ""
    L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
    L21_2 = L7_1.fill_layout
    L22_2 = L20_2
    L23_2 = {}
    L23_2.id = L19_2
    L21_2(L22_2, L23_2)
    L20_2.inheritsPick = false
    if A2_2 then
      L22_2 = L20_2
      L21_2 = L20_2.eventMouseButtonPressed
      
      function L23_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
        L1_3 = L3_2
        L2_3 = TRSTR
        L2_3 = L2_3["chest.legend.legend_hero"]
        L3_3 = "#ffffff\n"
        L1_3 = L1_3 .. L2_3 .. L3_3
        L2_3 = A2_2
        L3_3 = L2_3
        L2_3 = L2_3.show_baloon_popup
        L4_3 = A0_3
        L5_3 = L1_3
        L6_3 = L3_1.get_item_name
        L7_3 = L19_2
        L6_3 = L6_3(L7_3)
        L5_3 = L5_3 .. L6_3
        L2_3(L3_3, L4_3, L5_3)
      end
      
      L21_2(L22_2, L23_2)
    end
    L12_2 = L12_2 + L10_2
  end
  ::lbl_114::
end

L14_1.setup_avatars = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = L3_1.get_legend_hero_color
  L3_2 = L3_2()
  L4_2 = A1_2.type
  L4_2 = L3_2 or L4_2
  if L4_2 ~= "legend_hero" or not L3_2 then
    L4_2 = ""
  end
  L6_2 = A0_2
  L5_2 = A0_2.findWidget
  L7_2 = "name"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L4_2
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L10_2 = "chest_info.label_"
    L11_2 = A1_2.type
    L10_2 = L10_2 .. L11_2
    L9_2 = L9_2[L10_2]
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L6_2 = L6_2 .. L7_2
    L5_2.caption = L6_2
  end
  L7_2 = A0_2
  L6_2 = A0_2.findWidget
  L8_2 = "item_container"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = false
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "icon"
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 or not L7_2 then
    L9_2 = A0_2
    L8_2 = A0_2.findSkinWidget
    L10_2 = "item_container"
    L8_2 = L8_2(L9_2, L10_2)
    L7_2 = L8_2
  end
  if L7_2 then
    L7_2.visible = true
    L8_2 = A1_2.type
    if L8_2 == "legend_hero" then
      L8_2 = "icon_legend_sphere"
      if L8_2 then
        goto lbl_51
      end
    end
    L8_2 = "icon_sphere"
    ::lbl_51::
    L9_2 = images
    L9_2 = L9_2.icons
    L9_2 = L9_2.loot
    L9_2 = L9_2[L8_2]
    L7_2.image = L9_2
  end
  L8_2 = L0_1.ifind
  L9_2 = A1_2.def
  L9_2 = L9_2.drop
  L9_2 = L9_2.by_drop_id
  
  function L10_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.drop_type
    L2_3 = L4_1.drop_type
    L2_3 = L2_3.empty
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = A0_2
  L9_2 = A0_2.findWidget
  L11_2 = "amount"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A1_2.has_bonus
  if L10_2 then
    L9_2.textColour = "#29FF4D"
  else
    L10_2 = A1_2.type
    if L10_2 == "legend_hero" then
      L9_2.textColour = L3_2
    end
  end
  L10_2 = nil
  L11_2 = A1_2.max_hero_amount
  if L11_2 then
    L11_2 = A1_2.min_hero_amount
    if L11_2 then
      L11_2 = A1_2.min_hero_amount
      L12_2 = A1_2.max_hero_amount
      if L11_2 < L12_2 then
        L11_2 = "x"
        L12_2 = L9_1.int_to_string
        L13_2 = A1_2.min_hero_amount
        L12_2 = L12_2(L13_2)
        L13_2 = "-"
        L14_2 = L9_1.int_to_string
        L15_2 = A1_2.max_hero_amount
        L14_2 = L14_2(L15_2)
        L10_2 = L11_2 .. L12_2 .. L13_2 .. L14_2
    end
  end
  elseif L8_2 then
    L10_2 = "x?"
  else
    L11_2 = A1_2.max_hero_amount
    if L11_2 then
      L11_2 = A1_2.amount
      L12_2 = A1_2.max_hero_amount
      if L11_2 < L12_2 then
        L11_2 = "x"
        L12_2 = L9_1.int_to_string
        L13_2 = A1_2.amount
        L12_2 = L12_2(L13_2)
        L13_2 = "-"
        L14_2 = L9_1.int_to_string
        L15_2 = A1_2.max_hero_amount
        L14_2 = L14_2(L15_2)
        L10_2 = L11_2 .. L12_2 .. L13_2 .. L14_2
    end
    else
      L11_2 = "x"
      L12_2 = L9_1.int_to_string
      L13_2 = A1_2.amount
      L12_2 = L12_2(L13_2)
      L10_2 = L11_2 .. L12_2
    end
  end
  L9_2.caption = L10_2
  if A2_2 then
    L12_2 = A0_2
    L11_2 = A0_2.eventMouseButtonPressed
    
    function L13_2(A0_3, A1_3, A2_3, A3_3)
      local L4_3, L5_3, L6_3, L7_3, L8_3
      L4_3 = L0_1.format
      L5_3 = {}
      L6_3 = TRSTR
      L7_3 = "chest_info.label_"
      L8_3 = A1_2.type
      L7_3 = L7_3 .. L8_3
      L6_3 = L6_3[L7_3]
      L5_3[1] = L6_3
      L4_3 = L4_3(L5_3)
      L5_3 = " "
      L6_3 = L10_2
      L4_3 = L4_3 .. L5_3 .. L6_3
      L5_3 = A2_2
      L6_3 = L5_3
      L5_3 = L5_3.show_baloon_popup
      L7_3 = A0_3
      L8_3 = L4_3
      L5_3(L6_3, L7_3, L8_3)
    end
    
    L11_2(L12_2, L13_2)
  end
end

L14_1.setup_item_hero = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L3_2 = A0_2.findWidget
  L5_2 = "name"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L0_1.format
    L5_2 = {}
    L6_2 = TRSTR
    L7_2 = "chest_info.label_"
    L8_2 = A1_2.type
    L7_2 = L7_2 .. L8_2
    L6_2 = L6_2[L7_2]
    L5_2[1] = L6_2
    L4_2 = L4_2(L5_2)
    L3_2.caption = L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "item_container"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = false
  L6_2 = A0_2
  L5_2 = A0_2.findWidget
  L7_2 = "icon"
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 or not L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.findSkinWidget
    L8_2 = "item_container"
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L6_2
  end
  if L5_2 then
    L5_2.visible = true
    L6_2 = images
    L6_2 = L6_2.icons
    L6_2 = L6_2.loot
    L6_2 = L6_2.icon_sphere
    L5_2.image = L6_2
  end
  L6_2 = L0_1.ifind
  L7_2 = A1_2.def
  L7_2 = L7_2.drop
  L7_2 = L7_2.by_drop_id
  
  function L8_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.drop_type
    L2_3 = L4_1.drop_type
    L2_3 = L2_3.empty
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "amount"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = nil
  if L6_2 then
    L8_2 = "x?"
  else
    L9_2 = "x"
    L10_2 = L9_1.int_to_string
    L11_2 = A1_2.amount
    L10_2 = L10_2(L11_2)
    L8_2 = L9_2 .. L10_2
  end
  L7_2.caption = L8_2
end

L14_1.setup_item_common_soul = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2
  L3_2 = A0_2.findWidget
  L5_2 = "name"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L0_1.format
    L5_2 = {}
    L6_2 = TRSTR
    L7_2 = "chest_info.label_"
    L8_2 = A1_2.type
    L7_2 = L7_2 .. L8_2
    L6_2 = L6_2[L7_2]
    L5_2[1] = L6_2
    L4_2 = L4_2(L5_2)
    L3_2.caption = L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "item_container"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = false
  L6_2 = A0_2
  L5_2 = A0_2.findWidget
  L7_2 = "icon"
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 or not L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.findSkinWidget
    L8_2 = "item_container"
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L6_2
  end
  if L5_2 then
    L5_2.visible = true
    L6_2 = images
    L6_2 = L6_2.icons
    L6_2 = L6_2.loot
    L6_2 = L6_2.icon_pet_sphere
    L5_2.image = L6_2
  end
  L6_2 = L0_1.ifind
  L7_2 = A1_2.def
  L7_2 = L7_2.drop
  L7_2 = L7_2.by_drop_id
  
  function L8_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.drop_type
    L2_3 = L4_1.drop_type
    L2_3 = L2_3.empty
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "amount"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = nil
  L9_2 = A1_2.max_pet_amount
  if L9_2 then
    L9_2 = A1_2.min_pet_amount
    if L9_2 then
      L9_2 = A1_2.min_pet_amount
      L10_2 = A1_2.max_pet_amount
      if L9_2 < L10_2 then
        L9_2 = "x"
        L10_2 = L9_1.int_to_string
        L11_2 = A1_2.min_pet_amount
        L10_2 = L10_2(L11_2)
        L11_2 = "-"
        L12_2 = L9_1.int_to_string
        L13_2 = A1_2.max_pet_amount
        L12_2 = L12_2(L13_2)
        L8_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
    end
  end
  elseif L6_2 then
    L8_2 = "x?"
  else
    L9_2 = A1_2.max_pet_amount
    if L9_2 then
      L9_2 = A1_2.amount
      L10_2 = A1_2.max_pet_amount
      if L9_2 < L10_2 then
        L9_2 = "x"
        L10_2 = L9_1.int_to_string
        L11_2 = A1_2.amount
        L10_2 = L10_2(L11_2)
        L11_2 = "-"
        L12_2 = L9_1.int_to_string
        L13_2 = A1_2.max_pet_amount
        L12_2 = L12_2(L13_2)
        L8_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
    end
    else
      L9_2 = "x"
      L10_2 = L9_1.int_to_string
      L11_2 = A1_2.amount
      L10_2 = L10_2(L11_2)
      L8_2 = L9_2 .. L10_2
    end
  end
  L7_2.caption = L8_2
  if A2_2 then
    L10_2 = A0_2
    L9_2 = A0_2.eventMouseButtonPressed
    
    function L11_2(A0_3, A1_3, A2_3, A3_3)
      local L4_3, L5_3, L6_3, L7_3, L8_3
      L4_3 = L0_1.format
      L5_3 = {}
      L6_3 = TRSTR
      L7_3 = "chest_info.label_"
      L8_3 = A1_2.type
      L7_3 = L7_3 .. L8_3
      L6_3 = L6_3[L7_3]
      L5_3[1] = L6_3
      L4_3 = L4_3(L5_3)
      L5_3 = " "
      L6_3 = L8_2
      L4_3 = L4_3 .. L5_3 .. L6_3
      L5_3 = A2_2
      L6_3 = L5_3
      L5_3 = L5_3.show_baloon_popup
      L7_3 = A0_3
      L8_3 = L4_3
      L5_3(L6_3, L7_3, L8_3)
    end
    
    L9_2(L10_2, L11_2)
  end
end

L14_1.setup_item_pet = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = L3_1.get_legend_hero_color
  L3_2 = L3_2()
  L4_2 = A1_2.type
  L4_2 = L3_2 or L4_2
  if L4_2 ~= "legend_hero" or not L3_2 then
    L4_2 = ""
  end
  L6_2 = A0_2
  L5_2 = A0_2.findWidget
  L7_2 = "name"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L4_2
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L10_2 = "chest_info.label_"
    L11_2 = A1_2.type
    L10_2 = L10_2 .. L11_2
    L9_2 = L9_2[L10_2]
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L6_2 = L6_2 .. L7_2
    L5_2.caption = L6_2
  end
  L7_2 = A0_2
  L6_2 = A0_2.findWidget
  L8_2 = "item_container"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = false
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "icon"
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 or not L7_2 then
    L9_2 = A0_2
    L8_2 = A0_2.findSkinWidget
    L10_2 = "item_container"
    L8_2 = L8_2(L9_2, L10_2)
    L7_2 = L8_2
  end
  if L7_2 then
    L7_2.visible = true
    L8_2 = A1_2.type
    if L8_2 == "legend_hero" then
      L8_2 = "icon_legend_titan_sphere"
      if L8_2 then
        goto lbl_51
      end
    end
    L8_2 = "icon_titan_sphere"
    ::lbl_51::
    L9_2 = images
    L9_2 = L9_2.icons
    L9_2 = L9_2.loot
    L9_2 = L9_2[L8_2]
    L7_2.image = L9_2
  end
  L8_2 = L0_1.ifind
  L9_2 = A1_2.def
  L9_2 = L9_2.drop
  L9_2 = L9_2.by_drop_id
  
  function L10_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.drop_type
    L2_3 = L4_1.drop_type
    L2_3 = L2_3.empty
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = A0_2
  L9_2 = A0_2.findWidget
  L11_2 = "amount"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A1_2.has_bonus
  if L10_2 then
    L9_2.textColour = "#29FF4D"
  else
    L10_2 = A1_2.type
    if L10_2 == "legend_hero" then
      L9_2.textColour = L3_2
    end
  end
  L10_2 = nil
  L11_2 = A1_2.max_hero_amount
  if L11_2 then
    L11_2 = A1_2.min_hero_amount
    if L11_2 then
      L11_2 = A1_2.min_hero_amount
      L12_2 = A1_2.max_hero_amount
      if L11_2 < L12_2 then
        L11_2 = "x"
        L12_2 = L9_1.int_to_string
        L13_2 = A1_2.min_hero_amount
        L12_2 = L12_2(L13_2)
        L13_2 = "-"
        L14_2 = L9_1.int_to_string
        L15_2 = A1_2.max_hero_amount
        L14_2 = L14_2(L15_2)
        L10_2 = L11_2 .. L12_2 .. L13_2 .. L14_2
    end
  end
  elseif L8_2 then
    L10_2 = "x?"
  else
    L11_2 = A1_2.max_hero_amount
    if L11_2 then
      L11_2 = A1_2.amount
      L12_2 = A1_2.max_hero_amount
      if L11_2 < L12_2 then
        L11_2 = "x"
        L12_2 = L9_1.int_to_string
        L13_2 = A1_2.amount
        L12_2 = L12_2(L13_2)
        L13_2 = "-"
        L14_2 = L9_1.int_to_string
        L15_2 = A1_2.max_hero_amount
        L14_2 = L14_2(L15_2)
        L10_2 = L11_2 .. L12_2 .. L13_2 .. L14_2
    end
    else
      L11_2 = "x"
      L12_2 = L9_1.int_to_string
      L13_2 = A1_2.amount
      L12_2 = L12_2(L13_2)
      L10_2 = L11_2 .. L12_2
    end
  end
  L9_2.caption = L10_2
  if A2_2 then
    L12_2 = A0_2
    L11_2 = A0_2.eventMouseButtonPressed
    
    function L13_2(A0_3, A1_3, A2_3, A3_3)
      local L4_3, L5_3, L6_3, L7_3, L8_3
      L4_3 = L0_1.format
      L5_3 = {}
      L6_3 = TRSTR
      L7_3 = "chest_info.label_"
      L8_3 = A1_2.type
      L7_3 = L7_3 .. L8_3
      L6_3 = L6_3[L7_3]
      L5_3[1] = L6_3
      L4_3 = L4_3(L5_3)
      L5_3 = " "
      L6_3 = L10_2
      L4_3 = L4_3 .. L5_3 .. L6_3
      L5_3 = A2_2
      L6_3 = L5_3
      L5_3 = L5_3.show_baloon_popup
      L7_3 = A0_3
      L8_3 = L4_3
      L5_3(L6_3, L7_3, L8_3)
    end
    
    L11_2(L12_2, L13_2)
  end
end

L14_1.setup_item_titan = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A0_2
  L3_2 = A0_2.findWidget
  L5_2 = "name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.reward_type
  L5_2 = L4_1.reward_type
  L5_2 = L5_2.skin_coins_rnd3
  if L4_2 == L5_2 then
    L5_2 = L4_1.reward_type
    L4_2 = L5_2.skin_coins
  end
  L5_2 = L4_1.reward_type
  L5_2 = L5_2._tostring
  L5_2 = L5_2[L4_2]
  if L3_2 then
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L9_2 = "chest_info.label_"
    L10_2 = L5_2
    L9_2 = L9_2 .. L10_2
    L8_2 = L8_2[L9_2]
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L3_2.caption = L6_2
  end
  L7_2 = A0_2
  L6_2 = A0_2.findWidget
  L8_2 = "item_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L7_1.resource_cell
  L8_2 = A0_2
  L9_2 = {}
  L9_2.resource_name = L5_2
  L7_2(L8_2, L9_2)
  L6_2.visible = true
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "icon"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.visible = false
  L9_2 = A0_2
  L8_2 = A0_2.findWidget
  L10_2 = "amount"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = nil
  L10_2 = A1_2.min_amount
  if L10_2 then
    L10_2 = A1_2.min_amount
    if L10_2 == 0 then
      L10_2 = "x0"
      L11_2 = "-"
      L12_2 = L9_1.int_to_string
      L13_2 = A1_2.amount
      L12_2 = L12_2(L13_2)
      L9_2 = L10_2 .. L11_2 .. L12_2
    else
      L10_2 = A1_2.min_amount
      L11_2 = A1_2.amount
      if L10_2 < L11_2 then
        L10_2 = "x"
        L11_2 = L9_1.int_to_string
        L12_2 = A1_2.min_amount
        L11_2 = L11_2(L12_2)
        L12_2 = "-"
        L13_2 = L9_1.int_to_string
        L14_2 = A1_2.amount
        L13_2 = L13_2(L14_2)
        L9_2 = L10_2 .. L11_2 .. L12_2 .. L13_2
      else
        L10_2 = "x"
        L11_2 = L9_1.int_to_string
        L12_2 = A1_2.amount
        L11_2 = L11_2(L12_2)
        L9_2 = L10_2 .. L11_2
      end
    end
  else
    L10_2 = "x"
    L11_2 = L9_1.int_to_string
    L12_2 = A1_2.amount
    L11_2 = L11_2(L12_2)
    L9_2 = L10_2 .. L11_2
  end
  L10_2 = A1_2.has_bonus
  if L10_2 then
    L8_2.textColour = "#29FF4D"
  end
  L8_2.caption = L9_2
  if A2_2 then
    L11_2 = A0_2
    L10_2 = A0_2.eventMouseButtonPressed
    
    function L12_2(A0_3, A1_3, A2_3, A3_3)
      local L4_3, L5_3, L6_3, L7_3, L8_3
      L4_3 = L0_1.format
      L5_3 = {}
      L6_3 = TRSTR
      L7_3 = "chest_info.label_"
      L8_3 = L5_2
      L7_3 = L7_3 .. L8_3
      L6_3 = L6_3[L7_3]
      L5_3[1] = L6_3
      L4_3 = L4_3(L5_3)
      L5_3 = " x"
      L6_3 = A1_2.amount
      L4_3 = L4_3 .. L5_3 .. L6_3
      L5_3 = A2_2
      L6_3 = L5_3
      L5_3 = L5_3.show_baloon_popup
      L7_3 = A0_3
      L8_3 = L4_3
      L5_3(L6_3, L7_3, L8_3)
    end
    
    L10_2(L11_2, L12_2)
  end
end

L14_1.setup_item_money = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A0_2
  L3_2 = A0_2.findWidget
  L5_2 = "name"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = "#91ff1c"
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L8_2 = "chest_info.label_"
    L9_2 = A1_2.type
    L8_2 = L8_2 .. L9_2
    L7_2 = L7_2[L8_2]
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2 = L4_2 .. L5_2
    L3_2.caption = L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "item_container"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = false
  L5_2 = L2_1.instance
  L7_2 = L5_2
  L6_2 = L5_2.server_time
  L6_2 = L6_2(L7_2)
  L7_2 = L5_2.model
  L7_2 = L7_2.actions
  L7_2 = L7_2.collection
  L8_2 = L7_2
  L7_2 = L7_2.get_info
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L7_2 = L7_2.current_season
  if L7_2 then
    L8_2 = L7_2.card_reskin
    if L8_2 then
      goto lbl_38
    end
  end
  L8_2 = "common"
  ::lbl_38::
  L10_2 = A0_2
  L9_2 = A0_2.findWidget
  L11_2 = "icon"
  L9_2 = L9_2(L10_2, L11_2)
  if not L9_2 or not L9_2 then
    L11_2 = A0_2
    L10_2 = A0_2.findSkinWidget
    L12_2 = "item_container"
    L10_2 = L10_2(L11_2, L12_2)
    L9_2 = L10_2
  end
  if L9_2 then
    L9_2.visible = true
    L10_2 = L10_1.get_collection_reskin_image
    L11_2 = "icon_collection"
    L12_2 = L8_2
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.image = L10_2
  end
  L10_2 = nil
  L12_2 = A0_2
  L11_2 = A0_2.findWidget
  L13_2 = "amount"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A1_2.min_amount
  if L12_2 == 0 then
    L12_2 = "x0"
    L13_2 = "-"
    L14_2 = L9_1.int_to_string
    L15_2 = A1_2.amount
    L14_2 = L14_2(L15_2)
    L10_2 = L12_2 .. L13_2 .. L14_2
  else
    L12_2 = "x"
    L13_2 = L9_1.int_to_string
    L14_2 = A1_2.amount
    L13_2 = L13_2(L14_2)
    L10_2 = L12_2 .. L13_2
  end
  L11_2.caption = L10_2
  if A2_2 then
    L13_2 = A0_2
    L12_2 = A0_2.eventMouseButtonPressed
    
    function L14_2(A0_3, A1_3, A2_3, A3_3)
      local L4_3, L5_3, L6_3, L7_3, L8_3
      L4_3 = L0_1.format
      L5_3 = {}
      L6_3 = TRSTR
      L7_3 = "chest_info.label_"
      L8_3 = A1_2.type
      L7_3 = L7_3 .. L8_3
      L6_3 = L6_3[L7_3]
      L5_3[1] = L6_3
      L4_3 = L4_3(L5_3)
      L5_3 = " "
      L6_3 = L10_2
      L4_3 = L4_3 .. L5_3 .. L6_3
      L5_3 = A2_2
      L6_3 = L5_3
      L5_3 = L5_3.show_baloon_popup
      L7_3 = A0_3
      L8_3 = L4_3
      L5_3(L6_3, L7_3, L8_3)
    end
    
    L12_2(L13_2, L14_2)
  end
end

L14_1.setup_item_collection = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = L2_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.cyber
  L6_2 = L5_2
  L5_2 = L5_2.get_info
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L5_2 = L5_2.current_season
  L7_2 = A0_2
  L6_2 = A0_2.findWidget
  L8_2 = "name"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L5_2.card_reskin
    if L7_2 then
      L7_2 = "_"
      L8_2 = L5_2.card_reskin
      L7_2 = L7_2 .. L8_2
      if L7_2 then
        goto lbl_25
      end
    end
    L7_2 = ""
    ::lbl_25::
    L8_2 = "#91ff1c"
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L12_2 = "chest_info.label_"
    L13_2 = A1_2.type
    L14_2 = L7_2
    L12_2 = L12_2 .. L13_2 .. L14_2
    L11_2 = L11_2[L12_2]
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L8_2 = L8_2 .. L9_2
    L6_2.caption = L8_2
  end
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "item_container"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.visible = false
  L9_2 = A0_2
  L8_2 = A0_2.findWidget
  L10_2 = "container"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = MyGUI
  L9_2 = L9_2.LayoutManager
  L9_2 = L9_2.getInstancePtr
  L9_2 = L9_2()
  L10_2 = L9_2
  L9_2 = L9_2.loadLayout
  L11_2 = "ui/cyber/cyber_item_medium.layout"
  L12_2 = ""
  L13_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  L9_2 = L9_2[1]
  if L5_2 then
    L10_2 = L5_2.reskin
    if L10_2 then
      goto lbl_61
    end
  end
  L10_2 = ""
  ::lbl_61::
  L11_2 = L12_1.fill_random_cyber_chip
  L12_2 = L9_2
  L13_2 = {}
  L14_2 = {}
  L14_2.reskin = L10_2
  L14_2.size = 36
  L11_2(L12_2, L13_2, L14_2)
  L11_2 = nil
  L13_2 = A0_2
  L12_2 = A0_2.findWidget
  L14_2 = "amount"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = A1_2.min_amount
  if L13_2 == 0 then
    L13_2 = "x0"
    L14_2 = "-"
    L15_2 = L9_1.int_to_string
    L16_2 = A1_2.amount
    L15_2 = L15_2(L16_2)
    L11_2 = L13_2 .. L14_2 .. L15_2
  else
    L13_2 = "x"
    L14_2 = L9_1.int_to_string
    L15_2 = A1_2.amount
    L14_2 = L14_2(L15_2)
    L11_2 = L13_2 .. L14_2
  end
  L12_2.caption = L11_2
  if A2_2 then
    L14_2 = A0_2
    L13_2 = A0_2.eventMouseButtonPressed
    
    function L15_2(A0_3, A1_3, A2_3, A3_3)
      local L4_3, L5_3, L6_3, L7_3, L8_3
      L4_3 = L0_1.format
      L5_3 = {}
      L6_3 = TRSTR
      L7_3 = "chest_info.label_"
      L8_3 = A1_2.type
      L7_3 = L7_3 .. L8_3
      L6_3 = L6_3[L7_3]
      L5_3[1] = L6_3
      L4_3 = L4_3(L5_3)
      L5_3 = " "
      L6_3 = L11_2
      L4_3 = L4_3 .. L5_3 .. L6_3
      L5_3 = A2_2
      L6_3 = L5_3
      L5_3 = L5_3.show_baloon_popup
      L7_3 = A0_3
      L8_3 = L4_3
      L5_3(L6_3, L7_3, L8_3)
    end
    
    L13_2(L14_2, L15_2)
  end
end

L14_1.setup_item_cyber = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.findWidget
  L4_2 = "name"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = "#91ff1c"
    L4_2 = L0_1.format
    L5_2 = {}
    L6_2 = TRSTR
    L7_2 = "chest_info.label_"
    L8_2 = A1_2.type
    L7_2 = L7_2 .. L8_2
    L6_2 = L6_2[L7_2]
    L5_2[1] = L6_2
    L4_2 = L4_2(L5_2)
    L3_2 = L3_2 .. L4_2
    L2_2.caption = L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.findWidget
  L5_2 = "item_container"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "icon"
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 or not L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.findSkinWidget
    L7_2 = "item_container"
    L5_2 = L5_2(L6_2, L7_2)
    L4_2 = L5_2
  end
  if L4_2 then
    L4_2.visible = true
    L5_2 = images
    L5_2 = L5_2.icons
    L5_2 = L5_2.currency
    L5_2 = L5_2.synergy
    L4_2.image = L5_2
  end
  L5_2 = nil
  L7_2 = A0_2
  L6_2 = A0_2.findWidget
  L8_2 = "amount"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A1_2.min_amount
  if L7_2 == 0 then
    L7_2 = "x0"
    L8_2 = "-"
    L9_2 = L9_1.int_to_string
    L10_2 = A1_2.amount
    L9_2 = L9_2(L10_2)
    L5_2 = L7_2 .. L8_2 .. L9_2
  else
    L7_2 = "x"
    L8_2 = L9_1.int_to_string
    L9_2 = A1_2.amount
    L8_2 = L8_2(L9_2)
    L5_2 = L7_2 .. L8_2
  end
  L6_2.caption = L5_2
end

L14_1.setup_item_synergy = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = A1_2.def
  L3_2 = L3_2.drop
  L3_2 = L3_2.by_drop_id
  L3_2 = L3_2[1]
  L4_2 = L3_2.drop_type
  L5_2 = L4_1.drop_type
  L5_2 = L5_2.fragment_item
  L4_2 = L4_2 == L5_2
  L5_2 = L3_2.drop_type
  L6_2 = L4_1.drop_type
  L6_2 = L6_2.spark_item
  L5_2 = L5_2 == L6_2
  L6_2 = L3_2.drop_type
  L7_2 = L4_1.drop_type
  L7_2 = L7_2.elemental_stone
  L6_2 = L6_2 == L7_2
  L7_2 = L6_2 or L7_2
  if L6_2 then
    L7_2 = A1_2.def
    L7_2 = L7_2.min_quality
    L8_2 = A1_2.def
    L8_2 = L8_2.max_quality
    L7_2 = L7_2 ~= L8_2
  end
  L8_2 = L3_2.drop_type
  L9_2 = L4_1.drop_type
  L9_2 = L9_2.titan_fragment
  L8_2 = L8_2 == L9_2
  L9_2 = L3_2.drop_type
  L10_2 = L4_1.drop_type
  L10_2 = L10_2.titan_spark
  L9_2 = L9_2 == L10_2
  if L5_2 then
    L10_2 = L5_1
    L11_2 = L10_2
    L10_2 = L10_2.get_spark_id
    L12_2 = A1_2.def
    L12_2 = L12_2.min_quality
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L7_1.fill_layout
    L13_2 = A0_2
    L12_2 = A0_2.findWidget
    L14_2 = "item_container"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = L10_2
    L14_2 = nil
    L11_2(L12_2, L13_2, L14_2)
  elseif L8_2 then
    L10_2 = L13_1.fill_variant_layout
    L12_2 = A0_2
    L11_2 = A0_2.findWidget
    L13_2 = "item_container"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = {}
    L13_2 = A1_2.def
    L13_2 = L13_2.min_quality
    L12_2.quality = L13_2
    L13_2 = L4_1.item_category_types
    L13_2 = L13_2.titan_fragment
    L12_2.category = L13_2
    L10_2(L11_2, L12_2)
  elseif L9_2 then
    L10_2 = nil
    L11_2 = L5_1
    L12_2 = L11_2
    L11_2 = L11_2.get_items_by_category
    L13_2 = L4_1.item_category_types
    L13_2 = L13_2.titan_spark
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = ipairs
    L13_2 = L11_2 or L13_2
    if not L11_2 then
      L13_2 = {}
    end
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = L16_2.quality
      L18_2 = L3_2.quality
      if L17_2 == L18_2 then
        L10_2 = L16_2.id
      end
    end
    L12_2 = L7_1.fill_layout
    L14_2 = A0_2
    L13_2 = A0_2.findWidget
    L15_2 = "item_container"
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = L10_2
    L15_2 = nil
    L12_2(L13_2, L14_2, L15_2)
  elseif L6_2 then
    L10_2 = "elemental_stone"
    if not L7_2 then
      L11_2 = L3_2.quality
      if L11_2 then
        L11_2 = "elemental_stone_"
        L12_2 = L3_2.quality
        L10_2 = L11_2 .. L12_2
      end
    end
    L11_2 = L7_1.resource_cell
    L13_2 = A0_2
    L12_2 = A0_2.findWidget
    L14_2 = "item_container"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = {}
    L13_2.resource_name = L10_2
    L11_2(L12_2, L13_2)
  else
    L10_2 = L7_1.fill_slot_layout
    L12_2 = A0_2
    L11_2 = A0_2.findWidget
    L13_2 = "item_container"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = A1_2.def
    L10_2(L11_2, L12_2)
  end
  L11_2 = A0_2
  L10_2 = A0_2.findWidget
  L12_2 = "name"
  L10_2 = L10_2(L11_2, L12_2)
  if L10_2 then
    L11_2 = nil
    L12_2 = L3_1.quality_to_name
    L13_2 = A1_2.def
    L13_2 = L13_2.min_quality
    L12_2 = L12_2(L13_2)
    if L4_2 then
      L13_2 = TRSTR
      L11_2 = L13_2["chest_info.fragment_descr_format"]
    elseif L5_2 then
      L13_2 = TRSTR
      L11_2 = L13_2["chest_info.spark_descr_format"]
    elseif L9_2 then
      L13_2 = TRSTR
      L11_2 = L13_2["chest_info.titan_spark_descr_format"]
    elseif L8_2 then
      L13_2 = TRSTR
      L11_2 = L13_2["chest_info.titan_fragment_descr_format"]
    elseif L6_2 then
      if L7_2 then
        L13_2 = TRSTR
        L13_2 = L13_2.elemental_stone_rnd
        if L13_2 then
          goto lbl_174
          L11_2 = L13_2 or L11_2
        end
      end
      L13_2 = TRSTR
      L11_2 = L13_2["chest_info.elemental_stone_descr_format"]
      ::lbl_174::
      L13_2 = TRSTR
      L14_2 = "elemental_stone_"
      L15_2 = A1_2.def
      L15_2 = L15_2.min_quality
      L16_2 = ".short"
      L14_2 = L14_2 .. L15_2 .. L16_2
      L12_2 = L13_2[L14_2]
    else
      L13_2 = TRSTR
      L11_2 = L13_2["chest_info.item_descr_format"]
    end
    L13_2 = L0_1.format
    L14_2 = {}
    L15_2 = L11_2
    L14_2.color = L12_2
    L14_2[1] = L15_2
    L13_2 = L13_2(L14_2)
    L10_2.caption = L13_2
  end
  L12_2 = A0_2
  L11_2 = A0_2.findWidget
  L13_2 = "amount"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = "x"
  L13_2 = L9_1.int_to_string
  L14_2 = A1_2.amount
  L13_2 = L13_2(L14_2)
  L12_2 = L12_2 .. L13_2
  L13_2 = A1_2.min_amount
  if L13_2 then
    L13_2 = A1_2.min_amount
    L14_2 = A1_2.amount
    if L13_2 < L14_2 then
      L13_2 = "x"
      L14_2 = L9_1.int_to_string
      L15_2 = A1_2.min_amount
      L14_2 = L14_2(L15_2)
      L15_2 = "-"
      L16_2 = L9_1.int_to_string
      L17_2 = A1_2.amount
      L16_2 = L16_2(L17_2)
      L12_2 = L13_2 .. L14_2 .. L15_2 .. L16_2
    end
  end
  L11_2.caption = L12_2
  if A2_2 then
    L13_2 = L3_1.quality_to_name
    L14_2 = A1_2.def
    L14_2 = L14_2.min_quality
    L13_2 = L13_2(L14_2)
    L15_2 = A0_2
    L14_2 = A0_2.eventMouseButtonPressed
    
    function L16_2(A0_3, A1_3, A2_3, A3_3)
      local L4_3, L5_3, L6_3, L7_3, L8_3
      L4_3 = L0_1.format
      L5_3 = {}
      L6_3 = TRSTR
      L6_3 = L6_3["chest_info.item_descr_format"]
      L7_3 = L13_2
      L5_3.color = L7_3
      L5_3[1] = L6_3
      L4_3 = L4_3(L5_3)
      L5_3 = " "
      L6_3 = L12_2
      L4_3 = L4_3 .. L5_3 .. L6_3
      L5_3 = A2_2
      L6_3 = L5_3
      L5_3 = L5_3.show_baloon_popup
      L7_3 = A0_3
      L8_3 = L4_3
      L5_3(L6_3, L7_3, L8_3)
    end
    
    L14_2(L15_2, L16_2)
  end
end

L14_1.setup_item_other = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L8_1.fill_slot_layout
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "item_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2.def
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.findWidget
  L5_2 = "name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_1.quality_to_name
  L5_2 = A1_2.def
  L5_2 = L5_2.max_quality
  L4_2 = L4_2(L5_2)
  if L3_2 then
    L5_2 = TRSTR
    L5_2 = L5_2["chest_info.relic_descr_format"]
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = L5_2
    L7_2.color = L4_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L3_2.caption = L6_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.findWidget
  L7_2 = "amount"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L9_1.int_to_string
  L7_2 = A1_2.amount
  L6_2 = L6_2(L7_2)
  L7_2 = A1_2.min_amount
  if L7_2 then
    L7_2 = A1_2.min_amount
    L8_2 = A1_2.amount
    if L7_2 ~= L8_2 then
      L7_2 = L9_1.int_to_string
      L8_2 = A1_2.min_amount
      L7_2 = L7_2(L8_2)
      L8_2 = "-"
      L9_2 = L9_1.int_to_string
      L10_2 = A1_2.amount
      L9_2 = L9_2(L10_2)
      L6_2 = L7_2 .. L8_2 .. L9_2
    end
  end
  L7_2 = "x"
  L8_2 = L6_2
  L7_2 = L7_2 .. L8_2
  L5_2.caption = L7_2
  if A2_2 then
    L8_2 = L3_1.quality_to_name
    L9_2 = A1_2.def
    L9_2 = L9_2.max_quality
    L8_2 = L8_2(L9_2)
    L10_2 = A0_2
    L9_2 = A0_2.eventMouseButtonPressed
    
    function L11_2(A0_3, A1_3, A2_3, A3_3)
      local L4_3, L5_3, L6_3, L7_3, L8_3
      L4_3 = L0_1.format
      L5_3 = {}
      L6_3 = TRSTR
      L6_3 = L6_3["chest_info.relic_descr_format"]
      L7_3 = L8_2
      L5_3.color = L7_3
      L5_3[1] = L6_3
      L4_3 = L4_3(L5_3)
      L5_3 = " "
      L6_3 = L7_2
      L4_3 = L4_3 .. L5_3 .. L6_3
      L5_3 = A2_2
      L6_3 = L5_3
      L5_3 = L5_3.show_baloon_popup
      L7_3 = A0_3
      L8_3 = L4_3
      L5_3(L6_3, L7_3, L8_3)
    end
    
    L9_2(L10_2, L11_2)
  end
end

L14_1.setup_item_relic = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2
  A0_2.accepted = true
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L14_1.on_accept_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.type
  L2_2 = string
  L2_2 = L2_2.find
  L3_2 = L1_2
  L4_2 = "arena"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.first_donate_bonus
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.bonus_is_active
  L6_2 = L3_2
  return L4_2(L5_2, L6_2)
end

L14_1.check_bonus = L16_1
return L14_1
