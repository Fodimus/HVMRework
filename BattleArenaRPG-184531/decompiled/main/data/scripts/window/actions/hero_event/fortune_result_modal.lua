local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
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
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.notification_popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.defs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.hero"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.hero_cell"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.parent_visible = true

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L10_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  A0_2._point_id = A1_2
  A0_2.layout = "ui/actions/hero_event/fortune_result_window.layout"
  A0_2.drop = A2_2
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
end

L10_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
end

L10_1.on_show_modal = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.hero_event_enemy_map
  L3_2 = A0_2._point_id
  L3_2 = L2_2[L3_2]
  A0_2._point = L3_2
  L3_2 = A0_2._point
  L4_2 = L3_2
  L3_2 = L3_2.dump
  L3_2 = L3_2(L4_2)
  A0_2.point_data = L3_2
  L3_2 = A0_2.point_data
  L3_2 = L3_2.fortune
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
    return
  end
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.hero_event
  L4_2 = L3_2
  L3_2 = L3_2.get_modifier
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  if not L3_2 then
    L3_2 = 1
  end
  A0_2.modifier = L3_2
  L3_2 = ipairs
  L4_2 = A0_2.point_data
  L4_2 = L4_2.fortune
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.is_win
    if L8_2 then
      A0_2._reward = L7_2
    end
  end
  L3_2 = A0_2._reward
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.setup_ui
  L3_2(L4_2)
end

