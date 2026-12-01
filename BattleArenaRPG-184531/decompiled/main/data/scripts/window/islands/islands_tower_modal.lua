local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.modal_base"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.notification_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.animation"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L5_1
L9_1 = L9_1(L10_1)
L9_1.parent_visible = true
L9_1.name = "islands_tower_modal"

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/islands/islands_tower_window.layout"
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.islands
  L3_2 = L1_2
  L2_2 = L1_2.get_level_def
  L2_2 = L2_2(L3_2)
  A0_2.level_def = L2_2
  L2_2 = A0_2.level_def
  L2_2 = L2_2.level
  L2_2 = L2_2 + 1
  L3_2 = L2_1.islands_levels
  L3_2 = L3_2.by_level
  L3_2 = L3_2[L2_2]
  A0_2.next_level_def = L3_2
  A0_2.enable = true
  A0_2.island_unlocked = nil
  A0_2.next_island_unlock = nil
  L3_2 = ipairs
  L4_2 = L2_1.islands_map
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.island
    L9_2 = L8_2.unlock_level
    L10_2 = A0_2.level_def
    L10_2 = L10_2.level
    if L9_2 > L10_2 then
      L9_2 = A0_2.next_island_unlock
      if L9_2 then
        L9_2 = L8_2.unlock_level
        L10_2 = A0_2.next_island_unlock
        L10_2 = L10_2.unlock_level
        if not (L9_2 < L10_2) then
          goto lbl_47
        end
      end
      A0_2.next_island_unlock = L8_2
      L9_2 = log
      L9_2 = L9_2.debug
      L10_2 = "select next unlock island:"
      L11_2 = L8_2.id
      L9_2(L10_2, L11_2)
    end
    ::lbl_47::
  end
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L6_1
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
  A0_2.popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_icon
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_info_panel
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_price_panel
  L1_2(L2_2)
end

L9_1.on_show = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.next_level_def
  if L1_2 then
    L1_2 = {}
    L2_2 = A0_2.next_level_def
    L2_2 = L2_2.level
    L1_2.level = L2_2
    L2_2 = A0_2.next_level_def
    L2_2 = L2_2.gold_mines
    L1_2.mine_gold = L2_2
    L2_2 = A0_2.next_level_def
    L2_2 = L2_2.relic_mines
    L1_2.mine_relic = L2_2
    L2_2 = A0_2.next_level_def
    L2_2 = L2_2.elixir_mines
    L1_2.mine_elixir = L2_2
    L2_2 = A0_2.next_level_def
    L2_2 = L2_2.max_attackpoints
    L1_2.attack = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.calc_shop_slots_for_level
    L4_2 = A0_2.next_level_def
    L4_2 = L4_2.level
    L2_2 = L2_2(L3_2, L4_2)
    L1_2.shop_slots = L2_2
    return L1_2
  else
    L1_2 = nil
    return L1_2
  end
end

L9_1.get_next_level_def = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  if A3_2 then
    L4_2 = A3_2[A1_2]
    L5_2 = A2_2[A1_2]
    if L4_2 > L5_2 then
      L4_2 = "#29FF4D"
      return L4_2
    end
  end
  L4_2 = "#FFFFFF"
  return L4_2
end

L9_1.get_next_info_colour = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = Sandbox
  L1_2 = L1_2.ContainerBlend
  L1_2 = L1_2()
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "main_icon"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L7_1.load_skeleton_animation
  L4_2 = {}
  L4_2.skelet = "/images/scenes/islands/map/tower.nxa"
  L4_2.scale = 0.45
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2.controller
  L4_2(L5_2, L6_2)
  A0_2.skeleton = L3_2
  L4_2 = A0_2.skeleton
  L4_2 = L4_2.controller
  L5_2 = L4_2
  L4_2 = L4_2.StartAnimation
  L6_2 = "Idle"
  L7_2 = 0
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = {}
  L5_2 = 40
  L6_2 = 58
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = L3_2.transform
  L5_2.Translate = L4_2
  L6_2 = L1_2
  L5_2 = L1_2.AddObject
  L7_2 = L3_2.container
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.setup_up_anim
  L7_2 = L1_2
  L5_2(L6_2, L7_2)
  L2_2.object = L1_2
end

L9_1.setup_icon = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L7_1.load_skeleton_animation
  L3_2 = {}
  L3_2.skelet = "/images/animations/islands_upgrade.nxa"
  L3_2.scale = 0.45
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = L2_2.controller
  L3_2(L4_2, L5_2)
  A0_2.anim_skeleton = L2_2
  L3_2 = {}
  L4_2 = 30
  L5_2 = 58
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = L2_2.transform
  L4_2.Translate = L3_2
  L5_2 = A1_2
  L4_2 = A1_2.AddObject
  L6_2 = L2_2.container
  L4_2(L5_2, L6_2)
  L4_2 = L2_2.container
  L4_2.Visible = false
