local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1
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
L16_1 = "ui.hero_cell"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "utils.unit_utils"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "ui.rewards_fill"
L17_1 = L17_1(L18_1)
L18_1 = L1_1.class
L19_1 = L2_1
L18_1 = L18_1(L19_1)
L18_1.name = "global_sale_wnd"
L19_1 = 3
L20_1 = {}
L20_1.black_friday = "cell_gold_frame_w_sh_black"
L20_1.cyber = "cell_gold_frame_w_sh_purp"
L20_1.xmas = "cell_gold_frame_w_sh_blue"
L20_1.snow = "cell_gold_frame_w_sh_blue"
L20_1.valentine = "cell_gold_frame_w_sh_purp"
L20_1.heroic = "cell_gold_frame_w_sh_black"
L20_1.summer = "cell_gold_frame_w_sh_black"
L20_1.spring = "cell_gold_frame_w_sh_black"
L20_1.defoult = "cell_gold_frame_w_sh_purp"
L21_1 = {}
L21_1.halloween = "halloween"
L21_1.black_friday = "black_friday"
L21_1.cyber = "cyber"
L21_1.xmas = "xmas"
L21_1.snow = "xmas"
L21_1.valentine = "valentine"
L21_1.heroic = "summer"
L21_1.summer = "summer"
L21_1.spring = "spring"
L21_1.defoult = "defoult"
L22_1 = {}
L22_1.halloween = "halloween"
L22_1.black_friday = "black_friday"
L22_1.cyber = "cyber"
L22_1.xmas = "xmas"
L22_1.snow = "black_friday"
L22_1.valentine = "valentine"
L22_1.heroic = "heroic"
L22_1.summer = "summer"
L22_1.spring = "spring"
L22_1.defoult = "defoult"
L23_1 = {}
L23_1.halloween = "halloween"
L23_1.black_friday = "black_friday"
L23_1.cyber = "cyber"
L23_1.xmas = "xmas"
L23_1.snow = "xmas"
L23_1.valentine = "valentine"
L23_1.heroic = "summer"
L23_1.summer = "summer"
L23_1.spring = "spring"
L23_1.defoult = "defoult"
L24_1 = {}
L25_1 = {}
L25_1.skin = "ng_vip_shop_red_panel"
L25_1.color = "#ffea70"
L24_1.red = L25_1
L25_1 = {}
L25_1.skin = "ng_vip_shop_pink_panel"
L25_1.color = "#ffffff"
L24_1.defoult = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/global_sale/window.layout"
  L1_2 = {}
  A0_2._item_animation = L1_2
  L1_2 = {}
  A0_2._item_widgets = L1_2
  L1_2 = {}
  A0_2.skeletons = L1_2
  A0_2._time = 1
  L2_2 = A0_2
  L1_2 = A0_2.set_data
  L1_2(L2_2)
end

