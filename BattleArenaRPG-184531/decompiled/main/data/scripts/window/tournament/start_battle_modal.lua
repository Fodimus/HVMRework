local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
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
L5_1 = "ui.player_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.busy_indicator"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.unit_utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.battle.battle"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.units_controller"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.defs"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.context"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L2_1
L11_1 = L11_1(L12_1)
L11_1.name = "tournament.battle_start"
L11_1.parent_visible = true

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = L11_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L4_2(L5_2)
  A0_2.window = A3_2
  L4_2 = assert
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  A0_2.data = L4_2
  L4_2 = assert
  L5_2 = A2_2
  L4_2 = L4_2(L5_2)
  A0_2.list = L4_2
  L4_2 = L0_1.indexof
  L5_2 = A2_2
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.index = L4_2
  A0_2.layout = "ui/tournament/enemy_window.layout"
  A0_2._time = 0
end

L11_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = TRSTR
  L2_2 = L2_2["tournament.opponent.place"]
  L3_2 = " "
  L4_2 = A0_2.index
  L5_2 = "/"
  L6_2 = A0_2.list
  L6_2 = #L6_2
  L2_2 = L2_2 .. L3_2 .. L4_2 .. L5_2 .. L6_2
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "user_widget"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L4_1.fill_player_cell
  L3_2 = L1_2
  L4_2 = A0_2.data
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero_name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.data
  L3_2 = L3_2.name
  L2_2.caption = L3_2
  L2_2 = L4_1.setup_guild_name
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "guild_name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.data
  L4_2 = L4_2.squad_name
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.data
  L2_2 = L2_2.heroes
  if not L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "fight"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.enabled = false
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "units_panel_content"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = false
    A0_2._need_update_heroes = true
    L2_2 = A0_2.busy
    L3_2 = L2_2
    L2_2 = L2_2.show
    L2_2(L3_2)
    L2_2 = L10_1.instance
    L2_2 = L2_2.tournament
    L3_2 = L2_2
    L2_2 = L2_2.load_user_heroes
    L4_2 = A0_2.data
    L2_2(L3_2, L4_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.fill_heroes
    L2_2(L3_2)
  end
end

L11_1.fill = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L11_1.baseclass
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
  L1_2 = L5_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "busy"
  L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  A0_2.busy = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_tags_info
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_reward_panel
  L1_2(L2_2)
end

L11_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = L10_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.tournament
  L2_2 = L2_2.get_tags_info
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "tags_info"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "tag_positive"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "tag_negative"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L2_2.positive_tag
  L7_2 = L2_2.negative_tag
  L8_2 = images
  L8_2 = L8_2.icons
  L8_2 = L8_2.tags
  L8_2 = L8_2[L6_2]
  L4_2.image = L8_2
  L8_2 = images
  L8_2 = L8_2.icons
  L8_2 = L8_2.tags
  L8_2 = L8_2[L7_2]
  L5_2.image = L8_2
  L9_2 = L4_2
  L8_2 = L4_2.eventMouseButtonClick
  
  function L10_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.show_info_tags_popup
    L3_3 = A0_3
    L4_3 = L6_2
    L5_3 = "paragon.up_tags.descr"
    L6_3 = L2_2.positive_mod
    L1_3(L2_3, L3_3, L4_3, L5_3, L6_3)
  end
  
  L8_2(L9_2, L10_2)
  L9_2 = L5_2
  L8_2 = L5_2.eventMouseButtonClick
  
  function L10_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.show_info_tags_popup
    L3_3 = A0_3
    L4_3 = L7_2
    L5_3 = "paragon.down_tags.descr"
    L6_3 = L2_2.negative_mod
    L1_3(L2_3, L3_3, L4_3, L5_3, L6_3)
  end
  
  L8_2(L9_2, L10_2)
  L9_2 = L3_2
  L8_2 = L3_2.findWidget
  L10_2 = "tag_negative_descr"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L3_2
  L9_2 = L3_2.findWidget
  L11_2 = "tag_positive_descr"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L0_1.format
  L11_2 = {}
  L12_2 = TRSTR
  L12_2 = L12_2["paragon.down_tags.short_descr"]
  L13_2 = L2_2.negative_mod
  L11_2.value = L13_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L8_2.caption = L10_2
  L10_2 = L0_1.format
  L11_2 = {}
  L12_2 = TRSTR
  L12_2 = L12_2["paragon.up_tags.short_descr"]
  L13_2 = L2_2.positive_mod
  L11_2.value = L13_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L9_2.caption = L10_2
  L11_2 = L3_2
  L10_2 = L3_2.findWidget
  L12_2 = "pos_tag"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L3_2
  L11_2 = L3_2.findWidget
  L13_2 = "neg_tag"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L10_2.width
  L13_2 = L11_2.width
  L12_2 = L12_2 + L13_2
  L13_2 = L3_2.width
  L14_2 = L13_2 - L12_2
  L15_2 = math
  L15_2 = L15_2.ceil
  L16_2 = L14_2 / 4
  L15_2 = L15_2(L16_2)
  L16_2 = L15_2
  L17_2 = MyGUI
  L17_2 = L17_2.IntPoint
  L18_2 = L16_2
  L19_2 = L10_2.top
  L17_2 = L17_2(L18_2, L19_2)
  L10_2.position = L17_2
  L17_2 = L10_2.width
  L17_2 = L16_2 + L17_2
  L16_2 = L17_2 + L15_2
  L17_2 = MyGUI
  L17_2 = L17_2.IntPoint
  L18_2 = L16_2
  L19_2 = L11_2.top
  L17_2 = L17_2(L18_2, L19_2)
  L11_2.position = L17_2
end

L11_1.fill_tags_info = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2)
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
  L6_2 = A0_2.show_baloon_popup
  L8_2 = A1_2
  L9_2 = L5_2
  L6_2(L7_2, L8_2, L9_2)
