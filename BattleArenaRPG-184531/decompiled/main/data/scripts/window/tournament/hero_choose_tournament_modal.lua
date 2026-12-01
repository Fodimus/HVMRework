local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.hero_choose.hero_choose_base_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L5_1.name = "tournament_hero_choose"

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = "tournament"
  end
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L3_2 = {}
  L3_2.layout = "ui/hero_choose/middle_panel.layout"
  L2_2[1] = L3_2
  A0_2.layout_subitems = L2_2
  A0_2.type = "tournament"
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_mod_tags
  L1_2(L2_2)
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_mod_info
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_text_widget
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.create_info_panel
  L1_2(L2_2)
end

L5_1.on_show = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.tournament
  L2_2 = L2_2.get_tags_info
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.tags_config = L2_2
  L2_2 = {}
  A0_2._sp_tags = L2_2
  L2_2 = A0_2._sp_tags
  L3_2 = A0_2.tags_config
  L3_2 = L3_2.negative_tag
  L4_2 = {}
  L4_2.key = "negative_tags"
  L5_2 = A0_2.tags_config
  L5_2 = L5_2.negative_mod
  L4_2.val = L5_2
  L2_2[L3_2] = L4_2
  L2_2 = A0_2._sp_tags
  L3_2 = A0_2.tags_config
  L3_2 = L3_2.positive_tag
  L4_2 = {}
  L4_2.key = "positive_tags"
  L5_2 = A0_2.tags_config
  L5_2 = L5_2.positive_mod
  L4_2.val = L5_2
  L2_2[L3_2] = L4_2
end

L5_1.fill_mod_tags = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = {}
  L2_2 = A0_2.tags_config
  L2_2 = L2_2.positive_tag
  L3_2 = A0_2.tags_config
  L3_2 = L3_2.negative_tag
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L2_2 = pairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = "goto_filter_tag_"
    L8_2 = L6_2
    L7_2 = L7_2 .. L8_2
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L10_2 = L8_2
      L9_2 = L8_2.createWidget
      L11_2 = "ImageWidget"
      L12_2 = "ng_common_image_keep_aspect"
      L13_2 = MyGUI
      L13_2 = L13_2.IntCoord
      L14_2 = 20
      L15_2 = 0
      L16_2 = 15
      L17_2 = 16
      L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
      L14_2 = MyGUI
      L14_2 = L14_2.Align
      L15_2 = ""
      L14_2 = L14_2(L15_2)
      L15_2 = ""
      L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
      L9_2.inheritsPick = true
      if L5_2 == 2 then
        L10_2 = images
        L10_2 = L10_2.icons
        L10_2 = L10_2.arrow_down
        if L10_2 then
          goto lbl_47
        end
      end
      L10_2 = images
      L10_2 = L10_2.icons
      L10_2 = L10_2.arrow_up_new
      ::lbl_47::
      L9_2.image = L10_2
    end
  end
end

L5_1.update_mod_info = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_choose_heroes"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.IntPoint
  L3_2 = L1_2.left
  L4_2 = L1_2.top
  L4_2 = L4_2 + 36
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.position = L2_2
  L2_2 = MyGUI
  L2_2 = L2_2.IntSize
  L3_2 = L1_2.width
  L4_2 = L1_2.height
  L4_2 = L4_2 - 36
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.size = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "select_bg_w"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "info_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = L3_2.left
  L6_2 = L3_2.top
  L6_2 = L6_2 + 18
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.position = L4_2
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/paragon/resurrect_panel.layout"
  L7_2 = ""
  L8_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "tags_info_panel"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "tag_positive"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L5_2
  L7_2 = L5_2.findWidget
  L9_2 = "tag_negative"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.tags_config
  L8_2 = L8_2.positive_tag
  L9_2 = A0_2.tags_config
  L9_2 = L9_2.negative_tag
  L10_2 = images
  L10_2 = L10_2.icons
  L10_2 = L10_2.tags
  L10_2 = L10_2[L8_2]
  L6_2.image = L10_2
  L10_2 = images
  L10_2 = L10_2.icons
  L10_2 = L10_2.tags
  L10_2 = L10_2[L9_2]
  L7_2.image = L10_2
  L11_2 = L6_2
  L10_2 = L6_2.eventMouseButtonClick
  
  function L12_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.show_info_tags_popup
    L3_3 = A0_3
    L4_3 = L8_2
    L5_3 = "paragon.up_tags.descr"
    L6_3 = A0_2.tags_config
    L6_3 = L6_3.positive_mod
    L1_3(L2_3, L3_3, L4_3, L5_3, L6_3)
  end
  
  L10_2(L11_2, L12_2)
  L11_2 = L7_2
  L10_2 = L7_2.eventMouseButtonClick
  
  function L12_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.show_info_tags_popup
    L3_3 = A0_3
    L4_3 = L9_2
    L5_3 = "paragon.down_tags.descr"
    L6_3 = A0_2.tags_config
    L6_3 = L6_3.negative_mod
    L1_3(L2_3, L3_3, L4_3, L5_3, L6_3)
  end
  
  L10_2(L11_2, L12_2)
  L11_2 = L5_2
  L10_2 = L5_2.findWidget
  L12_2 = "tag_negative_descr"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L5_2
  L11_2 = L5_2.findWidget
  L13_2 = "tag_positive_descr"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L0_1.format
  L13_2 = {}
  L14_2 = TRSTR
  L14_2 = L14_2["paragon.up_tags.short_descr"]
  L15_2 = A0_2.tags_config
  L15_2 = L15_2.positive_mod
  L13_2.value = L15_2
  L13_2[1] = L14_2
  L12_2 = L12_2(L13_2)
  L11_2.caption = L12_2
  L12_2 = L0_1.format
  L13_2 = {}
  L14_2 = TRSTR
  L14_2 = L14_2["paragon.down_tags.short_descr"]
  L15_2 = A0_2.tags_config
  L15_2 = L15_2.negative_mod
  L13_2.value = L15_2
  L13_2[1] = L14_2
  L12_2 = L12_2(L13_2)
  L10_2.caption = L12_2
