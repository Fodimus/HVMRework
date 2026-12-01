local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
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
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.iap"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.item_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.animation"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = require
L10_1 = "window.offers_shop.content_offer_pack"
L9_1, L10_1, L11_1, L12_1, L13_1 = L9_1(L10_1)
L8_1 = L8_1(L9_1, L10_1, L11_1, L12_1, L13_1)
L9_1 = 70
L10_1 = L0_1.class
L11_1 = L5_1.scroll_list_with_popup_delegate
L10_1 = L10_1(L11_1)
L10_1.widgetType = 1
L10_1.size = L9_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2._animate
  if L2_2 then
    return
  end
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "df_reward_cell_root"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_state
    L3_2 = L3_2(L4_2)
    A0_2.state = L3_2
    L4_2 = A0_2
    L3_2 = A0_2.updateWidget
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
    return
  end
  A0_2._animate = true
  L3_2 = 0.2
  L4_2 = L7_1.build_sequency
  L5_2 = {}
  L6_2 = {}
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.ControllerScaleY
  L9_2 = L2_2.Transform
  L8_2 = L8_2(L9_2)
  L7_2.Begin = 1
  L7_2.End = 0.05
  L7_2[1] = L8_2
  L6_2.time = L3_2
  
  function L8_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.get_state
    L0_3 = L0_3(L1_3)
    A0_2.state = L0_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.updateWidget
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L6_2.on_end = L8_2
  L6_2[1] = L7_2
  L7_2 = {}
  L8_2 = {}
  L9_2 = Sandbox
  L9_2 = L9_2.ControllerScaleY
  L10_2 = L2_2.Transform
  L9_2 = L9_2(L10_2)
  L8_2.Begin = 0.05
  L8_2.End = 1
  L8_2[1] = L9_2
  L7_2.time = L3_2
  
  function L9_2()
    local L0_3, L1_3
    A0_2._animate = nil
  end
  
  L7_2.on_end = L9_2
  L7_2[1] = L8_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2 = L4_2(L5_2)
  L6_2 = L4_2
  L5_2 = L4_2.Start
  L5_2(L6_2)
  L5_2 = L2_2.Thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
end

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2
  A0_2.layout = A4_2
  L5_2 = L10_1.baseclass
  L5_2 = L5_2._init
  L6_2 = A0_2
  L7_2 = A3_2
  L5_2(L6_2, L7_2)
  A0_2._parent = A1_2
  L5_2 = A2_2.next_offer_def
  if not L5_2 then
    L5_2 = {}
  end
  A0_2._def = L5_2
  L5_2 = A0_2._def
  L5_2 = L5_2.id
  A0_2.id = L5_2
  L5_2 = A0_2._def
  L5_2 = L5_2.available_purchase_count
  if not L5_2 then
    L5_2 = 0
  end
  A0_2.available_purchase_count = L5_2
  A0_2._data = A2_2
  L6_2 = A0_2
  L5_2 = A0_2.get_state
  L5_2 = L5_2(L6_2)
  A0_2.state = L5_2
end

L10_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._parent
  L1_2 = L1_2.need_purchase
  if L1_2 then
    L1_2 = A0_2._parent
    L1_2 = L1_2._data
    L2_2 = L1_2.offer_def
    if L2_2 then
      L2_2 = 2
      if L2_2 then
        goto lbl_14
      end
    end
    L2_2 = 1
    ::lbl_14::
    return L2_2
  else
    L1_2 = 3
    return L1_2
  end
end

L10_1.get_state = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = A0_2.layout
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "pack_base"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2
  if L3_2 then
    L6_2 = L3_2
    L5_2 = L3_2.eventMouseButtonClick
    
    function L7_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = L4_2._animate
      if L0_3 then
        return
      else
        L0_3 = L4_2._parent
        L1_3 = L0_3
        L0_3 = L0_3.check_avalible
        L0_3 = L0_3(L1_3)
        if L0_3 then
          L0_3 = L4_2._parent
          L1_3 = L0_3
          L0_3 = L0_3.on_purchase_click
          L2_3 = L4_2
          L3_3 = L2_2
          L0_3(L1_3, L2_3, L3_3)
        else
          L0_3 = L4_2._parent
          L0_3 = L0_3.res_fund_bonus_amount
          if 0 < L0_3 then
            L0_3 = L2_2
            L1_3 = L0_3
            L0_3 = L0_3.findWidget
            L2_3 = "info_container"
            L0_3 = L0_3(L1_3, L2_3)
            L1_3 = L4_2._parent
            L2_3 = L1_3
            L1_3 = L1_3.on_get_reward
            L3_3 = L0_3
            L1_3(L2_3, L3_3)
          end
        end
      end
    end
    
    L5_2(L6_2, L7_2)
  end
  L6_2 = L2_2
  L5_2 = L2_2.findWidget
  L7_2 = "take_reward"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L7_2 = L5_2
    L6_2 = L5_2.eventMouseButtonClick
    
    function L8_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = L4_2._animate
      if L0_3 then
        return
      end
      L0_3 = L2_2
      L1_3 = L0_3
      L0_3 = L0_3.findWidget
      L2_3 = "info_container"
      L0_3 = L0_3(L1_3, L2_3)
      L1_3 = L4_2._parent
      L2_3 = L1_3
      L1_3 = L1_3.on_get_reward
      L3_3 = L0_3
      L1_3(L2_3, L3_3)
    end
    
    L6_2(L7_2, L8_2)
  end
  L7_2 = L2_2
  L6_2 = L2_2.findWidget
  L8_2 = "buy"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.eventMouseButtonClick
    
    function L9_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = L4_2._animate
      if L0_3 then
        return
      end
      L0_3 = L4_2._parent
      L1_3 = L0_3
      L0_3 = L0_3.on_purchase_click
      L2_3 = L4_2
      L3_3 = L2_2
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L7_2(L8_2, L9_2)
  end
  return L2_2
