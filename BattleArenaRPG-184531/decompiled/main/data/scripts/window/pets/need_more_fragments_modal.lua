local L0_275878 = require, "utils.common"
local L0_275878, L1_275879 = L0_275878("utils.common"), "utils.common"
L1_275879 = require
local L1_275879, L2_275880 = L1_275879("ui.scene_manager"), "ui.scene_manager"
L2_275880 = require
L2_275880 = L2_275880("ui.modal_base")
local L3_275881 = L0_275878.class, L2_275880
local L3_275881, L4_275882 = L3_275881(L2_275880), L2_275880
L3_275881.name = "need_more_fragments"
L3_275881.parent_visible = true

function L4_275882(A0_275883)
  L3_275881.baseclass._init(A0_275883)
  local L2_275884 = L3_275881.baseclass._init
  A0_275883.layout = "ui/pets/need_more_fragments_window.layout"
end

L3_275881._init = L4_275882

function L4_275882(A0_275885)
  L3_275881.baseclass.on_show(A0_275885)
  local L2_275886 = L3_275881.baseclass.on_show
end

L3_275881.on_show = L4_275882

function L4_275882(A0_275887)
  if L1_275879.current_scene then
    L1_275879.current_scene:drop_modals()
  end
  L1_275879:present("MainScene")
  local L1_275888 = require("window.offers_shop.offers_shop_modal"), "packs_collection"
  L1_275888 = L1_275888("packs_collection")
  L1_275888:show()
  local L2_275889, L3_275890 = L1_275888.show, L1_275888
end

L3_275881.on_to_shop_MouseButtonClick = L4_275882

function L4_275882(A0_275891)
  if L1_275879.current_scene then
    L1_275879.current_scene:drop_modals()
    local L1_275892, L2_275893 = L1_275879.current_scene.drop_modals, L1_275879.current_scene
  end
end

L3_275881.on_to_scene_MouseButtonClick = L4_275882
return L3_275881