end

L5_1.create_info_panel = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2[A3_2]
  L8_2 = TRSTR
  L9_2 = "hero.abilities."
  L10_2 = A2_2
  L9_2 = L9_2 .. L10_2
  L8_2 = L8_2[L9_2]
  L6_2.tag_name = L8_2
  L8_2 = TRSTR
  L9_2 = "icon_"
  L10_2 = A2_2
  L9_2 = L9_2 .. L10_2
  L8_2 = L8_2[L9_2]
  L6_2.tag_icon = L8_2
  L6_2.value = A4_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.show_notification_popup
  L8_2 = A1_2
  L9_2 = L5_2
  L6_2(L7_2, L8_2, L9_2)
end

L5_1.show_info_tags_popup = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "select_bg_w"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero_choose_heroes"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.createWidget
  L5_2 = "TextBox"
  L6_2 = "nx_label_h3_ol"
  L7_2 = {}
  L8_2 = 0
  L9_2 = 0
  L10_2 = L1_2.size
  L10_2 = L10_2.width
  L11_2 = 18
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L7_2[3] = L10_2
  L7_2[4] = L11_2
  L8_2 = MyGUI
  L8_2 = L8_2.Align
  L8_2 = L8_2.parse
  L9_2 = "Center"
  L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = TRSTR
  L4_2 = L4_2["tournament.choose_heroes.text"]
  L3_2.caption = L4_2
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = L2_2.position
  L5_2 = L5_2.left
  L6_2 = L2_2.position
  L6_2 = L6_2.top
  L6_2 = L6_2 + 18
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.position = L4_2
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = L2_2.size
  L5_2 = L5_2.width
  L6_2 = L2_2.size
  L6_2 = L6_2.height
  L6_2 = L6_2 - 18
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.size = L4_2
end

L5_1.setup_text_widget = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.fill_data
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "mercenary"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L5_1.fill_data = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["spaceport.min_hero_level_format"]
  L4_2 = L2_1.tournament_settings
  L4_2 = L4_2.tournament_hero_min_level
  L2_2.level = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L5_1.get_separator_text = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.resize_tabs
  L1_2(L2_2)
end

L5_1.setup_window_type = L6_1

function L6_1(A0_2, ...)
  local L1_2
end

L5_1.fill_enemies = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L3_1.instance
  L3_2 = L2_2.tournament
  L4_2 = pairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = tonumber
    L10_2 = L7_2
    L9_2 = L9_2(L10_2)
    L10_2 = L2_1.units
    L10_2 = L10_2.by_id
    L10_2 = L10_2[L9_2]
    if L10_2 then
      L11_2 = L2_1
      L12_2 = L11_2
      L11_2 = L11_2.is_hero_disabled
      L13_2 = L10_2
      L11_2 = L11_2(L12_2, L13_2)
      if not L11_2 then
        L12_2 = L8_2
        L11_2 = L8_2.dump
        L11_2 = L11_2(L12_2)
        L11_2.id = L9_2
        L12_2 = L4_1.unit_type
        L12_2 = L12_2.hero
        L11_2.type = L12_2
        L12_2 = L10_2.position
        L11_2.position = L12_2
        L12_2 = L10_2.role
        L11_2.role = L12_2
        L11_2.def = L10_2
        L13_2 = A0_2
        L12_2 = A0_2.get_hero_gs
        L14_2 = L11_2
        L12_2 = L12_2(L13_2, L14_2)
        L11_2.gs = L12_2
        L12_2 = L11_2.gs
        L11_2.power = L12_2
        L12_2 = L3_1.instance
        L12_2 = L12_2.available
        L13_2 = L12_2
        L12_2 = L12_2.get_hero_max_gs
        L14_2 = L9_2
        L12_2 = L12_2(L13_2, L14_2)
        L11_2.max_gs = L12_2
        L12_2 = L3_2.is_hero_available
        L13_2 = L8_2
        L12_2 = L12_2(L13_2)
        L12_2 = not L12_2
        L11_2.is_locked = L12_2
        L12_2 = L11_2.is_locked
        if not L12_2 then
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = A0_2.heroes
          L14_2 = L11_2
          L12_2(L13_2, L14_2)
        else
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = A0_2.heroes_not_available
          L14_2 = L11_2
          L12_2(L13_2, L14_2)
        end
      end
    end
  end
