local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.notification_popup"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.battle"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.units_controller"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.paragon"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.context"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.rewards_fill"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.modifiers"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.item_cell"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L2_1
L13_1 = L13_1(L14_1)
L13_1.name = "paragon.battle_start"
L13_1.parent_visible = true

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/paragon/enemy_window.layout"
  A0_2.opponent_model = A1_2
  L2_2 = L6_1.paragon_opponent_type
  L2_2 = L2_2._tostring
  L3_2 = A0_2.opponent_model
  L3_2 = L3_2.opponent_type
  L2_2 = L2_2[L3_2]
  A0_2.type = L2_2
  L2_2 = L8_1.get_opponent
  L3_2 = L9_1.instance
  L4_2 = A0_2.opponent_model
  L4_2 = L4_2.opponent_uid
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  A0_2.opponent = L3_2
  A0_2._timer = 0
end

L13_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L3_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/baloon_title.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.item_popup = L1_2
  L1_2 = L3_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.reason_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_info
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_heroes
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_reward_panel
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_btn
  L1_2(L2_2)
end

L13_1.on_show = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = A0_2.root
  L2_2 = TRSTR
  L3_2 = "paragon.opponent_"
  L4_2 = A0_2.type
  L5_2 = ".caption"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L2_2 = L2_2[L3_2]
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "tags_info"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "battle_tags_descr"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "tag_positive"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "tag_negative"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.opponent
  L5_2 = L5_2.positive_mod
  L6_2 = A0_2.opponent
  L6_2 = L6_2.negative_mod
  L7_2 = images
  L7_2 = L7_2.icons
  L7_2 = L7_2.tags
  L7_2 = L7_2[L5_2]
  L3_2.image = L7_2
  L7_2 = images
  L7_2 = L7_2.icons
  L7_2 = L7_2.tags
  L7_2 = L7_2[L6_2]
  L4_2.image = L7_2
  L8_2 = L3_2
  L7_2 = L3_2.eventMouseButtonClick
  
  function L9_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.show_info_tags_popup
    L3_3 = A0_3
    L4_3 = L5_2
    L5_3 = "paragon.up_tags.descr"
    L6_3 = "tag_positive_mod"
    L1_3(L2_3, L3_3, L4_3, L5_3, L6_3)
  end
  
  L7_2(L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.eventMouseButtonClick
  
  function L9_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.show_info_tags_popup
    L3_3 = A0_3
    L4_3 = L6_2
    L5_3 = "paragon.down_tags.descr"
    L6_3 = "tag_negative_mod"
    L1_3(L2_3, L3_3, L4_3, L5_3, L6_3)
  end
  
  L7_2(L8_2, L9_2)
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "tag_negative_descr"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L1_2
  L8_2 = L1_2.findWidget
  L10_2 = "tag_positive_descr"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2["paragon.down_tags.short_descr"]
  L12_2 = L5_1.paragon_settings
  L12_2 = L12_2.tag_negative_mod
  L10_2.value = L12_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L7_2.caption = L9_2
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2["paragon.up_tags.short_descr"]
  L12_2 = L5_1.paragon_settings
  L12_2 = L12_2.tag_positive_mod
  L10_2.value = L12_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L8_2.caption = L9_2
  L10_2 = L1_2
  L9_2 = L1_2.findWidget
  L11_2 = "pos_tag"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L1_2
  L10_2 = L1_2.findWidget
  L12_2 = "neg_tag"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L9_2.width
  L12_2 = L10_2.width
  L11_2 = L11_2 + L12_2
  L12_2 = L2_2.textSize
  L12_2 = L12_2.width
  L13_2 = L1_2.width
  L14_2 = L11_2 + L12_2
  L15_2 = L13_2 - L14_2
  if L15_2 < 0 then
    L12_2 = L12_2 + L15_2
    L15_2 = 0
  end
  L16_2 = math
  L16_2 = L16_2.ceil
  L17_2 = L15_2 / 4
  L16_2 = L16_2(L17_2)
  L17_2 = L16_2
  L18_2 = MyGUI
  L18_2 = L18_2.IntSize
  L19_2 = L12_2
  L20_2 = L2_2.height
  L18_2 = L18_2(L19_2, L20_2)
  L2_2.size = L18_2
  L18_2 = MyGUI
  L18_2 = L18_2.IntPoint
  L19_2 = L17_2
  L20_2 = L2_2.top
  L18_2 = L18_2(L19_2, L20_2)
  L2_2.position = L18_2
  L18_2 = L2_2.width
  L18_2 = L17_2 + L18_2
  L17_2 = L18_2 + L16_2
  L18_2 = MyGUI
  L18_2 = L18_2.IntPoint
  L19_2 = L17_2
  L20_2 = L9_2.top
  L18_2 = L18_2(L19_2, L20_2)
  L9_2.position = L18_2
  L18_2 = L9_2.width
  L18_2 = L17_2 + L18_2
  L17_2 = L18_2 + L16_2
  L18_2 = MyGUI
  L18_2 = L18_2.IntPoint
  L19_2 = L17_2
  L20_2 = L10_2.top
  L18_2 = L18_2(L19_2, L20_2)
  L10_2.position = L18_2
end

L13_1.fill_info = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2)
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
  L8_2 = L5_1.paragon_settings
  L8_2 = L8_2[A4_2]
  L6_2.value = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.show_baloon_popup
  L8_2 = A1_2
  L9_2 = L5_2
  L6_2(L7_2, L8_2, L9_2)
