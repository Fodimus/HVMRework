local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.titans.info.content_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.scene_manager"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L8_1._init = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.build
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._window
  L2_2 = L2_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "craft"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  L4_2 = A0_2
  L3_2 = A0_2.fill_info
  L3_2(L4_2)
end

L8_1.build = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._stages
  if L1_2 then
    L1_2 = A0_2._stages
    L1_2 = L1_2[1]
    if L1_2 then
      L1_2 = A0_2._scroll_w
      L2_2 = L1_2
      L1_2 = L1_2.redrawAllItems
      L1_2(L2_2)
    end
  end
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.update_info
  L2_2 = A0_2
  L1_2(L2_2)
end

L8_1.update_info = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2
  L1_2 = {}
  L3_2 = A0_2
  L2_2 = A0_2.check_item_in_chest
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = table
    L2_2 = L2_2.insert
    L3_2 = L1_2
    L4_2 = {}
    L4_2.type = "chest"
    L4_2.order = 0
    L2_2(L3_2, L4_2)
  end
  L2_2 = ipairs
  L4_2 = A0_2
  L3_2 = A0_2.check_item_in_shop
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2 = L3_2(L4_2)
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = L2_1.instance
  L3_2 = L2_2.titans_pve
  L4_2 = L3_2
  L3_2 = L3_2.pve_is_active
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2)
  if L3_2 then
    L3_2 = L2_2.model
    L3_2 = L3_2.titans_pve_map
    L4_2 = A0_2._def
    L4_2 = L4_2.id
    L5_2 = L8_1.drop_type_by_category
    L6_2 = A0_2._def
    L6_2 = L6_2.category
    L5_2 = L5_2(L6_2)
    L6_2 = 1
    L7_2 = L7_1.titans_pve_complexity
    L7_2 = L7_2.expert
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L10_2 = {}
      L11_2 = {}
      L13_2 = L3_2
      L12_2 = L3_2.get_all_ready_point
      L14_2 = L9_2
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = ipairs
      L14_2 = L12_2
      L13_2, L14_2, L15_2 = L13_2(L14_2)
      for L16_2, L17_2 in L13_2, L14_2, L15_2 do
        L19_2 = L3_2
        L18_2 = L3_2.get
        L20_2 = L17_2
        L18_2 = L18_2(L19_2, L20_2)
        L19_2 = L18_2.def
        L19_2 = L19_2.generate_info
        L20_2 = L19_2.id
        L21_2 = L10_2[L20_2]
        if not L21_2 then
          L23_2 = L18_2
          L22_2 = L18_2.get_rewards_def
          L24_2 = L9_2
          L26_2 = L2_2
          L25_2 = L2_2.server_time
          L25_2, L26_2, L27_2, L28_2, L29_2, L30_2 = L25_2(L26_2)
          L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2)
          L23_2 = {}
          L23_2.has = nil
          L23_2.info = L22_2
          L21_2 = L23_2
          L10_2[L20_2] = L21_2
        end
        L22_2 = type
        L23_2 = L21_2.has
        L22_2 = L22_2(L23_2)
        if L22_2 == "boolean" then
          L22_2 = L21_2.has
          if L22_2 then
            L22_2 = table
            L22_2 = L22_2.insert
            L23_2 = L11_2
            L24_2 = L17_2
            L22_2(L23_2, L24_2)
          end
        else
          L22_2 = L21_2.info
          L22_2 = L22_2.rewards_list
          if L22_2 then
            L22_2 = L21_2.info
            L22_2 = L22_2.rewards_list
            L22_2 = L22_2.rewards
            if L22_2 then
              L23_2 = L22_2[1]
              if L23_2 then
                L23_2 = ipairs
                L24_2 = L22_2.by_n_sorted
                L23_2, L24_2, L25_2 = L23_2(L24_2)
                for L26_2, L27_2 in L23_2, L24_2, L25_2 do
                  L28_2 = L27_2.id
                  if L28_2 == L4_2 then
                    L28_2 = table
                    L28_2 = L28_2.insert
                    L29_2 = L11_2
                    L30_2 = L17_2
                    L28_2(L29_2, L30_2)
                    L21_2.has = true
                    break
                  end
                end
              end
            end
          end
          L22_2 = L21_2.info
          L22_2 = L22_2.drop_rewards_list
          if L22_2 then
            L22_2 = L21_2.info
            L22_2 = L22_2.drop_rewards_list
            L22_2 = L22_2.rewards
            if L22_2 then
              L23_2 = L22_2[1]
              if L23_2 then
                L23_2 = ipairs
                L24_2 = L22_2.by_drop_id_sorted
                L23_2, L24_2, L25_2 = L23_2(L24_2)
                for L26_2, L27_2 in L23_2, L24_2, L25_2 do
                  L28_2 = L27_2.drop_type
                  if L28_2 == L5_2 then
                    L28_2 = L27_2.quality
                    L29_2 = A0_2._def
                    L29_2 = L29_2.quality
                    if L28_2 == L29_2 then
                      L28_2 = table
                      L28_2 = L28_2.insert
                      L29_2 = L11_2
                      L30_2 = L17_2
                      L28_2(L29_2, L30_2)
                      L21_2.has = true
                      break
                    end
                  end
                end
              end
            end
          end
          L22_2 = L21_2.has
          if not L22_2 then
            L21_2.has = false
          end
        end
      end
      L13_2 = L11_2[1]
      if L13_2 then
        L13_2 = table
        L13_2 = L13_2.sort
        L14_2 = L11_2
        L13_2(L14_2)
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L1_2
        L15_2 = {}
        L15_2.type = "pvp"
        L16_2 = 3 + L9_2
        L15_2.order = L16_2
        L15_2.points = L11_2
        L15_2.complexity = L9_2
        L13_2(L14_2, L15_2)
      end
    end
  end
  A0_2._stages = L1_2
  L3_2 = A0_2._container
  L4_2 = L3_2
  L3_2 = L3_2.createWidget
  L5_2 = "XScrollList"
  L6_2 = "nx_common_v_list"
  L7_2 = MyGUI
  L7_2 = L7_2.IntCoord
  L8_2 = 6
  L9_2 = 35
  L10_2 = 206
  L11_2 = 170
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L8_2 = MyGUI
  L8_2 = L8_2.Align
  L8_2 = L8_2()
  L9_2 = "scroll_w"
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L3_2.verticalAlignment = true
  L5_2 = L3_2
  L4_2 = L3_2.setProperty
  L6_2 = "ItemSize"
  L7_2 = "54"
  L4_2(L5_2, L6_2, L7_2)
  A0_2._scroll_w = L3_2
  L3_2.delegate = A0_2