end

L9_1.setup_up_anim = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.level_def
  L1_2 = L1_2.level
  L2_2 = {}
  L3_2 = "level"
  L4_2 = "attack"
  L5_2 = "mine_gold"
  L6_2 = "mine_relic"
  L7_2 = "mine_elixir"
  L8_2 = "shop_slots"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L2_2[4] = L6_2
  L2_2[5] = L7_2
  L2_2[6] = L8_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "header"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["islands.tower.header"]
  L5_2.level = L1_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L3_2 = {}
  L3_2.level = L1_2
  L4_2 = A0_2.level_def
  L4_2 = L4_2.gold_mines
  L3_2.mine_gold = L4_2
  L4_2 = A0_2.level_def
  L4_2 = L4_2.relic_mines
  L3_2.mine_relic = L4_2
  L4_2 = A0_2.level_def
  L4_2 = L4_2.elixir_mines
  L3_2.mine_elixir = L4_2
  L4_2 = A0_2.level_def
  L4_2 = L4_2.max_attackpoints
  L3_2.attack = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.calc_shop_slots_for_level
  L6_2 = L1_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.shop_slots = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.get_next_level_def
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.update_value
  L7_2 = L2_2
  L8_2 = L3_2
  L9_2 = L4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L9_1.setup_info_panel = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  if A3_2 then
    L4_2 = pairs
    L5_2 = A1_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = L8_2
      L12_2 = "_now"
      L11_2 = L11_2 .. L12_2
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = A2_2[L8_2]
      L9_2.caption = L10_2
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = L8_2
      L12_2 = "_up"
      L11_2 = L11_2 .. L12_2
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = A3_2[L8_2]
      if not L10_2 then
        L10_2 = ""
      end
      L9_2.caption = L10_2
      L10_2 = A0_2
      L9_2 = A0_2.get_next_info_colour
      L11_2 = L8_2
      L12_2 = A2_2
      L13_2 = A3_2
      L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
      L10_2 = A0_2.root
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = L8_2
      L13_2 = "_up"
      L12_2 = L12_2 .. L13_2
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L10_2
      L10_2 = L10_2.setProperty
      L12_2 = "TextColour"
      L13_2 = L9_2
      L10_2(L11_2, L12_2, L13_2)
    end
  else
    L4_2 = pairs
    L5_2 = A1_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = L8_2
      L12_2 = "_up"
      L11_2 = L11_2 .. L12_2
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = A2_2[L8_2]
      L9_2.caption = L10_2
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = L8_2
      L12_2 = "_now"
      L11_2 = L11_2 .. L12_2
      L9_2 = L9_2(L10_2, L11_2)
      L9_2.visible = false
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = L8_2
      L12_2 = "_arroy"
      L11_2 = L11_2 .. L12_2
      L9_2 = L9_2(L10_2, L11_2)
      L9_2.visible = false
    end
  end
end

L9_1.update_value = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L2_1.markets
  L2_2 = L2_2.by_name
  L2_2 = L2_2.islands
  L2_2 = L2_2.slots
  L3_2 = 0
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.unlock_level
    if L9_2 then
      L9_2 = L8_2.unlock_level
      if not (A1_2 >= L9_2) then
        goto lbl_21
      end
    end
    L9_2 = L8_2.count
    if not L9_2 then
      L9_2 = 1
    end
    L3_2 = L3_2 + L9_2
    ::lbl_21::
  end
  return L3_2
end

