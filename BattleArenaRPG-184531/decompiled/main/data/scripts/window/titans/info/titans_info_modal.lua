local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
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
L4_1 = "model.commands"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.unit_utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.titans.info.titan_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.titans.info.not_opened_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.heroes_info.heroes_info_modal"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.titans.info.not_opend_titans_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.titans.info.opend_titans_cell"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L8_1
L11_1 = L11_1(L12_1)
L11_1.name = "titans_info_modal"

function L12_1(A0_2)
  local L1_2
  
  function L1_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L2_3 = false
    L3_3 = pairs
    L4_3 = A1_3.element
    L3_3, L4_3, L5_3 = L3_3(L4_3)
    for L6_3, L7_3 in L3_3, L4_3, L5_3 do
      L8_3 = A0_2
      if L7_3 == L8_3 then
        L2_3 = true
      end
    end
    return L2_3
  end
  
  return L1_2
end

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = {}
  L2_2 = "all"
  L3_2 = "time"
  L4_2 = "void"
  L5_2 = "destiny"
  L6_2 = "shadow"
  L7_2 = "sun"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L1_2[5] = L6_2
  L1_2[6] = L7_2
  A0_2.tab_prefix = "filter_element_"
  A0_2.tab_type = "element"
  L2_2 = L11_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = L1_2
  L5_2 = L12_1
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.tabs
  L2_2 = L2_2.filter_element_all
  A0_2.active_filter = L2_2
  A0_2.layout = "ui/titans/titans_info_window.layout"
end

L11_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = ipairs
  L2_2 = L1_1.titans_elements
  L2_2 = L2_2.by_id_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "goto_filter_element_"
    L9_2 = L5_2.name
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L8_2 = L6_2
      L7_2 = L6_2.findWidget
      L9_2 = "icon"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = application
      L8_2 = L8_2.resources
      L9_2 = L8_2
      L8_2 = L8_2.GetDelayedImage
      L10_2 = "gamedata/art/titans/elements/"
      L11_2 = L5_2.name
      L12_2 = ".nxi"
      L10_2 = L10_2 .. L11_2 .. L12_2
      L8_2 = L8_2(L9_2, L10_2)
      L7_2.image = L8_2
    end
  end
end

L11_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.redraw_not_opened
  if L1_2 then
    L1_2 = L2_1.instance
    L2_2 = L1_2.model
    L2_2 = L2_2.inventory
    L3_2 = L1_2.model
    L3_2 = L3_2.titans
    L4_2 = A0_2.redraw_not_opened
    L3_2 = L3_2[L4_2]
    L5_2 = L2_2
    L4_2 = L2_2.get_hero_stones
    L6_2 = A0_2.redraw_not_opened
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = L3_2
    L5_2 = L3_2.get_stones_for_open
    L5_2 = L5_2(L6_2)
    L6_2 = A0_2.not_opened_heroes_map
    L7_2 = A0_2.redraw_not_opened
    L6_2 = L6_2[L7_2]
    if not L6_2 or L4_2 >= L5_2 then
      L8_2 = A0_2
      L7_2 = A0_2.rebuild
      L7_2(L8_2)
      L7_2 = A0_2.container
      L8_2 = {}
      L9_2 = 0
      L10_2 = 0
      L8_2[1] = L9_2
      L8_2[2] = L10_2
      L7_2.scrollPos = L8_2
    end
    A0_2.redraw_not_opened = nil
  else
    L2_2 = A0_2
    L1_2 = A0_2.rebuild
    L1_2(L2_2)
  end
  L1_2 = A0_2.tab_bar
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.check_red_dot_tab_visible
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_layouts
  L1_2(L2_2)
end

L11_1.on_show_modal = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.name
  if L2_2 == "titan_accepted" then
    L3_2 = A0_2
    L2_2 = A0_2.rebuild_and_update
    L2_2(L3_2)
  end
end