end

L10_1.createWidget = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_state
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.state
  if L2_2 ~= L3_2 then
    L3_2 = L11_1
    L4_2 = A0_2
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  else
    L3_2 = A0_2._parent
    L4_2 = L3_2
    L3_2 = L3_2.update_item_widget
    L5_2 = A1_2
    L6_2 = A0_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L10_1.updateWidget = L12_1
L12_1 = L0_1.class
L13_1 = L5_1.scroll_list_with_popup_delegate
L12_1 = L12_1(L13_1)
L12_1.widgetType = 2
L12_1.size = L9_1

function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2
  A0_2.layout = A4_2
  L5_2 = L12_1.baseclass
  L5_2 = L5_2._init
  L6_2 = A0_2
  L7_2 = A3_2
  L5_2(L6_2, L7_2)
  A0_2._parent = A1_2
  L5_2 = A2_2.show_progress
  A0_2.show_progress = L5_2
  L5_2 = A2_2.id
  A0_2.id = L5_2
  L5_2 = A2_2.data
  A0_2._data = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.get_state
  L5_2 = L5_2(L6_2)
  A0_2.state = L5_2
end

L12_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._parent
  L1_2 = L1_2.next_rewards
  L2_2 = A0_2.id
  L1_2 = L1_2[L2_2]
  L2_2 = A0_2._parent
  L2_2 = L2_2.need_purchase
  if L2_2 then
    L2_2 = L1_2.add
    if L2_2 then
      L2_2 = 2
      return L2_2
    end
  end
  L2_2 = 1
  return L2_2
end

L12_1.get_state = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = A0_2.layout
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  return L2_2
end

L12_1.createWidget = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_state
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.state
  if L2_2 ~= L3_2 then
    L3_2 = L11_1
    L4_2 = A0_2
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  else
    L3_2 = A0_2._parent
    L4_2 = L3_2
    L3_2 = L3_2.update_level_reward_widget
    L5_2 = A1_2
    L6_2 = A0_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L12_1.updateWidget = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2._fund_type = nil
  A0_2._rt = nil
  A0_2._string_rt = nil
end

L8_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2._select_widget
  if L1_2 then
    L1_2 = A0_2.is_active
    if L1_2 then
      L1_2 = "#ffffff"
      if L1_2 then
        goto lbl_11
      end
    end
    L1_2 = "#1ec5f5"
    ::lbl_11::
    L2_2 = L8_1.baseclass
    L2_2 = L2_2.get_name
    L3_2 = A0_2
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2._data
    if L3_2 then
      L3_2 = A0_2._data
      L3_2 = L3_2.donate_level
      if 0 < L3_2 then
        L3_2 = L0_1.format
        L4_2 = {}
        L5_2 = TRSTR
        L6_2 = A0_2._fund_type
        L7_2 = "_fund.caption_lv_bnt"
        L6_2 = L6_2 .. L7_2
        L5_2 = L5_2[L6_2]
        L6_2 = A0_2._data
        L6_2 = L6_2.donate_level
        L4_2.level = L6_2
        L4_2[1] = L5_2
        L3_2 = L3_2(L4_2)
        L2_2 = L3_2
    end
    else
      L3_2 = A0_2.res_fund_bonus_amount
      if L3_2 then
        L3_2 = A0_2.res_fund_bonus_amount
        if 0 < L3_2 then
          L3_2 = L2_2
          L4_2 = " #ffffff"
          L5_2 = "\n"
          L6_2 = L3_1.int_to_string
          L7_2 = A0_2.res_fund_bonus_amount
          L6_2 = L6_2(L7_2)
          L7_2 = TRSTR
          L8_2 = "icon_"
          L9_2 = A0_2._string_rt
          L8_2 = L8_2 .. L9_2
          L7_2 = L7_2[L8_2]
          L2_2 = L3_2 .. L4_2 .. L5_2 .. L6_2 .. L7_2
        end
      end
    end
    L3_2 = A0_2._select_widget
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "pack_name"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L1_2
    L5_2 = L2_2
    L4_2 = L4_2 .. L5_2
    L3_2.caption = L4_2
  end