end

L13_1.show_info_tags_popup = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.item_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L13_1.show_baloon_popup = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = L7_1.fill_layout_w_track
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.show_baloon_popup
    L4_3 = A0_3
    L5_3 = L1_1.get_unit_name
    L6_3 = A1_3.id
    L5_3, L6_3 = L5_3(L6_3)
    L2_3(L3_3, L4_3, L5_3, L6_3)
  end
  
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "arrow"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2.visible = false
    L5_2 = L5_1.units
    L5_2 = L5_2.by_id
    L6_2 = A2_2.id
    L5_2 = L5_2[L6_2]
    L6_2 = ipairs
    L7_2 = L5_2.tags
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = A0_2.opponent
      L11_2 = L11_2.positive_mod
      if L10_2 == L11_2 then
        L4_2.visible = true
        L11_2 = images
        L11_2 = L11_2.icons
        L11_2 = L11_2.arrow_up_new
        L4_2.image = L11_2
        L11_2 = L0_1.iif
        L12_2 = A2_2.is_dead
        L13_2 = "#808080"
        L14_2 = "#ffffff"
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L4_2.colour = L11_2
      else
        L11_2 = A0_2.opponent
        L11_2 = L11_2.negative_mod
        if L10_2 == L11_2 then
          L4_2.visible = true
          L11_2 = images
          L11_2 = L11_2.icons
          L11_2 = L11_2.arrow_down
          L4_2.image = L11_2
          L11_2 = L0_1.iif
          L12_2 = A2_2.is_dead
          L13_2 = "#808080"
          L14_2 = "#ffffff"
          L11_2 = L11_2(L12_2, L13_2, L14_2)
          L4_2.colour = L11_2
        end
      end
    end
  end
end

L13_1.setup_hero = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_container"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.destroyAllChilds
  L2_2(L3_2)
  L2_2 = L0_1.copy
  L3_2 = A0_2.opponent
  L3_2 = L3_2.enemies
  L2_2 = L2_2(L3_2)
  L3_2 = L4_1.sort_hero_list
  L4_2 = L2_2
  L3_2(L4_2)
  L3_2 = L7_1.setup_units_panel
  L4_2 = {}
  L4_2.container = L1_2
  L4_2.units = L2_2
  L4_2.space = 0
  L4_2.hero_layout = "ui/paragon/hero_cell_battle_start.layout"
  L4_2.pet_layout = "ui/spaceport/pet_cell_battle_start.layout"
  L5_2 = {}
  L5_2.mirror = true
  L4_2.flags = L5_2
  
  function L5_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.setup_hero
    L5_3 = A0_3
    L6_3 = A1_3
    L7_3 = A2_3
    L3_3(L4_3, L5_3, L6_3, L7_3)
  end
  
  L4_2.setup_item = L5_2
  L3_2(L4_2)
end

L13_1.fill_heroes = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  A0_2.accepted = nil
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L13_1.on_window_close_pressed = L14_1

function L14_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L1_2 = A0_2.check_can_attack
  L1_2, L2_2 = L1_2(L2_2)
  if L1_2 then
    A0_2.accepted = true
    L4_2 = A0_2
    L3_2 = A0_2.close
    L5_2 = {}
    L5_2.mute = true
    L3_2(L4_2, L5_2)
  else
    L3_2 = A0_2.reason_popup
    L4_2 = L3_2
    L3_2 = L3_2.show_on_widget
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "fight"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = TRSTR
    L7_2 = "paragon.cannot_attack."
    L8_2 = tostring
    L9_2 = L2_2
    L8_2 = L8_2(L9_2)
    L7_2 = L7_2 .. L8_2
    L6_2 = L6_2[L7_2]
    L3_2(L4_2, L5_2, L6_2)
  end