L11_1.process_event = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  A0_2.active_filter = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.rebuild_and_update
  L2_2(L3_2)
  L2_2 = A0_2.container
  L2_2.scroll = 0
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "filter_tag_name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = MyGUI
  L3_2 = L3_2.IntPoint
  L4_2 = L2_2.left
  L5_2 = A0_2.bonus_offset
  L5_2 = 31 + L5_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.position = L3_2
  L3_2 = TRSTR
  L4_2 = "heroes_info."
  L5_2 = A1_2.name
  L4_2 = L4_2 .. L5_2
  L3_2 = L3_2[L4_2]
  L2_2.caption = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "scroll_w"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.name
  if L4_2 ~= "filter_element_all" then
    L4_2 = A1_2.name
    if L4_2 ~= "filter_red_dot" then
      goto lbl_49
    end
  end
  L2_2.visible = false
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = 13
  L6_2 = A0_2.bonus_offset
  L6_2 = 31 + L6_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.position = L4_2
  L4_2 = {}
  L5_2 = L3_2.size
  L5_2 = L5_2.width
  L6_2 = A0_2.bonus_offset
  L6_2 = 283 - L6_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.size = L4_2
  goto lbl_64
  ::lbl_49::
  L2_2.visible = true
  L4_2 = {}
  L5_2 = L3_2.size
  L5_2 = L5_2.width
  L6_2 = A0_2.bonus_offset
  L6_2 = 263 - L6_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.size = L4_2
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = 13
  L6_2 = A0_2.bonus_offset
  L6_2 = 51 + L6_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.position = L4_2
  ::lbl_64::
  L4_2 = true
  return L4_2
end

L11_1.on_tab_change = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = false
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "goto_filter_red_dot"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.visible
  L3_2 = next
  L4_2 = A0_2.can_be_opened_heroes
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L1_2 = true
  else
    L3_2 = ipairs
    L4_2 = A0_2.opened_heroes
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L9_2 = A0_2
      L8_2 = A0_2.get_equip_available_for_hero
      L10_2 = L7_2.id
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L1_2 = true
        break
      end
    end
  end
  if L2_2 and not L1_2 then
    L3_2 = A0_2.tab_bar
    L4_2 = L3_2
    L3_2 = L3_2.activate
    L5_2 = A0_2.tab_bar
    L5_2 = L5_2._tabs
    L5_2 = L5_2.filter_element_all
    L3_2(L4_2, L5_2)
    L4_2 = A0_2
    L3_2 = A0_2.resize_tags_panel
    L5_2 = -1
    L3_2(L4_2, L5_2)
  elseif not L2_2 and L1_2 then
    L4_2 = A0_2
    L3_2 = A0_2.resize_tags_panel
    L5_2 = 1
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "goto_filter_red_dot"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = L1_2
end

L11_1.check_red_dot_tab_visible = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = pairs
  L3_2 = A0_2.tabs
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    if L5_2 ~= "filter_element_all" and L5_2 ~= "filter_red_dot" then
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "goto_"
      L9_2 = L5_2
      L8_2 = L8_2 .. L9_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L6_2.position
      L8_2 = MyGUI
      L8_2 = L8_2.IntPoint
      L9_2 = L7_2.left
      L10_2 = A1_2 * 10
      L9_2 = L9_2 + L10_2
      L10_2 = L7_2.top
      L8_2 = L8_2(L9_2, L10_2)
      L6_2.position = L8_2
    end
  end
end

L11_1.resize_tags_panel = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.titans
  L2_2 = L2_2[A1_2]
  L3_2 = L2_1.instance
  L3_2 = L3_2.available
  L4_2 = L3_2
  L3_2 = L3_2.get_titan_gs
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L4_2.id = A1_2
  L4_2.gs = L3_2
  L4_2.model = L2_2
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = A0_2.opened_heroes
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
end

L11_1.add_opened_titan = L13_1

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.titans
  L2_2 = L2_2[A1_2]
  return L2_2