end

L8_1.fill_select_btn = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.update_select_btn
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_select_btn
  L2_2(L3_2)
end

L8_1.update_select_btn = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.order = -20
end

L8_1._init = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2.process
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.visible
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.calc_bonus
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
end

L8_1.process = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.model
  L2_2 = L2_2.offer_shop
  L3_2 = L2_2
  L2_2 = L2_2.get_res_fund_data
  L4_2 = A0_2._fund_type
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = 0
  L4_2 = L2_2.offer_def
  if L4_2 then
    L4_2 = L2_2.rewards
    if L4_2 then
      L4_2 = L2_2.rewards
      L4_2 = L4_2.available_rewards
      L4_2 = L4_2[1]
      if L4_2 then
        L4_2 = ipairs
        L5_2 = L2_2.rewards
        L5_2 = L5_2.available_rewards
        L4_2, L5_2, L6_2 = L4_2(L5_2)
        for L7_2, L8_2 in L4_2, L5_2, L6_2 do
          L9_2 = L8_2.amount
          L3_2 = L3_2 + L9_2
        end
    end
  end
  else
    L4_2 = L2_2.next_offer_def
    if L4_2 then
      L4_2 = ipairs
      L5_2 = L2_2.next_offer_def
      L5_2 = L5_2.rewards
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L9_2 = L8_2.type
        L10_2 = A0_2._rt
        if L9_2 == L10_2 then
          L9_2 = L8_2.amount
          L3_2 = L3_2 + L9_2
        end
      end
      L4_2 = ipairs
      L5_2 = L2_2.next_rewards
      L5_2 = L5_2.available_rewards
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L9_2 = L8_2.amount
        L3_2 = L3_2 + L9_2
      end
    end
  end
  A0_2.res_fund_bonus_amount = L3_2
end

L8_1.calc_bonus = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.offer_shop
  L3_2 = L2_2
  L2_2 = L2_2.get_res_fund_data
  L4_2 = A0_2._fund_type
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.offer_def
  if L3_2 then
    L3_2 = L2_2.rewards
    L3_2 = L3_2.available_rewards
    L3_2 = L3_2[1]
    L3_2 = not L3_2
    L3_2 = not L3_2
    return L3_2
  end
  L3_2 = L8_1.baseclass
  L3_2 = L3_2.is_new
  L4_2 = A0_2
  return L3_2(L4_2)
end

L8_1.is_new = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.offer_shop
  L3_2 = L2_2
  L2_2 = L2_2.get_res_fund_data
  L4_2 = A0_2._fund_type
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.need_purchase = false
  L3_2 = L2_2.next_offer_def
  if L3_2 then
    L3_2 = L2_2.rewards
    if L3_2 then
      L3_2 = L2_2.rewards
      L3_2 = L3_2.available_rewards
      L3_2 = L3_2[1]
      if L3_2 then
        goto lbl_20
      end
    end
    A0_2.need_purchase = true
  end
  ::lbl_20::
  A0_2._data = L2_2
end

L8_1.update_data = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.level
    if L7_2 == A1_2 then
      return L6_2
    end
  end
end

L8_1.find_up_reward = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L1_1.instance
  L2_2 = A0_2._data
  L3_2 = {}
  L4_2 = L2_2.rewards
  if L4_2 then
    L4_2 = L2_2.rewards
    L4_2 = L4_2.all_rewards
    if L4_2 then
      goto lbl_12
    end
  end
  L4_2 = nil
  ::lbl_12::
  L5_2 = L2_2.next_rewards
  if L5_2 then
    L5_2 = L2_2.next_rewards
    L5_2 = L5_2.all_rewards
    if L5_2 then
      goto lbl_20
    end
  end
  L5_2 = {}
  ::lbl_20::
  if not L4_2 then
    L4_2 = L5_2
    L6_2 = {}
    L5_2 = L6_2
  end
  L6_2 = L1_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.team
  L6_2 = L6_2.level
  L7_2 = ipairs
  L8_2 = L4_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.level
    if L6_2 >= L12_2 then
      L12_2 = L11_2.level
      A0_2.available_reward_level = L12_2
    else
      L12_2 = #L3_2
      if L12_2 < 2 then
        L12_2 = L8_1.find_up_reward
        L13_2 = L5_2
        L14_2 = L11_2.level
        L12_2 = L12_2(L13_2, L14_2)
        if L12_2 then
          L13_2 = L12_2.amount
          if L13_2 then
            goto lbl_52
          end
        end
        L13_2 = nil
        ::lbl_52::
        L11_2.add = L13_2
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L3_2
        L15_2 = L11_2
        L13_2(L14_2, L15_2)
      end
    end
  end
  A0_2.next_rewards = L3_2
