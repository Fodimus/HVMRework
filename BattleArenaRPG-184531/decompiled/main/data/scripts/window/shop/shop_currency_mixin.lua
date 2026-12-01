local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.shop.shop_base_mixin"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.chest.coins_chests_modal"
L4_1 = L4_1(L5_1)

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1.class
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  
  function L3_2(A0_3, A1_3, ...)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = log
    L2_3 = L2_3.debug
    L3_3 = "[shop_currency_mixi]"
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
    L2_3 = L2_2.baseclass
    L2_3 = L2_3._init
    L3_3 = A0_3
    L4_3 = A1_3
    L5_3 = ...
    L2_3(L3_3, L4_3, L5_3)
    L2_3 = L1_1.markets
    L2_3 = L2_3.by_name
    L3_3 = A0_3.category
    L2_3 = L2_3[L3_3]
    L3_3 = L2_3.visible_currency
    A0_3.currency = L3_3
  end
  
  L2_2._init = L3_2
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L1_3 = L1_1.markets
    L1_3 = L1_3.by_name
    L2_3 = A0_3.category
    L1_3 = L1_3[L2_3]
    L2_3 = L1_3.visible_currency
    L3_3 = A0_3.root
    L4_3 = L3_3
    L3_3 = L3_3.findWidget
    L5_3 = "resource_panel"
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = L3_3
    L3_3 = L3_3.findWidget
    L5_3 = "icon"
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = L2_1.currency
    L4_3 = L4_3._tostring
    L4_3 = L4_3[L2_3]
    L5_3 = images
    L5_3 = L5_3.icons
    L5_3 = L5_3.currency
    L5_3 = L5_3[L4_3]
    L3_3.image = L5_3
    L6_3 = L3_3
    L5_3 = L3_3.setUserString
    L7_3 = "resource"
    L8_3 = L4_3
    L5_3(L6_3, L7_3, L8_3)
    L6_3 = A0_3
    L5_3 = A0_3.register_resource_ui
    L7_3 = "resource_panel"
    L5_3 = L5_3(L6_3, L7_3)
    A0_3.resource_label = L5_3
    L6_3 = A0_3
    L5_3 = A0_3.set_root_caption
    L7_3 = TRSTR
    L8_3 = "shop.name."
    L9_3 = A0_3.category
    L8_3 = L8_3 .. L9_3
    L7_3 = L7_3[L8_3]
    L5_3(L6_3, L7_3)
    A0_3.currency_name = L4_3
  end
  
  L2_2.impl_on_show = L3_2
  
  function L3_2(A0_3, A1_3)
  end
  
  L2_2.set_root_caption = L3_2
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = L2_2.baseclass
    L1_3 = L1_3.on_show
    L2_3 = A0_3
    L1_3(L2_3)
    L2_3 = A0_3
    L1_3 = A0_3.impl_on_show
    L1_3(L2_3)
  end
  
  L2_2.on_show = L3_2
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = L2_2.baseclass
    L1_3 = L1_3.update_window
    L2_3 = A0_3
    L1_3(L2_3)
  end
  
  L2_2.update_window = L3_2
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L2_3 = A0_3
    L1_3 = A0_3.on_window_close_pressed
    L1_3(L2_3)
  end
  
  L2_2.on_close_MouseButtonClick = L3_2
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L4_1
    L2_3 = A0_3.currency_name
    L3_3 = true
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = L1_3
    L1_3 = L1_3.show
    L1_3(L2_3)
  end
  
  L2_2.on_add_currency_MouseButtonClick = L3_2
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L2_3 = A0_3
    L1_3 = A0_3.on_add_currency_MouseButtonClick
    L1_3(L2_3)
  end
  
  L2_2.on_resource_panel_MouseButtonClick = L3_2
  return L2_2
end

return L5_1