end

L11_1.get_model = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = pairs
  L4_2 = L1_1._titans_with_stone
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2[1]
    L10_2 = A0_2
    L9_2 = A0_2.check_available_tag
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 and L8_2 then
      L9_2 = L5_1.is_unit_active
      L10_2 = L8_2
      L11_2 = L2_2
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L9_2 = L1_2.model
        L9_2 = L9_2.titans
        L10_2 = L8_2.id
        L9_2 = L9_2[L10_2]
        L11_2 = L9_2
        L10_2 = L9_2.is_unlocked
        L10_2 = L10_2(L11_2)
        if L10_2 then
          L11_2 = A0_2
          L10_2 = A0_2.add_opened_titan
          L12_2 = L8_2.id
          L10_2(L11_2, L12_2)
        else
          L10_2 = L1_2.model
          L10_2 = L10_2.inventory
          L11_2 = L10_2
          L10_2 = L10_2.get_titan_drop
          L12_2 = L8_2.id
          L10_2 = L10_2(L11_2, L12_2)
          if 0 < L10_2 then
          else
            L10_2 = L1_2.model
            L10_2 = L10_2.inventory
            L12_2 = L10_2
            L11_2 = L10_2.get_items_count
            L13_2 = L6_2
            L11_2 = L11_2(L12_2, L13_2)
            L13_2 = L9_2
            L12_2 = L9_2.get_stones_for_open
            L12_2 = L12_2(L13_2)
            if L11_2 >= L12_2 then
              L13_2 = table
              L13_2 = L13_2.insert
              L14_2 = A0_2.can_be_opened_heroes
              L15_2 = {}
              L16_2 = L8_2.id
              L15_2.id = L16_2
              L13_2(L14_2, L15_2)
            else
              L13_2 = L8_2.get_level
              if L13_2 then
                L13_2 = {}
                L14_2 = L8_2.id
                L13_2.id = L14_2
                L13_2.need = L12_2
                L13_2.have = L11_2
                L14_2 = A0_2.not_opened_heroes_map
                L15_2 = L13_2.id
                L14_2[L15_2] = L13_2
                L14_2 = L5_1.is_legend
                L15_2 = L8_2.id
                L14_2 = L14_2(L15_2)
                if L14_2 then
                  L14_2 = table
                  L14_2 = L14_2.insert
                  L15_2 = A0_2.not_opened_heroes
                  L16_2 = A0_2.legend_num
                  L15_2 = L15_2[L16_2]
                  L16_2 = L13_2
                  L14_2(L15_2, L16_2)
                else
                  L14_2 = L5_1.is_unic
                  L15_2 = L8_2.id
                  L14_2 = L14_2(L15_2)
                  if L14_2 then
                    L14_2 = table
                    L14_2 = L14_2.insert
                    L15_2 = A0_2.not_opened_heroes
                    L16_2 = A0_2.unic_num
                    L15_2 = L15_2[L16_2]
                    L16_2 = L13_2
                    L14_2(L15_2, L16_2)
                  else
                    L14_2 = table
                    L14_2 = L14_2.insert
                    L15_2 = A0_2.not_opened_heroes
                    L16_2 = L8_2.get_level
                    L15_2 = L15_2[L16_2]
                    L16_2 = L13_2
                    L14_2(L15_2, L16_2)
                  end
                end
              else
                L13_2 = log
                L13_2 = L13_2.error
                L14_2 = "error incomplete titan"
                L15_2 = L8_2.id
                L16_2 = "chest level"
                L17_2 = L8_2.get_level
                L18_2 = "def"
                L19_2 = L6_2
                L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
              end
            end
          end
        end
      end
    end
  end
end

L11_1.fill_units_lists = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = L10_1
  return L1_2
end

L11_1.get_open_widget_class = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = L9_1
  return L1_2
end