end

L11_1.show_info_tags_popup = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.item_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L11_1.show_baloon_popup = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = L8_1.fill_layout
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
    L5_2 = L10_1.instance
    L6_2 = L5_2.model
    L6_2 = L6_2.tournament
    L6_2 = L6_2.get_tags_info
    L8_2 = L5_2
    L7_2 = L5_2.server_time
    L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L7_2(L8_2)
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    L4_2.visible = false
    L7_2 = L9_1.units
    L7_2 = L7_2.by_id
    L8_2 = A2_2.id
    L7_2 = L7_2[L8_2]
    L8_2 = ipairs
    L9_2 = L7_2.tags
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L6_2.positive_tag
      if L12_2 == L13_2 then
        L4_2.visible = true
        L13_2 = images
        L13_2 = L13_2.icons
        L13_2 = L13_2.arrow_up_new
        L4_2.image = L13_2
        L13_2 = L0_1.iif
        L14_2 = A2_2.is_dead
        L15_2 = "#808080"
        L16_2 = "#ffffff"
        L13_2 = L13_2(L14_2, L15_2, L16_2)
        L4_2.colour = L13_2
      else
        L13_2 = L6_2.negative_tag
        if L12_2 == L13_2 then
          L4_2.visible = true
          L13_2 = images
          L13_2 = L13_2.icons
          L13_2 = L13_2.arrow_down
          L4_2.image = L13_2
          L13_2 = L0_1.iif
          L14_2 = A2_2.is_dead
          L15_2 = "#808080"
          L16_2 = "#ffffff"
          L13_2 = L13_2(L14_2, L15_2, L16_2)
          L4_2.colour = L13_2
        end
      end
    end
  end
end

L11_1.setup_hero = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "fight"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.enabled = true
  L1_2 = A0_2.busy
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "units_panel_content"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_container"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.destroyAllChilds
  L2_2(L3_2)
  L2_2 = L6_1.get_team_power
  L3_2 = A0_2.data
  L3_2 = L3_2.heroes
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "units_panel_content"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "power"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L4_2 = {}
  L5_2 = L0_1.copy
  L6_2 = A0_2.data
  L6_2 = L6_2.heroes
  L5_2 = L5_2(L6_2)
  L6_2 = L7_1.sort_hero_list
  L7_2 = L5_2
  L6_2(L7_2)
  L6_2 = L8_1.setup_units_panel
  L7_2 = {}
  L7_2.container = L1_2
  L7_2.units = L5_2
  L7_2.space = 0
  L7_2.hero_layout = "ui/hero_cell/small_w_arrow.layout"
  L7_2.pet_layout = "ui/pets/small.layout"
  L8_2 = {}
  L8_2.mirror = false
  L7_2.flags = L8_2
  
  function L8_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.setup_hero
    L5_3 = A0_3
    L6_3 = A1_3
    L7_3 = A2_3
    L3_3(L4_3, L5_3, L6_3, L7_3)
    L3_3 = table
    L3_3 = L3_3.insert
    L4_3 = L4_2
    L5_3 = A0_3
    L3_3(L4_3, L5_3)
  end
  
  L7_2.setup_item = L8_2
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.update_state
  L6_2(L7_2)
  A0_2._time = 0
  return L4_2
end

L11_1.fill_heroes = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._need_update_heroes
  if L2_2 then
    L2_2 = A0_2.data
    L2_2 = L2_2.heroes
    if L2_2 then
      A0_2._need_update_heroes = false
      L3_2 = A0_2
      L2_2 = A0_2.fill_heroes
      L2_2(L3_2)
    else
      L2_2 = L10_1.instance
      L2_2 = L2_2.tournament
      L3_2 = L2_2
      L2_2 = L2_2.get_player
      L4_2 = A0_2.data
      L4_2 = L4_2.uid
      L2_2 = L2_2(L3_2, L4_2)
      if L2_2 then
        A0_2.data = L2_2
      end
    end
  end
  L2_2 = A0_2._time
  L2_2 = L2_2 - A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if L2_2 < 0 then
    L2_2 = A0_2._time
    L2_2 = L2_2 + 1
    A0_2._time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_state
    L2_2(L3_2)
  end
