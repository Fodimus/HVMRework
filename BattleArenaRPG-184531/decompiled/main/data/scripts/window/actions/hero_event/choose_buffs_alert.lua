local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.actions.hero_event.choose_battle_buffs_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.item_cell"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L6_1.name = "he_choose_buffs_wnd"

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2._battle_buff_type = "battle"
  A0_2.layout = "ui/actions/hero_event/choose_buffs_window.layout"
  A0_2._drop_sync = nil
end

L6_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.setup_window
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L1_2 = L1_2.caption
  L2_2 = A0_2.root
  L3_2 = "#ffe21d"
  L4_2 = L1_2
  L3_2 = L3_2 .. L4_2
  L2_2.caption = L3_2
end

L6_1.setup_window = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.hero_event
  L3_2 = L2_2
  L2_2 = L2_2.get_buffs_for_choose
  L2_2, L3_2 = L2_2(L3_2)
  return L2_2
end

L6_1.fill_battle_buffs = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.hero_event_battle_buffs
  L4_2 = L2_2
  L3_2 = L2_2.create_buffs_for_choose
  L3_2 = L3_2(L4_2)
  A0_2.battle_buffs_info = L3_2
  L3_2 = L1_2.model
  L3_2 = L3_2.hero_event_squad
  L5_2 = L3_2
  L4_2 = L3_2.get_squad_level
  L4_2 = L4_2(L5_2)
  A0_2.team_level = L4_2
end

L6_1.fill_data = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "cell"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L4_2 = L6_1.fill_buff_layout
  L5_2 = L3_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "name"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "description"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_1.get_relic_name
  L7_2 = A2_2.relic_def
  L7_2 = L7_2.id
  L6_2 = L6_2(L7_2)
  L4_2.caption = L6_2
  L6_2 = L4_1.get_relic_descr
  L7_2 = A2_2.relic_def
  L7_2 = L7_2.id
  L8_2 = {}
  L9_2 = A0_2.team_level
  L8_2.level = L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.caption = L6_2
  L6_2 = L6_1.baseclass
  L6_2 = L6_2.fill_buff
  L7_2 = A0_2
  L8_2 = A1_2
  L9_2 = A2_2
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "choose"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.findWidget
  L9_2 = "arrow"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L3_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.hero_event_battle_buffs
  L9_2 = A2_2.buff_id
  L8_2 = L8_2[L9_2]
  L10_2 = L8_2
  L9_2 = L8_2.exist
  L9_2 = L9_2(L10_2)
  if L9_2 then
    L9_2 = TRSTR
    L9_2 = L9_2["hero_event.upgrade_buff.bnt"]
    L6_2.caption = L9_2
    L7_2.visible = true
  else
    L9_2 = TRSTR
    L9_2 = L9_2["hero_event.choose_buff.bnt"]
    L6_2.caption = L9_2
    L7_2.visible = false
  end
  L9_2 = L7_2.object
  if not L9_2 then
    L9_2 = Sandbox
    L9_2 = L9_2.Container
    L9_2 = L9_2()
    L10_2 = images
    L10_2 = L10_2.icons
    L10_2 = L10_2.arrow_up_new
    L11_2 = Sandbox
    L11_2 = L11_2.Sprite
    L11_2 = L11_2()
    L11_2.Image = L10_2
    L12_2 = {}
    L13_2 = 0
    L14_2 = 0
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L11_2.Pos = L12_2
    L13_2 = L9_2
    L12_2 = L9_2.AddObject
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
    L7_2.object = L9_2
  end
end

L6_1.fill_buff = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.hero_event_choose_buff
  L3_2 = {}
  L4_2 = A0_2._battle_buff_type
  L3_2.type = L4_2
  L4_2 = A1_2.buff_id
  L3_2.buff_id = L4_2
  return L2_2(L3_2)
end

