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
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.notification_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.anim.chest"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.resource_drop_label"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.name = "pets_summon_modal"

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/pets/pets_summon_window.layout"
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.pvp_arena
  L4_2 = L3_2
  L3_2 = L3_2.get_current_league
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._league = L3_2
  L3_2 = A0_2.resource_label
  if not L3_2 then
    L3_2 = L9_1
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "resource_panel"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = A0_2
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.resource_label = L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.prepare_anim
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.fill_summon_packs
  L3_2(L4_2)
end

L10_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1.on_show_modal = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.chest
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "chest_scene"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L4_1.assignments_summon
    L2_2 = L2_2.by_type_sorted
    L2_2 = L2_2[1]
    L3_2 = L2_2.chest_def
    L4_2 = L3_2.type
    L5_2 = L7_1
    L5_2 = L5_2()
    L7_2 = L5_2
    L6_2 = L5_2.load
    L8_2 = {}
    L8_2.type = L4_2
    L8_2.widget = L1_2
    L8_2.shadow = true
    L9_2 = {}
    L10_2 = L1_2.width
    L10_2 = L10_2 / 2
    L11_2 = L1_2.height
    L11_2 = L11_2 / 2
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L8_2.pos = L9_2
    L8_2.scale = 0.85
    L8_2.animation_name = "/images/animations/pet_summon.nxa"
    L6_2(L7_2, L8_2)
    L7_2 = L5_2
    L6_2 = L5_2.play
    L8_2 = "idle"
    L9_2 = true
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = L5_2._skeleton
    L6_2 = L6_2.transform
    L7_2 = L5_2._skeleton
    L7_2 = L7_2.transform
    L7_2 = L7_2.ScaleX
    L7_2 = -L7_2
    L6_2.ScaleX = L7_2
    A0_2.chest = L5_2
  end
end

L10_1.prepare_anim = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = ipairs
  L2_2 = L8_1.assignments_summon_type
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "pack_"
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L4_1.assignments_summon
    L7_2 = L7_2.by_type
    L7_2 = L7_2[L5_2]
    if L6_2 and L7_2 then
      L9_2 = L6_2
      L8_2 = L6_2.findWidget
      L10_2 = "descr"
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = "#fbcc0f"
      L10_2 = "1-"
      L11_2 = L7_2.pet_arena
      L12_2 = "#ffffff"
      L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
      L10_2 = L0_1.format
      L11_2 = {}
      L12_2 = TRSTR
      L12_2 = L12_2["pets.summon.descr"]
      L11_2.arena = L9_2
      L11_2[1] = L12_2
      L10_2 = L10_2(L11_2)
      L8_2.caption = L10_2
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_bnt
  L1_2(L2_2)
end

L10_1.fill_summon_packs = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.resources
  L2_2 = L2_2.pet_coins
  L3_2 = ipairs
  L4_2 = L8_1.assignments_summon_type
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = L7_2
    L11_2 = "_bnt"
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L4_1.assignments_summon
    L9_2 = L9_2.by_type
    L9_2 = L9_2[L7_2]
    if L8_2 and L9_2 then
      L10_2 = L9_2.price
      L11_2 = L9_2.need_arena
      if L2_2 < L10_2 then
        L12_2 = L3_1.colors
        L12_2 = L12_2.insufficient
        if L12_2 then
          goto lbl_32
        end
      end
      L12_2 = ""
      ::lbl_32::
      L8_2.stateSelected = true
      if not (L2_2 < L10_2) then
        L13_2 = A0_2._league
        if not (L11_2 > L13_2) then
          goto lbl_39
        end
      end
      L8_2.stateSelected = false
      ::lbl_39::
      L13_2 = L0_1.format
      L14_2 = {}
      L15_2 = L12_2
      L16_2 = L10_2
      L17_2 = "#ffffff"
      L18_2 = TRSTR
      L18_2 = L18_2.icon_pet_coins
      L15_2 = L15_2 .. L16_2 .. L17_2 .. L18_2
      L14_2[1] = L15_2
      L13_2 = L13_2(L14_2)
      L8_2.caption = L13_2
    end
  end
end

L10_1.update_bnt = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.item_popup
  if not L3_2 then
    L3_2 = L6_1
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
    A0_2.item_popup = L3_2
  end
  L3_2 = A0_2.item_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L10_1.show_popup = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.on_summon_bnt_click
  L4_2 = A1_2
  L5_2 = L8_1.assignments_summon_type
  L5_2 = L5_2.common
  L2_2(L3_2, L4_2, L5_2)
end

L10_1.on_common_bnt_MouseButtonClick = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.on_summon_bnt_click
  L4_2 = A1_2
  L5_2 = L8_1.assignments_summon_type
  L5_2 = L5_2.rare
  L2_2(L3_2, L4_2, L5_2)
end

L10_1.on_rare_bnt_MouseButtonClick = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.on_summon_bnt_click
  L4_2 = A1_2
  L5_2 = L8_1.assignments_summon_type
  L5_2 = L5_2.epic
  L2_2(L3_2, L4_2, L5_2)