end

L8_1.find_cacl_rewards = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.find_cacl_rewards
  L1_2(L2_2)
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.fill_data
  L2_2 = A0_2
  L1_2(L2_2)
end

L8_1.fill_data = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = "ui/offers_shop/energy_fund_cell.layout"
  return L1_2
end

L8_1.get_element_layout = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = "ui/offers_shop/energy_fund_reward_cell.layout"
  return L1_2
end

L8_1.get_level_element_layout = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2._data
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2.items
  if not L4_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.get_state
    L8_2 = L8_2(L9_2)
    L2_2[L6_2] = L8_2
  end
  L3_2 = {}
  A0_2.items = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_element_layout
  L3_2 = L3_2(L4_2)
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A0_2.items
  L6_2 = L10_1
  L7_2 = A0_2
  L8_2 = L1_2
  L9_2 = A0_2._root
  L10_2 = L3_2
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_level_element_layout
  L4_2 = L4_2(L5_2)
  L5_2 = 1
  L6_2 = A0_2.next_rewards
  L6_2 = #L6_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = {}
    L9_2.data = L1_2
    L9_2.id = L8_2
    L10_2 = A0_2.next_rewards
    L11_2 = L8_2 + 1
    L10_2 = L10_2[L11_2]
    L10_2 = not L10_2
    L10_2 = not L10_2
    L9_2.show_progress = L10_2
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A0_2.items
    L12_2 = L12_1
    L13_2 = A0_2
    L14_2 = L9_2
    L15_2 = A0_2._root
    L16_2 = L4_2
    L12_2, L13_2, L14_2, L15_2, L16_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
    L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  end
  L5_2 = ipairs
  L6_2 = A0_2.items
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L2_2[L8_2]
    if L10_2 then
      L10_2 = L2_2[L8_2]
      L9_2.state = L10_2
    end
  end
end

L8_1.fill_items = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A0_2
  L3_2 = A0_2.update_donate
  L3_2(L4_2)
end

L8_1.process_update = L13_1

function L13_1(A0_2, A1_2)
end

L8_1.react_to_window = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.react_to_window
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_is_new
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.calc_bonus
  L4_2 = L1_1.instance
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.find_cacl_rewards
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_select_btn
  L2_2(L3_2)
  L2_2 = A0_2._root
  L3_2 = L2_2
  L2_2 = L2_2.updateData
  L2_2(L3_2)
  L2_2 = A0_2._root
  L3_2 = L2_2
  L2_2 = L2_2.redrawAllItems
  L2_2(L3_2)
end

