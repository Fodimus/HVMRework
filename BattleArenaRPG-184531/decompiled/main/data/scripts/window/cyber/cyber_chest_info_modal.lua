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
L9_1.name = "cyber_chest_info_modal"
L9_1.parent_visible = true
L10_1 = {}
L10_1.attackpoints = 1
L10_1.skillpoints = 2
L10_1.energy = 3
L10_1.skin_coins_rnd = 4
L10_1.skin_coins_rnd3 = 4
L10_1.paragon_mana = 4.2
L10_1.concrete_item = 4.5
L10_1.soul_stone = 5
L10_1.legend_soul_stone = 6
L10_1.pets_chest = 6.5
L10_1.pet_fragments = 7
L10_1.pet_coins = 8
L10_1.rune_rnd = 9
L10_1.cyber_item = 9.5
L10_1.relic = 10
L10_1.skin = 11

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/cyber/cyber_chest_info_window.layout"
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
  L3_2 = "cyber"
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.cyber
  L4_2 = L2_2
  L3_2 = L2_2.get_season_def
  L3_2 = L3_2(L4_2)
  L4_2 = ""
  if L3_2 then
    L5_2 = L3_2.reskin
    if L5_2 then
      L5_2 = L3_2.reskin
      if L5_2 ~= "" then
        L5_2 = "_"
        L6_2 = L3_2.reskin
        L4_2 = L5_2 .. L6_2
      end
    end
  end
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = L1_2.model
  L6_2 = L6_2.cyber
  L7_2 = L6_2
  L6_2 = L6_2.has_donate_pass
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = "_gold"
    if L7_2 then
      goto lbl_31
    end
  end
  L7_2 = "_common"
  ::lbl_31::
  L8_2 = L7_1
  L8_2 = L8_2()
  L10_2 = A0_2
  L9_2 = A0_2.get_effects_scene
  L9_2 = L9_2(L10_2)
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "chest_pos"
  L10_2 = L10_2(L11_2, L12_2)
  L10_2 = L10_2.absolutePosition
  L12_2 = L8_2
  L11_2 = L8_2.load
  L13_2 = {}
  L13_2.type = "cyber_cube"
  L13_2.container = L9_2
  L14_2 = A0_2.thread
  L13_2.thread = L14_2
  L13_2.scale = 0.4
  L14_2 = {}
  L15_2 = L10_2.left
  L16_2 = L10_2.top
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L13_2.pos = L14_2
  L14_2 = "/images/chests/cyber_cube"
  L15_2 = L7_2
  L16_2 = L4_2
  L17_2 = ".nxa"
  L14_2 = L14_2 .. L15_2 .. L16_2 .. L17_2
  L13_2.animation_name = L14_2
  L11_2(L12_2, L13_2)
  L12_2 = L8_2
  L11_2 = L8_2.play
  L13_2 = "static"
  L14_2 = true
  L11_2(L12_2, L13_2, L14_2)
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "chest_title"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = TRSTR
  L13_2 = "cyber.chest_info.title"
  L14_2 = L4_2
  L13_2 = L13_2 .. L14_2
  L12_2 = L12_2[L13_2]
  L11_2.caption = L12_2
end

L9_1.load_chest = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.cyber
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.cyber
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
      L6_2 = {}
      L7_2 = #L4_2
      L8_2 = 1
      L9_2 = -1
      for L10_2 = L7_2, L8_2, L9_2 do
        L11_2 = L4_2[L10_2]
        L12_2 = L11_2.is_donate
        if L12_2 then
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = L6_2
          L14_2 = L11_2
          L12_2(L13_2, L14_2)
          L12_2 = table
          L12_2 = L12_2.remove
          L13_2 = L4_2
          L14_2 = L10_2
          L12_2(L13_2, L14_2)
        end
      end
      L8_2 = A0_2
      L7_2 = A0_2.fill_rewards
      L9_2 = L6_2
      L10_2 = A0_2.root
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = "donate_rewards"
      L10_2, L11_2, L12_2, L13_2, L14_2 = L10_2(L11_2, L12_2)
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L8_2 = A0_2
      L7_2 = A0_2.fill_rewards
      L9_2 = L4_2
      L10_2 = A0_2.root
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = "unique_rewards"
      L10_2, L11_2, L12_2, L13_2, L14_2 = L10_2(L11_2, L12_2)
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L8_2 = A0_2
      L7_2 = A0_2.fill_rewards
      L9_2 = L5_2
      L10_2 = A0_2.root
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = "common_rewards"
      L10_2, L11_2, L12_2, L13_2, L14_2 = L10_2(L11_2, L12_2)
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L7_2 = L3_1.setup_button_click
      L8_2 = A0_2.root
      L9_2 = L8_2
      L8_2 = L8_2.findWidget
      L10_2 = "ok_btn"
      L8_2 = L8_2(L9_2, L10_2)
      
      function L9_2()
        local L0_3, L1_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.close
        L0_3(L1_3)
      end
      
      L7_2(L8_2, L9_2)
  end
  else
    L5_2 = A0_2
    L4_2 = A0_2.close
    L4_2(L5_2)
  end
