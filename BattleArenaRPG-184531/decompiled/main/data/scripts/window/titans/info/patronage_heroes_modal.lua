local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.message_box"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.hero_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.defs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.actions"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.titans.info.patronage_choose_hero_modal"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.commands"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L1_1
L12_1 = L12_1(L13_1)
L12_1.name = "patronage_modal"
L12_1.parent_visible = true

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = L12_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L4_2(L5_2)
  A0_2.layout = "ui/titans/patronage_heroes_wnd.layout"
  A0_2._titan = A1_2
  L4_2 = L0_1.copy
  L5_2 = A2_2 or L5_2
  if not A2_2 then
    L5_2 = {}
  end
  L4_2 = L4_2(L5_2)
  A0_2.patronage = L4_2
  L4_2 = A0_2._titan
  L5_2 = L4_2
  L4_2 = L4_2.get_max_linked_heroes
  L4_2 = L4_2(L5_2)
  A0_2._max_connect = L4_2
  A0_2._skill_info = A3_2
end

L12_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
end

L12_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "wnd_title"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L0_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["titan_info.patronage.choose_title"]
  L5_2 = A0_2.patronage
  L5_2 = #L5_2
  L3_2.choose = L5_2
  L5_2 = A0_2._max_connect
  L3_2.max = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
end

L12_1.update_caption = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = L3_1.instance
  L2_2 = 1
  L3_2 = 3
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "cell_"
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L8_2 = L6_2
      L7_2 = L6_2.findSkinWidget
      L9_2 = "free_cell"
      L7_2 = L7_2(L8_2, L9_2)
      L9_2 = L6_2
      L8_2 = L6_2.findSkinWidget
      L10_2 = "hero_cell"
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "btn_"
      L12_2 = L5_2
      L11_2 = L11_2 .. L12_2
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = A0_2.patronage
      L10_2 = L10_2[L5_2]
      if L10_2 then
        L8_2.visible = true
        L7_2.visible = false
        L10_2 = L1_2.model
        L10_2 = L10_2.heroes
        L11_2 = A0_2.patronage
        L11_2 = L11_2[L5_2]
        L10_2 = L10_2[L11_2]
        L11_2 = L10_2
        L10_2 = L10_2.dump
        L10_2 = L10_2(L11_2)
        L11_2 = L4_1.fill_layout
        L12_2 = L8_2
        L13_2 = L10_2
        L14_2 = {}
        L11_2(L12_2, L13_2, L14_2)
        L11_2 = L7_1.titans_settings
        L11_2 = L11_2.change_patronage_price
        L12_2 = L1_2.model
        L12_2 = L12_2.user
        L12_2 = L12_2.resources
        L12_2 = L12_2.gems
        if L11_2 > L12_2 then
          L13_2 = L8_1.colors
          L13_2 = L13_2.insufficient
          if L13_2 then
            goto lbl_57
          end
        end
        L13_2 = ""
        ::lbl_57::
        L14_2 = L0_1.format
        L15_2 = {}
        L16_2 = TRSTR
        L16_2 = L16_2["titan.patronage_skill.free"]
        L17_2 = L13_2
        L18_2 = L7_1.titans_settings
        L18_2 = L18_2.change_patronage_price
        L19_2 = "#ffffff"
        L17_2 = L17_2 .. L18_2 .. L19_2
        L15_2.cost = L17_2
        L15_2[1] = L16_2
        L14_2 = L14_2(L15_2)
        L9_2.caption = L14_2
      else
        L7_2.visible = true
        L8_2.visible = false
        L10_2 = TRSTR
        L10_2 = L10_2["choose_patronage.bnt_caption"]
        L9_2.caption = L10_2
      end
      L10_2 = A0_2._max_connect
      if L5_2 <= L10_2 then
        L9_2.stateSelected = true
        L7_2.multistate = 1
      else
        L9_2.stateSelected = false
        L7_2.multistate = 2
      end
      L10_2 = L6_1.setup_button_click
      L11_2 = L6_2
      
      function L12_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.on_hero_cell_click
        L3_3 = A0_3
        L4_3 = L5_2
        L1_3(L2_3, L3_3, L4_3)
      end
      
      L10_2(L11_2, L12_2)
      L10_2 = L6_1.setup_button_click
      L11_2 = L9_2
      
      function L12_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.on_hero_btn_click
        L3_3 = A0_3
        L4_3 = L5_2
        L1_3(L2_3, L3_3, L4_3)
      end
      
      L10_2(L11_2, L12_2)
    end
  end
  L2_2 = ""
  L3_2 = A0_2._skill_info
  L3_2 = L3_2.level
  if L3_2 then
    L3_2 = L0_1.format
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2["titans.connection_skill.lv_format"]
    L6_2 = A0_2._skill_info
    L6_2 = L6_2.level
    L4_2.level = L6_2
    L4_2[1] = L5_2
    L3_2 = L3_2(L4_2)
    L4_2 = " ("
    L5_2 = L3_2
    L6_2 = ")"
    L2_2 = L4_2 .. L5_2 .. L6_2
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "skill_name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._skill_info
  L4_2 = L4_2.name
  L5_2 = L2_2
  L4_2 = L4_2 .. L5_2
  L3_2.caption = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "skill_descr"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._skill_info
  L4_2 = L4_2.description
  L3_2.caption = L4_2
  L4_2 = A0_2
  L3_2 = A0_2.update_caption
  L3_2(L4_2)