end

L8_1.fill_info = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = L7_1.item_category_types
  L1_2 = L1_2.titan_fragment
  if A0_2 == L1_2 then
    L1_2 = L7_1.drop_type
    L1_2 = L1_2.titan_fragment
    return L1_2
  end
end

L8_1.drop_type_by_category = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2
  L1_2 = L3_1.titans_dock_chests
  L1_2 = L1_2.by_id_sorted
  L2_2 = A0_2._def
  L2_2 = L2_2.quality
  L3_2 = L8_1.drop_type_by_category
  L4_2 = A0_2._def
  L4_2 = L4_2.category
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.instance
  L4_2 = L4_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.team
  L4_2 = L4_2.level
  L5_2 = require
  L6_2 = "model.constants"
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2.drop_level_plus
  L4_2 = L4_2 + L5_2
  L5_2 = A0_2._def
  L5_2 = L5_2.level
  if L4_2 < L5_2 or not L3_2 then
    L6_2 = false
    return L6_2
  end
  L6_2 = {}
  A0_2.chests_with_item = L6_2
  L6_2 = L2_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.server_time
  L6_2 = L6_2(L7_2)
  L7_2 = L2_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.user
  L7_2 = L7_2.pvp_arena
  L8_2 = L7_2
  L7_2 = L7_2.get_current_league_level
  L9_2 = L6_2
  L7_2, L8_2 = L7_2(L8_2, L9_2)
  L9_2 = ipairs
  L10_2 = L1_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = assert
    L15_2 = L3_1.chest_types
    L15_2 = L15_2.by_type
    L16_2 = L13_2.chest_type_name
    L15_2 = L15_2[L16_2]
    L14_2 = L14_2(L15_2)
    L15_2 = L3_1.get_level
    L16_2 = L14_2.levels
    L17_2 = L8_2
    L18_2 = true
    L15_2 = L15_2(L16_2, L17_2, L18_2)
    if L15_2 then
      L16_2 = L13_2.disabled
      if not L16_2 then
        L16_2 = ipairs
        L17_2 = L15_2.slots
        L16_2, L17_2, L18_2 = L16_2(L17_2)
        for L19_2, L20_2 in L16_2, L17_2, L18_2 do
          L21_2 = L3_1.chest_slots
          L21_2 = L21_2.by_id
          L21_2 = L21_2[L20_2]
          L22_2 = ipairs
          L23_2 = L21_2.drop
          L23_2 = L23_2.by_drop_id_sorted
          L22_2, L23_2, L24_2 = L22_2(L23_2)
          for L25_2, L26_2 in L22_2, L23_2, L24_2 do
            L27_2 = L26_2.drop_type
            if L27_2 == L3_2 then
              L27_2 = L26_2.quality
              if L27_2 == L2_2 then
                L27_2 = table
                L27_2 = L27_2.insert
                L28_2 = A0_2.chests_with_item
                L29_2 = L14_2.type
                L27_2(L28_2, L29_2)
              end
            end
          end
        end
      end
    end
  end
  L9_2 = A0_2.chests_with_item
  L9_2 = L9_2[1]
  L9_2 = not L9_2
  L9_2 = not L9_2
  return L9_2
