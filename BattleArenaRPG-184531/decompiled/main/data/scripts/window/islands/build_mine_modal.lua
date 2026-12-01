local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.modal_base"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.rewards_fill"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.animation"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.defs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.commands"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L3_1
L10_1 = L10_1(L11_1)
L11_1 = {}
L11_1.elixir = 1
L11_1.gold = 2
L11_1.relic = 3

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/islands/build_mine_window.layout"
end

L10_1._init = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.show
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.mine_id = A1_2
end

L10_1.show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L5_1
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
  A0_2.notification_popup = L1_2
  L1_2 = {}
  A0_2.mines_list = L1_2
  L1_2 = ipairs
  L2_2 = L7_1.islands_mines
  L2_2 = L2_2.by_id_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = A0_2.mines_list
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
  L1_2 = table
  L1_2 = L1_2.sort
  L2_2 = A0_2.mines_list
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.type
    L2_3 = L11_1[L2_3]
    if not L2_3 then
      L2_3 = 0
    end
    L3_3 = A1_3.type
    L3_3 = L11_1[L3_3]
    if not L3_3 then
      L3_3 = 0
    end
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "mines_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._list_delegate
  if L2_2 then
    L2_2 = A0_2._list_delegate
    L3_2 = A0_2.mines_list
    L2_2.mines_list = L3_2
  else
    L3_2 = A0_2
    L2_2 = A0_2.fill_mines
    L4_2 = A0_2.mines_list
    L5_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    A0_2._list_delegate = L2_2
  end
  L2_2 = A0_2._list_delegate
  L2_2.list = L1_2
  L2_2 = A0_2._list_delegate
  L1_2.delegate = L2_2
  L1_2.scroll = 0
end

L10_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2
  return
end

L10_1.get_mines = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.islands
  L3_2 = L2_2
  L2_2 = L2_2.get_level_def
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2
  L4_2 = "_mines"
  L3_2 = L3_2 .. L4_2
  L3_2 = L2_2[L3_2]
  return L3_2
end

L10_1.get_mines_count = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.islands
  L3_2 = L2_2
  L2_2 = L2_2.get_mine_count
  L4_2 = A1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  return L2_2
end

L10_1.get_builded_mines = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.islands
  L2_2 = L1_2
  L1_2 = L1_2.get_placed_mines
  return L1_2(L2_2)
end

L10_1.get_all_builded_mines = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.islands
  L2_2 = L1_2
  L1_2 = L1_2.get_level_def
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.mines_limit
  return L1_2
end

L10_1.get_all_builded_mines_limit = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_mines_count
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_builded_mines
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2 - L3_2
  L3_2 = 0 < L2_2
  return L3_2
end

L10_1.check_mine_available = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_all_builded_mines
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_all_builded_mines_limit
  L2_2 = L2_2(L3_2)
  L1_2 = L1_2 >= L2_2
  return L1_2
end

L10_1.check_all_builded_mines_limit = L12_1

function L12_1(A0_2, A1_2)
  local L2_2
  L2_2 = L7_1.islands_mines
  L2_2 = L2_2.by_type
  L2_2 = L2_2[A1_2]
  L2_2 = L2_2.levels
  L2_2 = L2_2[1]
  L2_2 = L2_2.cost
  return L2_2
end

L10_1.get_mine_resource_require = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.get_mine_resource_require
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L3_2
    L9_2 = L3_2.get_resource
    L11_2 = L8_2.currency
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L8_2.amount
    if L9_2 < L10_2 then
      L10_2 = false
      return L10_2
    end
  end
  L4_2 = true
  return L4_2
end

L10_1.check_require_resources = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L7_1.islands_levels
  L2_2 = L2_2.by_level_sorted
  L3_2 = L1_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.islands
  L4_2 = L3_2
  L3_2 = L3_2.get_level
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2[L3_2]
  L5_2 = A1_2
  L6_2 = "_mines"
  L5_2 = L5_2 .. L6_2
  L5_2 = L4_2[L5_2]
  L6_2 = L3_2 + 1
  L7_2 = #L2_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L2_2[L9_2]
    L11_2 = A1_2
    L12_2 = "_mines"
    L11_2 = L11_2 .. L12_2
    L10_2 = L10_2[L11_2]
    if L5_2 < L10_2 then
      return L9_2
    end
  end