end

L10_1.on_epic_bnt_MouseButtonClick = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L8_1.assignments_summon_type
  L3_2 = L3_2._tostring
  L3_2 = L3_2[A2_2]
  L4_2 = L4_1.assignments_summon
  L4_2 = L4_2.by_type
  L4_2 = L4_2[L3_2]
  L5_2 = L4_2.need_arena
  L6_2 = A0_2._league
  if L5_2 > L6_2 then
    L6_2 = A0_2
    L5_2 = A0_2.show_popup
    L7_2 = A1_2
    L8_2 = L0_1.format
    L9_2 = {}
    L10_2 = TRSTR
    L10_2 = L10_2["pets.summon.need_arena"]
    L11_2 = L4_2.need_arena
    L9_2.level = L11_2
    L9_2[1] = L10_2
    L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2)
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    return
  end
  L5_2 = L2_1.instance
  L6_2 = L5_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.resources
  L6_2 = L6_2.pet_coins
  L7_2 = L4_2.price
  if L6_2 < L7_2 then
    L8_2 = A0_2
    L7_2 = A0_2.show_need_more_stone
    L7_2(L8_2)
    return
  end
  L8_2 = A0_2
  L7_2 = A0_2.do_summon
  L9_2 = A2_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
end

L10_1.on_summon_bnt_click = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = {}
  L4_2 = "pet"
  L5_2 = tostring
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L3_2.k1 = L5_2
  L3_2[1] = L4_2
  L4_2 = application
  L4_2 = L4_2.stat
  L5_2 = L4_2
  L4_2 = L4_2.spent
  L6_2 = {}
  L7_2 = A2_2.price
  L6_2.amount = L7_2
  L6_2.currency = "pet_coins"
  L6_2.mechanics = L3_2
  L7_2 = L2_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.user
  L7_2 = L7_2.resources
  L7_2 = L7_2.pet_coins
  L6_2.value = L7_2
  L4_2(L5_2, L6_2)
  L4_2 = L5_1.open_pet_chest
  L5_2 = {}
  L5_2.type = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L4_2.dnt_show_spent = L5_2
  L5_2 = L4_2.dnt_show_spent
  L5_2.pet_coins = true
  L5_2 = L2_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.execute_drop
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.update_bnt
    L6_2(L7_2)
    L7_2 = A0_2
    L6_2 = A0_2.animated_take
    L8_2 = L5_2
    L9_2 = L4_2
    L10_2 = L3_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
  end
end

L10_1.do_summon = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = A0_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    A0_2.lock = true
    L0_3 = L3_1.stat_rewards
    L1_3 = A2_2.rewards
    L2_3 = A3_2
    L0_3(L1_3, L2_3)
    L0_3 = A2_2.chest
    L1_3 = A0_2.root
    L2_3 = L1_3
    L1_3 = L1_3.findWidget
    L3_3 = "chest_scene"
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = {}
    L3_3 = L1_3.absolutePosition
    L3_3 = L3_3.left
    L4_3 = L1_3.width
    L4_3 = L4_3 / 2
    L3_3 = L3_3 + L4_3
    L4_3 = L1_3.absolutePosition
    L4_3 = L4_3.top
    L5_3 = L1_3.height
    L5_3 = L5_3 / 2
    L4_3 = L4_3 + L5_3
    L2_3[1] = L3_3
    L2_3[2] = L4_3
    L3_3 = require
    L4_3 = "window.pets.pets_chest_opening_modal"
    L3_3 = L3_3(L4_3)
    L4_3 = L3_3
    L5_3 = {}
    L6_3 = L0_3.type
    L5_3.type = L6_3
    L6_3 = L0_3.level
    L5_3.league = L6_3
    L5_3.chest_pos = L2_3
    L5_3.scale = 0.2
    L6_3 = {}
    L7_3 = A2_2.rewards
    L6_3[1] = L7_3
    L7_3 = A1_2
    L8_3 = {}
    L9_3 = A2_2.chest_price
    L8_3.price = L9_3
    L9_3 = A2_2.summon_type
    L8_3.type = L9_3
    L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3)
    L6_3 = L4_3
    L5_3 = L4_3.show
    L5_3(L6_3)
    L6_3 = L4_3
    L5_3 = L4_3.wait_close
    L5_3(L6_3)
    L5_3 = A1_2
    L6_3 = L5_3
    L5_3 = L5_3.free
    L5_3(L6_3)
    A0_2.lock = nil
  end
  
  L4_2(L5_2, L6_2)
end

L10_1.animated_take = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.resource_label
  if L1_2 then
    L1_2 = A0_2.resource_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2.resource_label = nil
  end
  L1_2 = A0_2.item_popup
  if L1_2 then
    L1_2 = A0_2.item_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1.on_close = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.lock
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L10_1.on_close_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "window.pets.need_more_stone_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L10_1.show_need_more_stone = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "window.pets.all_pets_wnd"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L10_1.on_all_pets_MouseButtonClick = L11_1
return L10_1