end

L8_1.check_item_in_chest = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L1_2 = {}
  L2_2 = "titans"
  L1_2[1] = L2_2
  L2_2 = {}
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L2_1.instance
    L9_2 = L9_2.model
    L10_2 = "shop_"
    L11_2 = L8_2
    L10_2 = L10_2 .. L11_2
    L9_2 = L9_2[L10_2]
    L10_2 = nil
    L11_2 = nil
    L13_2 = L9_2
    L12_2 = L9_2.is_unlocked
    L12_2 = L12_2(L13_2)
    if L12_2 then
      L13_2 = L9_2
      L12_2 = L9_2.is_summoned
      L14_2 = L3_2
      L12_2 = L12_2(L13_2, L14_2)
      if L12_2 then
        L13_2 = L9_2
        L12_2 = L9_2.get_items
        L14_2 = L3_2
        L12_2, L13_2 = L12_2(L13_2, L14_2)
        L11_2 = L13_2
        L10_2 = L12_2
      end
    end
    if L10_2 then
      L12_2 = A0_2._def
      L12_2 = L12_2.id
      L13_2 = ipairs
      L14_2 = L11_2
      L13_2, L14_2, L15_2 = L13_2(L14_2)
      for L16_2, L17_2 in L13_2, L14_2, L15_2 do
        L19_2 = L17_2
        L18_2 = L17_2.get_id
        L18_2 = L18_2(L19_2)
        L19_2 = L17_2
        L18_2 = L17_2.is_out_of_stock
        L18_2 = L18_2(L19_2)
        L18_2 = L12_2 == L18_2 and L18_2
        if L18_2 then
          L19_2 = {}
          L19_2.type = "shop"
          L19_2.category = L8_2
          L19_2.item = L17_2
          L19_2.order = 1
          L20_2 = table
          L20_2 = L20_2.insert
          L21_2 = L2_2
          L22_2 = L19_2
          L20_2(L21_2, L22_2)
        end
      end
    end
  end
  return L2_2
end

L8_1.check_item_in_shop = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2._stages
  L1_2 = #L1_2
  return L1_2
end

L8_1.getItemsCount = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._stages
  L3_2 = A1_2 + 1
  L2_2 = L2_2[L3_2]
  return L2_2
end

L8_1.getItemData = L9_1

function L9_1(A0_2, A1_2, A2_2)
end