end

L10_1.count_need_level = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = Sandbox
  L3_2 = L3_2.ContainerBlend
  L3_2 = L3_2()
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "mine_icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = "mine_"
  L6_2 = A2_2
  L7_2 = ".nxa"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L6_2 = L6_1.load_skeleton_animation
  L7_2 = {}
  L8_2 = "/images/scenes/islands/map/"
  L9_2 = L5_2
  L8_2 = L8_2 .. L9_2
  L7_2.skelet = L8_2
  L7_2.scale = 0.3
  L6_2 = L6_2(L7_2)
  L7_2 = "skeleton_"
  L8_2 = A2_2
  L7_2 = L7_2 .. L8_2
  L8_2 = A0_2.thread
  L9_2 = L8_2
  L8_2 = L8_2.AddThread
  L10_2 = L6_2.controller
  L8_2(L9_2, L10_2)
  A0_2[L7_2] = L6_2
  L8_2 = A0_2[L7_2]
  L8_2 = L8_2.controller
  L9_2 = L8_2
  L8_2 = L8_2.StartAnimation
  L10_2 = "Idle"
  L11_2 = 0
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = {}
  L9_2 = 30
  L10_2 = 28
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = L6_2.transform
  L9_2.Translate = L8_2
  L4_2.object = L3_2
  L10_2 = L3_2
  L9_2 = L3_2.AddObject
  L11_2 = L6_2.container
  L9_2(L10_2, L11_2)
end

L10_1.setup_icon = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["islands.mine_building.build_btn"]
  return L1_2
end

L10_1.get_build_bnt_text = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "mine_type_lbl"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L5_2 = "islands.mine_"
  L6_2 = A2_2.type
  L7_2 = ".name"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2 = L4_2[L5_2]
  L3_2.caption = L4_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "mine_descr_lbl"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L5_2 = "islands.mine_"
  L6_2 = A2_2.type
  L7_2 = ".descr"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2 = L4_2[L5_2]
  L3_2.caption = L4_2
  L4_2 = A0_2
  L3_2 = A0_2.setup_icon
  L5_2 = A1_2
  L6_2 = A2_2.type
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "mine_count_lbl"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["islands.mine_building.counter"]
  L8_2 = A0_2
  L7_2 = A0_2.get_builded_mines
  L9_2 = A2_2.type
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.build = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.get_mines_count
  L9_2 = A2_2.type
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.amount = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L4_2 = A0_2
  L3_2 = A0_2.check_require_resources
  L5_2 = A2_2.type
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = ""
    if L4_2 then
      goto lbl_53
    end
  end
  L4_2 = L2_1.colors
  L4_2 = L4_2.insufficient
  ::lbl_53::
  L6_2 = A0_2
  L5_2 = A0_2.get_mine_resource_require
  L7_2 = A2_2.type
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "price_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.destroyAllChilds
  L7_2(L8_2)
  L7_2 = {}
  L7_2.centre_align = true
  L8_2 = L4_1.fill_requires
  L9_2 = L6_2
  L10_2 = L5_2
  L11_2 = L7_2
  L8_2(L9_2, L10_2, L11_2)
  L9_2 = A0_2
  L8_2 = A0_2.check_mine_available
  L10_2 = A2_2.type
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "build_btn"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = A1_2
  L10_2 = A1_2.findWidget
  L12_2 = "mine_require_lbl"
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.visible = L8_2
  L11_2 = not L8_2
  L10_2.visible = L11_2
  if L8_2 then
    L9_2.stateSelected = L3_2
    L12_2 = A0_2
    L11_2 = A0_2.get_build_bnt_text
    L11_2 = L11_2(L12_2)
    L9_2.caption = L11_2
  else
    L11_2 = L1_1.instance
    L11_2 = L11_2.model
    L11_2 = L11_2.islands
    L12_2 = L11_2
    L11_2 = L11_2.get_level
    L11_2 = L11_2(L12_2)
    L12_2 = L7_1.islands_levels
    L12_2 = L12_2.by_level_sorted
    L12_2 = #L12_2
    if L11_2 == L12_2 then
      L12_2 = TRSTR
      L12_2 = L12_2["islands.mine_building.amount_require"]
      L10_2.caption = L12_2
    else
      L13_2 = A0_2
      L12_2 = A0_2.count_need_level
      L14_2 = A2_2.type
      L12_2 = L12_2(L13_2, L14_2)
      if L12_2 then
        L13_2 = L0_1.format
        L14_2 = {}
        L15_2 = TRSTR
        L15_2 = L15_2["islands.mine_building.tower_require"]
        L14_2.level = L12_2
        L14_2[1] = L15_2
        L13_2 = L13_2(L14_2)
        L10_2.caption = L13_2
      else
        L13_2 = TRSTR
        L13_2 = L13_2["islands.mine_building.amount_require"]
        L10_2.caption = L13_2
      end
    end
  end