end

L5_1.create_available_heroes = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L3_1.instance
  L3_2 = L2_2.tournament
  L4_2 = pairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = tonumber
    L10_2 = L7_2
    L9_2 = L9_2(L10_2)
    L10_2 = L2_1.units
    L10_2 = L10_2.by_id
    L10_2 = L10_2[L9_2]
    if L10_2 then
      L11_2 = L2_1
      L12_2 = L11_2
      L11_2 = L11_2.is_hero_disabled
      L13_2 = L10_2
      L11_2 = L11_2(L12_2, L13_2)
      if not L11_2 then
        L12_2 = L8_2
        L11_2 = L8_2.dump
        L11_2 = L11_2(L12_2)
        L12_2 = L4_1.unit_type
        L12_2 = L12_2.pet
        L11_2.type = L12_2
        L12_2 = L10_2.position
        L11_2.position = L12_2
        L12_2 = L10_2.role
        L11_2.role = L12_2
        L12_2 = L2_2.available
        L13_2 = L12_2
        L12_2 = L12_2.get_pet_gs
        L14_2 = L9_2
        L12_2 = L12_2(L13_2, L14_2)
        L11_2.gs = L12_2
        L12_2 = L11_2.gs
        L11_2.power = L12_2
        L11_2.def = L10_2
        L12_2 = L2_2.available
        L13_2 = L12_2
        L12_2 = L12_2.get_pet_max_gs
        L14_2 = L9_2
        L12_2 = L12_2(L13_2, L14_2)
        L11_2.max_gs = L12_2
        L12_2 = L3_2.is_hero_available
        L13_2 = L8_2
        L12_2 = L12_2(L13_2)
        L12_2 = not L12_2
        L11_2.is_locked = L12_2
        L12_2 = L11_2.is_dead
        if L12_2 then
          L12_2 = A0_2.is_resurrect_available
          if L12_2 then
            L12_2 = true
          end
          A0_2._has_dead = L12_2
        end
        L12_2 = L11_2.is_locked
        if not L12_2 then
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = A0_2.pets
          L14_2 = L11_2
          L12_2(L13_2, L14_2)
        else
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = A0_2.pets_not_available
          L14_2 = L11_2
          L12_2(L13_2, L14_2)
        end
      end
    end
  end
end

L5_1.create_available_pets = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.tournament
  L3_2 = {}
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["spaceport.min_hero_level_format"]
  L7_2 = L2_1.tournament_settings
  L7_2 = L7_2.tournament_hero_min_level
  L5_2.level = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.message = L4_2
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["hire.label_hero_need_level_format"]
  L7_2 = L2_1.tournament_settings
  L7_2 = L7_2.tournament_hero_min_level
  L5_2.level = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.locked_hero_label = L4_2
  L4_2 = L2_2.is_hero_available
  L3_2.available_func = L4_2
  return L3_2
end

L5_1.get_filter_data = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A2_2.is_locked
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_notification_popup
    L5_2 = A1_2
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["spaceport.min_hero_level_format"]
    L9_2 = L2_1.tournament_settings
    L9_2 = L9_2.tournament_hero_min_level
    L7_2.level = L9_2
    L7_2[1] = L8_2
    L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    return
  end
  L3_2 = L5_1.baseclass
  L3_2 = L3_2.check_hero_list_popup
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L5_1.check_hero_list_popup = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.is_locked
  if not L3_2 then
    L3_2 = L5_1.baseclass
    L3_2 = L3_2.on_hero_list_click
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L5_1.on_hero_list_click = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["spaceport.min_pets_level_format"]
  L4_2 = L2_1.tournament_settings
  L4_2 = L4_2.tournament_hero_min_level
  L2_2.level = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L5_1.get_pet_loked_text = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/paragon_hero_cell.layout"
  return L1_2
end

L5_1.get_hero_layout = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/paragon_hero_items.layout"
  return L1_2
end

L5_1.get_delegate_layout = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = L5_1.baseclass
  L4_2 = L4_2.fill_hero
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "arrow"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2.visible = false
    L5_2 = ipairs
    L6_2 = A2_2.def
    L6_2 = L6_2.tags
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = A0_2._sp_tags
      if L10_2 then
        L10_2 = A0_2._sp_tags
        L10_2 = L10_2[L9_2]
      end
      if L10_2 then
        L4_2.visible = true
        L11_2 = L10_2.key
        if L11_2 == "negative_tags" then
          L11_2 = images
          L11_2 = L11_2.icons
          L11_2 = L11_2.arrow_down
          if L11_2 then
            goto lbl_38
          end
        end
        L11_2 = images
        L11_2 = L11_2.icons
        L11_2 = L11_2.arrow_up_new
        ::lbl_38::
        L4_2.image = L11_2
        L11_2 = L0_1.iif
        L12_2 = A3_2
        L13_2 = "#808080"
        L14_2 = "#ffffff"
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L4_2.colour = L11_2
      end
    end
  end
end

L5_1.fill_hero = L6_1
return L5_1