L8_1.onItemClick = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.getItemData
  L4_2 = A0_2._scroll_w
  L5_2 = L4_2
  L4_2 = L4_2.getIndexByWidget
  L6_2 = A1_2
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2, L6_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  if not L2_2 then
    return
  end
  L3_2 = assert
  L4_2 = L2_2.type
  L4_2 = L4_2 == "pvp"
  L3_2(L4_2)
  L3_2 = L2_1.instance
  L4_2 = L3_2.titans_pve
  L5_2 = L4_2
  L4_2 = L4_2.pve_is_active
  L7_2 = L3_2
  L6_2 = L3_2.server_time
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  if not L4_2 then
    L4_2 = A0_2._popup
    L5_2 = L4_2
    L4_2 = L4_2.show_on_widget
    L6_2 = A1_2
    L7_2 = TRSTR
    L7_2 = L7_2["titans_pve.lock_event_finished"]
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L4_2 = L5_1
  L5_2 = L4_2
  L4_2 = L4_2.present
  L6_2 = "TitansPveScene"
  L7_2 = {}
  L8_2 = L2_2.complexity
  L7_2.complexity = L8_2
  L8_2 = L2_2.points
  L8_2 = L8_2[1]
  L7_2.opponent_id = L8_2
  L4_2(L5_2, L6_2, L7_2)
end

L8_1.pvp_button_pressed = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.open_chest
  L1_2(L2_2)
end

L8_1.chest_button_clicked = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.getItemData
  L4_2 = A0_2._scroll_w
  L5_2 = L4_2
  L4_2 = L4_2.getIndexByWidget
  L6_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  if not L2_2 then
    return
  end
  L3_2 = require
  L4_2 = "window.shop.shop_base_modal"
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.get_market_modal
  L4_2 = L2_2.category
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
  L4_2 = A0_2._window
  L5_2 = L4_2
  L4_2 = L4_2.close
  L4_2(L5_2)
end

L8_1.shop_button_clicked = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._popup
  if L1_2 then
    L1_2 = A0_2._popup
    L2_2 = L1_2
    L1_2 = L1_2.hide
    L1_2(L2_2)
  end
end