L8_1.on_get_reward = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = nil
  L4_2 = A2_2._parent
  L4_2 = L4_2.need_purchase
  if L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "purchase_container"
    L4_2 = L4_2(L5_2, L6_2)
    L3_2 = L4_2
    L3_2.visible = true
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "info_container"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
    L5_2 = A0_2
    L4_2 = A0_2.update_purchase_item
    L6_2 = L3_2
    L7_2 = A2_2
    L4_2(L5_2, L6_2, L7_2)
  else
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "info_container"
    L4_2 = L4_2(L5_2, L6_2)
    L3_2 = L4_2
    L3_2.visible = true
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "purchase_container"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
    L5_2 = A0_2
    L4_2 = A0_2.update_info_item
    L6_2 = L3_2
    L7_2 = A2_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L8_1.update_item_widget = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "vip_points_tb"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L3_2 = L1_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = A2_2._parent
  L5_2 = L5_2._data
  L6_2 = L5_2.next_offer_def
  L6_2 = L6_2.id
  L7_2 = L2_1.donate
  L7_2 = L7_2.by_id
  L7_2 = L7_2[L6_2]
  L8_2 = A0_2.res_fund_bonus_amount
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2["vip_shop.base_gems_format"]
  L12_2 = L3_1.int_to_string
  L13_2 = L7_2.vip_points
  if not L13_2 then
    L13_2 = 0
  end
  L12_2 = L12_2(L13_2)
  L10_2.points = L12_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L10_2 = L4_1
  L11_2 = L10_2
  L10_2 = L10_2.get_localized_price
  L12_2 = L7_2
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = A1_2
  L11_2 = A1_2.findWidget
  L13_2 = "buy"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L11_2
  L11_2 = L11_2.findSkinWidget
  L13_2 = "purchase_bnt_lb"
  L11_2 = L11_2(L12_2, L13_2)
  L11_2.caption = L10_2
  L12_2 = A1_2
  L11_2 = A1_2.findWidget
  L13_2 = "vip_points_tb"
  L11_2 = L11_2(L12_2, L13_2)
  L11_2.caption = L9_2
  L12_2 = A1_2
  L11_2 = A1_2.findWidget
  L13_2 = "rewards_container"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L6_1.resource_cell
  L13_2 = L11_2
  L14_2 = {}
  L15_2 = L3_1.int_to_string
  L16_2 = L8_2
  L15_2 = L15_2(L16_2)
  if not L15_2 then
    L15_2 = 1
  end
  L14_2.amount = L15_2
  L15_2 = A0_2._string_rt
  L14_2.resource_name = L15_2
  L12_2(L13_2, L14_2)
  L12_2 = 0
  L13_2 = ipairs
  L14_2 = L5_2.next_offer_def
  L14_2 = L14_2.rewards
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = L17_2.type
    L19_2 = A0_2._rt
    if L18_2 == L19_2 then
      L18_2 = L17_2.amount
      L12_2 = L12_2 + L18_2
    end
  end
  L14_2 = L11_2
  L13_2 = L11_2.findWidget
  L15_2 = "item_container"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L13_2
  L13_2 = L13_2.setUserString
  L15_2 = "item_amount"
  L16_2 = L12_2
  L13_2(L14_2, L15_2, L16_2)
  L14_2 = L11_2
  L13_2 = L11_2.eventMouseButtonPressed
  
  function L15_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = A0_2._window
    L1_3 = L1_3.item_popup
    L2_3 = L1_3
    L1_3 = L1_3.show_on_widget
    L3_3 = A0_3
    L4_3 = TRSTR
    L5_3 = A0_2._string_rt
    L4_3 = L4_3[L5_3]
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L13_2(L14_2, L15_2)
  L14_2 = A1_2
  L13_2 = A1_2.findWidget
  L15_2 = "info_caption"
  L13_2 = L13_2(L14_2, L15_2)
  L15_2 = A1_2
  L14_2 = A1_2.findWidget
  L16_2 = "up_info"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L5_2.offer_def
  if L15_2 then
    L11_2.visible = false
    L13_2.visible = false
    L14_2.visible = true
    L16_2 = L14_2
    L15_2 = L14_2.findWidget
    L17_2 = "descr_1"
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = L0_1.format
    L17_2 = {}
    L18_2 = TRSTR
    L19_2 = A0_2._fund_type
    L20_2 = "_fund.up_descr_1"
    L19_2 = L19_2 .. L20_2
    L18_2 = L18_2[L19_2]
    L19_2 = "#fbcc0f"
    L20_2 = L5_2.donate_level
    L20_2 = L20_2 + 1
    L21_2 = "#ffffff"
    L19_2 = L19_2 .. L20_2 .. L21_2
    L17_2.level = L19_2
    L17_2[1] = L18_2
    L16_2 = L16_2(L17_2)
    L15_2.caption = L16_2
    L16_2 = L14_2
    L15_2 = L14_2.findWidget
    L17_2 = "descr_2"
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = L0_1.format
    L17_2 = {}
    L18_2 = TRSTR
    L19_2 = A0_2._fund_type
    L20_2 = "_fund.up_descr_2"
    L19_2 = L19_2 .. L20_2
    L18_2 = L18_2[L19_2]
    L19_2 = L3_1.int_to_string
    L20_2 = L8_2
    L19_2 = L19_2(L20_2)
    L17_2.amount = L19_2
    L17_2[1] = L18_2
    L16_2 = L16_2(L17_2)
    L15_2.caption = L16_2
    L16_2 = L14_2
    L15_2 = L14_2.findWidget
    L17_2 = "descr_3"
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = TRSTR
    L17_2 = A0_2._fund_type
    L18_2 = "_fund.up_descr_3"
    L17_2 = L17_2 .. L18_2
    L16_2 = L16_2[L17_2]
    L15_2.caption = L16_2
  else
    L11_2.visible = true
    L13_2.visible = true
    L14_2.visible = false
  end
  L15_2 = L1_1.instance
  L15_2 = L15_2.model
  L15_2 = L15_2.offer_shop
  L15_2 = L15_2[L6_2]
  L16_2 = L15_2
  L15_2 = L15_2.get_curr_taken
  L17_2 = L4_2
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = A2_2.available_purchase_count
  L16_2 = L16_2 - L15_2
  if 0 < L16_2 then
    L18_2 = A1_2
    L17_2 = A1_2.findWidget
    L19_2 = "buy"
    L17_2 = L17_2(L18_2, L19_2)
    L17_2.visible = true
  else
    L18_2 = A1_2
    L17_2 = A1_2.findWidget
    L19_2 = "buy"
    L17_2 = L17_2(L18_2, L19_2)
    L17_2.visible = false
  end
  L18_2 = A0_2
  L17_2 = A0_2.add_converter_stones
  L19_2 = A1_2
  L20_2 = A2_2
  L17_2(L18_2, L19_2, L20_2)
end

