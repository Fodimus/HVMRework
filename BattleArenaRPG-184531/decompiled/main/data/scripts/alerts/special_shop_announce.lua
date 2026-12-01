local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.message_box"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.commands"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.scene_manager"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.name = "special_shop_announce"

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/alerts/special_shop_announce.layout"
  A0_2.category = A1_2
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findSkinWidget
  L3_2 = "scene"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.category
  L3_2 = L5_1.get_building_id
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.building_types
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  if L4_2 then
    L5_2 = require
    L6_2 = "map.building_base"
    L5_2 = L5_2(L6_2)
    L6_2 = L5_2
    L7_2 = L4_2
    L8_2 = {}
    L9_2 = A0_2.root_thread
    L8_2.thread = L9_2
    L9_2 = require
    L10_2 = "map.city_map"
    L9_2 = L9_2(L10_2)
    L9_2 = L9_2.images_prefix
    L8_2.images_prefix = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    
    function L7_2(A0_3, ...)
      local L1_3
      L1_3 = true
      return L1_3
    end
    
    L6_2.is_unlocked = L7_2
    
    function L7_2(A0_3, ...)
      local L1_3
    end
    
    L6_2.add_label = L7_2
    
    function L7_2(A0_3, ...)
      local L1_3
    end
    
    L6_2.update_visual = L7_2
    L8_2 = L6_2
    L7_2 = L6_2.load_visual
    L7_2(L8_2)
    L8_2 = L6_2
    L7_2 = L6_2.get_rect
    L7_2 = L7_2(L8_2)
    L8_2 = L1_2.height
    L9_2 = L7_2.height
    L8_2 = L8_2 / L9_2
    L9_2 = L6_2._container
    L10_2 = {}
    L11_2 = L1_2.width
    L12_2 = L7_2.width
    L12_2 = L12_2 * L8_2
    L11_2 = L11_2 - L12_2
    L11_2 = L11_2 * 0.5
    L12_2 = 0
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L9_2.Translate = L10_2
    L9_2 = L6_2._container
    L10_2 = L9_2
    L9_2 = L9_2.GetTransformModificator
    L9_2 = L9_2(L10_2)
    L9_2.Scale = L8_2
    L9_2 = L6_2._container
    L1_2.object = L9_2
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "subtitle"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = TRSTR
  L7_2 = "alert.ss_announce.subtitle_"
  L8_2 = A0_2.category
  L7_2 = L7_2 .. L8_2
  L6_2 = L6_2[L7_2]
  L5_2.caption = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "description"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = TRSTR
  L7_2 = "alert.ss_announce.description_"
  L8_2 = A0_2.category
  L7_2 = L7_2 .. L8_2
  L6_2 = L6_2[L7_2]
  L5_2.caption = L6_2
end

L10_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
  L1_2 = application
  L1_2 = L1_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L9_1.current_scene
    L0_3 = L0_3.name
    if L0_3 == "MainScene" then
      L0_3 = L9_1.current_scene
      L1_3 = L0_3
      L0_3 = L0_3.drop_modals
      L0_3(L1_3)
    else
      L0_3 = L9_1.current_scene
      L1_3 = L0_3
      L0_3 = L0_3.drop_modals
      L0_3(L1_3)
      L0_3 = L9_1.current_scene
      L1_3 = L0_3
      L0_3 = L0_3.close_scene_to_main
      L0_3(L1_3)
    end
    L0_3 = assert
    L1_3 = L5_1.get_building_id
    L2_3 = A0_2.category
    L1_3, L2_3, L3_3, L4_3, L5_3 = L1_3(L2_3)
    L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3, L5_3)
    L1_3 = L4_1.instance
    L1_3 = L1_3.model
    L1_3 = L1_3.user
    L1_3 = L1_3.tutorial
    L2_3 = A0_2.category
    L1_3 = L1_3[L2_3]
    if 100 <= L1_3 then
      L1_3 = L9_1.current_scene
      L2_3 = L1_3
      L1_3 = L1_3.open_building
      L3_3 = L0_3
      L1_3(L2_3, L3_3)
    else
      L1_3 = L9_1.current_scene
      L2_3 = L1_3
      L1_3 = L1_3.show_building_with_fade
      L3_3 = L0_3
      L1_3(L2_3, L3_3)
      L1_3 = L4_1.instance
      L2_3 = L1_3
      L1_3 = L1_3.execute
      L3_3 = L7_1.tutorial_complete
      L4_3 = {}
      L5_3 = A0_2.category
      L4_3.line = L5_3
      L4_3.stage = 100
      L3_3, L4_3, L5_3 = L3_3(L4_3)
      L1_3(L2_3, L3_3, L4_3, L5_3)
    end
  end
  
  L1_2(L2_2, L3_2)
end

L10_1.on_goto_MouseButtonClick = L11_1
return L10_1