L8_1.onBeginScroll = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/titans/item_find_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "root_pvp"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.findWidget
  L6_2 = "root_chest"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L2_2
  L5_2 = L2_2.findWidget
  L7_2 = "root_shop"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "go_to_pvp"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.eventMouseButtonPressed
  
  function L9_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3
    L4_3 = L4_1.check_play_press_sound
    L5_3 = A0_3
    L4_3(L5_3)
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.pvp_button_pressed
    L6_3 = A1_2
    L4_3(L5_3, L6_3)
  end
  
  L7_2(L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "chest_go"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.eventMouseButtonClick
  
  function L10_2(A0_3)
    local L1_3, L2_3
    L1_3 = L4_1.check_play_click_sound
    L2_3 = A0_3
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.chest_button_clicked
    L1_3(L2_3)
  end
  
  L8_2(L9_2, L10_2)
  L9_2 = L5_2
  L8_2 = L5_2.findWidget
  L10_2 = "shop_go"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L8_2
  L9_2 = L8_2.eventMouseButtonClick
  
  function L11_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L4_1.check_play_click_sound
    L2_3 = A0_3
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.shop_button_clicked
    L3_3 = A1_2
    L1_3(L2_3, L3_3)
  end
  
  L9_2(L10_2, L11_2)
  L9_2 = A0_2.chests_with_item
  if L9_2 then
    L9_2 = ipairs
    L10_2 = A0_2.chests_with_item
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L15_2 = L2_2
      L14_2 = L2_2.createWidget
      L16_2 = "ImageWidget"
      L17_2 = "ng_common_icon"
      L18_2 = MyGUI
      L18_2 = L18_2.IntCoord
      L19_2 = L12_2 - 1
      L19_2 = L19_2 * 40
      L19_2 = 73 + L19_2
      L20_2 = 10
      L21_2 = 30
      L22_2 = 30
      L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
      L19_2 = MyGUI
      L19_2 = L19_2.Align
      L19_2 = L19_2()
      L20_2 = "icon_chest_"
      L21_2 = L13_2
      L20_2 = L20_2 .. L21_2
      L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
      L14_2.inheritsPick = true
      L14_2.visible = false
      L15_2 = "icon_chest_"
      L16_2 = L13_2
      L15_2 = L15_2 .. L16_2
      L16_2 = images
      L16_2 = L16_2.icons
      L16_2 = L16_2[L15_2]
      L14_2.image = L16_2
    end
    L10_2 = L2_2
    L9_2 = L2_2.findWidget
    L11_2 = "chest_go"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = {}
    L11_2 = L9_2.position
    L11_2 = L11_2.left
    L12_2 = A0_2.chests_with_item
    L12_2 = #L12_2
    L12_2 = L12_2 - 1
    L12_2 = L12_2 * 40
    L11_2 = L11_2 + L12_2
    L12_2 = L9_2.position
    L12_2 = L12_2.top
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L9_2.position = L10_2
    L10_2 = {}
    L11_2 = L9_2.size
    L11_2 = L11_2.width
    L12_2 = A0_2.chests_with_item
    L12_2 = #L12_2
    L12_2 = 1 - L12_2
    L12_2 = L12_2 * 41
    L11_2 = L11_2 + L12_2
    L12_2 = L9_2.size
    L12_2 = L12_2.height
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L9_2.size = L10_2
  end
  return L2_2
end

L8_1.createWidget = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "root_shop"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = true
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "root_chest"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "root_pvp"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L5_2 = A2_2.item
  L7_2 = L4_2
  L6_2 = L4_2.findWidget
  L8_2 = "name"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = TRSTR
  L8_2 = "shop.name."
  L9_2 = A2_2.category
  L8_2 = L8_2 .. L9_2
  L7_2 = L7_2[L8_2]
  L6_2.caption = L7_2
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "count"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L10_2 = L10_2["shop.remain_count"]
  L11_2 = "#0fe7ff"
  L12_2 = L6_1.int_to_string
  L14_2 = L5_2
  L13_2 = L5_2.get_amount_per_purchase
  L13_2, L14_2, L15_2, L16_2, L17_2 = L13_2(L14_2)
  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
  L11_2 = L11_2 .. L12_2
  L9_2.count = L11_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L7_2.caption = L8_2
  L9_2 = L4_2
  L8_2 = L4_2.findWidget
  L10_2 = "price"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L5_2
  L9_2 = L5_2.get_price
  L9_2, L10_2 = L9_2(L10_2)
  L11_2 = L6_1.int_to_string
  L12_2 = L9_2
  L11_2 = L11_2(L12_2)
  L12_2 = TRSTR
  L12_2 = L12_2["vip_shop.price"]
  L13_2 = L11_2
  L14_2 = TRSTR
  L15_2 = "icon_"
  L17_2 = L5_2
  L16_2 = L5_2.get_currency_name
  L16_2 = L16_2(L17_2)
  L15_2 = L15_2 .. L16_2
  L14_2 = L14_2[L15_2]
  L12_2 = L12_2 .. L13_2 .. L14_2
  L8_2.caption = L12_2
end

L8_1.update_shop_item_widget = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "root_chest"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "root_pvp"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "root_shop"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L3_2 = ipairs
  L4_2 = A0_2.chests_with_item
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "icon_chest_"
    L11_2 = L7_2
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = true
  end
end

L8_1.update_chest_item_widget = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "root_pvp"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = true
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "root_chest"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "root_shop"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "complexity"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = TRSTR
  L7_2 = "titans_pve.complexity."
  L8_2 = A2_2.complexity
  L7_2 = L7_2 .. L8_2
  L6_2 = L6_2[L7_2]
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["titans_pve.complexity"]
  L8_2.name = L6_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L5_2.caption = L7_2
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "point_name"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A2_2.points
  L9_2 = L3_1.titans_map
  L9_2 = L9_2.by_id
  L10_2 = L8_2[1]
  L9_2 = L9_2[L10_2]
  L10_2 = L7_1.titans_map_point_type
  L10_2 = L10_2._tostring
  L11_2 = L9_2.type
  L10_2 = L10_2[L11_2]
  L11_2 = TRSTR
  L12_2 = "titans_pve."
  L13_2 = L10_2
  L14_2 = ".name"
  L12_2 = L12_2 .. L13_2 .. L14_2
  L11_2 = L11_2[L12_2]
  L12_2 = L11_2
  L13_2 = " - "
  L14_2 = L9_2.lable
  L12_2 = L12_2 .. L13_2 .. L14_2
  L7_2.caption = L12_2
end

L8_1.update_pvp_item_widget = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A3_2.update
  if not L4_2 then
    return
  end
  L4_2 = "update_"
  L5_2 = A2_2.type
  L6_2 = "_item_widget"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L4_2 = A0_2[L4_2]
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L8_1.updateWidget = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = require
  L2_2 = "window.titans.chests_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L8_1.open_chest = L9_1
return L8_1