L11_1.get_not_open_widget_class = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["titans.legend_available"]
  return L1_2
end

L11_1.get_legend_caption = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.titans
  L2_2 = L2_2[A1_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_stones_for_open
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1.unlock_hero
  L5_2 = {}
  L5_2.hero_id = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L2_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.execute
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = L2_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.force_checker
    L7_2 = "new_titan"
    L5_2(L6_2, L7_2)
    L6_2 = A0_2
    L5_2 = A0_2.rebuild_and_update
    L5_2(L6_2)
  else
    return
  end
  L5_2 = L4_1.spent_items_stat
  L6_2 = {}
  L7_2 = {}
  L8_2 = L2_2.def
  L8_2 = L8_2.soul_stone_id
  L7_2.id = L8_2
  L7_2.amount = L3_2
  L6_2[1] = L7_2
  L7_2 = {}
  L8_2 = "collect_titan"
  L9_2 = tostring
  L10_2 = A1_2
  L9_2 = L9_2(L10_2)
  L7_2.k1 = L9_2
  L7_2[1] = L8_2
  L5_2(L6_2, L7_2)
end

L11_1.unlock_hero = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.available
  L3_2 = L2_2
  L2_2 = L2_2.is_smth_new_for_titan
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = L2_1.instance
    L2_2 = L2_2.available
    L3_2 = L2_2
    L2_2 = L2_2.has_new_skin_for_titan
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  return L2_2
end

L11_1.get_equip_available_for_hero = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.available
  L3_2 = L2_2
  L2_2 = L2_2.has_skill_upgrade_for_titan
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L11_1.get_skill_update_for_unit = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L7_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.show
  L2_2(L3_2)
end

L11_1.show_not_opened_hero_window = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2.opened_heroes
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L2_2
    L10_2 = L7_2.id
    L8_2(L9_2, L10_2)
  end
  L3_2 = L6_1
  L4_2 = L2_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
end

L11_1.show_opened_hero_info_window = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = ui_event_sound
  L4_2 = A0_2.container
  L5_2 = L4_2
  L4_2 = L4_2.getUserString
  L6_2 = "ClickSound"
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.container
  L4_2 = L3_2
  L3_2 = L3_2.scrollToWidget
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.show_opened_hero_info_window
  L5_2 = A2_2.id
  L3_2(L4_2, L5_2)
end

L11_1.on_opened_titan_click = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = ui_event_sound
  L4_2 = A0_2.container
  L5_2 = L4_2
  L4_2 = L4_2.getUserString
  L6_2 = "ClickSound"
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2, L6_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = A0_2.container
  L4_2 = L3_2
  L3_2 = L3_2.scrollToWidget
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.inventory
  L4_2 = L3_2
  L3_2 = L3_2.get_hero_stones
  L5_2 = A2_2.id
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.titans
  L5_2 = A2_2.id
  L4_2 = L4_2[L5_2]
  L6_2 = L4_2
  L5_2 = L4_2.get_stones_for_open
  L5_2 = L5_2(L6_2)
  if L3_2 >= L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.process_open_hero
    L8_2 = A2_2.id
    L6_2(L7_2, L8_2)
  else
    L7_2 = A0_2
    L6_2 = A0_2.process_show_not_opened_hero
    L8_2 = A2_2.id
    L6_2(L7_2, L8_2)
  end
end

L11_1.on_not_opened_titan_click = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L0_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2.available_in_arena
  L3_2.level = A1_2
  L3_2[1] = L4_2
  return L2_2(L3_2)
end

L11_1.get_not_opened_separator_text = L13_1

function L13_1(A0_2)
  local L1_2
end

L11_1.create_bonus_damag_info = L13_1

function L13_1(A0_2)
  local L1_2
end

L11_1.update_bonus_damag_info = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.available
  L3_2 = L2_2
  L2_2 = L2_2.get_titan_equip_info
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L11_1.get_equip_info = L13_1
return L11_1