L8_1.update_purchase_item = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.res_fund_bonus_amount
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "rewards_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L6_1.resource_cell
  L6_2 = L4_2
  L7_2 = {}
  L8_2 = L3_1.int_to_string
  L9_2 = L3_2
  L8_2 = L8_2(L9_2)
  L7_2.amount = L8_2
  L8_2 = A0_2._string_rt
  L7_2.resource_name = L8_2
  L5_2(L6_2, L7_2)
  if L3_2 <= 0 then
    L6_2 = L4_2
    L5_2 = L4_2.findSkinWidget
    L7_2 = "x_value"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.caption = ""
  end
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "item_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.setUserString
  L7_2 = "item_amount"
  L8_2 = L3_2 or L8_2
  if not L3_2 then
    L8_2 = 1
  end
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = L4_2
  L5_2 = L4_2.eventMouseButtonPressed
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = A0_2._window
    L1_3 = L1_3.item_popup
    L2_3 = L1_3
    L1_3 = L1_3.show_on_widget
    L3_3 = A0_3
    L4_3 = TRSTR
    L5_3 = A0_2._string_rt
    L4_3 = L4_3[L5_3]
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L5_2(L6_2, L7_2)
  if 0 < L3_2 then
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "info_caption"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = true
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "info_caption_do"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
  else
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "info_caption"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "info_caption_do"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = true
  end
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "take_reward"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.findSkinWidget
  L7_2 = "purchase_bnt_lb"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = TRSTR
  L6_2 = L6_2["challenge_goal.button.get"]
  L5_2.caption = L6_2
  if 0 < L3_2 then
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "take_reward"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = true
  else
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "take_reward"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
  end
end

L8_1.update_info_item = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "base_container"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "up_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = nil
  L6_2 = A2_2._parent
  L6_2 = L6_2.next_rewards
  L7_2 = A2_2.id
  L6_2 = L6_2[L7_2]
  L7_2 = A2_2._parent
  L7_2 = L7_2._data
  L8_2 = A0_2.need_purchase
  if L8_2 then
    L8_2 = L6_2.add
    if L8_2 then
      L5_2 = L4_2
      L3_2.visible = false
  end
  else
    L5_2 = L3_2
    L4_2.visible = false
  end
  L5_2.visible = true
  L9_2 = L5_2
  L8_2 = L5_2.findWidget
  L10_2 = "rewards_container"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L6_1.resource_cell
  L10_2 = L8_2
  L11_2 = {}
  L12_2 = L3_1.int_to_string
  L13_2 = L6_2.amount
  L12_2 = L12_2(L13_2)
  if not L12_2 then
    L12_2 = 1
  end
  L11_2.amount = L12_2
  L12_2 = A0_2._string_rt
  L11_2.resource_name = L12_2
  L9_2(L10_2, L11_2)
  L10_2 = L8_2
  L9_2 = L8_2.findWidget
  L11_2 = "item_container"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L9_2
  L9_2 = L9_2.setUserString
  L11_2 = "item_amount"
  L12_2 = L6_2.amount
  if not L12_2 then
    L12_2 = 1
  end
  L9_2(L10_2, L11_2, L12_2)
  L10_2 = L8_2
  L9_2 = L8_2.eventMouseButtonPressed
  
  function L11_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = A0_2._window
    L1_3 = L1_3.item_popup
    L2_3 = L1_3
    L1_3 = L1_3.show_on_widget
    L3_3 = A0_3
    L4_3 = TRSTR
    L5_3 = A0_2._string_rt
    L4_3 = L4_3[L5_3]
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L9_2(L10_2, L11_2)
  L10_2 = L5_2
  L9_2 = L5_2.findWidget
  L11_2 = "add_item_container"
  L9_2 = L9_2(L10_2, L11_2)
  if L9_2 then
    L10_2 = L6_1.resource_cell
    L11_2 = L9_2
    L12_2 = {}
    L13_2 = L3_1.int_to_string
    L14_2 = L6_2.add
    L13_2 = L13_2(L14_2)
    L12_2.amount = L13_2
    L13_2 = A0_2._string_rt
    L12_2.resource_name = L13_2
    L10_2(L11_2, L12_2)
    L9_2.frame_color = "#969696"
    L9_2.item_color = "#969696"
    L11_2 = L5_2
    L10_2 = L5_2.findWidget
    L12_2 = "add_caption"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L0_1.format
    L12_2 = {}
    L13_2 = TRSTR
    L14_2 = A0_2._fund_type
    L15_2 = "_fund.caption_lv"
    L14_2 = L14_2 .. L15_2
    L13_2 = L13_2[L14_2]
    L14_2 = L7_2.donate_level
    L14_2 = L14_2 + 1
    L12_2.level = L14_2
    L12_2[1] = L13_2
    L11_2 = L11_2(L12_2)
    L10_2.caption = L11_2
    L12_2 = L9_2
    L11_2 = L9_2.eventMouseButtonPressed
    
    function L13_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = A0_2._window
      L1_3 = L1_3.item_popup
      L2_3 = L1_3
      L1_3 = L1_3.show_on_widget
      L3_3 = A0_3
      L4_3 = TRSTR
      L5_3 = A0_2._string_rt
      L4_3 = L4_3[L5_3]
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L11_2(L12_2, L13_2)
  end
  L10_2 = L6_2.level
  L12_2 = L5_2
  L11_2 = L5_2.findWidget
  L13_2 = "lvl_caption"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L0_1.format
  L13_2 = {}
  L14_2 = TRSTR
  L14_2 = L14_2["guild_expedition.event.level_text"]
  L13_2.level = L10_2
  L13_2[1] = L14_2
  L12_2 = L12_2(L13_2)
  L11_2.caption = L12_2
  L11_2 = L1_1.instance
  L11_2 = L11_2.model
  L11_2 = L11_2.user
  L11_2 = L11_2.team
  L11_2 = L11_2.level
  L13_2 = L5_2
  L12_2 = L5_2.findWidget
  L14_2 = "lvl_max_label"
  L12_2 = L12_2(L13_2, L14_2)
  L14_2 = L5_2
  L13_2 = L5_2.findWidget
  L15_2 = "progress"
  L13_2 = L13_2(L14_2, L15_2)
  L15_2 = L5_2
  L14_2 = L5_2.findWidget
  L16_2 = "lvl_progress"
  L14_2 = L14_2(L15_2, L16_2)
  L16_2 = L5_2
  L15_2 = L5_2.findWidget
  L17_2 = "lvl_progress_label"
  L15_2 = L15_2(L16_2, L17_2)
  L17_2 = L5_2
  L16_2 = L5_2.findWidget
  L18_2 = "available_at_level"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = A2_2.show_progress
  if L17_2 then
    L13_2.visible = true
    L12_2.visible = false
    L16_2.visible = true
    L17_2 = L0_1.format
    L18_2 = {}
    L19_2 = TRSTR
    L19_2 = L19_2["diamonds_fund.available_at_level"]
    L18_2.level = L10_2
    L18_2[1] = L19_2
    L17_2 = L17_2(L18_2)
    L16_2.caption = L17_2
    L18_2 = L5_2
    L17_2 = L5_2.findWidget
    L19_2 = "lvl_caption"
    L17_2 = L17_2(L18_2, L19_2)
    L17_2.visible = true
    L17_2 = L11_2 or L17_2
    if not (L10_2 > L11_2) or not L11_2 then
      L17_2 = L10_2
    end
    L18_2 = 100 * L17_2
    L18_2 = L18_2 / L10_2
    L14_2.progressPosition = L18_2
    L14_2.progressRange = 100
    L18_2 = L3_1.int_to_string
    L19_2 = L17_2
    L18_2 = L18_2(L19_2)
    L19_2 = "/"
    L20_2 = L3_1.int_to_string
    L21_2 = L10_2
    L20_2 = L20_2(L21_2)
    L18_2 = L18_2 .. L19_2 .. L20_2
    L15_2.caption = L18_2
  else
    L13_2.visible = false
    L18_2 = L5_2
    L17_2 = L5_2.findWidget
    L19_2 = "lvl_caption"
    L17_2 = L17_2(L18_2, L19_2)
    L17_2.visible = false
    L16_2.visible = false
    L12_2.visible = true
    L17_2 = L0_1.format
    L18_2 = {}
    L19_2 = TRSTR
    L19_2 = L19_2["diamonds_fund.available_at_level"]
    L18_2.level = L10_2
    L18_2[1] = L19_2
    L17_2 = L17_2(L18_2)
    L12_2.caption = L17_2
  end
