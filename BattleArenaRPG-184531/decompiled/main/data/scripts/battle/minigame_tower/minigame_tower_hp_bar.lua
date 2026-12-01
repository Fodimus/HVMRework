local L0_78695, L2_78697, L3_78698 = require, "utils.common", nil
L0_78695 = L0_78695(L2_78697)
L2_78697 = L0_78695.class
L2_78697 = L2_78697()
L3_78698 = Sandbox
L3_78698 = L3_78698.Vector2f

function L2_78697._init(A0_78699, A1_78700)
  A0_78699._container = Sandbox.Container()
  A0_78699._transform = A0_78699._container:GetTransformModificator()
  A0_78699._cm = A0_78699._container:GetColorModificator()
  A0_78699._position = Sandbox.Vector2f()
  A0_78699._container.Order = 100
  A0_78699._transform.Scale = A1_78700.scale
  A0_78699.with_plus = A1_78700.with_plus
  local L2_78701, L3_78702 = A0_78699.create, A0_78699, A1_78700
  L2_78701(L3_78702, A1_78700)
  local L4_78703 = A1_78700
end

function L2_78697.create_text_label(A0_78704, A1_78705)
  local L2_78706 = L0_78695.new, {
    Sandbox.TextBox(),
    Font = fonts.ng_main_17_ol
  }
  L2_78706 = L2_78706({
    Sandbox.TextBox(),
    Font = fonts.ng_main_17_ol
  })
  local L3_78707 = Sandbox.TextDrawAttributes()
  L3_78707:SetPassColor("Outline", Sandbox.Color(A1_78705 and 1 or 0, 0, 0, 0.75))
  local L7_78711 = L3_78707.SetPassColor
  local L8_78712 = L3_78707, "Shadow", Sandbox.Color, A1_78705 and 1 or 0, 0
  local L9_78713 = "Shadow", Sandbox.Color, A1_78705 and 1 or 0, 0, 0
  local L10_78714 = Sandbox.Color, A1_78705 and 1 or 0, 0, 0, 0.75
  local L10_78714, L11_78715 = L10_78714(A1_78705 and 1 or 0, 0, 0, 0.75)
  L7_78711(L8_78712, L9_78713, L10_78714, L11_78715, L10_78714(A1_78705 and 1 or 0, 0, 0, 0.75))
  L2_78706.DrawAttributes = L3_78707
  L7_78711 = A0_78704._container
  L8_78712 = L7_78711
  L7_78711 = L7_78711.AddObject
  L9_78713 = L2_78706
  L7_78711(L8_78712, L9_78713)
  return L2_78706
end

function L2_78697.create_plus(A0_78716)
  local L1_78717 = A0_78716:create_text_label()
  L1_78717.Text = "+"
  local L2_78718 = L2_78697, -2
  local L3_78719 = -2, 3
  local L2_78718, L4_78720 = L2_78718(L3_78719, 3), 3
  L1_78717.Pos = L2_78718
  L2_78718 = Sandbox
  L2_78718 = L2_78718.FontAlign
  L2_78718 = L2_78718.ALIGN_RIGHT
  L1_78717.Align = L2_78718
  A0_78716._plus = L1_78717
end

function L2_78697.create(A0_78721, A1_78722)
  if A0_78721.with_plus then
    A0_78721:create_plus()
    local L2_78723, L3_78724 = A0_78721.create_plus, A0_78721
  end
  L2_78723 = A1_78722.is_player
  if L2_78723 then
    L2_78723 = images
    L2_78723 = L2_78723.icons
    L2_78723 = L2_78723.minigame_tower
    L2_78723 = L2_78723.attack_icon
    if L2_78723 then
      goto lbl_19
    end
  end
  L2_78723 = images
  L2_78723 = L2_78723.icons
  L2_78723 = L2_78723.minigame_tower
  L2_78723 = L2_78723.health_icon
  ::lbl_19::
  L3_78724 = L0_78695.new
  L3_78724 = L3_78724({
    Sandbox.Sprite(),
    Image = L2_78723
  })
  A0_78721._container:AddObject(L3_78724)
  local L4_78725, L5_78726 = A0_78721.create_hp_info, A0_78721, A1_78722
  L4_78725(L5_78726, A1_78722)
  local L6_78727 = A1_78722
end

function L2_78697.put_to_scene(A0_78728, A1_78729)
  A1_78729:AddObject(A0_78728._container)
  local L4_78730 = A1_78729.AddObject
end

function L2_78697.set_lable_text(A0_78731, A1_78732)
  return A1_78732
end

function L2_78697.create_hp_info(A0_78733, A1_78734)
  local L2_78735 = A0_78733.create_text_label, A0_78733, A1_78734.is_boss
  L2_78735 = L2_78735(A0_78733, A1_78734.is_boss)
  L2_78735.Text = A0_78733:set_lable_text(A1_78734.hp)
  local L3_78736 = L2_78697, 30
  local L4_78737 = 30, 3
  local L3_78736, L5_78738 = L3_78736(L4_78737, 3), 3
  L2_78735.Pos = L3_78736
  L3_78736 = Sandbox
  L3_78736 = L3_78736.FontAlign
  L3_78736 = L3_78736.ALIGN_LEFT
  L2_78735.Align = L3_78736
  A0_78733._lable = L2_78735
end

function L2_78697.update_alpha(A0_78739, A1_78740)
  local L2_78741
  L2_78741 = A0_78739._cm
  L2_78741.Alpha = A1_78740
end

function L2_78697.update_pos(A0_78742, A1_78743)
  local L2_78744, L3_78745
  L2_78744 = A0_78742._position
  L3_78745 = A1_78743.x
  L2_78744.x = L3_78745
  L2_78744 = A0_78742._position
  L3_78745 = A1_78743.y
  L2_78744.y = L3_78745
  L2_78744 = A0_78742._transform
  L3_78745 = A0_78742._position
  L2_78744.Translate = L3_78745
end

function L2_78697.update_hp_info(A0_78746, A1_78747, A2_78748)
  local L5_78751 = A0_78746._lable, A0_78746.set_lable_text, A0_78746, A1_78747
  local L6_78752 = A0_78746:set_lable_text(A1_78747)
  L5_78751.Text = L6_78752
  if A2_78748 then
    L6_78752 = A0_78746
    L5_78751 = A0_78746.create_plus
    L5_78751(L6_78752)
  else
    L5_78751 = A0_78746._plus
    if L5_78751 then
      L5_78751 = A0_78746._plus
      L6_78752 = L5_78751
      L5_78751 = L5_78751.RemoveFromScene
      L5_78751(L6_78752)
      A0_78746._plus = nil
    end
  end
end

function L2_78697.destroy(A0_78753)
  A0_78753._container:RemoveFromScene()
  A0_78753._container:Clear()
  local L2_78754 = A0_78753._container.Clear
end

return L2_78697
