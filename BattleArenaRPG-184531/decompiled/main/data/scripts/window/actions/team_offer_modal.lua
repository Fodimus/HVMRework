local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.animation"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.item_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.iap"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.vip.vip_shop_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.commands"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.constants"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.season_battle.reward_popup"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "utils.time"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "utils.unit_utils"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.rewards_fill"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "ui.notification_popup"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "model.hero"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "client.units_controller"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "ui.scene_manager"
L20_1 = L20_1(L21_1)
L21_1 = L1_1.class
L22_1 = L2_1
L21_1 = L21_1(L22_1)
L21_1.name = "team_offer_wnd"
L22_1 = 5

function L23_1(A0_2)
  local L1_2, L2_2
  L1_2 = L21_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/best_team_window.layout"
  L1_2 = {}
  A0_2._anim_widgets = L1_2
  L1_2 = {}
  A0_2._widgets = L1_2
  L1_2 = {}
  A0_2.skeletons = L1_2
  A0_2._time = 1
  L2_2 = A0_2
  L1_2 = A0_2.set_data
  L1_2(L2_2)
end

L21_1._init = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.team_offer
  L4_2 = A0_2
  L3_2 = A0_2.get_packs_data
  L3_2 = L3_2(L4_2)
  A0_2._all_packs = L3_2
  L3_2 = {}
  A0_2._packs = L3_2
  L3_2 = A0_2._all_packs
  L3_2 = #L3_2
  A0_2._lists = L3_2
  A0_2._idx = 1
  L4_2 = A0_2
  L3_2 = A0_2.update_data
  L3_2(L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_info
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.action = L3_2
end

L21_1.set_data = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.team_offer
  L2_2 = {}
  L3_2 = L3_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L1_2
  L4_2 = L1_2.get_packs_list
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L0_1.team_offer_packs
    L10_2 = L10_2.by_id
    L10_2 = L10_2[L9_2]
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L2_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  return L2_2
end

L21_1.get_packs_data = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  L3_2 = A0_2._all_packs
  L3_2 = L3_2[A1_2]
  L2_2.def = L3_2
  L4_2 = L3_2.donate
  L2_2.donate = L4_2
  L4_2 = {}
  L2_2.units = L4_2
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L3_2.variants
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.type
    L11_2 = L12_1.reward_type
    L11_2 = L11_2.skin
    if L10_2 == L11_2 then
      L10_2 = L0_1.skins
      L10_2 = L10_2.by_id
      L11_2 = L9_2.id
      L10_2 = L10_2[L11_2]
      L11_2 = L10_2.hero_id
      L4_2[L11_2] = L10_2
    end
  end
  L5_2 = ipairs
  L6_2 = L3_2.variants
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.type
    L11_2 = L12_1.reward_type
    L11_2 = L11_2.item
    if L10_2 == L11_2 then
      L10_2 = {}
      L11_2 = L0_1
      L12_2 = L11_2
      L11_2 = L11_2.get_hero_with_stone
      L13_2 = L9_2.id
      L11_2 = L11_2(L12_2, L13_2)
      L10_2.hero_def = L11_2
      L11_2 = L9_2.id
      L10_2.stone_id = L11_2
      L11_2 = L9_2.amount
      L10_2.stone_amount = L11_2
      L11_2 = L10_2.hero_def
      L11_2 = L11_2.id
      L11_2 = L4_2[L11_2]
      L10_2.skin_def = L11_2
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L2_2.units
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  return L2_2
end

L21_1.fill_pack_data = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._packs
  L2_2 = A0_2._idx
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.fill_pack_data
    L4_2 = A0_2._idx
    L2_2 = L2_2(L3_2, L4_2)
    L1_2 = L2_2
    L2_2 = A0_2._packs
    L3_2 = A0_2._idx
    L2_2[L3_2] = L1_2
  end
  A0_2.data = L1_2
end

L21_1.update_data = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L21_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_additional_gui
  L1_2(L2_2)
  L1_2 = L17_1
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
  A0_2.tags_popup = L1_2
  L1_2 = L13_1
  L2_2 = A0_2.root
  L3_2 = "team_offer"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.skin_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_packs
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_pointer
  L1_2(L2_2)
end

L21_1.on_show = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = false
  L2_2 = ipairs
  L3_2 = A0_2.data
  L3_2 = L3_2.units
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.hero_def
    if L7_2 then
      L7_2 = L15_1.is_premium
      L8_2 = L6_2.hero_def
      L8_2 = L8_2.id
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L1_2 = true
        break
      end
    end
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "action_name"
  L2_2 = L2_2(L3_2, L4_2)
  if L1_2 then
    L3_2 = TRSTR
    L3_2 = L3_2["best_team.caption.legend"]
    if L3_2 then
      goto lbl_32
    end
  end
  L3_2 = TRSTR
  L3_2 = L3_2["best_team.caption.common"]
  ::lbl_32::
  L2_2.caption = L3_2
end

L21_1.set_caption = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "units_anim"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = 0
  L3_2 = 0
  L4_2 = 1
  L5_2 = L22_1
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A0_2.data
    L8_2 = L8_2.units
    L8_2 = L8_2[L7_2]
    if L8_2 then
      L9_2 = MyGUI
      L9_2 = L9_2.LayoutManager
      L9_2 = L9_2.getInstancePtr
      L9_2 = L9_2()
      L10_2 = L9_2
      L9_2 = L9_2.loadLayout
      L11_2 = "ui/actions/best_team_pack.layout"
      L12_2 = ""
      L13_2 = L1_2
      L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
      L9_2 = L9_2[1]
      L10_2 = A0_2._anim_widgets
      L10_2[L7_2] = L9_2
      L2_2 = L9_2.width
      L3_2 = L3_2 + 1
    end
  end
  if 0 < L3_2 then
    L4_2 = L1_2.width
    L5_2 = math
    L5_2 = L5_2.ceil
    L6_2 = L2_2 * L3_2
    L6_2 = L4_2 - L6_2
    L6_2 = L6_2 / 2
    L5_2 = L5_2(L6_2)
    if L5_2 < 0 then
      L5_2 = 0
    end
    L6_2 = 1
    L7_2 = L22_1
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L10_2 = A0_2._anim_widgets
      L10_2 = L10_2[L9_2]
      if L10_2 then
        L11_2 = MyGUI
        L11_2 = L11_2.IntPoint
        L12_2 = L5_2
        L13_2 = 0
        L11_2 = L11_2(L12_2, L13_2)
        L10_2.position = L11_2
        L5_2 = L5_2 + L2_2
      end
    end
  end
end

L21_1.load_additional_gui = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L2_2 = A0_2.set_caption
  L2_2(L3_2)
  L2_2 = ipairs
  L3_2 = A0_2.skeletons
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.controller
    if L7_2 then
      L8_2 = L6_2
      L7_2 = L6_2.stop_last_sound
      L7_2(L8_2)
      L7_2 = L6_2.controller
      L8_2 = L7_2
      L7_2 = L7_2.Clear
      L7_2(L8_2)
      L6_2.controller = nil
    end
  end
  L2_2 = {}
  A0_2.skeletons = L2_2
  L2_2 = pairs
  L3_2 = A0_2._anim_widgets
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.fill_pack
    L9_2 = L5_2
    L10_2 = A0_2.data
    L10_2 = L10_2.units
    L10_2 = L10_2[L5_2]
    L11_2 = L6_2
    L12_2 = A1_2
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hot"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.data
  L3_2 = L3_2.donate
  L3_2 = L3_2.sale
  L5_2 = L2_2
  L4_2 = L2_2.findWidget
  L6_2 = "hot_count"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = "x"
  L6_2 = L3_2
  L5_2 = L5_2 .. L6_2
  L4_2.caption = L5_2
  L5_2 = L2_2
  L4_2 = L2_2.findWidget
  L6_2 = "hot_descr"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L1_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["newbie_offer.benefit"]
  L8_2 = L3_2 * 100
  L6_2.count = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "to_battle"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_saved_squad
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L5_2[1]
    if L6_2 then
      L4_2.stateSelected = true
  end
  else
    L4_2.stateSelected = false
  end
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "buy"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "buyed"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "vip_points"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L8_1
  L10_2 = L9_2
  L9_2 = L9_2.get_localized_price
  L11_2 = A0_2.data
  L11_2 = L11_2.donate
  L9_2 = L9_2(L10_2, L11_2)
  L6_2.caption = L9_2
  L9_2 = L1_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2["vip_shop.base_gems_format"]
  L12_2 = A0_2.data
  L12_2 = L12_2.donate
  L12_2 = L12_2.vip_points
  L10_2.points = L12_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L8_2.caption = L9_2
  L9_2 = L6_1.setup_button_click
  L10_2 = L6_2
  
  function L11_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_purchase_click
    L2_3 = idx
    L0_3(L1_3, L2_3)
  end
  
  L9_2(L10_2, L11_2)
  L9_2 = L3_1.instance
  L10_2 = L9_2
  L9_2 = L9_2.server_time
  L9_2 = L9_2(L10_2)
  L10_2 = L3_1.instance
  L10_2 = L10_2.model
  L10_2 = L10_2.actions
  L10_2 = L10_2.team_offer
  L12_2 = L10_2
  L11_2 = L10_2.pack_is_buyed
  L13_2 = A0_2.data
  L13_2 = L13_2.def
  L13_2 = L13_2.id
  L14_2 = L9_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = not L11_2
  L6_2.visible = L12_2
  L12_2 = not L11_2
  L8_2.visible = L12_2
  L7_2.visible = L11_2
end

L21_1.setup_packs = L23_1

function L23_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L5_2 = L6_1.create_delayed_container
  L6_2 = {}
  L7_2 = {}
  L8_2 = 0
  L9_2 = -50
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.pos = L7_2
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.GetTransformModificator
  L6_2 = L6_2(L7_2)
  L8_2 = A3_2
  L7_2 = A3_2.findWidget
  L9_2 = "anim_scene"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2.width
  L9_2 = L7_2.height
  L11_2 = L7_2
  L10_2 = L7_2.eventMouseButtonClick
  
  function L12_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_skin_click
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L10_2(L11_2, L12_2)
  L10_2 = A2_2.skin_def
  if L10_2 then
    L10_2 = A2_2.skin_def
    L10_2 = L10_2.skelet
    if L10_2 then
      goto lbl_28
    end
  end
  L10_2 = A2_2.hero_def
  L10_2 = L10_2.skelet
  ::lbl_28::
  L11_2 = L5_1.get_skelet_fly_tr
  L12_2 = L10_2
  L11_2 = L11_2(L12_2)
  L12_2 = Sandbox
  L12_2 = L12_2.Vector2f
  L13_2 = L8_2 * 0.5
  L14_2 = L9_2 * 0.85
  L15_2 = L11_2 * L9_2
  L14_2 = L14_2 + L15_2
  L12_2 = L12_2(L13_2, L14_2)
  L6_2.Translate = L12_2
  L12_2 = L0_1
  L13_2 = L12_2
  L12_2 = L12_2.get_animations_info
  L14_2 = L10_2
  L12_2 = L12_2(L13_2, L14_2)
  L12_2 = L12_2.scale
  L13_2 = L4_1.load_skeleton_animation
  L14_2 = {}
  L14_2.skelet = L10_2
  L14_2.shared = true
  L15_2 = L12_2 * 0.7
  L14_2.scale = L15_2
  L13_2 = L13_2(L14_2)
  L14_2 = A0_2.thread
  L15_2 = L14_2
  L14_2 = L14_2.AddThread
  L16_2 = L13_2.controller
  L14_2(L15_2, L16_2)
  if A4_2 then
    L14_2 = L13_2.controller
    L15_2 = L14_2
    L14_2 = L14_2.StartAnimation
    L16_2 = "Cheer"
    L17_2 = 1
    L14_2(L15_2, L16_2, L17_2)
    L14_2 = L13_2.controller
    L15_2 = L14_2
    L14_2 = L14_2.AddAnimation
    L16_2 = "Cheer"
    L17_2 = 1
    L14_2(L15_2, L16_2, L17_2)
    L14_2 = L13_2.controller
    L15_2 = L14_2
    L14_2 = L14_2.AddAnimation
    L16_2 = "Cheer"
    L17_2 = 1
    L14_2(L15_2, L16_2, L17_2)
    L14_2 = L13_2.controller
    L15_2 = L14_2
    L14_2 = L14_2.AddAnimation
    L16_2 = "Idle"
    L17_2 = 0
    L14_2(L15_2, L16_2, L17_2)
  else
    L14_2 = L13_2.controller
    L15_2 = L14_2
    L14_2 = L14_2.StartAnimation
    L16_2 = "Idle"
    L17_2 = 0
    L14_2(L15_2, L16_2, L17_2)
  end
  L14_2 = table
  L14_2 = L14_2.insert
  L15_2 = A0_2.skeletons
  L16_2 = L13_2
  L14_2(L15_2, L16_2)
  L15_2 = L5_2
  L14_2 = L5_2.AddObject
  L16_2 = L13_2.container
  L14_2(L15_2, L16_2)
  L7_2.object = L5_2
  L15_2 = A3_2
  L14_2 = A3_2.findWidget
  L16_2 = "hero_name"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L5_1.get_hero_name
  L16_2 = A2_2.hero_def
  L16_2 = L16_2.id
  L15_2 = L15_2(L16_2)
  L14_2.caption = L15_2
  L15_2 = A0_2
  L14_2 = A0_2.fill_pack_rewards_panel
  L17_2 = A3_2
  L16_2 = A3_2.findWidget
  L18_2 = "rewards_container"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = A2_2
  L14_2(L15_2, L16_2, L17_2)
end

L21_1.fill_pack = L23_1

function L23_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2
  L3_2 = A1_2.destroyAllChilds
  L3_2(L4_2)
  L3_2 = -2
  L4_2 = A2_2.stone_id
  if L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.createWidget
    L6_2 = "ItemWidget"
    L7_2 = "nx_item_38x33_text"
    L8_2 = MyGUI
    L8_2 = L8_2.IntCoord
    L9_2 = L3_2
    L10_2 = 4
    L11_2 = 38
    L12_2 = 33
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L9_2 = MyGUI
    L9_2 = L9_2.Align
    L10_2 = "Center"
    L9_2 = L9_2(L10_2)
    L10_2 = ""
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    L5_2 = L7_1.fill_layout
    L6_2 = L4_2
    L7_2 = {}
    L8_2 = A2_2.stone_id
    L7_2.id = L8_2
    L8_2 = L12_1.reward_type
    L8_2 = L8_2.item
    L7_2.type = L8_2
    L8_2 = A2_2.stone_amount
    L7_2.amount = L8_2
    L8_2 = false
    L5_2(L6_2, L7_2, L8_2)
    L4_2.inheritsPick = false
    L6_2 = L4_2
    L5_2 = L4_2.setUserString
    L7_2 = "drop_to"
    L8_2 = "heroes"
    L5_2(L6_2, L7_2, L8_2)
    L6_2 = L4_2
    L5_2 = L4_2.eventMouseButtonClick
    
    function L7_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_popup
      L3_3 = A0_3
      L4_3 = L12_1.extra_reward_type
      L4_3 = L4_3.item
      L5_3 = A2_2.stone_id
      L1_3(L2_3, L3_3, L4_3, L5_3)
    end
    
    L5_2(L6_2, L7_2)
    L3_2 = L3_2 + 34
  end
  L4_2 = A2_2.skin_def
  if L4_2 then
    L4_2 = L16_1.create_skin_item
    L5_2 = A1_2
    L6_2 = A2_2.skin_def
    L6_2 = L6_2.id
    L7_2 = "ui/player_cell/skin_small_reward.layout"
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = MyGUI
    L5_2 = L5_2.IntPoint
    L6_2 = L3_2
    L7_2 = 0
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.position = L5_2
    L4_2.inheritsPick = false
    L5_2 = L6_1.setup_button_click
    L6_2 = L4_2
    
    function L7_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_popup
      L3_3 = A0_3
      L4_3 = L12_1.extra_reward_type
      L4_3 = L4_3.skin
      L5_3 = A2_2.skin_def
      L5_3 = L5_3.id
      L1_3(L2_3, L3_3, L4_3, L5_3)
    end
    
    L5_2(L6_2, L7_2)
  end
end

L21_1.fill_pack_rewards_panel = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.data
  L2_2 = L2_2.units
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2.hero_def
  L4_2 = "Cheer"
  if L3_2 then
    L5_2 = L3_2.tap_preview_anim
    if L5_2 == "" then
      L5_2 = "Cheer"
      if L5_2 then
        goto lbl_15
        L4_2 = L5_2 or L4_2
      end
    end
    L4_2 = L3_2.tap_preview_anim
  end
  ::lbl_15::
  L5_2 = A0_2.skeletons
  L5_2 = L5_2[A1_2]
  L6_2 = L5_2.controller
  L7_2 = L6_2
  L6_2 = L6_2.StartAnimation
  L8_2 = L4_2
  L9_2 = 1
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = L5_2.controller
  L7_2 = L6_2
  L6_2 = L6_2.AddAnimation
  L8_2 = "Idle"
  L9_2 = 0
  L6_2(L7_2, L8_2, L9_2)
end

L21_1.on_skin_click = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "team_offer"
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.close
    L4_2(L5_2)
    return
  end
  L4_2 = A0_2.data
  if not L4_2 then
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.start_thread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    A0_2.lock_close = true
    L0_3 = L10_1.show
    L1_3 = {}
    L2_3 = TRSTR
    L2_3 = L2_3["guild.applying_command"]
    L1_3.text = L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = {}
    L1_3.action = "team_offer"
    L2_3 = L4_2.def
    L2_3 = L2_3.id
    L1_3.pack_id = L2_3
    L2_3 = L3_1.instance
    L3_3 = L2_3
    L2_3 = L2_3.exec_sync_command
    L4_3 = L11_1.action_set_pack
    L5_3 = L1_3
    L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3 = L4_3(L5_3)
    L2_3, L3_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
    L5_3 = L0_3
    L4_3 = L0_3.close
    L4_3(L5_3)
    if L2_3 and L3_3 then
      L4_3 = L4_2.donate
      L5_3 = A0_2.root
      L6_3 = L5_3
      L5_3 = L5_3.findWidget
      L7_3 = "units_anim"
      L5_3 = L5_3(L6_3, L7_3)
      L6_3 = nil
      L7_3 = L9_1.purchas_item_select
      L8_3 = L4_3
      L9_3 = A0_2
      L10_3 = L5_3
      L11_3 = true
      L7_3 = L7_3(L8_3, L9_3, L10_3, L11_3)
      if L7_3 then
        L6_3 = true
      end
      L7_3 = A0_2
      L8_3 = L7_3
      L7_3 = L7_3.setup_packs
      L9_3 = L6_3
      L7_3(L8_3, L9_3)
    end
    A0_2.lock_close = false
  end
  
  L5_2(L6_2, L7_2)
end

L21_1.on_purchase_click = L23_1

function L23_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = pairs
  L5_2 = A0_2._anim_widgets
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L6_1.drop_rewards
    L11_2 = L8_2
    L10_2 = L8_2.findWidget
    L12_2 = "rewards_container"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = A2_2
    L9_2(L10_2, L11_2)
  end
end

L21_1.drop_rewards = L23_1

function L23_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.lock_close
  if L1_2 then
    return
  end
  A0_2.lock_close = true
  L1_2 = A0_2._idx
  L1_2 = L1_2 - 1
  if L1_2 <= 0 then
    L1_2 = A0_2._lists
  end
  A0_2._idx = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.update_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_packs
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_pointer
  L2_2(L3_2)
  A0_2.lock_close = nil
end

L21_1.on_prev_button_MouseButtonClick = L23_1

function L23_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.lock_close
  if L1_2 then
    return
  end
  A0_2.lock_close = true
  L1_2 = A0_2._idx
  L1_2 = L1_2 + 1
  L2_2 = A0_2._lists
  if L1_2 > L2_2 then
    L1_2 = 1
  end
  A0_2._idx = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.update_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_packs
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_pointer
  L2_2(L3_2)
  A0_2.lock_close = nil
end

L21_1.on_nex_button_MouseButtonClick = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2._pointers
  if not L1_2 then
    L1_2 = {}
    A0_2._pointers = L1_2
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "pointer_panel"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = 0
    L3_2 = 18
    L4_2 = 1
    L5_2 = A0_2._lists
    L6_2 = 1
    for L7_2 = L4_2, L5_2, L6_2 do
      L9_2 = L1_2
      L8_2 = L1_2.createWidget
      L10_2 = "MultistateWidget"
      L11_2 = "nx_hero_select_pointers"
      L12_2 = MyGUI
      L12_2 = L12_2.IntCoord
      L13_2 = L7_2 - 1
      L13_2 = L13_2 * L3_2
      L13_2 = L2_2 + L13_2
      L14_2 = 0
      L15_2 = 8
      L16_2 = 8
      L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
      L13_2 = MyGUI
      L13_2 = L13_2.Align
      L14_2 = "Center"
      L13_2 = L13_2(L14_2)
      L14_2 = ""
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L9_2 = A0_2._idx
      if L7_2 == L9_2 then
        L9_2 = 0
        if L9_2 then
          goto lbl_41
        end
      end
      L9_2 = 1
      ::lbl_41::
      L8_2.multistate = L9_2
      L9_2 = A0_2._pointers
      L9_2[L7_2] = L8_2
    end
    L4_2 = A0_2._lists
    L4_2 = L3_2 * L4_2
    L4_2 = L4_2 - 10
    L5_2 = MyGUI
    L5_2 = L5_2.IntSize
    L6_2 = L4_2
    L7_2 = L1_2.height
    L5_2 = L5_2(L6_2, L7_2)
    L1_2.size = L5_2
    L5_2 = 480 - L4_2
    L5_2 = L5_2 / 2
    L6_2 = MyGUI
    L6_2 = L6_2.IntPoint
    L7_2 = L5_2
    L8_2 = L1_2.top
    L6_2 = L6_2(L7_2, L8_2)
    L1_2.position = L6_2
  else
    L1_2 = 1
    L2_2 = A0_2._lists
    L3_2 = 1
    for L4_2 = L1_2, L2_2, L3_2 do
      L5_2 = A0_2._pointers
      L5_2 = L5_2[L4_2]
      L6_2 = A0_2._idx
      if L4_2 == L6_2 then
        L6_2 = 0
        if L6_2 then
          goto lbl_76
        end
      end
      L6_2 = 1
      ::lbl_76::
      L5_2.multistate = L6_2
    end
  end
end

L21_1.set_pointer = L23_1

function L23_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.skin_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2.tags_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L21_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L21_1.on_close = L23_1

function L23_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L21_1.on_close_MouseButtonClick = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._time
  L2_2 = L2_2 + A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if 1 <= L2_2 then
    L2_2 = A0_2._time
    L2_2 = L2_2 - 1
    A0_2._time = L2_2
    L2_2 = L3_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.action
    L3_2 = L3_2.end_at
    if not L3_2 then
      L3_2 = 0
    end
    L4_2 = L3_2 - L2_2
    if L4_2 < 0 then
      A0_2._need_close = true
      L4_2 = 0
    end
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "timer"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L14_1.timediff_tostring
    L7_2 = L4_2
    L6_2 = L6_2(L7_2)
    L5_2.caption = L6_2
  end
  L2_2 = L21_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._need_close
  if L2_2 then
    L2_2 = A0_2.lock_close
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.close
      L2_2(L3_2)
    end
  end
end

L21_1.update = L23_1

function L23_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L21_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2, L4_2, L5_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "team_offer"
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.action = L2_2
end

L21_1.on_show_modal = L23_1

function L23_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = {}
  L5_2.color = "#ffffff"
  L6_2 = L12_1.extra_reward_type
  L6_2 = L6_2.skin
  if A2_2 == L6_2 then
    L6_2 = L0_1.skins
    L6_2 = L6_2.by_id
    L6_2 = L6_2[A3_2]
    L7_2 = L5_1.get_hero_with_skin_name
    L8_2 = L6_2.id
    L7_2 = L7_2(L8_2)
    L5_2.title = L7_2
    L7_2 = L5_1.get_skin_descr
    L8_2 = A3_2
    L7_2 = L7_2(L8_2)
    L5_2.description = L7_2
    L5_2.skin_id = A3_2
  else
    L6_2 = L12_1.extra_reward_type
    L6_2 = L6_2.item
    if A2_2 == L6_2 then
      L6_2 = L0_1
      L7_2 = L6_2
      L6_2 = L6_2.get_hero_with_stone
      L8_2 = A3_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L6_2 or L7_2
      if L6_2 then
        L7_2 = L15_1.is_premium
        L8_2 = L6_2.id
        L7_2 = L7_2(L8_2)
      end
      if L7_2 then
        L8_2 = L5_1.get_legend_hero_color
        L8_2 = L8_2()
        if L8_2 then
          goto lbl_40
        end
      end
      L8_2 = "#ffffff"
      ::lbl_40::
      L5_2.color = L8_2
      L8_2 = L5_1.get_hero_name
      L9_2 = L6_2.id
      L8_2 = L8_2(L9_2)
      L5_2.title = L8_2
      L8_2 = L5_2.color
      if L7_2 then
        L9_2 = TRSTR
        L9_2 = L9_2["collection.reward_legend_soul_stone"]
        if L9_2 then
          goto lbl_54
        end
      end
      L9_2 = TRSTR
      L9_2 = L9_2["dungeon.popup.soul_stone"]
      ::lbl_54::
      L8_2 = L8_2 .. L9_2
      L5_2.description = L8_2
    end
  end
  L6_2 = A0_2.skin_popup
  L7_2 = L6_2
  L6_2 = L6_2.update_info
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.skin_popup
  L6_2 = L6_2.root
  L7_2 = L6_2
  L6_2 = L6_2.show_on_widget
  L8_2 = A1_2
  L6_2(L7_2, L8_2)
end

L21_1.show_popup = L23_1

function L23_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.squad
  L1_2 = L1_2.pvp_arena
  if L1_2 then
    L1_2 = L3_1.instance
    L1_2 = L1_2.model
    L1_2 = L1_2.squad
    L1_2 = L1_2.pvp_arena
    L2_2 = L1_2
    L1_2 = L1_2.dump
    return L1_2(L2_2)
  end
end

L21_1.get_saved_squad = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_saved_squad
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2[1]
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.show_battle
      L3_2(L4_2)
  end
  else
    L3_2 = A0_2.tags_popup
    L4_2 = L3_2
    L3_2 = L3_2.show_on_widget
    L5_2 = A1_2
    L6_2 = TRSTR
    L6_2 = L6_2["best_team.need_pvp_squad"]
    L3_2(L4_2, L5_2, L6_2)
  end
end

L21_1.on_to_battle_MouseButtonClick = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2
  L1_2 = A0_2.dump_enemys
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.dump_heroes
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.create_battle
  L5_2 = L2_2
  L6_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.get_me
  L4_2 = L4_2(L5_2)
  L5_2 = L3_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = L3_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.pvp_arena
  L7_2 = L6_2
  L6_2 = L6_2.get_current_league_level
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.league = L6_2
  L6_2 = L4_2.avatar
  L7_2 = ipairs
  L8_2 = L1_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L0_1.units
    L12_2 = L12_2.by_id
    L13_2 = L11_2.id
    L12_2 = L12_2[L13_2]
    L13_2 = L12_2.unit_type
    L14_2 = L12_1.unit_type
    L14_2 = L14_2.hero
    if L13_2 == L14_2 then
      L13_2 = L0_1
      L14_2 = L13_2
      L13_2 = L13_2.get_unit_icon
      L15_2 = L11_2.id
      L16_2 = L5_2
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      L6_2 = L13_2
      L13_2 = L11_2.active_skin
      if L13_2 then
        L13_2 = L0_1.skins
        L13_2 = L13_2.by_id
        L14_2 = L11_2.active_skin
        L13_2 = L13_2[L14_2]
        if L13_2 then
          L6_2 = L13_2.icon
        end
      end
      break
    end
  end
  L7_2 = {}
  L7_2.avatar = L6_2
  L8_2 = TRSTR
  L8_2 = L8_2.OPPONENT
  L7_2.name = L8_2
  L8_2 = L4_2.level
  L7_2.level = L8_2
  L8_2 = L4_2.vip_level
  L7_2.vip_level = L8_2
  L8_2 = L4_2.league
  L7_2.league = L8_2
  L8_2 = {}
  L8_2.player_info = L4_2
  L8_2.heroes = L2_2
  L8_2.opponent_info = L7_2
  L8_2.enemy = L1_2
  L8_2.battle = L3_2
  L9_2 = L3_2.start_time
  L8_2.battle_at = L9_2
  L9_2 = L20_1
  L10_2 = L9_2
  L9_2 = L9_2.present
  L11_2 = "LocalBattleScene"
  L12_2 = L8_2
  L9_2(L10_2, L11_2, L12_2)
end

L21_1.show_battle = L23_1

function L23_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = require
  L4_2 = "model.battle.local_battle"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.create
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = L3_1.instance
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  return L4_2
end

L21_1.create_battle = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = {}
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L4_2 = L2_2
  L3_2 = L2_2.get_team_level
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.team_offer
  L7_2 = L5_2
  L6_2 = L5_2.get_packs_data
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L6_2 = {}
  end
  L7_2 = ipairs
  L8_2 = A0_2.data
  L8_2 = L8_2.units
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L18_1.get_ideal_bot
    L13_2 = L11_2.hero_def
    L13_2 = L13_2.id
    L14_2 = L3_2
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = L11_2.skin_def
    L13_2 = L13_2.id
    L12_2.active_skin = L13_2
    L12_2.selected_at = L4_2
    L13_2 = L11_2.hero_def
    L13_2 = L13_2.unit_type
    L12_2.type = L13_2
    L13_2 = L11_2.hero_def
    L13_2 = L13_2.initial_stars
    if not L13_2 then
      L13_2 = 1
    end
    L14_2 = math
    L14_2 = L14_2.max
    L15_2 = L13_2
    L16_2 = L6_2.max_stars
    if not L16_2 then
      L16_2 = 1
    end
    L14_2 = L14_2(L15_2, L16_2)
    L12_2.stars = L14_2
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L1_2
    L16_2 = L12_2
    L14_2(L15_2, L16_2)
  end
  return L1_2
end

L21_1.dump_heroes = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_saved_squad
  L2_2 = L2_2(L3_2)
  L3_2 = L19_1.dump_team
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L0_1.units
    L9_2 = L9_2.by_id
    L10_2 = L8_2.id
    L9_2 = L9_2[L10_2]
    L8_2.selected_at = L1_2
    L10_2 = L9_2.unit_type
    L8_2.type = L10_2
  end
  return L3_2
end

L21_1.dump_enemys = L23_1
return L21_1