end

L12_1.setup_window = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.patronage
  L3_2 = L3_2[A2_2]
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_popup
    L5_2 = A1_2
    L6_2 = TRSTR
    L6_2 = L6_2["titan_info.patronage_skill.need_cancel"]
    L3_2(L4_2, L5_2, L6_2)
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.show_choose_modal
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L12_1.on_hero_cell_click = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.patronage
  L3_2 = L3_2[A2_2]
  if L3_2 then
    L3_2 = L3_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.user
    L3_2 = L3_2.resources
    L3_2 = L3_2.gems
    L4_2 = L7_1.titans_settings
    L4_2 = L4_2.change_patronage_price
    if L3_2 < L4_2 then
      L5_2 = L9_1.need_more_gems
      L6_2 = {}
      L6_2.cost = L4_2
      
      function L7_2()
        local L0_3, L1_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.setup_window
        L0_3(L1_3)
      end
      
      L6_2.wait_callback = L7_2
      L5_2(L6_2)
      return
    end
    L6_2 = A0_2
    L5_2 = A0_2.start_thread
    
    function L7_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = L0_1.format
      L1_3 = {}
      L2_3 = TRSTR
      L2_3 = L2_3["titan_info.patronage_skill.cancel_alert.text"]
      L3_3 = L4_2
      L4_3 = TRSTR
      L4_3 = L4_3.icon_gems
      L3_3 = L3_3 .. L4_3
      L1_3.cost = L3_3
      L1_3[1] = L2_3
      L0_3 = L0_3(L1_3)
      L1_3 = L2_1.show_and_wait
      L2_3 = {}
      L3_3 = TRSTR
      L3_3 = L3_3["titan_info.patronage_skill.alert.title"]
      L2_3.title = L3_3
      L2_3.text = L0_3
      L3_3 = {}
      L4_3 = TRSTR
      L4_3 = L4_3["rune.alert.aply"]
      L3_3.text = L4_3
      L2_3.ok = L3_3
      L3_3 = {}
      L4_3 = TRSTR
      L4_3 = L4_3.cancel
      L3_3.caption = L4_3
      L3_3.red = true
      L2_3.cancel = L3_3
      L1_3 = L1_3(L2_3)
      res = L1_3
      L1_3 = res
      if L1_3 == "ok" then
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.set_patronage
        L3_3 = A0_2.patronage
        L4_3 = A2_2
        L3_3 = L3_3[L4_3]
        L4_3 = true
        L1_3(L2_3, L3_3, L4_3)
      end
    end
    
    L5_2(L6_2, L7_2)
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.show_choose_modal
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L12_1.on_hero_btn_click = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2._max_connect
  if A2_2 > L3_2 then
    L3_2 = 1
    L4_2 = ipairs
    L5_2 = L7_1.titans_connection_skill
    L5_2 = L5_2.by_rank_sorted
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.count
      if A2_2 >= L9_2 then
        L3_2 = L8_2.rank
        L9_2 = L8_2.count
        if L9_2 == A2_2 then
          break
        end
      end
    end
    L4_2 = L0_1.format
    L5_2 = {}
    L6_2 = TRSTR
    L6_2 = L6_2["hero_info.skill_requirement_format"]
    L7_2 = L8_1.titan_rank_to_color
    L8_2 = L3_2
    L7_2 = L7_2(L8_2)
    L8_2 = "["
    L9_2 = L8_1.titan_rank_to_name
    L10_2 = L3_2
    L9_2 = L9_2(L10_2)
    L10_2 = "]"
    L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2
    L5_2.quality = L7_2
    L5_2[1] = L6_2
    L4_2 = L4_2(L5_2)
    L6_2 = A0_2
    L5_2 = A0_2.show_popup
    L7_2 = A1_2
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
    return
  else
    L4_2 = A0_2
    L3_2 = A0_2.start_thread
    
    function L5_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = L10_1
      L1_3 = A0_2._titan
      L2_3 = A0_2.patronage
      L0_3 = L0_3(L1_3, L2_3)
      L2_3 = L0_3
      L1_3 = L0_3.show
      L1_3(L2_3)
      L2_3 = L0_3
      L1_3 = L0_3.wait_close
      L1_3(L2_3)
      L1_3 = L0_3.accepted
      if L1_3 then
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.set_patronage
        L3_3 = L0_3.choosen_unit
        L3_3 = L3_3.id
        L4_3 = false
        L1_3(L2_3, L3_3, L4_3)
      end
    end
    
    L3_2(L4_2, L5_2)
  end
