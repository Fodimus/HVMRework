local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.rewards_fill"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.season_battle.reward_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.anim.chest"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.modal_base"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L8_1
L9_1 = L9_1(L10_1)
L9_1.name = "collection_chest_info_modal"
L9_1.parent_visible = true
L10_1 = {}
L10_1.attackpoints = 1
L10_1.skillpoints = 2
L10_1.energy = 3
L10_1.skin_coins_rnd = 4
L10_1.soul_stone = 5
L10_1.legend_soul_stone = 6
L10_1.pet_fragments = 7
L10_1.pet_coins = 8
L10_1.rune_rnd = 9
L10_1.relic = 10
L10_1.skin = 11

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "collection"
  L2_2(L3_2, L4_2)
  A0_2.layout = "ui/collection/collection_chest_info_window.layout"
end

L9_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L6_1
  L2_2 = A0_2.root
  L3_2 = "collection"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.load_chest
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L9_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L7_1
  L1_2 = L1_2()
  L3_2 = A0_2
  L2_2 = A0_2.get_effects_scene
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "chest_pos"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2.absolutePosition
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.collection
  L5_2 = L1_1.collection_seasons
  L5_2 = L5_2.by_id
  L6_2 = L4_2.state
  L6_2 = L6_2.season
  L5_2 = L5_2[L6_2]
  if not L5_2 then
    L5_2 = {}
  end
  L6_2 = L5_2.chest_reskin
  if not L6_2 then
    L6_2 = "common"
  end
  L8_2 = L1_2
  L7_2 = L1_2.load
  L9_2 = {}
  L9_2.type = "collection"
  L9_2.container = L2_2
  L10_2 = A0_2.thread
  L9_2.thread = L10_2
  L9_2.scale = 0.4
  L10_2 = {}
  L11_2 = L3_2.left
  L12_2 = L3_2.top
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.pos = L10_2
  L10_2 = "/images/animations/collection_chest_"
  L11_2 = L6_2
  L12_2 = ".nxa"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L9_2.animation_name = L10_2
  L7_2(L8_2, L9_2)
  L8_2 = L1_2
  L7_2 = L1_2.play
  L9_2 = "static"
  L10_2 = true
  L7_2(L8_2, L9_2, L10_2)
end

L9_1.load_chest = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.collection
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.collection
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = L3_2.current_season
    if L4_2 then
      L5_2 = L2_2
      L4_2 = L2_2.chest_rewards
      L6_2 = L1_2
      L4_2, L5_2 = L4_2(L5_2, L6_2)
      L7_2 = A0_2
      L6_2 = A0_2.fill_rewards
      L8_2 = L4_2
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "unique_rewards"
      L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
      L7_2 = A0_2
      L6_2 = A0_2.fill_rewards
      L8_2 = L5_2
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "common_rewards"
      L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
      L6_2 = L3_1.setup_button_click
      L7_2 = A0_2.root
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "ok_btn"
      L7_2 = L7_2(L8_2, L9_2)
      
      function L8_2()
        local L0_3, L1_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.close
        L0_3(L1_3)
      end
      
      L6_2(L7_2, L8_2)
  end
  else
    L5_2 = A0_2
    L4_2 = A0_2.close
    L4_2(L5_2)
  end
end

L9_1.fill_data = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A2_2
  L3_2 = A2_2.destroyAllChilds
  L3_2(L4_2)
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = A1_2
  L5_2 = A0_2.sort_items
  L3_2(L4_2, L5_2)
  L3_2 = 236
  L4_2 = 45
  L5_2 = 38
  L6_2 = math
  L6_2 = L6_2.floor
  L7_2 = #A1_2
  L7_2 = L5_2 * L7_2
  L7_2 = L3_2 - L7_2
  L7_2 = L7_2 / 2
  L6_2 = L6_2(L7_2)
  L7_2 = math
  L7_2 = L7_2.floor
  L8_2 = L4_2 - L5_2
  L8_2 = L8_2 / 2
  L7_2 = L7_2(L8_2)
  L8_2 = ipairs
  L9_2 = A1_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = {}
    L14_2 = L5_1.drop_type
    L14_2 = L14_2._tostring
    L15_2 = L12_2.drop_type
    L14_2 = L14_2[L15_2]
    L13_2.type = L14_2
    L14_2 = L12_2.drop_type
    L13_2.drop_type = L14_2
    L14_2 = L12_2.reward_id
    L13_2.id = L14_2
    L14_2 = L12_2.reward_amount
    L13_2.amount = L14_2
    L14_2 = L12_2.reward_tag
    L13_2.tag = L14_2
    L14_2 = L4_1.fill_collection_reward
    L15_2 = A2_2
    L16_2 = L13_2
    L17_2 = {}
    L17_2.is_small = true
    L17_2.no_text = true
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    if L14_2 then
      L15_2 = {}
      L16_2 = L6_2
      L17_2 = L7_2
      L15_2[1] = L16_2
      L15_2[2] = L17_2
      L14_2.position = L15_2
      L15_2 = L3_1.setup_button_click
      L17_2 = L14_2
      L16_2 = L14_2.findWidget
      L18_2 = "reward"
      L16_2 = L16_2(L17_2, L18_2)
      
      function L17_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.on_reward_click
        L2_3 = L14_2
        L3_3 = L2_3
        L2_3 = L2_3.findWidget
        L4_3 = "reward"
        L2_3 = L2_3(L3_3, L4_3)
        L3_3 = L13_2
        L0_3(L1_3, L2_3, L3_3)
      end
      
      L15_2(L16_2, L17_2)
    end
    L6_2 = L6_2 + L5_2
  end
end

L9_1.fill_rewards = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.on_close = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L4_1.get_collection_reward_info
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2.title
    if L4_2 then
      L4_2 = A0_2.popup
      L5_2 = L4_2
      L4_2 = L4_2.update_info
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
      L4_2 = A0_2.popup
      L4_2 = L4_2.root
      L5_2 = L4_2
      L4_2 = L4_2.show_on_widget
      L6_2 = A1_2
      L4_2(L5_2, L6_2)
    end
  end
end

L9_1.on_reward_click = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L5_1.drop_type
  L2_2 = L2_2._tostring
  L3_2 = A0_2.drop_type
  L2_2 = L2_2[L3_2]
  L2_2 = L10_1[L2_2]
  L3_2 = L5_1.drop_type
  L3_2 = L3_2._tostring
  L4_2 = A1_2.drop_type
  L3_2 = L3_2[L4_2]
  L3_2 = L10_1[L3_2]
  L2_2 = L2_2 > L3_2
  return L2_2
end

L9_1.sort_items = L11_1
return L9_1