L6_1.create_choose_cmd = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = A1_2.relic_def
  if not L3_2 then
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.findSkinWidget
  L6_2 = "icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_1.get_relic_icon
  L6_2 = L3_2.skill
  L6_2 = L6_2.icon
  L5_2 = L5_2(L6_2)
  L4_2.image = L5_2
  L6_2 = L4_2
  L5_2 = L4_2.findSkinWidget
  L7_2 = "hero_frame"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_1.quality_to_color
  L7_2 = L3_2.quality
  L6_2 = L6_2(L7_2)
  L5_2.colour = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.findSkinWidget
  L8_2 = "item_stars"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L3_2.stars
  if not L7_2 then
    L7_2 = 0
  end
  if 0 < L7_2 then
    L6_2.visible = true
    L9_2 = L6_2
    L8_2 = L6_2.findWidget
    L10_2 = "star_1"
    L8_2 = L8_2(L9_2, L10_2)
    if not L8_2 then
      L9_2 = L5_1.make_stars
      L10_2 = A0_2
      L9_2(L10_2)
      L10_2 = L6_2
      L9_2 = L6_2.findWidget
      L11_2 = "star_1"
      L9_2 = L9_2(L10_2, L11_2)
      L8_2 = L9_2
    end
    L9_2 = math
    L9_2 = L9_2.floor
    L10_2 = L6_2.width
    L11_2 = L8_2.width
    L10_2 = L10_2 - L11_2
    L10_2 = L10_2 / 4
    L9_2 = L9_2(L10_2)
    L10_2 = math
    L10_2 = L10_2.floor
    L11_2 = L6_2.width
    L12_2 = L8_2.width
    L13_2 = L7_2 - 1
    L13_2 = L13_2 * L9_2
    L12_2 = L12_2 + L13_2
    L11_2 = L11_2 - L12_2
    L11_2 = L11_2 / 2
    L10_2 = L10_2(L11_2)
    L11_2 = 1
    L12_2 = L7_2
    L13_2 = 1
    for L14_2 = L11_2, L12_2, L13_2 do
      L16_2 = L6_2
      L15_2 = L6_2.findWidget
      L17_2 = "star_"
      L18_2 = L14_2
      L17_2 = L17_2 .. L18_2
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = L15_2.position
      L16_2.left = L10_2
      L15_2.position = L16_2
      L15_2.visible = true
      L15_2.enabled = true
      L10_2 = L10_2 + L9_2
    end
    L11_2 = L7_2 + 1
    L12_2 = 5
    L13_2 = 1
    for L14_2 = L11_2, L12_2, L13_2 do
      L16_2 = L6_2
      L15_2 = L6_2.findWidget
      L17_2 = "star_"
      L18_2 = L14_2
      L17_2 = L17_2 .. L18_2
      L15_2 = L15_2(L16_2, L17_2)
      L15_2.visible = false
    end
  else
    L6_2.visible = false
  end
  if A2_2 then
    L4_2.colour = "#969696"
    L6_2.enabled = false
  end
  L9_2 = A0_2
  L8_2 = A0_2.setUserString
  L10_2 = "drop_to"
  L11_2 = "he_items"
  L8_2(L9_2, L10_2, L11_2)
end

L6_1.fill_buff_layout = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = require
  L3_2 = "window.actions.hero_event.inventory_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L4_2 = "buffs"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.show
  L3_2(L4_2)
end

L6_1.on_inventory_MouseButtonClick = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L3_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.hero_event_enemy_map
  L6_2 = L4_2
  L5_2 = L4_2.find_last_win_point
  L5_2 = L5_2(L6_2)
  L6_2 = L4_2[L5_2]
  L7_2 = L6_2
  L6_2 = L6_2.dump
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L9_2 = L4_2
  L8_2 = L4_2.get_current_level
  L8_2 = L8_2(L9_2)
  L7_2.k1 = L8_2
  L7_2.mechanics = "hero_event"
  L7_2.type = "relic"
  L8_2 = A2_2.buff_id
  L7_2.sub_type = L8_2
  L8_2 = L6_2.type
  L7_2.k2 = L8_2
  L8_2 = L6_2.def
  L8_2 = L8_2.line
  L7_2.k3 = L8_2
  L8_2 = application
  L8_2 = L8_2.stat
  L9_2 = L8_2
  L8_2 = L8_2.send_event
  L10_2 = "buff_choice"
  L11_2 = L7_2
  L8_2(L9_2, L10_2, L11_2)
end

L6_1.send_stat_mechanics = L7_1
return L6_1
