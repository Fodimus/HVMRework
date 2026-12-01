local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.hero_info.hero_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.anim.icon"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.isometric_tutor.hero_item_modal"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.actions"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L7_1.name = "tutorial_hero_modal"
L8_1 = require
L9_1 = "window.actions.hero_info_panel_class"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.isometric_tutor.hero_item_info_modal"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L8_1
L10_1 = L10_1(L11_1)

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.window
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3
    L0_3 = L9_1
    L1_3 = A1_2
    L2_3 = A0_2.hero_data
    L0_3 = L0_3(L1_3, L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.fill_stats
    L1_3(L2_3)
  end
  
  L2_2(L3_2, L4_2)
end

L10_1.show_hero_equip_modal = L11_1
L7_1.hero_info_panel_class = L10_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L7_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.skip_promote_modal = true
end

L7_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.hide_find_stones_btn
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "tabs_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L7_1.on_show = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.available
  L3_2 = L2_2
  L2_2 = L2_2.get_equip_info
  L4_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  L5_2 = L2_2
  L6_2 = nil
  L7_2 = nil
  return L5_2, L6_2, L7_2
end

L7_1.get_equip_info = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "get_herostone"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L1_2.visible = false
  end
end

L7_1.hide_find_stones_btn = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.fill_data
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.hide_find_stones_btn
  L1_2(L2_2)
end

L7_1.fill_data = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.hero
  L3_2 = A1_2.equiped
  L4_2 = L4_1
  L5_2 = A1_2
  L6_2 = A0_2.hero_data
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.show
  L5_2(L6_2)
  L5_2 = A0_2.thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = L4_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.fill_data
    L0_3(L1_3)
    L0_3 = A0_2.hero_data
    L0_3 = L0_3.equip
    L1_3 = A1_2.idx
    L0_3 = L0_3[L1_3]
    if not L0_3 then
      L0_3 = {}
      L0_3.id = 0
    end
    L1_3 = L3_2
    if not L1_3 then
      L1_3 = L0_3.id
      L2_3 = A1_2.id
      if L1_3 == L2_3 then
        goto lbl_23
      end
    end
    do return end
    ::lbl_23::
    L1_3 = ui_event_sound
    L2_3 = "get_item"
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.show_upgrade_fly_popups
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.get_heroes_diff_attribs
    L5_3 = A0_2.hero
    L6_3 = L2_2
    L3_3 = L3_3(L4_3, L5_3, L6_3)
    L4_3 = A0_2.root
    L5_3 = L4_3
    L4_3 = L4_3.findWidget
    L6_3 = "equip_"
    L7_3 = A1_2.idx
    L6_3 = L6_3 .. L7_3
    L4_3, L5_3, L6_3, L7_3 = L4_3(L5_3, L6_3)
    L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3)
    L1_3 = L3_1.animate_widget
    L2_3 = A0_2.root
    L3_3 = L2_3
    L2_3 = L2_3.findWidget
    L4_3 = "a_equip_"
    L5_3 = A1_2.idx
    L4_3 = L4_3 .. L5_3
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = nil
    L4_3 = 1.2
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L5_2(L6_2, L7_2)
end

L7_1.click_equip_item = L11_1

function L11_1(A0_2, A1_2)
end

L7_1.on_power_line_MouseButtonClick = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L2_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_skillpoints_info
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.purchase_max
  if 0 < L5_2 then
    L5_2 = require
    L6_2 = "window.isometric_tutor.buy_skillpoints"
    L5_2 = L5_2(L6_2)
    L6_2 = L5_2
    L7_2 = {}
    L6_2 = L6_2(L7_2)
    L7_2 = L6_2
    L6_2 = L6_2.show
    L6_2(L7_2)
  else
    L5_2 = L0_1.ifind
    L6_2 = L6_1.vip_levels
    L6_2 = L6_2.by_level_sorted
    
    function L7_2(A0_3)
      local L1_3
      L1_3 = A0_3.buy_skillpoints_cd_reset
      L1_3 = 0 < L1_3
      return L1_3
    end
    
    L5_2, L6_2 = L5_2(L6_2, L7_2)
    L7_2 = L6_2.level
    L8_2 = L5_1.need_vip_level_tutorial
    L9_2 = {}
    L10_2 = L0_1.format
    L11_2 = {}
    L12_2 = TRSTR
    L12_2 = L12_2["hero_info.alert.purchase_skill_need_vip_level_format"]
    L11_2.level = L7_2
    L11_2[1] = L12_2
    L10_2 = L10_2(L11_2)
    L9_2.text = L10_2
    L8_2(L9_2)
  end
end

L7_1.on_get_skill_MouseButtonClick = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L5_1.need_more_gold_tutorial
  L3_2 = {}
  L3_2.cost = A1_2
  L2_2(L3_2)
end

L7_1.need_more_gold = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2
  L2_2 = A1_2.get_vip_level_settings
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.buy_skillpoints_cd_reset
  if 0 < L3_2 then
    L3_2 = L5_1.add_skillpoints
    L3_2()
  else
    L3_2 = L0_1.ifind
    L4_2 = L6_1.vip_levels
    L4_2 = L4_2.by_level_sorted
    
    function L5_2(A0_3)
      local L1_3
      L1_3 = A0_3.buy_skillpoints_cd_reset
      L1_3 = 0 < L1_3
      return L1_3
    end
    
    L3_2, L4_2 = L3_2(L4_2, L5_2)
    L5_2 = L4_2.level
    L6_2 = L5_1.need_vip_level_tutorial
    L7_2 = {}
    L8_2 = L0_1.format
    L9_2 = {}
    L10_2 = TRSTR
    L10_2 = L10_2["hero_info.alert.purchase_skill_need_vip_level_format"]
    L9_2.level = L5_2
    L9_2[1] = L10_2
    L8_2 = L8_2(L9_2)
    L7_2.text = L8_2
    L6_2(L7_2)
  end
end

L7_1.check_skillpoints_of_vip = L11_1

function L11_1(A0_2)
  local L1_2
end

L7_1.on_get_herostone_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2
end

L7_1.on_special_label_btn_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2
end

L7_1.load_hero_info_panel = L11_1

function L11_1(A0_2)
  local L1_2
end

L7_1.load_hero_info_panel = L11_1
return L7_1