L9_1.calc_shop_slots_for_level = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.next_level_def
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "upgrade_panel"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "upgrade_button"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "max_level"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = true
    return
  end
  L1_2 = ipairs
  L2_2 = A0_2.next_level_def
  L2_2 = L2_2.cost
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L3_1.currency
    L6_2 = L6_2._tostring
    L7_2 = L5_2.currency
    L6_2 = L6_2[L7_2]
    L7_2 = L8_1.configure_purchase_button
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "need_"
    L11_2 = L6_2
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L5_2.amount
    L10_2 = L5_2.currency
    L7_2(L8_2, L9_2, L10_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.setup_upgrade_bnt
  L1_2(L2_2)
end

L9_1.setup_price_panel = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2.enable = true
  L1_2 = A0_2.next_level_def
  if not L1_2 then
    A0_2.enable = false
    L1_2 = TRSTR
    L1_2 = L1_2["inventory.MAXIMUM"]
    A0_2.reason = L1_2
  end
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = ipairs
  L3_2 = A0_2.next_level_def
  L3_2 = L3_2.cost
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L1_2
    L7_2 = L1_2.get_resource
    L9_2 = L6_2.currency
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L6_2.amount
    if L7_2 < L8_2 then
      A0_2.enable = false
      L8_2 = TRSTR
      L8_2 = L8_2["islands.tower.need_ressources"]
      A0_2.reason = L8_2
    end
  end
end

L9_1.check_upgade_enable = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.check_upgade_enable
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "upgrade_button"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.enable
  L1_2.stateSelected = L2_2
end

L9_1.setup_upgrade_bnt = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.enable
  if not L2_2 then
    L2_2 = A0_2.popup
    L3_2 = L2_2
    L2_2 = L2_2.show_on_widget
    L4_2 = A1_2
    L5_2 = A0_2.reason
    L2_2(L3_2, L4_2, L5_2)
  else
    L2_2 = A0_2.level_def
    L2_2 = L2_2.level
    L2_2 = L2_2 + 1
    L3_2 = L2_1.islands_levels
    L3_2 = L3_2.by_level
    L3_2 = L3_2[L2_2]
    if not L3_2 then
      return
    end
    L4_2 = ui_event_sound
    L5_2 = "tap_magic"
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.start_thread
    
    function L6_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
      L0_3 = L4_1.upgrade_islands
      L1_3 = {}
      L0_3 = L0_3(L1_3)
      L1_3 = L1_1.instance
      L2_3 = L1_3
      L1_3 = L1_3.execute
      L3_3 = L0_3
      L4_3 = true
      L1_3 = L1_3(L2_3, L3_3, L4_3)
      if L1_3 then
        L1_3 = ipairs
        L2_3 = L0_3.spent_resource
        L1_3, L2_3, L3_3 = L1_3(L2_3)
        for L4_3, L5_3 in L1_3, L2_3, L3_3 do
          L6_3 = application
          L6_3 = L6_3.stat
          L7_3 = L6_3
          L6_3 = L6_3.spent
          L8_3 = {}
          L9_3 = L3_1.currency
          L9_3 = L9_3._tostring
          L10_3 = L5_3.currency
          L9_3 = L9_3[L10_3]
          L8_3.currency = L9_3
          L9_3 = L5_3.amount
          L8_3.amount = L9_3
          L9_3 = {}
          L10_3 = "tower_upgrade"
          L11_3 = L2_2
          L9_3.k3 = L11_3
          L9_3[1] = L10_3
          L8_3.mechanics = L9_3
          L9_3 = L1_1.instance
          L9_3 = L9_3.model
          L9_3 = L9_3.user
          L9_3 = L9_3.resources
          L10_3 = L3_1.currency
          L10_3 = L10_3._tostring
          L11_3 = L5_3.currency
          L10_3 = L10_3[L11_3]
          L9_3 = L9_3[L10_3]
          L8_3.value = L9_3
          L6_3(L7_3, L8_3)
        end
        L1_3 = L1_1.instance
        L1_3 = L1_3.model
        L1_3 = L1_3.islands
        L3_3 = L1_3
        L2_3 = L1_3.get_level_def
        L2_3 = L2_3(L3_3)
        A0_2.level_def = L2_3
        L2_3 = A0_2.next_island_unlock
        if L2_3 then
          L2_3 = A0_2.next_island_unlock
          L2_3 = L2_3.unlock_level
          L3_3 = A0_2.level_def
          L3_3 = L3_3.level
          if L2_3 == L3_3 then
            L2_3 = A0_2.next_island_unlock
            A0_2.island_unlocked = L2_3
            L2_3 = A0_2
            L3_3 = L2_3
            L2_3 = L2_3.close
            L2_3(L3_3)
            return
          end
        end
        L2_3 = A0_2.level_def
        L2_3 = L2_3.level
        L2_3 = L2_3 + 1
        L3_3 = L2_1.islands_levels
        L3_3 = L3_3.by_level
        L3_3 = L3_3[L2_3]
        A0_2.next_level_def = L3_3
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.setup_info_panel
        L3_3(L4_3)
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.setup_price_panel
        L3_3(L4_3)
        L3_3 = A0_2.anim_skeleton
        if L3_3 then
          L3_3 = A0_2.anim_skeleton
          L3_3 = L3_3.container
          L3_3.Visible = true
          L3_3 = A0_2.anim_skeleton
          L3_3 = L3_3.controller
          L4_3 = L3_3
          L3_3 = L3_3.StartAnimation
          L5_3 = "Start"
          L6_3 = 1
          L3_3(L4_3, L5_3, L6_3)
        end
      end
    end
    
    L4_2(L5_2, L6_2)
  end
end

L9_1.on_upgrade_button_MouseButtonClick = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.on_close = L10_1
return L9_1