end

L8_1.update_level_reward_widget = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A2_2._def
  L3_2 = L3_2.converter_stones
  if L3_2 then
    L3_2 = A2_2._def
    L3_2 = L3_2.converter_stones
    if 0 < L3_2 then
      L3_2 = L1_1.instance
      L4_2 = A2_2._parent
      L4_2 = L4_2._data
      L5_2 = L3_2.model
      L5_2 = L5_2.actions
      L6_2 = L5_2
      L5_2 = L5_2.get
      L7_2 = "quantum_converter"
      L9_2 = L3_2
      L8_2 = L3_2.server_time
      L8_2, L9_2, L10_2, L11_2, L12_2 = L8_2(L9_2)
      L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      L7_2 = A1_2
      L6_2 = A1_2.findWidget
      L8_2 = "quantum_converter"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L5_2.active
      if L7_2 then
        L7_2 = L4_2.next_offer_def
        L7_2 = L7_2.converter_stones
        L8_2 = L6_1.resource_cell
        L9_2 = L6_2
        L10_2 = {}
        L11_2 = L3_1.int_to_string
        L12_2 = L7_2
        L11_2 = L11_2(L12_2)
        if not L11_2 then
          L11_2 = 1
        end
        L10_2.amount = L11_2
        L10_2.resource_name = "converter_stone"
        L8_2(L9_2, L10_2)
        L6_2.visible = true
        L9_2 = L6_2
        L8_2 = L6_2.findWidget
        L10_2 = "item_container"
        L8_2 = L8_2(L9_2, L10_2)
        L9_2 = L8_2
        L8_2 = L8_2.setUserString
        L10_2 = "item_amount"
        L11_2 = L7_2 or L11_2
        if not L7_2 then
          L11_2 = 1
        end
        L8_2(L9_2, L10_2, L11_2)
        L9_2 = L6_2
        L8_2 = L6_2.eventMouseButtonPressed
        
        function L10_2(A0_3)
          local L1_3, L2_3, L3_3, L4_3
          L1_3 = A0_2._window
          L1_3 = L1_3.item_popup
          L2_3 = L1_3
          L1_3 = L1_3.show_on_widget
          L3_3 = A0_3
          L4_3 = TRSTR
          L4_3 = L4_3.converter_stone
          L1_3(L2_3, L3_3, L4_3)
        end
        
        L8_2(L9_2, L10_2)
        L8_2 = L4_2.offer_def
        if L8_2 then
          L8_2 = MyGUI
          L8_2 = L8_2.IntPoint
          L9_2 = 215
          L10_2 = L6_2.top
          L8_2 = L8_2(L9_2, L10_2)
          L6_2.position = L8_2
        else
          L8_2 = MyGUI
          L8_2 = L8_2.IntPoint
          L9_2 = 170
          L10_2 = L6_2.top
          L8_2 = L8_2(L9_2, L10_2)
          L6_2.position = L8_2
        end
      else
        L6_2.visible = false
      end
    end
  end
