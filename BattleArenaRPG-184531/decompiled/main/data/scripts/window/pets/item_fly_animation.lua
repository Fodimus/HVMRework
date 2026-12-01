local L0_275747 = require, "utils.common"
local L0_275747, L1_275748 = L0_275747("utils.common"), "utils.common"
L1_275748 = require
local L1_275748, L2_275749 = L1_275748("ui.item_cell"), "ui.item_cell"
L2_275749 = require
local L2_275749, L3_275750 = L2_275749("ui.string"), "ui.string"
L3_275750 = require
local L3_275750, L4_275751 = L3_275750("ui.anim.money_get"), "ui.anim.money_get"
L4_275751 = require
local L4_275751, L5_275752 = L4_275751("ui.anim.popup"), "ui.anim.popup"
L5_275752 = require
L5_275752 = L5_275752("window.enchantment.item_fly_animation")
local L6_275753 = L0_275747.class, L5_275752
local L6_275753, L7_275754 = L6_275753(L5_275752), L5_275752

function L7_275754(A0_275755, A1_275756)
  local L2_275757
  A0_275755.window = A1_275756
  L2_275757 = {}
  A0_275755._fly_objects = L2_275757
end

L6_275753._init = L7_275754

function L7_275754(A0_275758, A1_275759)
  local L2_275760, L3_275761, L4_275762
  L2_275760 = 0.4
  local L3_275761, L10_275768 = 0.1, nil
  
  function L4_275762(A0_275775, A1_275776)
    local L3_275777 = Sandbox.mygui.RenderManager.getInstancePtr().renderLayout, Sandbox.mygui.RenderManager.getInstancePtr(), A1_275776
    local L4_275778 = Sandbox.mygui.RenderManager.getInstancePtr(), A1_275776, A0_275775
    do return L3_275777(L4_275778, A1_275776, A0_275775) end
    local L5_275779 = A1_275776
  end
  
  L10_275768 = L4_275762
  L10_275768 = L10_275768("ui/items/item_small.layout", {38, 33})
  if A1_275759.id then
    L1_275748.fill_layout(L10_275768, A1_275759.id)
  else
    L1_275748.resource_cell(L10_275768, {
      resource_name = "pet_fragments"
    })
  end
  L10_275768:render()
  local L6_275764 = L10_275768.render
  L6_275764 = L10_275768.image
  local L7_275765 = {
    L10_275768.width / 2,
    L10_275768.height / 2
  }, L10_275768.width
  L6_275764.Hotspot = L7_275765
  L7_275765 = assert
  L7_275765 = L7_275765(A1_275759.start_pos)
  L7_275765 = L7_275765 - assert(A1_275759.end_pos)
  local L8_275766, L9_275767 = L7_275765:length(), L7_275765
  L9_275767 = 60
  if L8_275766 > L9_275767 * 3 then
    local L11_275769 = nil, math.log, L8_275766 / L9_275767
    repeat
      L11_275769 = math.log(L8_275766 / L9_275767)
      do break end -- pseudo-goto
      L11_275769 = 1
    until true
  end
  local L12_275770 = {
    force_end = A1_275759.force_end
  }, table.insert, A0_275758._fly_objects
  table.insert(A0_275758._fly_objects, L12_275770)
  local L14_275772 = L3_275750.play, {
    start_pos = A1_275759.start_pos,
    end_pos = A1_275759.end_pos,
    icon = L6_275764,
    modal = A0_275758.window,
    count = 1,
    time = L2_275760 * L11_275769,
    hide_time = L3_275761,
    fade = false
  }, {1, 10}, 1
  local L15_275773 = {
    start_pos = A1_275759.start_pos,
    end_pos = A1_275759.end_pos,
    icon = L6_275764,
    modal = A0_275758.window,
    count = 1,
    time = L2_275760 * L11_275769,
    hide_time = L3_275761,
    fade = false
  }, {1, 10}, 1, 10
  local L16_275774 = {1, 10}
  L15_275773.delta = L16_275774
  
  function L16_275774()
    local L0_275780 = L0_275747.remove, A0_275758._fly_objects
    L0_275780(A0_275758._fly_objects, L11_275769)
    local L2_275781 = A0_275758._fly_objects
    L0_275780 = A1_275759.on_end
    if L0_275780 then
      L0_275780 = A1_275759.on_end
      L0_275780()
    end
  end
  
  L15_275773.on_end = L16_275774
  L14_275772 = L14_275772(L15_275773)
  L12_275770.delegate = L14_275772
end

L6_275753.start_fly_item = L7_275754
return L6_275753