end

L10_1.fill_cell = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = {}
  L3_2.mines_list = A1_2
  L3_2.window = A0_2
  
  function L4_2(A0_3)
    local L1_3
    L1_3 = A0_3.mines_list
    L1_3 = #L1_3
    return L1_3
  end
  
  L3_2.getItemsCount = L4_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.mines_list
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L3_2.getItemData = L4_2
  
  function L4_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L3_3 = MyGUI
    L3_3 = L3_3.LayoutManager
    L3_3 = L3_3.getInstancePtr
    L3_3 = L3_3()
    L4_3 = L3_3
    L3_3 = L3_3.loadLayout
    L5_3 = "ui/islands/build_mine_cell.layout"
    L6_3 = ""
    L7_3 = A1_3
    L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3)
    if not L3_3 then
      L4_3 = nil
      return L4_3
    end
    L4_3 = L3_3[1]
    L6_3 = L4_3
    L5_3 = L4_3.findWidget
    L7_3 = "build_btn"
    L5_3 = L5_3(L6_3, L7_3)
    L7_3 = L5_3
    L6_3 = L5_3.eventMouseButtonClick
    
    function L8_3()
      local L0_4, L1_4, L2_4, L3_4
      L0_4 = L3_2
      L1_4 = L0_4
      L0_4 = L0_4.on_build_clicked
      L2_4 = A1_3
      L3_4 = L5_3
      L0_4(L1_4, L2_4, L3_4)
    end
    
    L6_3(L7_3, L8_3)
    return L4_3
  end
  
  L3_2.createWidget = L4_2
  
  function L4_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L3_3 = A0_3.window
    L4_3 = L3_3
    L3_3 = L3_3.check_require_resources
    L5_3 = A2_3.type
    L3_3 = L3_3(L4_3, L5_3)
    if L3_3 then
      L4_3 = L1_1.instance
      L4_3 = L4_3.model
      L4_3 = L4_3.islands
      L5_3 = A0_3.window
      L5_3 = L5_3.mine_id
      L4_3 = L4_3[L5_3]
      L5_3 = L1_1.instance
      L6_3 = L5_3
      L5_3 = L5_3.server_time
      L5_3 = L5_3(L6_3)
      L7_3 = L4_3
      L6_3 = L4_3.get_state
      L8_3 = L5_3
      L6_3 = L6_3(L7_3, L8_3)
      L7_3 = A0_3.window
      L8_3 = L7_3
      L7_3 = L7_3.start_thread
      
      function L9_3()
        local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4, L9_4, L10_4, L11_4, L12_4
        L0_4 = L6_3
        L1_4 = L8_1.islands_mining_state
        L1_4 = L1_4.none
        if L0_4 ~= L1_4 then
          L0_4 = require
          L1_4 = "window.islands.mine_change_alert"
          L0_4 = L0_4(L1_4)
          L1_4 = L0_4
          L2_4 = A0_3.window
          L2_4 = L2_4.mine_id
          L3_4 = A2_3.id
          L1_4 = L1_4(L2_4, L3_4)
          L3_4 = L1_4
          L2_4 = L1_4.show
          L2_4(L3_4)
          L3_4 = L1_4
          L2_4 = L1_4.wait_close
          L2_4(L3_4)
          L2_4 = L1_4.destroy
          if not L2_4 then
            return
          end
          L2_4 = ui_event_sound
          L3_4 = "tap_arsenal"
          L2_4(L3_4)
          L2_4 = A0_3.window
          L2_4 = L2_4._prev_modal
          if L2_4 then
            L2_4 = A0_3.window
            L2_4 = L2_4._prev_modal
            L2_4.change = true
            L2_4 = A0_3.window
            L3_4 = L2_4
            L2_4 = L2_4.close
            L2_4(L3_4)
          end
        else
          L0_4 = L9_1.place_mine
          L1_4 = {}
          L2_4 = A0_3.window
          L2_4 = L2_4.mine_id
          L1_4.place_id = L2_4
          L2_4 = A2_3.id
          L1_4.mine_id = L2_4
          L0_4 = L0_4(L1_4)
          L1_4 = L1_1.instance
          L2_4 = L1_4
          L1_4 = L1_4.execute
          L3_4 = L0_4
          L1_4 = L1_4(L2_4, L3_4)
          if L1_4 then
            L1_4 = ipairs
            L2_4 = L0_4.spent_resource
            L1_4, L2_4, L3_4 = L1_4(L2_4)
            for L4_4, L5_4 in L1_4, L2_4, L3_4 do
              L6_4 = application
              L6_4 = L6_4.stat
              L7_4 = L6_4
              L6_4 = L6_4.spent
              L8_4 = {}
              L9_4 = L8_1.currency
              L9_4 = L9_4._tostring
              L10_4 = L5_4.currency
              L9_4 = L9_4[L10_4]
              L8_4.currency = L9_4
              L9_4 = L5_4.amount
              L8_4.amount = L9_4
              L9_4 = {}
              L10_4 = "mine_build"
              L11_4 = A2_3.type
              L9_4.k1 = L11_4
              L11_4 = L1_1.instance
              L11_4 = L11_4.model
              L11_4 = L11_4.islands
              L12_4 = L11_4
              L11_4 = L11_4.get_level
              L11_4 = L11_4(L12_4)
              L9_4.k3 = L11_4
              L9_4[1] = L10_4
              L8_4.mechanics = L9_4
              L9_4 = L1_1.instance
              L9_4 = L9_4.model
              L9_4 = L9_4.user
              L9_4 = L9_4.resources
              L10_4 = L8_1.currency
              L10_4 = L10_4._tostring
              L11_4 = L5_4.currency
              L10_4 = L10_4[L11_4]
              L9_4 = L9_4[L10_4]
              L8_4.value = L9_4
              L6_4(L7_4, L8_4)
            end
            L1_4 = ui_event_sound
            L2_4 = "tap_arsenal"
            L1_4(L2_4)
            L1_4 = A0_3.window
            L1_4.builded = true
            L1_4 = A0_3.window
            L2_4 = L1_4
            L1_4 = L1_4.close
            L1_4(L2_4)
          end
        end
      end
      
      L7_3(L8_3, L9_3)
    else
      L4_3 = A0_3.window
      L4_3 = L4_3.notification_popup
      L5_3 = L4_3
      L4_3 = L4_3.show_on_widget
      L6_3 = A1_3
      L7_3 = TRSTR
      L7_3 = L7_3["islands.mine_building.resources_require"]
      L4_3(L5_3, L6_3, L7_3)
    end
  end
  
  L3_2.build_mine = L4_2
  
  function L4_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L3_3 = A2_2
    L4_3 = L3_3
    L3_3 = L3_3.getIndexByWidget
    L5_3 = A1_3
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = A0_3.mines_list
    L5_3 = L3_3 + 1
    L4_3 = L4_3[L5_3]
    if L4_3 then
      L6_3 = A0_3
      L5_3 = A0_3.build_mine
      L7_3 = A2_3
      L8_3 = L4_3
      L5_3(L6_3, L7_3, L8_3)
    end
  end
  
  L3_2.on_build_clicked = L4_2
  
  function L4_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3
    L4_3 = A3_3.update
    if L4_3 then
      L4_3 = A0_3.window
      L5_3 = L4_3
      L4_3 = L4_3.fill_cell
      L6_3 = A1_3
      L7_3 = A2_3
      L4_3(L5_3, L6_3, L7_3)
    end
    L5_3 = A1_3
    L4_3 = A1_3.updateChilds
    L4_3(L5_3)
  end
  
  L3_2.updateWidget = L4_2
  
  function L4_2(A0_3, A1_3, A2_3)
  end
  
  L3_2.onItemClick = L4_2
  return L3_2
end

L10_1.fill_mines = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1.on_close = L12_1
return L10_1