end

L8_1.add_converter_stones = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = 0
  return L3_2
end

L8_1.setup_timer = L13_1

function L13_1(A0_2, A1_2, A2_2)
end

L8_1.update_timer = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = "nx_offer_shop_diamond_list"
  return L1_2
end

L8_1.get_list_skin = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2.setup_offers_page
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._container
  if L1_2 then
    L1_2 = A0_2.items
    if L1_2 then
      L1_2 = next
      L2_2 = A0_2.items
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L1_2 = L5_1.setup_scroll_list_as_static_container
        L2_2 = A0_2._root
        L1_2(L2_2)
        L1_2 = {}
        L2_2 = A0_2.items
        L1_2.items = L2_2
        L2_2 = A0_2._window
        L1_2.window = L2_2
        L2_2 = A0_2._root
        L2_2.delegate = L1_2
        L2_2 = true
        return L2_2
      end
    end
  end
  L1_2 = nil
  return L1_2
end

L8_1.setup_offers_page = L13_1

function L13_1(A0_2, ...)
  local L1_2
end

L8_1.set_bg_art = L13_1

function L13_1(A0_2, ...)
  local L1_2
end

L8_1.set_hot = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = L9_1
  L1_2 = L1_2 + 2
  return L1_2
end

L8_1.get_sub_items_size = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = 1
  return L1_2
end

L8_1.get_sub_items_count = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_data
  L1_2(L2_2)
  L1_2 = A0_2._root
  L2_2 = L1_2
  L1_2 = L1_2.updateData
  L1_2(L2_2)
  L1_2 = A0_2._root
  L2_2 = L1_2
  L1_2 = L1_2.redrawAllItems
  L1_2(L2_2)
end

L8_1.on_purcased = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A2_2
  L3_2 = A2_2.findWidget
  L5_2 = "purchase_container"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._window
  L5_2 = L4_2
  L4_2 = L4_2.on_purchase_item
  L6_2 = A0_2
  L7_2 = A0_2._data
  L7_2 = L7_2.next_offer_def
  L8_2 = L3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L8_1.on_purchase_click = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2.need_purchase
  return L1_2
end

L8_1.check_avalible = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._container
  L1_2 = L1_2.position
  L1_2 = L1_2.top
  L2_2 = A0_2._container
  L2_2 = L2_2.size
  L2_2 = L2_2.height
  L3_2 = A0_2._window
  L3_2 = L3_2.products_scroll
  L3_2 = L3_2.size
  L3_2 = L3_2.height
  L4_2 = L3_2 - L2_2
  if 0 < L4_2 then
    L1_2 = L1_2 - L4_2
  end
  return L1_2
end

L8_1.get_scroll_target = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._data
  if L1_2 then
    L1_2 = A0_2._data
    L1_2 = L1_2.donate_level
    if 0 < L1_2 then
      L1_2 = L0_1.format
      L2_2 = {}
      L3_2 = TRSTR
      L4_2 = A0_2._fund_type
      L5_2 = "_fund.caption_lv"
      L4_2 = L4_2 .. L5_2
      L3_2 = L3_2[L4_2]
      L4_2 = A0_2._data
      L4_2 = L4_2.donate_level
      L2_2.level = L4_2
      L2_2[1] = L3_2
      return L1_2(L2_2)
    end
  end
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.get_name
  L2_2 = A0_2
  return L1_2(L2_2)
end

L8_1.get_name = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.activate
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_notification_state
  L1_2(L2_2)
end

L8_1.activate = L13_1
return L8_1