end

L12_1.show_choose_modal = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = L11_1.set_titan_patronage_link
  L4_2 = {}
  L4_2.unit_id = A1_2
  L5_2 = A0_2._titan
  L5_2 = L5_2.id
  L4_2.titan_id = L5_2
  L4_2.delete = A2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.execute
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L4_2 = ipairs
  L5_2 = L3_2.remove_connect
  if not L5_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = application
    L9_2 = L9_2.stat
    L10_2 = L9_2
    L9_2 = L9_2.send_event
    L11_2 = "gain"
    L12_2 = {}
    L13_2 = "unequip_hero"
    L14_2 = tostring
    L15_2 = L8_2
    L14_2 = L14_2(L15_2)
    L12_2.k1 = L14_2
    L12_2.type = "items"
    L12_2.sub_type = "titan"
    L14_2 = A0_2._titan
    L14_2 = L14_2.id
    L12_2.item = L14_2
    L12_2.count = 1
    L12_2[1] = L13_2
    L9_2(L10_2, L11_2, L12_2)
  end
  L4_2 = ipairs
  L5_2 = L3_2.new_connect
  if not L5_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = application
    L9_2 = L9_2.stat
    L10_2 = L9_2
    L9_2 = L9_2.send_event
    L11_2 = "spent"
    L12_2 = {}
    L13_2 = "equip_hero"
    L14_2 = tostring
    L15_2 = L8_2
    L14_2 = L14_2(L15_2)
    L12_2.k1 = L14_2
    L12_2.type = "items"
    L12_2.sub_type = "titan"
    L14_2 = A0_2._titan
    L14_2 = L14_2.id
    L12_2.item = L14_2
    L12_2.count = 1
    L12_2[1] = L13_2
    L9_2(L10_2, L11_2, L12_2)
  end
  L4_2 = A0_2._titan
  L5_2 = L4_2
  L4_2 = L4_2.get_patronage_units
  L4_2 = L4_2(L5_2)
  A0_2.patronage = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.setup_window
  L4_2(L5_2)
end

L12_1.set_patronage = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L5_1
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
    A0_2.popup = L3_2
  end
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L12_1.show_popup = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L12_1.on_close = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.world_change
  if L2_2 then
    L2_2 = L3_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.titans
    L3_2 = A0_2._titan
    L3_2 = L3_2.id
    L2_2 = L2_2[L3_2]
    A0_2._titan = L2_2
    L2_2 = A0_2._titan
    L3_2 = L2_2
    L2_2 = L2_2.get_patronage_units
    L2_2 = L2_2(L3_2)
    A0_2.patronage = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.setup_window
    L2_2(L3_2)
  end
end

L12_1.process_events = L13_1
return L12_1
