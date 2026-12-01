local L0_100651, L5_100656, L6_100657, L7_100658, L8_100659, L9_100660 = require, "isometric_battle.map_decor", nil, nil, nil, nil
L0_100651 = L0_100651(L5_100656)
L5_100656 = require
L6_100657 = "utils.common"
L5_100656 = L5_100656(L6_100657)
L6_100657 = require
L7_100658 = "isometric_battle.tutorial.hover_class"
L6_100657 = L6_100657(L7_100658)
L7_100658 = L5_100656.class
L8_100659 = L0_100651
L7_100658 = L7_100658(L8_100659)
L8_100659 = L6_100657.check_touch
L7_100658.check_touch = L8_100659
L8_100659 = L6_100657.set_hover
L7_100658.set_hover = L8_100659
L8_100659 = L6_100657.start_selection
L7_100658.start_selection = L8_100659
L8_100659 = L6_100657.build_outline
L7_100658.build_outline = L8_100659
L8_100659 = L6_100657.clear_hover
L7_100658.clear_hover = L8_100659
L8_100659 = L6_100657.on_up
L7_100658.on_up = L8_100659
L8_100659 = "gamedata/art/isometric_tutorial/isometric/"
L9_100660 = {}
L9_100660.battle_tower = {
  mask_art = "battle_tower_mask.nxi",
  mask_origin = {138, 1066}
}

function L7_100658._init(A0_100661, ...)
  L3_100654.baseclass._init(A0_100661, ...)
  local L1_100662, L2_100663 = L2_100653.init, L2_100653, A0_100661
  L1_100662(L2_100663, A0_100661)
  local L3_100664 = A0_100661
end

function L7_100658.load_animation(A0_100665)
  local L1_100666 = L3_100654.baseclass.load_animation, A0_100665
  L1_100666(A0_100665)
  L1_100666 = A0_100665.def
  L1_100666 = L1_100666.animation
  if L1_100666 == "battle_tower" then
    L1_100666 = L5_100656.battle_tower
    if L1_100666 then
      local L2_100667 = Sandbox.Container()
      A0_100665._mask = application.resources:GetDelayedImage(L4_100655 .. L1_100666.mask_art)
      A0_100665._mask.Hotspot = {
        L1_100666.mask_origin[1],
        L1_100666.mask_origin[2]
      }
      local L7_100672 = L2_100667.AddObject, L2_100667, L1_100652.new, {
        Sandbox.Sprite(),
        Image = A0_100665._mask
      }, Sandbox.Sprite(), A0_100665._mask
      local L8_100673 = L2_100667
      L7_100672(L8_100673, L1_100652.new({
        Sandbox.Sprite(),
        Image = A0_100665._mask
      }))
      L7_100672 = A0_100665.object_container
      L8_100673 = L7_100672
      L7_100672 = L7_100672.AddObject
      L7_100672(L8_100673, L2_100667)
      local L5_100670 = L2_100667
      L2_100667.Order = -5
      L7_100672 = A0_100665._container_select
      L7_100672.Order = -10
    end
  end
end

function L7_100658.update(A0_100674, A1_100675)
  L3_100654.baseclass.update(A0_100674, A1_100675)
  local L3_100676 = L2_100653.update, L2_100653, A0_100674
  local L4_100677 = L2_100653, A0_100674, A1_100675
  L3_100676(L4_100677, A0_100674, A1_100675)
  local L5_100678 = A0_100674
end

function L7_100658.destroy(A0_100679, A1_100680)
  L3_100654.baseclass.destroy(A0_100679, A1_100680)
  local L3_100681 = L2_100653.discard, L2_100653, A0_100679
  L3_100681(L2_100653, A0_100679)
  local L4_100682 = L2_100653
end

return L7_100658