L10_1.setup_window = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = A0_2._reward
  L1_2 = L1_2.slot_type
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "wnd_caption"
  L2_2 = L2_2(L3_2, L4_2)
  if L1_2 == "negative" then
    L4_2 = L2_2
    L3_2 = L2_2.setProperty
    L5_2 = "TextColour"
    L6_2 = "#ff2400"
    L3_2(L4_2, L5_2, L6_2)
    L4_2 = L2_2
    L3_2 = L2_2.setProperty
    L5_2 = "TextOutlineColour"
    L6_2 = "#670f06"
    L3_2(L4_2, L5_2, L6_2)
  end
  L3_2 = TRSTR
  L4_2 = "hero_event.fortune_effect_"
  L5_2 = L1_2
  L6_2 = ".text"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  L2_2.caption = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "title"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._reward
  L4_2 = L4_2.type
  if L4_2 == "relic" then
    L4_2 = TRSTR
    L5_2 = "hero_event.fortune.result."
    L6_2 = L1_2
    L7_2 = "_relic"
    L5_2 = L5_2 .. L6_2 .. L7_2
    L4_2 = L4_2[L5_2]
    L3_2.caption = L4_2
  else
    L4_2 = A0_2._reward
    L4_2 = L4_2.type
    if L4_2 == "tag" then
      L4_2 = TRSTR
      L5_2 = "hero_event.fortune.result."
      L6_2 = L1_2
      L7_2 = "_tag"
      L5_2 = L5_2 .. L6_2 .. L7_2
      L4_2 = L4_2[L5_2]
      L3_2.caption = L4_2
    else
      L4_2 = A0_2._reward
      L4_2 = L4_2.type
      if L4_2 == "hire" then
        L4_2 = TRSTR
        L4_2 = L4_2["hero_event.fortune.result.positive_hire"]
        L3_2.caption = L4_2
      else
        L4_2 = TRSTR
        L5_2 = "hero_event.fortune.result."
        L6_2 = L1_2
        L7_2 = "_reward"
        L5_2 = L5_2 .. L6_2 .. L7_2
        L4_2 = L4_2[L5_2]
        L3_2.caption = L4_2
      end
    end
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "reward_container"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.destroyAllChilds
  L5_2(L6_2)
  L5_2 = 0
  L6_2 = 0
  L7_2 = nil
  L8_2 = A0_2._reward
  L8_2 = L8_2.type
  if L8_2 == "he_coins" then
    L8_2 = A0_2.modifier
    if 1 < L8_2 then
      L8_2 = L6_1.colors
      L8_2 = L8_2.attrib_base
      if L8_2 then
        goto lbl_88
      end
    end
    L8_2 = ""
    ::lbl_88::
    L10_2 = L4_2
    L9_2 = L4_2.createWidget
    L11_2 = "Widget"
    L12_2 = "he_cell_relic_62"
    L13_2 = MyGUI
    L13_2 = L13_2.IntCoord
    L14_2 = L5_2
    L15_2 = L6_2
    L16_2 = 62
    L17_2 = 62
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
    L14_2 = MyGUI
    L14_2 = L14_2.Align
    L15_2 = "Center"
    L14_2 = L14_2(L15_2)
    L15_2 = ""
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    L7_2 = L9_2
    L10_2 = L7_2
    L9_2 = L7_2.findSkinWidget
    L11_2 = "icon"
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L7_2
    L10_2 = L7_2.findSkinWidget
    L12_2 = "hero_frame"
    L10_2 = L10_2(L11_2, L12_2)
    L10_2.colour = "#ffd700"
    L11_2 = application
    L11_2 = L11_2.resources
    L12_2 = L11_2
    L11_2 = L11_2.GetDelayedImage
    L13_2 = "gamedata/art/hero_event/recover_buff_5.nxi"
    L11_2 = L11_2(L12_2, L13_2)
    L9_2.image = L11_2
    L12_2 = L7_2
    L11_2 = L7_2.createWidget
    L13_2 = "TextWidget"
    L14_2 = "nx_label_h2_autosize"
    L15_2 = MyGUI
    L15_2 = L15_2.IntCoord
    L16_2 = 0
    L17_2 = 46
    L18_2 = 62
    L19_2 = 16
    L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
    L16_2 = MyGUI
    L16_2 = L16_2.Align
    L17_2 = "Center VCenter"
    L16_2 = L16_2(L17_2)
    L17_2 = ""
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    L13_2 = L11_2
    L12_2 = L11_2.setProperty
    L14_2 = "TextAlign"
    L15_2 = "Right VCenter"
    L12_2(L13_2, L14_2, L15_2)
    L12_2 = L8_2
    L13_2 = "x"
    L14_2 = L5_1.int_to_string
    L15_2 = A0_2._reward
    L15_2 = L15_2.buff_def
    L15_2 = L15_2.arg
    L16_2 = A0_2.modifier
    L15_2 = L15_2 * L16_2
    L14_2 = L14_2(L15_2)
    L12_2 = L12_2 .. L13_2 .. L14_2
    L11_2.caption = L12_2
    L13_2 = L7_2
    L12_2 = L7_2.setUserString
    L14_2 = "create_fireworks"
    L15_2 = "he_coins"
    L12_2(L13_2, L14_2, L15_2)
    L13_2 = L7_2
    L12_2 = L7_2.setUserString
    L14_2 = "item_amount"
    L15_2 = A0_2._reward
    L15_2 = L15_2.buff_def
    L15_2 = L15_2.arg
    L16_2 = A0_2.modifier
    L15_2 = L15_2 * L16_2
    L12_2(L13_2, L14_2, L15_2)
  else
    L8_2 = A0_2._reward
    L8_2 = L8_2.type
    if L8_2 == "relic" then
      L9_2 = L4_2
      L8_2 = L4_2.createWidget
      L10_2 = "Widget"
      L11_2 = "he_cell_relic_62"
      L12_2 = MyGUI
      L12_2 = L12_2.IntCoord
      L13_2 = L5_2
      L14_2 = L6_2
      L15_2 = 62
      L16_2 = 62
      L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
      L13_2 = MyGUI
      L13_2 = L13_2.Align
      L14_2 = "Center"
      L13_2 = L13_2(L14_2)
      L14_2 = ""
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L7_2 = L8_2
      L8_2 = A0_2._reward
      L8_2 = L8_2.buff_id
      if L8_2 then
        L8_2 = require
        L9_2 = "window.actions.hero_event.choose_buffs_alert"
        L8_2 = L8_2(L9_2)
        L9_2 = L8_2.fill_buff_layout
        L10_2 = L7_2
        L11_2 = A0_2._reward
        L9_2(L10_2, L11_2)
      else
        L9_2 = L7_2
        L8_2 = L7_2.findSkinWidget
        L10_2 = "icon"
        L8_2 = L8_2(L9_2, L10_2)
        L9_2 = application
        L9_2 = L9_2.resources
        L10_2 = L9_2
        L9_2 = L9_2.GetDelayedImage
        L11_2 = "gamedata/art/hero_event/unknown_relic.nxi"
        L9_2 = L9_2(L10_2, L11_2)
        L8_2.image = L9_2
      end
    else
      L8_2 = A0_2._reward
      L8_2 = L8_2.type
      if L8_2 == "tag" then
        L9_2 = L4_2
        L8_2 = L4_2.createWidget
        L10_2 = "Widget"
        L11_2 = "he_cell_tag_62"
        L12_2 = MyGUI
        L12_2 = L12_2.IntCoord
        L13_2 = L5_2
        L14_2 = L6_2
        L15_2 = 62
        L16_2 = 62
        L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
        L13_2 = MyGUI
        L13_2 = L13_2.Align
        L14_2 = "Center"
        L13_2 = L13_2(L14_2)
        L14_2 = ""
        L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
        L7_2 = L8_2
        L8_2 = A0_2._reward
        L8_2 = L8_2.buff_id
        if L8_2 then
          L8_2 = require
          L9_2 = "window.actions.hero_event.choose_tags_alert"
          L8_2 = L8_2(L9_2)
          L9_2 = L8_2.fill_buff_layout
          L10_2 = L7_2
          L11_2 = A0_2._reward
          L9_2(L10_2, L11_2)
        else
          L9_2 = L7_2
          L8_2 = L7_2.findSkinWidget
          L10_2 = "normal_icon"
          L8_2 = L8_2(L9_2, L10_2)
          L9_2 = images
          L9_2 = L9_2.icons
          L9_2 = L9_2.tags
          L9_2 = L9_2.unknow_2_big
          L8_2.image = L9_2
        end
      else
        L8_2 = A0_2._reward
        L8_2 = L8_2.type
        if L8_2 == "health" then
          L9_2 = L4_2
          L8_2 = L4_2.createWidget
          L10_2 = "Widget"
          L11_2 = "he_cell_relic_62"
          L12_2 = MyGUI
          L12_2 = L12_2.IntCoord
          L13_2 = L5_2
          L14_2 = L6_2
          L15_2 = 62
          L16_2 = 62
          L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
          L13_2 = MyGUI
          L13_2 = L13_2.Align
          L14_2 = "Center"
          L13_2 = L13_2(L14_2)
          L14_2 = ""
          L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
          L7_2 = L8_2
          L9_2 = L7_2
          L8_2 = L7_2.findSkinWidget
          L10_2 = "icon"
          L8_2 = L8_2(L9_2, L10_2)
          L10_2 = L7_2
          L9_2 = L7_2.findSkinWidget
          L11_2 = "hero_frame"
          L9_2 = L9_2(L10_2, L11_2)
          L10_2 = A0_2._reward
          L10_2 = L10_2.slot_type
          if L10_2 == "positive" then
            L9_2.colour = "#ffd700"
            L10_2 = application
            L10_2 = L10_2.resources
            L11_2 = L10_2
            L10_2 = L10_2.GetDelayedImage
            L12_2 = "gamedata/art/hero_event/recover_buff_3.nxi"
            L10_2 = L10_2(L11_2, L12_2)
            L8_2.image = L10_2
          else
            L9_2.colour = "#ff2400"
            L10_2 = application
            L10_2 = L10_2.resources
            L11_2 = L10_2
            L10_2 = L10_2.GetDelayedImage
            L12_2 = "gamedata/art/hero_event/debuff_health.nxi"
            L10_2 = L10_2(L11_2, L12_2)
            L8_2.image = L10_2
          end
        else
          L8_2 = A0_2._reward
          L8_2 = L8_2.type
          if L8_2 == "energy" then
            L9_2 = L4_2
            L8_2 = L4_2.createWidget
            L10_2 = "Widget"
            L11_2 = "he_cell_relic_62"
            L12_2 = MyGUI
            L12_2 = L12_2.IntCoord
            L13_2 = L5_2
            L14_2 = L6_2
            L15_2 = 62
            L16_2 = 62
            L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
            L13_2 = MyGUI
            L13_2 = L13_2.Align
            L14_2 = "Center"
            L13_2 = L13_2(L14_2)
            L14_2 = ""
            L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
            L7_2 = L8_2
            L9_2 = L7_2
            L8_2 = L7_2.findSkinWidget
            L10_2 = "icon"
            L8_2 = L8_2(L9_2, L10_2)
            L10_2 = L7_2
            L9_2 = L7_2.findSkinWidget
            L11_2 = "hero_frame"
            L9_2 = L9_2(L10_2, L11_2)
            L10_2 = A0_2._reward
            L10_2 = L10_2.slot_type
            if L10_2 == "positive" then
              L9_2.colour = "#ffd700"
              L10_2 = application
              L10_2 = L10_2.resources
              L11_2 = L10_2
              L10_2 = L10_2.GetDelayedImage
              L12_2 = "gamedata/art/hero_event/recover_buff_2.nxi"
              L10_2 = L10_2(L11_2, L12_2)
              L8_2.image = L10_2
            else
              L9_2.colour = "#ff2400"
              L10_2 = application
              L10_2 = L10_2.resources
              L11_2 = L10_2
              L10_2 = L10_2.GetDelayedImage
              L12_2 = "gamedata/art/hero_event/debuff_energy.nxi"
              L10_2 = L10_2(L11_2, L12_2)
              L8_2.image = L10_2
            end
          else
            L8_2 = A0_2._reward
            L8_2 = L8_2.type
            if L8_2 == "hire" then
              L9_2 = L4_2
              L8_2 = L4_2.createWidget
              L10_2 = "Widget"
              L11_2 = "nx_small_hero_cell_with_level"
              L12_2 = MyGUI
              L12_2 = L12_2.IntCoord
              L13_2 = 5
              L14_2 = 6
              L15_2 = 51
              L16_2 = 49
              L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
              L13_2 = MyGUI
              L13_2 = L13_2.Align
              L14_2 = "Center"
              L13_2 = L13_2(L14_2)
              L14_2 = ""
              L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
              L7_2 = L8_2
              L8_2 = A0_2._reward
              L8_2 = L8_2.mercenary
              if L8_2 then
                L8_2 = L2_1.instance
                L8_2 = L8_2.model
                L8_2 = L8_2.user
                L9_2 = L8_2
                L8_2 = L8_2.get_team_level
                L8_2 = L8_2(L9_2)
                L9_2 = L8_1.get_ideal
                L10_2 = A0_2._reward
                L10_2 = L10_2.mercenary
                L11_2 = L8_2
                L9_2 = L9_2(L10_2, L11_2)
                L10_2 = L9_1.fill_layout
                L11_2 = L7_2
                L12_2 = L9_2
                L13_2 = {}
                L13_2.is_mercenary = true
                L10_2(L11_2, L12_2, L13_2)
                L11_2 = L7_2
                L10_2 = L7_2.setUserString
                L12_2 = "drop_to"
                L13_2 = "team_panel"
                L10_2(L11_2, L12_2, L13_2)
              end
            end
          end
        end
      end
    end
  end
  if L7_2 then
    L8_2 = L3_1.setup_button_click
    L9_2 = L7_2
    
    function L10_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
      L1_3 = L0_1.format
      L2_3 = {}
      L3_3 = TRSTR
      L4_3 = "hero_event.fortune_effect_"
      L5_3 = A0_2._reward
      L5_3 = L5_3.slot_type
      L6_3 = "_"
      L7_3 = A0_2._reward
      L7_3 = L7_3.type
      L8_3 = ".descr"
      L4_3 = L4_3 .. L5_3 .. L6_3 .. L7_3 .. L8_3
      L3_3 = L3_3[L4_3]
      L4_3 = A0_2._reward
      L4_3 = L4_3.buff_def
      L4_3 = L4_3.arg
      L2_3.arg = L4_3
      L2_3[1] = L3_3
      L1_3 = L1_3(L2_3)
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.add_type_description
      L4_3 = L1_3
      L5_3 = A0_2._reward
      L2_3 = L2_3(L3_3, L4_3, L5_3)
      L1_3 = L2_3
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.show_popup
      L4_3 = A0_3
      L5_3 = L1_3
      L2_3(L3_3, L4_3, L5_3)
    end
    
    L8_2(L9_2, L10_2)
  end