end

L13_1.on_fight_MouseButtonClick = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "offers_shop"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "fight"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.check_can_attack
  L3_2, L4_2 = L3_2(L4_2)
  L2_2.stateSelected = L3_2
  if L4_2 == "opponent_type_rare" then
    L1_2.visible = true
  end
end

L13_1.update_btn = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L9_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.paragon
  L4_2 = L2_2
  L3_2 = L2_2.can_attack_opponent
  L5_2 = L1_2
  L6_2 = A0_2.opponent_model
  L6_2 = L6_2.opponent_uid
  L8_2 = L1_2
  L7_2 = L1_2.server_time
  L7_2, L8_2 = L7_2(L8_2)
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

L13_1.check_can_attack = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "rewards_container"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.destroyAllChilds
  L2_2(L3_2)
  L2_2 = L9_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.paragon
  L4_2 = L2_2
  L3_2 = L2_2.get_opponent_rewards
  L5_2 = A0_2.opponent_model
  L5_2 = L5_2.opponent_uid
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L9_1.instance
  L6_2 = L4_2
  L5_2 = L4_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = L11_1.has_modifier
  L7_2 = L4_2
  L8_2 = "paragon_mana_drop"
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = 0
  L8_2 = 4
  L9_2 = {}
  L10_2 = #L3_2
  L11_2 = L1_2.size
  L11_2 = L11_2.width
  L10_2 = L10_2 * L11_2
  L10_2 = L10_2 + L8_2
  L11_2 = L1_2.size
  L11_2 = L11_2.height
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L1_2.size = L9_2
  L9_2 = ipairs
  L10_2 = L3_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L10_1.fill_medium_reward
    L15_2 = L1_2
    L16_2 = L13_2
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = {}
    L16_2 = L7_2
    L17_2 = 0
    L15_2[1] = L16_2
    L15_2[2] = L17_2
    L14_2.position = L15_2
    L14_2.inheritsPick = false
    L15_2 = L14_2.size
    L15_2 = L15_2.width
    L15_2 = L7_2 + L15_2
    L7_2 = L15_2 + L8_2
    if L6_2 then
      L16_2 = L14_2
      L15_2 = L14_2.findSkinWidget
      L17_2 = "x_value"
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = "#00ff00"
      L17_2 = "x"
      L18_2 = L13_2.amount
      L16_2 = L16_2 .. L17_2 .. L18_2
      L15_2.caption = L16_2
    end
    L15_2 = L6_1.reward_type
    L15_2 = L15_2._tostring
    L16_2 = L13_2.type
    L15_2 = L15_2[L16_2]
    L17_2 = L14_2
    L16_2 = L14_2.eventMouseButtonPressed
    
    function L18_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = A0_2.item_popup
      L2_3 = L1_3
      L1_3 = L1_3.show_on_widget
      L3_3 = A0_3
      L4_3 = TRSTR
      L5_3 = L15_2
      L4_3 = L4_3[L5_3]
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L16_2(L17_2, L18_2)
  end
end

L13_1.fill_reward_panel = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.item_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2.reason_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L13_1.on_close = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._timer
  L2_2 = L2_2 + A1_2
  A0_2._timer = L2_2
  L2_2 = A0_2._timer
  if 1 <= L2_2 then
    L2_2 = A0_2._timer
    L2_2 = L2_2 - 1
    A0_2._timer = L2_2
    L2_2 = A0_2.type
    L3_2 = L6_1.paragon_opponent_type
    L3_2 = L3_2._tostring
    L4_2 = L6_1.paragon_opponent_type
    L4_2 = L4_2.rare
    L3_2 = L3_2[L4_2]
    if L2_2 == L3_2 then
      L3_2 = A0_2
      L2_2 = A0_2.update_btn
      L2_2(L3_2)
    end
  end
end

L13_1.update = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = require
  L2_2 = "window.offers_shop.offers_shop_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = "cards_pack"
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_btn
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.fill_reward_panel
    L0_3(L1_3)
  end
  
  L2_2(L3_2, L4_2)
end

L13_1.on_offers_shop_MouseButtonClick = L14_1
return L13_1