L18_1._init = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.global_sale
  L4_2 = A0_2
  L3_2 = A0_2.get_packs_data
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._all_packs = L3_2
  L3_2 = {}
  A0_2._packs = L3_2
  L3_2 = math
  L3_2 = L3_2.ceil
  L4_2 = A0_2._all_packs
  L4_2 = #L4_2
  L5_2 = L19_1
  L4_2 = L4_2 / L5_2
  L3_2 = L3_2(L4_2)
  A0_2._lists = L3_2
  A0_2._idx = 1
  L4_2 = A0_2
  L3_2 = A0_2.update_data
  L3_2(L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_info
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.def
  L4_2 = L4_2.postfix
  A0_2.postfix = L4_2
  L4_2 = L3_2.def
  L4_2 = L4_2.skin
  A0_2.skin = L4_2
  L4_2 = L3_2.def
  L4_2 = L4_2.benefit
  if not L4_2 then
    L4_2 = 6
  end
  A0_2.sale_benefit = L4_2
  L4_2 = L3_2.def
  L4_2 = L4_2.hot_skin
  if not L4_2 then
    L4_2 = "defoult"
  end
  L4_2 = L24_1[L4_2]
  A0_2.hot_reskin = L4_2
  A0_2.action = L3_2
end

L18_1.set_data = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.global_sale
  L4_2 = L2_2
  L3_2 = L2_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.def
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L4_2.packs_list
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L0_1.global_sale_packs
    L11_2 = L11_2.by_id
    L11_2 = L11_2[L10_2]
    L12_2 = nil
    L13_2 = ipairs
    L14_2 = L11_2.variants
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      L18_2 = L17_2.type
      L19_2 = L12_1.reward_type
      L19_2 = L19_2.skin
      if L18_2 == L19_2 then
        L12_2 = "skin"
        break
      end
    end
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = L5_2
    L15_2 = {}
    L15_2.type = L12_2
    L15_2.def = L11_2
    L13_2(L14_2, L15_2)
  end
  return L5_2
end

L18_1.get_packs_data = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = A0_2._all_packs
  L3_2 = L3_2[A1_2]
  L4_2 = L3_2.type
  if L4_2 == "skin" then
    L4_2 = L3_2.type
    L2_2.type = L4_2
    L4_2 = L3_2.def
    L2_2.def = L4_2
    L4_2 = ipairs
    L5_2 = L3_2.def
    L5_2 = L5_2.variants
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.type
      L10_2 = L12_1.reward_type
      L10_2 = L10_2.skin
      if L9_2 == L10_2 then
        L9_2 = L0_1.skins
        L9_2 = L9_2.by_id
        L10_2 = L8_2.id
        L9_2 = L9_2[L10_2]
        L2_2.skin_def = L9_2
      else
        L9_2 = L8_2.type
        L10_2 = L12_1.reward_type
        L10_2 = L10_2.item
        if L9_2 == L10_2 then
          L9_2 = L0_1.items
          L9_2 = L9_2.by_id
          L10_2 = L8_2.id
          L9_2 = L9_2[L10_2]
          L10_2 = L9_2.category
          L11_2 = L12_1.item_category_types
          L11_2 = L11_2.soul_stone
          if L10_2 == L11_2 then
            L10_2 = L0_1
            L11_2 = L10_2
            L10_2 = L10_2.get_hero_with_stone
            L12_2 = L8_2.id
            L10_2 = L10_2(L11_2, L12_2)
            L2_2.hero_def = L10_2
            L10_2 = L8_2.id
            L2_2.stone_id = L10_2
          end
        end
      end
    end
  end
  return L2_2
end

L18_1.fill_pack_data = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2._packs
  L2_2 = A0_2._idx
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L2_2 = {}
    L1_2 = L2_2
    L2_2 = A0_2._idx
    L2_2 = L2_2 - 1
    L3_2 = L19_1
    L2_2 = L2_2 * L3_2
    L2_2 = L2_2 + 1
    L3_2 = A0_2._idx
    L4_2 = L19_1
    L3_2 = L3_2 * L4_2
    L4_2 = 1
    for L5_2 = L2_2, L3_2, L4_2 do
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = L1_2
      L9_2 = A0_2
      L8_2 = A0_2.fill_pack_data
      L10_2 = L5_2
      L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L2_2 = A0_2._packs
    L3_2 = A0_2._idx
    L2_2[L3_2] = L1_2
  end
  A0_2.data = L1_2
end

L18_1.update_data = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "action_name"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L3_2 = "global_sale.title_"
  L4_2 = A0_2.postfix
  L3_2 = L3_2 .. L4_2
  L2_2 = L2_2[L3_2]
  L1_2.caption = L2_2
  L1_2 = A0_2.skin
  L1_2 = L21_1[L1_2]
  if not L1_2 then
    L1_2 = ""
  end
  L2_2 = "gamedata/art/actions/bg/global_sale_"
  L3_2 = L1_2
  L2_2 = L2_2 .. L3_2
  L3_2 = L5_1.setup_background_file
  L4_2 = L2_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "background_obj"
  L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2, L7_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L3_2 = A0_2.skin
  L3_2 = L22_1[L3_2]
  if not L3_2 then
    L3_2 = ""
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "tape"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = application
  L5_2 = L5_2.resources
  L6_2 = L5_2
  L5_2 = L5_2.GetDelayedImage
  L7_2 = "gamedata/art/actions/global_sale_tape_"
  L8_2 = L3_2
  L9_2 = ".nxi"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.image = L5_2
  L4_2 = L13_1
  L5_2 = A0_2.root
  L6_2 = "global_sale"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.popup = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.setup_packs
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.set_pointer
  L4_2(L5_2)
end

L18_1.on_show = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = ipairs
  L2_2 = A0_2.skeletons
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.controller
    if L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.stop_last_sound
      L6_2(L7_2)
      L6_2 = A0_2.thread
      if L6_2 then
        L6_2 = A0_2.thread
        L7_2 = L6_2
        L6_2 = L6_2.RemoveThread
        L8_2 = L5_2.controller
        L6_2(L7_2, L8_2)
      end
      L6_2 = L5_2.controller
      L7_2 = L6_2
      L6_2 = L6_2.Clear
      L6_2(L7_2)
      L5_2.controller = nil
    end
  end
  L1_2 = {}
  A0_2.skeletons = L1_2
  L1_2 = L19_1
  L2_2 = 1
  L3_2 = -1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2._item_widgets
    L5_2 = L5_2[L4_2]
    if L5_2 then
      L5_2 = MyGUI
      L5_2 = L5_2.Gui
      L5_2 = L5_2.getInstancePtr
      L5_2 = L5_2()
      L6_2 = L5_2
      L5_2 = L5_2.destroyWidget
      L7_2 = A0_2._item_widgets
      L7_2 = L7_2[L4_2]
      L5_2(L6_2, L7_2)
      L5_2 = A0_2._item_widgets
      L5_2[L4_2] = nil
    end
  end
  L1_2 = 1
  L2_2 = L19_1
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.data
    L5_2 = L5_2[L4_2]
    if L5_2 then
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "pack_"
      L9_2 = L4_2
      L8_2 = L8_2 .. L9_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = MyGUI
      L7_2 = L7_2.LayoutManager
      L7_2 = L7_2.getInstancePtr
      L7_2 = L7_2()
      L8_2 = L7_2
      L7_2 = L7_2.loadLayout
      L9_2 = "ui/actions/global_sale/"
      L10_2 = L5_2.type
      L11_2 = "_pack.layout"
      L9_2 = L9_2 .. L10_2 .. L11_2
      L10_2 = ""
      L11_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
      L7_2 = L7_2[1]
      L8_2 = A0_2._item_widgets
      L8_2[L4_2] = L7_2
      L8_2 = "fill_pack_type_"
      L9_2 = L5_2.type
      L8_2 = L8_2 .. L9_2
      L8_2 = A0_2[L8_2]
      L9_2 = A0_2
      L10_2 = L4_2
      L11_2 = L5_2
      L12_2 = L7_2
      L8_2(L9_2, L10_2, L11_2, L12_2)
    end
  end
end

L18_1.setup_packs = L25_1

function L25_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L4_2 = A0_2.skin
  L4_2 = L20_1[L4_2]
  if L4_2 then
    L6_2 = A3_2
    L5_2 = A3_2.findWidget
    L7_2 = "pack_frame"
    L5_2 = L5_2(L6_2, L7_2)
    L7_2 = L5_2
    L6_2 = L5_2.changeWidgetSkin
    L8_2 = L4_2
    L6_2(L7_2, L8_2)
  end
  L5_2 = A0_2.skin
  L5_2 = L23_1[L5_2]
  if not L5_2 then
    L5_2 = ""
  end
  L7_2 = A3_2
  L6_2 = A3_2.findWidget
  L8_2 = "glow"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = application
  L7_2 = L7_2.resources
  L8_2 = L7_2
  L7_2 = L7_2.GetDelayedImage
  L9_2 = "gamedata/art/actions/global_sale_glow_"
  L10_2 = L5_2
  L11_2 = ".nxi"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.image = L7_2
  L6_2 = L6_1.create_delayed_container
  L7_2 = {}
  L8_2 = {}
  L9_2 = 0
  L10_2 = -50
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.pos = L8_2
  L6_2 = L6_2(L7_2)
  L8_2 = L6_2
  L7_2 = L6_2.GetTransformModificator
  L7_2 = L7_2(L8_2)
  L9_2 = A3_2
  L8_2 = A3_2.findWidget
  L10_2 = "anim_scene"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L8_2.width
  L10_2 = L8_2.height
  L12_2 = L8_2
  L11_2 = L8_2.eventMouseButtonClick
  
  function L13_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_skin_click
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L11_2(L12_2, L13_2)
  L11_2 = A2_2.skin_def
  L11_2 = L11_2.skelet
  L12_2 = L5_1.get_skelet_fly_tr
  L13_2 = L11_2
  L12_2 = L12_2(L13_2)
  L13_2 = Sandbox
  L13_2 = L13_2.Vector2f
  L14_2 = L9_2 * 0.5
  L15_2 = L10_2 * 0.85
  L16_2 = L12_2 * L10_2
  L15_2 = L15_2 + L16_2
  L13_2 = L13_2(L14_2, L15_2)
  L7_2.Translate = L13_2
  L13_2 = L0_1
  L14_2 = L13_2
  L13_2 = L13_2.get_animations_info
  L15_2 = L11_2
  L13_2 = L13_2(L14_2, L15_2)
  L13_2 = L13_2.scale
  L14_2 = L4_1.load_skeleton_animation
  L15_2 = {}
  L15_2.skelet = L11_2
  L15_2.shared = true
  L16_2 = L13_2 * 0.9
  L15_2.scale = L16_2
  L14_2 = L14_2(L15_2)
  L15_2 = A0_2.thread
  L16_2 = L15_2
  L15_2 = L15_2.AddThread
  L17_2 = L14_2.controller
  L15_2(L16_2, L17_2)
  L15_2 = L14_2.controller
  L16_2 = L15_2
  L15_2 = L15_2.StartAnimation
  L17_2 = "Idle"
  L18_2 = 0
  L15_2(L16_2, L17_2, L18_2)
  L15_2 = table
  L15_2 = L15_2.insert
  L16_2 = A0_2.skeletons
  L17_2 = L14_2
  L15_2(L16_2, L17_2)
  L16_2 = L6_2
  L15_2 = L6_2.AddObject
  L17_2 = L14_2.container
  L15_2(L16_2, L17_2)
  L8_2.object = L6_2
  L16_2 = A3_2
  L15_2 = A3_2.findWidget
  L17_2 = "hero_name"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L5_1.get_hero_name
  L17_2 = A2_2.hero_def
  L17_2 = L17_2.id
  L16_2 = L16_2(L17_2)
  L15_2.caption = L16_2
  L15_2 = L5_1.skin_type_to_color
  L16_2 = A2_2.skin_def
  L16_2 = L16_2.type
  L15_2 = L15_2(L16_2)
  L17_2 = A3_2
  L16_2 = A3_2.findWidget
  L18_2 = "skin_name"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = L15_2
  L18_2 = L5_1.get_skin_name
  L19_2 = A2_2.skin_def
  L19_2 = L19_2.id
  L18_2 = L18_2(L19_2)
  L17_2 = L17_2 .. L18_2
  L16_2.caption = L17_2
  L16_2 = A0_2.sale_benefit
  L18_2 = A3_2
  L17_2 = A3_2.findWidget
  L19_2 = "hot"
  L17_2 = L17_2(L18_2, L19_2)
  L19_2 = L17_2
  L18_2 = L17_2.findWidget
  L20_2 = "hot_back"
  L18_2 = L18_2(L19_2, L20_2)
  L20_2 = L18_2
  L19_2 = L18_2.changeWidgetSkin
  L21_2 = A0_2.hot_reskin
  L21_2 = L21_2.skin
  L19_2(L20_2, L21_2)
  L20_2 = L17_2
  L19_2 = L17_2.findWidget
  L21_2 = "hot_count"
  L19_2 = L19_2(L20_2, L21_2)
  L20_2 = A0_2.hot_reskin
  L20_2 = L20_2.color
  L21_2 = "x"
  L22_2 = L16_2
  L20_2 = L20_2 .. L21_2 .. L22_2
  L19_2.caption = L20_2
  L20_2 = L17_2
  L19_2 = L17_2.findWidget
  L21_2 = "hot_descr"
  L19_2 = L19_2(L20_2, L21_2)
  L20_2 = L1_1.format
  L21_2 = {}
  L22_2 = TRSTR
  L22_2 = L22_2["newbie_offer.benefit"]
  L23_2 = L16_2 * 100
  L21_2.count = L23_2
  L21_2[1] = L22_2
  L20_2 = L20_2(L21_2)
  L19_2.caption = L20_2
  L20_2 = A3_2
  L19_2 = A3_2.findWidget
  L21_2 = "buy"
  L19_2 = L19_2(L20_2, L21_2)
  L19_2.visible = true
  L20_2 = L8_1
  L21_2 = L20_2
  L20_2 = L20_2.get_localized_price
  L22_2 = A2_2.def
  L22_2 = L22_2.donate
  L20_2 = L20_2(L21_2, L22_2)
  L19_2.caption = L20_2
  L21_2 = A3_2
  L20_2 = A3_2.findWidget
  L22_2 = "vip_points"
  L20_2 = L20_2(L21_2, L22_2)
  L21_2 = L1_1.format
  L22_2 = {}
  L23_2 = TRSTR
  L23_2 = L23_2["vip_shop.base_gems_format"]
  L24_2 = A2_2.def
  L24_2 = L24_2.donate
  L24_2 = L24_2.vip_points
  L22_2.points = L24_2
  L22_2[1] = L23_2
  L21_2 = L21_2(L22_2)
  L20_2.caption = L21_2
  L20_2 = L6_1.setup_button_click
  L21_2 = L19_2
  
  function L22_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_purchase_click
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L20_2(L21_2, L22_2)
  L21_2 = A3_2
  L20_2 = A3_2.findWidget
  L22_2 = "pack_base"
  L20_2 = L20_2(L21_2, L22_2)
  L21_2 = L6_1.setup_button_click
  L22_2 = L20_2
  
  function L23_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_purchase_click
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L21_2(L22_2, L23_2)
  L22_2 = A0_2
  L21_2 = A0_2.update_pack_type_skin
  L23_2 = A1_2
  L24_2 = A2_2
  L25_2 = A3_2
  L21_2(L22_2, L23_2, L24_2, L25_2)
end

L18_1.fill_pack_type_skin = L25_1

function L25_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.global_sale
  L6_2 = A3_2
  L5_2 = A3_2.findWidget
  L7_2 = "rewards_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = ipairs
  L7_2 = A2_2.def
  L7_2 = L7_2.variants
  L7_2 = L7_2.by_n_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.type
    L12_2 = L12_1.reward_type
    L12_2 = L12_2.skin
    if L11_2 == L12_2 then
      L11_2 = A2_2.skin_def
      L13_2 = L5_2
      L12_2 = L5_2.findWidget
      L14_2 = "skin_cell"
      L12_2 = L12_2(L13_2, L14_2)
      L14_2 = L12_2
      L13_2 = L12_2.destroyAllChilds
      L13_2(L14_2)
      L13_2 = L17_1.create_skin_item
      L14_2 = L12_2
      L15_2 = L11_2.id
      L16_2 = "ui/player_cell/skin_small_reward.layout"
      L13_2(L14_2, L15_2, L16_2)
      L13_2 = L6_1.setup_button_click
      L14_2 = L12_2
      
      function L15_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.show_popup
        L2_3 = L12_2
        L3_3 = L12_1.extra_reward_type
        L3_3 = L3_3.skin
        L4_3 = L11_2.id
        L0_3(L1_3, L2_3, L3_3, L4_3)
      end
      
      L13_2(L14_2, L15_2)
    else
      L11_2 = L10_2.type
      L12_2 = L12_1.reward_type
      L12_2 = L12_2.item
      if L11_2 == L12_2 then
        L11_2 = L0_1.items
        L11_2 = L11_2.by_id
        L12_2 = L10_2.id
        L11_2 = L11_2[L12_2]
        L12_2 = L11_2.category
        L13_2 = L12_1.item_category_types
        L13_2 = L13_2.soul_stone
        if L12_2 ~= L13_2 then
          goto lbl_167
        end
        L13_2 = L5_2
        L12_2 = L5_2.findWidget
        L14_2 = "hero_cell"
        L12_2 = L12_2(L13_2, L14_2)
        L14_2 = L5_2
        L13_2 = L5_2.findWidget
        L15_2 = "item_cell"
        L13_2 = L13_2(L14_2, L15_2)
        L14_2 = A2_2.hero_def
        L15_2 = L3_1.instance
        L15_2 = L15_2.model
        L15_2 = L15_2.heroes
        L16_2 = L14_2.id
        L15_2 = L15_2[L16_2]
        L17_2 = L15_2
        L16_2 = L15_2.is_unlocked
        L16_2 = L16_2(L17_2)
        if not L16_2 then
          L16_2 = L3_1.instance
          L16_2 = L16_2.available
          L17_2 = L16_2
          L16_2 = L16_2.has_stones_for_hero
          L18_2 = L15_2
          L16_2 = L16_2(L17_2, L18_2)
          if not L16_2 then
            goto lbl_84
          end
        end
        L12_2.visible = false
        L13_2.visible = true
        L16_2 = L7_1.fill_layout
        L17_2 = L13_2
        L18_2 = L10_2
        L16_2(L17_2, L18_2)
        L16_2 = L6_1.setup_button_click
        L17_2 = L13_2
        
        function L18_2()
          local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.show_popup
          L2_3 = L13_2
          L3_3 = L12_1.reward_type
          L3_3 = L3_3.item
          L4_3 = L10_2.id
          L5_3 = L10_2.amount
          L0_3(L1_3, L2_3, L3_3, L4_3, L5_3)
        end
        
        L16_2(L17_2, L18_2)
        goto lbl_167
        ::lbl_84::
        L12_2.visible = true
        L13_2.visible = false
        L16_2 = nil
        L17_2 = ipairs
        L18_2 = L0_1.evolve_levels
        L18_2 = L18_2.by_id_sorted
        L17_2, L18_2, L19_2 = L17_2(L18_2)
        for L20_2, L21_2 in L17_2, L18_2, L19_2 do
          L22_2 = L21_2.summon_fragments
          L23_2 = L10_2.amount
          if L22_2 > L23_2 then
            break
          end
          L16_2 = L21_2.id
        end
        if not L16_2 then
          L17_2 = L0_1.units
          L17_2 = L17_2.by_id
          L18_2 = L14_2.id
          L17_2 = L17_2[L18_2]
          L16_2 = L17_2.initial_stars
        end
        L17_2 = L15_1.fill_reward
        L18_2 = L12_2
        L19_2 = L14_2.id
        L20_2 = L16_2
        L17_2(L18_2, L19_2, L20_2)
        L17_2 = L6_1.setup_button_click
        L18_2 = L12_2
        
        function L19_2()
          local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.show_popup
          L2_3 = L12_2
          L3_3 = L12_1.reward_type
          L3_3 = L3_3.hero
          L4_3 = L14_2.id
          L5_3 = 0
          L6_3 = L16_2
          L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3)
        end
        
        L17_2(L18_2, L19_2)
      else
        L12_2 = L5_2
        L11_2 = L5_2.findWidget
        L13_2 = "resource_cell"
        L11_2 = L11_2(L12_2, L13_2)
        L12_2 = L17_1.get_reward_icon
        L13_2 = L10_2.type
        L12_2 = L12_2(L13_2)
        if L12_2 then
          L13_2 = {}
          L14_2 = L12_1.reward_type
          L14_2 = L14_2._tostring
          L15_2 = L10_2.type
          L14_2 = L14_2[L15_2]
          L13_2.resource_name = L14_2
          L14_2 = L10_2.amount
          L13_2.amount = L14_2
          L14_2 = L10_2.type
          L15_2 = L12_1.extra_reward_type
          L15_2 = L15_2.gems
          if L14_2 == L15_2 then
            L14_2 = L10_2.amount
            if 0 < L14_2 then
              L15_2 = L4_2
              L14_2 = L4_2.get_vip_bonus_gems
              L16_2 = L10_2.amount
              L14_2 = L14_2(L15_2, L16_2)
              L13_2.amount = L14_2
            end
          end
          L14_2 = L7_1.resource_cell
          L15_2 = L11_2
          L16_2 = L13_2
          L14_2(L15_2, L16_2)
          L15_2 = L11_2
          L14_2 = L11_2.setUserString
          L16_2 = "create_fireworks"
          L17_2 = L12_1.reward_type
          L17_2 = L17_2._tostring
          L18_2 = L10_2.type
          L17_2 = L17_2[L18_2]
          L14_2(L15_2, L16_2, L17_2)
          L15_2 = L11_2
          L14_2 = L11_2.setUserString
          L16_2 = "item_amount"
          L17_2 = L13_2.amount
          L14_2(L15_2, L16_2, L17_2)
          L14_2 = L6_1.setup_button_click
          L15_2 = L11_2
          
          function L16_2()
            local L0_3, L1_3, L2_3, L3_3
            L0_3 = A0_2
            L1_3 = L0_3
            L0_3 = L0_3.show_popup
            L2_3 = L11_2
            L3_3 = L10_2.type
            L0_3(L1_3, L2_3, L3_3)
          end
          
          L14_2(L15_2, L16_2)
        end
      end
    end
    ::lbl_167::
  end