end

L10_1.setup_ui = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A2_2.type
  if L3_2 == "relic" then
    L3_2 = A2_2.buff_id
    if L3_2 then
      L3_2 = L2_1.instance
      L4_2 = L3_2.model
      L4_2 = L4_2.hero_event_squad
      L6_2 = L4_2
      L5_2 = L4_2.get_squad_level
      L5_2 = L5_2(L6_2)
      L6_2 = L6_1.get_relic_name
      L7_2 = A2_2.relic_def
      L7_2 = L7_2.id
      L6_2 = L6_2(L7_2)
      L7_2 = L6_1.get_relic_descr
      L8_2 = A2_2.relic_def
      L8_2 = L8_2.id
      L9_2 = {}
      L9_2.level = L5_2
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = A1_2
      L9_2 = "\n"
      L10_2 = L6_2
      L11_2 = "\n"
      L12_2 = L7_2
      A1_2 = L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2
  end
  else
    L3_2 = A2_2.type
    if L3_2 == "tag" then
      L3_2 = A2_2.tag
      if L3_2 then
        L3_2 = L7_1.hero_event_battle_tags
        L3_2 = L3_2.by_id
        L4_2 = A2_2.buff_def
        L4_2 = L4_2.id
        L3_2 = L3_2[L4_2]
        L4_2 = L0_1.format
        L5_2 = {}
        L6_2 = TRSTR
        L6_2 = L6_2["hero_event.tags_buff.descr"]
        L7_2 = L6_1.colors
        L7_2 = L7_2.attrib
        L8_2 = L6_1.get_tag_name
        L9_2 = A2_2.tag
        L8_2 = L8_2(L9_2)
        L9_2 = "#ffffff"
        L7_2 = L7_2 .. L8_2 .. L9_2
        L5_2.tag = L7_2
        L7_2 = L6_1.colors
        L7_2 = L7_2.attrib
        L8_2 = L3_2.add_hp
        L9_2 = "#ffffff"
        L7_2 = L7_2 .. L8_2 .. L9_2
        L5_2.hp_proc = L7_2
        L7_2 = L6_1.colors
        L7_2 = L7_2.attrib
        L8_2 = L3_2.add_dmg
        L9_2 = "#ffffff"
        L7_2 = L7_2 .. L8_2 .. L9_2
        L5_2.mp_proc = L7_2
        L5_2[1] = L6_2
        L4_2 = L4_2(L5_2)
        L5_2 = A1_2
        L6_2 = "\n"
        L7_2 = L4_2
        A1_2 = L5_2 .. L6_2 .. L7_2
    end
    else
      L3_2 = A2_2.type
      if L3_2 == "hire" then
        L3_2 = A2_2.mercenary
        if L3_2 then
          L3_2 = L6_1.get_hero_name
          L4_2 = A2_2.mercenary
          L3_2 = L3_2(L4_2)
          L4_2 = A1_2
          L5_2 = "\n"
          L6_2 = L3_2
          A1_2 = L4_2 .. L5_2 .. L6_2
        end
      end
    end
  end
  return A1_2
end

L10_1.add_type_description = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L10_1.on_OK_MouseButtonClick = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
  if not L3_2 then
    L3_2 = L4_1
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
    A0_2.notification_popup = L3_2
  end
  L3_2 = A0_2.notification_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L10_1.show_popup = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.drop_reward
  L1_2(L2_2)
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1.on_close = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._reward
  L1_2 = L1_2.slot_type
  if L1_2 == "positive" then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "reward_container"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L3_1.drop_rewards
    L3_2 = L1_2
    L4_2 = A0_2.drop
    L2_2(L3_2, L4_2)
  end
end

L10_1.drop_reward = L11_1
return L10_1