end

L9_1.fill_data = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L4_2 = A2_2
  L3_2 = A2_2.destroyAllChilds
  L3_2(L4_2)
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = A1_2
  L5_2 = A0_2.sort_items
  L3_2(L4_2, L5_2)
  L3_2 = 316
  L4_2 = 45
  L5_2 = 38
  L6_2 = L2_1.instance
  L7_2 = L6_2.model
  L7_2 = L7_2.cyber
  L9_2 = L7_2
  L8_2 = L7_2.get_season_def
  L8_2 = L8_2(L9_2)
  L9_2 = L8_2.reskin
  if not L9_2 then
    L9_2 = ""
  end
  L10_2 = math
  L10_2 = L10_2.floor
  L11_2 = #A1_2
  L11_2 = L5_2 * L11_2
  L11_2 = L3_2 - L11_2
  L11_2 = L11_2 / 2
  L10_2 = L10_2(L11_2)
  L11_2 = math
  L11_2 = L11_2.floor
  L12_2 = L4_2 - L5_2
  L12_2 = L12_2 / 2
  L11_2 = L11_2(L12_2)
  L12_2 = ipairs
  L13_2 = A1_2
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = L5_1.drop_type
    L17_2 = L17_2._tostring
    L18_2 = L16_2.drop_type
    L17_2 = L17_2[L18_2]
    L18_2 = L5_1.drop_type
    L18_2 = L18_2.unknown
    if L17_2 == L18_2 then
      L18_2 = L16_2.reward_tag
      if L18_2 ~= "" then
        L17_2 = L16_2.reward_tag
      end
    end
    L18_2 = {}
    L19_2 = L5_1.drop_type
    L19_2 = L19_2._tostring
    L20_2 = L16_2.drop_type
    L19_2 = L19_2[L20_2]
    L18_2.type = L19_2
    L19_2 = L16_2.drop_type
    L18_2.drop_type = L19_2
    L19_2 = L16_2.reward_id
    L18_2.id = L19_2
    L19_2 = L16_2.reward_amount
    L18_2.amount = L19_2
    L19_2 = L16_2.reward_tag
    L18_2.tag = L19_2
    L18_2.priority_type = L17_2
    L19_2 = L4_1.fill_collection_reward
    L20_2 = A2_2
    L21_2 = L18_2
    L22_2 = {}
    L22_2.card_reskin = L9_2
    L22_2.is_small = true
    L22_2.no_text = true
    L19_2 = L19_2(L20_2, L21_2, L22_2)
    if L19_2 then
      L20_2 = {}
      L21_2 = L10_2
      L22_2 = L11_2
      L20_2[1] = L21_2
      L20_2[2] = L22_2
      L19_2.position = L20_2
      L20_2 = L3_1.setup_button_click
      L22_2 = L19_2
      L21_2 = L19_2.findWidget
      L23_2 = "reward"
      L21_2 = L21_2(L22_2, L23_2)
      
      function L22_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.on_reward_click
        L2_3 = L19_2
        L3_3 = L2_3
        L2_3 = L2_3.findWidget
        L4_3 = "reward"
        L2_3 = L2_3(L3_3, L4_3)
        L3_3 = L18_2
        L4_3 = L8_2.reskin
        L0_3(L1_3, L2_3, L3_3, L4_3)
      end
      
      L20_2(L21_2, L22_2)
    end
    L10_2 = L10_2 + L5_2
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

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L4_1.get_collection_reward_info
  L5_2 = A2_2
  L6_2 = nil
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L5_2 = L4_2.title
    if L5_2 then
      L5_2 = A0_2.popup
      L6_2 = L5_2
      L5_2 = L5_2.update_info
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
      L5_2 = A0_2.popup
      L5_2 = L5_2.root
      L6_2 = L5_2
      L5_2 = L5_2.show_on_widget
      L7_2 = A1_2
      L5_2(L6_2, L7_2)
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
  if not L2_2 then
    L2_2 = 100500
  end
  L3_2 = L5_1.drop_type
  L3_2 = L3_2._tostring
  L4_2 = A1_2.drop_type
  L3_2 = L3_2[L4_2]
  L3_2 = L10_1[L3_2]
  if not L3_2 then
    L3_2 = 100500
  end
  L4_2 = L2_2 > L3_2
  return L4_2
end

L9_1.sort_items = L11_1
return L9_1