end

L18_1.update_pack_type_skin = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.data
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2.hero_def
  L4_2 = "Cheer"
  if L3_2 then
    L5_2 = L3_2.tap_preview_anim
    if L5_2 == "" then
      L5_2 = "Cheer"
      if L5_2 then
        goto lbl_14
        L4_2 = L5_2 or L4_2
      end
    end
    L4_2 = L3_2.tap_preview_anim
  end
  ::lbl_14::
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

L18_1.on_skin_click = L25_1

function L25_1(A0_2, A1_2)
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
  L5_2 = "global_sale"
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
  L4_2 = L4_2[A1_2]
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
    L2_3 = L4_2.def
    L2_3 = L2_3.id
    L1_3.pack_id = L2_3
    L2_3 = L3_1.instance
    L3_3 = L2_3
    L2_3 = L2_3.exec_sync_command
    L4_3 = L11_1.global_sale_rewards_set
    L5_3 = L1_3
    L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3 = L4_3(L5_3)
    L2_3, L3_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
    L5_3 = L0_3
    L4_3 = L0_3.close
    L4_3(L5_3)
    if L2_3 and L3_3 then
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.on_skin_click
      L6_3 = A1_2
      L4_3(L5_3, L6_3)
      L4_3 = L4_2.def
      L4_3 = L4_3.donate
      L5_3 = A0_2._item_widgets
      L6_3 = A1_2
      L5_3 = L5_3[L6_3]
      L7_3 = L5_3
      L6_3 = L5_3.findWidget
      L8_3 = "rewards_container"
      L6_3 = L6_3(L7_3, L8_3)
      L7_3 = L9_1.purchas_item_select
      L8_3 = L4_3
      L9_3 = A0_2
      L10_3 = L6_3
      L11_3 = true
      L7_3(L8_3, L9_3, L10_3, L11_3)
      L7_3 = "update_pack_type_"
      L8_3 = L4_2.type
      L7_3 = L7_3 .. L8_3
      L7_3 = A0_2[L7_3]
      L8_3 = A0_2
      L9_3 = A1_2
      L10_3 = L4_2
      L11_3 = L5_3
      L7_3(L8_3, L9_3, L10_3, L11_3)
    end
    A0_2.lock_close = false
  end
  
  L5_2(L6_2, L7_2)
