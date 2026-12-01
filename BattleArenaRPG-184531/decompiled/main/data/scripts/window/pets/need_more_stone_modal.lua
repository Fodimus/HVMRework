local L0_275894 = require, "utils.common"
local L0_275894, L1_275895 = L0_275894("utils.common"), "utils.common"
L1_275895 = require
local L1_275895, L2_275896 = L1_275895("ui.scene_manager"), "ui.scene_manager"
L2_275896 = require
L2_275896 = L2_275896("ui.modal_base")
local L3_275897 = L0_275894.class, L2_275896
local L3_275897, L4_275898 = L3_275897(L2_275896), L2_275896
L3_275897.name = "need_more_stone"

function L4_275898(A0_275899)
  L3_275897.baseclass._init(A0_275899)
  local L2_275900 = L3_275897.baseclass._init
  A0_275899.layout = "ui/pets/need_more_stone_window.layout"
end

L3_275897._init = L4_275898

function L4_275898(A0_275901)
  L3_275897.baseclass.on_show(A0_275901)
  local L2_275902 = L3_275897.baseclass.on_show
end

L3_275897.on_show = L4_275898

function L4_275898(A0_275903)
  if L1_275895.current_scene then
    L1_275895.current_scene:drop_modals()
  end
  L1_275895:present("MainScene")
  local L1_275904 = require("window.offers_shop.offers_shop_modal"), "packs_collection"
  L1_275904 = L1_275904("packs_collection")
  L1_275904:show()
  local L2_275905, L3_275906 = L1_275904.show, L1_275904
end

L3_275897.on_to_shop_MouseButtonClick = L4_275898

function L4_275898(A0_275907)
  if L1_275895.current_scene then
    L1_275895.current_scene:drop_modals()
    local L1_275908, L2_275909 = L1_275895.current_scene.drop_modals, L1_275895.current_scene
  end
end

L3_275897.on_to_scene_MouseButtonClick = L4_275898
return L3_275897