end

L11_1.update = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  A0_2.accepted = false
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L11_1.on_window_close_pressed = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2.check_can_attack
  L1_2, L2_2 = L1_2(L2_2)
  if L1_2 then
    L3_2 = L10_1.instance
    L3_2 = L3_2.tournament
    L4_2 = L3_2
    L3_2 = L3_2.can_attack
    L3_2, L4_2 = L3_2(L4_2)
    if L3_2 then
      A0_2.accepted = true
      L6_2 = A0_2
      L5_2 = A0_2.close
      L7_2 = {}
      L7_2.mute = true
      L5_2(L6_2, L7_2)
    else
      L5_2 = A0_2.reason_popup
      L6_2 = L5_2
      L5_2 = L5_2.show_on_widget
      L7_2 = A0_2.root
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "fight"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = TRSTR
      L9_2 = "tournament.cannot_attack."
      L10_2 = tostring
      L11_2 = L4_2
      L10_2 = L10_2(L11_2)
      L9_2 = L9_2 .. L10_2
      L8_2 = L8_2[L9_2]
      L5_2(L6_2, L7_2, L8_2)
    end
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
    L7_2 = "tournament.cannot_attack."
    L8_2 = tostring
    L9_2 = L2_2
    L8_2 = L8_2(L9_2)
    L7_2 = L7_2 .. L8_2
    L6_2 = L6_2[L7_2]
    L3_2(L4_2, L5_2, L6_2)
  end
end

L11_1.on_fight_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_baloon_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["tournament.start_battle.tournament_points_descr"]
  L2_2(L3_2, L4_2, L5_2)
end

L11_1.on_reward_widget_MouseButtonClick = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2.index
  L1_2 = L1_2 - 1
  A0_2.index = L1_2
  L1_2 = A0_2.index
  if L1_2 < 1 then
    L1_2 = A0_2.list
    L1_2 = #L1_2
    A0_2.index = L1_2
  end
  L1_2 = A0_2.list
  L2_2 = A0_2.index
  L1_2 = L1_2[L2_2]
  A0_2.data = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_reward_panel
  L1_2(L2_2)
end

L11_1.on_window_prev_pressed = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2.index
  L1_2 = L1_2 + 1
  A0_2.index = L1_2
  L1_2 = A0_2.index
  L2_2 = A0_2.list
  L2_2 = #L2_2
  if L1_2 > L2_2 then
    A0_2.index = 1
  end
  L1_2 = A0_2.list
  L2_2 = A0_2.index
  L1_2 = L1_2[L2_2]
  A0_2.data = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_reward_panel
  L1_2(L2_2)
end

L11_1.on_window_next_pressed = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "fight"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L10_1.instance
  L2_2 = L2_2.tournament
  L3_2 = L2_2
  L2_2 = L2_2.can_attack
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.check_can_attack
    L2_2 = L2_2(L3_2)
  end
  L1_2.stateSelected = L2_2
end

L11_1.update_state = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L10_1.instance
  L2_2 = A0_2.data
  L2_2 = L2_2.uid
  L3_2 = L1_2.user_id
  L2_2 = L2_2 == L3_2
  if L2_2 then
    L3_2 = false
    L4_2 = "is_me"
    return L3_2, L4_2
  end
  L3_2 = L1_2.tournament
  L4_2 = L3_2
  L3_2 = L3_2.get_player_status
  L5_2 = A0_2.data
  L5_2 = L5_2.uid
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 == "none" then
    L4_2 = true
    return L4_2
  end
  L4_2 = false
  L5_2 = "user_already_attacked"
  return L4_2, L5_2
end

L11_1.check_can_attack = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "reward_label"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L10_1.instance
  L3_2 = L2_2.tournament
  L5_2 = L3_2
  L4_2 = L3_2.get_model
  L4_2 = L4_2(L5_2)
  L6_2 = L3_2
  L5_2 = L3_2.compare_place
  L7_2 = A0_2.data
  L7_2 = L7_2.place
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L4_2
  L6_2 = L4_2.get_win_avard
  L8_2 = L5_2
  L10_2 = L3_2
  L9_2 = L3_2.calc_league
  L9_2, L10_2 = L9_2(L10_2)
  L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L10_2 = L10_2["tournament.start_battle.reward_text"]
  L9_2.min_count = L6_2
  L9_2.max_count = L7_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L1_2.caption = L8_2
end

L11_1.fill_reward_panel = L12_1
return L11_1