end

L18_1.on_purchase_click = L25_1

function L25_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = L6_1.drop_rewards
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

L18_1.drop_rewards = L25_1

function L25_1(A0_2, ...)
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

L18_1.on_prev_button_MouseButtonClick = L25_1

function L25_1(A0_2, ...)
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

L18_1.on_nex_button_MouseButtonClick = L25_1

function L25_1(A0_2)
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

L18_1.set_pointer = L25_1

function L25_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L18_1.on_close = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L18_1.on_close_MouseButtonClick = L25_1

function L25_1(A0_2, A1_2)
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
  L2_2 = L18_1.baseclass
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

L18_1.update = L25_1

function L25_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L18_1.baseclass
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
  L4_2 = "global_sale"
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.action = L2_2
end

L18_1.on_show_modal = L25_1

function L25_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L6_2 = A0_2.popup
  if L6_2 then
    L6_2 = {}
    L6_2.color = "#ffffff"
    L7_2 = L12_1.extra_reward_type
    L7_2 = L7_2.skin
    if A2_2 == L7_2 then
      L7_2 = L0_1.skins
      L7_2 = L7_2.by_id
      L7_2 = L7_2[A3_2]
      L8_2 = L5_1.get_hero_with_skin_name
      L9_2 = L7_2.id
      L8_2 = L8_2(L9_2)
      L6_2.title = L8_2
      L8_2 = L5_1.get_skin_descr
      L9_2 = A3_2
      L8_2 = L8_2(L9_2)
      L6_2.description = L8_2
      L6_2.skin_id = A3_2
    else
      L7_2 = L12_1.extra_reward_type
      L7_2 = L7_2.item
      if A2_2 == L7_2 then
        L7_2 = L0_1
        L8_2 = L7_2
        L7_2 = L7_2.get_hero_with_stone
        L9_2 = A3_2
        L7_2 = L7_2(L8_2, L9_2)
        L8_2 = nil
        L9_2 = nil
        if L7_2 then
          L10_2 = L16_1.is_premium
          L11_2 = L7_2.id
          L10_2, L11_2 = L10_2(L11_2)
          L9_2 = L11_2
          L8_2 = L10_2
        end
        if L8_2 then
          L10_2 = L5_1.get_legend_hero_color
          L10_2 = L10_2()
          if L10_2 then
            goto lbl_46
          end
        end
        L10_2 = "#ffffff"
        ::lbl_46::
        L6_2.color = L10_2
        L10_2 = L5_1.get_hero_name
        L11_2 = L7_2.id
        L10_2 = L10_2(L11_2)
        L6_2.title = L10_2
        L10_2 = TRSTR
        L10_2 = L10_2["dungeon.popup.soul_stone"]
        if L8_2 then
          if L9_2 == "unic" then
            L11_2 = TRSTR
            L11_2 = L11_2.unic_soul_stone_name
            if L11_2 then
              goto lbl_63
              L10_2 = L11_2 or L10_2
            end
          end
          L11_2 = TRSTR
          L10_2 = L11_2["collection.reward_legend_soul_stone"]
        end
        ::lbl_63::
        L11_2 = L6_2.color
        L12_2 = L10_2
        L11_2 = L11_2 .. L12_2
        L6_2.description = L11_2
      else
        L7_2 = L12_1.extra_reward_type
        L7_2 = L7_2.hero
        if A2_2 == L7_2 then
          L7_2 = L0_1.units
          L7_2 = L7_2.by_id
          L7_2 = L7_2[A3_2]
          L8_2 = L7_2 or L8_2
          if L7_2 then
            L8_2 = L16_1.is_premium
            L9_2 = L7_2.id
            L8_2 = L8_2(L9_2)
          end
          if L8_2 then
            L9_2 = L5_1.get_legend_hero_color
            L9_2 = L9_2()
            if L9_2 then
              goto lbl_87
            end
          end
          L9_2 = "#ffffff"
          ::lbl_87::
          L6_2.color = L9_2
          L9_2 = L5_1.get_hero_name
          L10_2 = L7_2.id
          L9_2 = L9_2(L10_2)
          L6_2.title = L9_2
          L9_2 = L1_1.format
          L10_2 = {}
          L11_2 = TRSTR
          L11_2 = L11_2["high_hero_packs.caption"]
          L12_2 = A5_2 or L12_2
          if not A5_2 then
            L12_2 = L7_2.initial_stars
          end
          L13_2 = TRSTR
          L13_2 = L13_2.icon_star
          L12_2 = L12_2 .. L13_2
          L10_2.stars_count = L12_2
          L10_2[1] = L11_2
          L9_2 = L9_2(L10_2)
          L6_2.description = L9_2
        else
          L7_2 = L17_1.get_reward_icon
          L8_2 = A2_2
          L7_2 = L7_2(L8_2)
          if L7_2 then
            L6_2.color = "#ffffff"
            L8_2 = L12_1.reward_type
            L8_2 = L8_2._tostring
            L8_2 = L8_2[A2_2]
            L9_2 = TRSTR
            L9_2 = L9_2[L8_2]
            L6_2.title = L9_2
          end
        end
      end
    end
    L7_2 = A0_2.popup
    L8_2 = L7_2
    L7_2 = L7_2.update_info
    L9_2 = L6_2
    L10_2 = {}
    L11_2 = TRSTR
    L12_2 = "global_sale.title_"
    L13_2 = A0_2.postfix
    L12_2 = L12_2 .. L13_2
    L11_2 = L11_2[L12_2]
    L10_2.header = L11_2
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = A0_2.popup
    L7_2 = L7_2.root
    L8_2 = L7_2
    L7_2 = L7_2.show_on_widget
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
end

L18_1.show_popup = L25_1
return L18_1
