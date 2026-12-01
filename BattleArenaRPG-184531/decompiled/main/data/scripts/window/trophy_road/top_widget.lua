local L0_303756, L2_303758, L3_303759, L4_303760, L5_303761, L6_303762, L7_303763, L8_303764 = require, "utils.common", nil, nil, nil, nil, nil, nil
L0_303756 = L0_303756(L2_303758)
L2_303758 = L0_303756.class
L2_303758 = L2_303758()
L3_303759 = fonts
L3_303759 = L3_303759.ng_main_17_ol
L4_303760 = 30
L5_303761 = 30
L6_303762 = 4
L7_303763 = 200
L8_303764 = 70

function L2_303758._init(A0_303765, A1_303766)
  A0_303765.window = A1_303766
  A0_303765._widget = A1_303766.root:findWidget("top_obj")
  local L2_303767 = Sandbox.Container()
  A0_303765._top_container = L2_303767
  A0_303765:create_name()
  A0_303765:create_info()
  A0_303765._top_container:AddObject(A0_303765._info_container)
  local L3_303768, L4_303769 = A0_303765._top_container.AddObject, A0_303765._top_container, A0_303765._name_container
  L3_303768(L4_303769, A0_303765._name_container)
  local L5_303770 = A0_303765._name_container
end

function L2_303758.create_name(A0_303771)
  local L2_303773, L4_303775, L5_303776 = Sandbox.Container, nil, nil
  L2_303773 = L2_303773()
  A0_303771._name_container = L2_303773
  L4_303775 = assert
  L5_303776 = images
  L5_303776 = L5_303776.scenes
  L5_303776 = L5_303776.ui
  L5_303776 = L5_303776.wnd_caption_bg
  L4_303775 = L4_303775(L5_303776)
  L5_303776 = L4_303775.OffsetL
  local L7_303778 = L4_303775.OffsetR, L0_303756.new, {
    Sandbox.TextBox(),
    Font = L2_303758,
    Align = Sandbox.FontAlign.ALIGN_LEFT,
    Text = TRSTR["trophy_road.name"]
  }, Sandbox.TextBox(), L2_303758
  local L8_303779 = L0_303756.new
  L8_303779 = L8_303779({
    Sandbox.TextBox(),
    Font = L2_303758,
    Align = Sandbox.FontAlign.ALIGN_LEFT,
    Text = TRSTR["trophy_road.name"]
  })
  local L9_303780 = L8_303779.Size.w, A0_303771.window.root.width - 2 * L3_303759, L8_303779.Size.w > A0_303771.window.root.width - 2 * L3_303759 and L8_303779.Size.w / (A0_303771.window.root.width - 2 * L3_303759) or 1, Sandbox.TextDrawAttributes()
  L8_303779.DrawAttributes = Sandbox.TextDrawAttributes(), Sandbox.TextDrawAttributes():SetPassColor("Outline", "#000000")
  local L10_303781 = A0_303771.window.root.width - 2 * L3_303759, L8_303779.Size.w > A0_303771.window.root.width - 2 * L3_303759 and L8_303779.Size.w / (A0_303771.window.root.width - 2 * L3_303759) or 1, Sandbox.TextDrawAttributes(), Sandbox.Container()
  local L11_303782 = L8_303779.Size.w > A0_303771.window.root.width - 2 * L3_303759 and L8_303779.Size.w / (A0_303771.window.root.width - 2 * L3_303759) or 1, Sandbox.TextDrawAttributes(), Sandbox.Container(), Sandbox.Container():GetTransformModificator()
  Sandbox.Container():GetTransformModificator().Scale = L11_303782
  local L12_303783 = Sandbox.TextDrawAttributes(), Sandbox.Container(), Sandbox.Container():GetTransformModificator(), math.max, 0
  local L13_303784 = Sandbox.Container(), Sandbox.Container():GetTransformModificator(), math.max(0, (L4_303760 - L5_303761 - L2_303758.Height) / 2), math.max, 0
  Sandbox.Container():GetTransformModificator().Translate = {
    math.max(0, (L6_303762 - L9_303780 * L11_303782) / 2),
    (math.max(0, (L4_303760 - L5_303761 - L2_303758.Height) / 2))
  }
  local L14_303785 = Sandbox.Container():GetTransformModificator(), math.max(0, (L4_303760 - L5_303761 - L2_303758.Height) / 2), math.max(0, (L6_303762 - L9_303780 * L11_303782) / 2), L13_303784.AddObject, L13_303784, L8_303779
  local L19_303790 = math.max(0, (L4_303760 - L5_303761 - L2_303758.Height) / 2)
  A0_303771._top_container:GetTransformModificator().Translate = {
    -A0_303771._widget.position.left + L3_303759 + (L10_303781 - L6_303762) / 2,
    -L4_303760 / 2
  }
  local L16_303787, L17_303788 = math.max(0, (L6_303762 - L9_303780 * L11_303782) / 2), L0_303756.new({
    Sandbox.SpriteBox(),
    Pos = {0, 0},
    Image = L4_303775,
    Size = {L6_303762, L4_303760}
  }), A0_303771._top_container:GetTransformModificator(), L2_303773.AddObject, L2_303773, L13_303784
  local L18_303789 = A0_303771._top_container:GetTransformModificator(), L2_303773:AddObject(L13_303784)
end

function L2_303758.create_info(A0_303791)
  local L2_303793, L5_303796, L6_303797, L7_303798 = Sandbox.Container, nil, nil, nil
  L2_303793 = L2_303793()
  A0_303791._info_container = L2_303793
  L5_303796 = assert
  L6_303797 = images
  L6_303797 = L6_303797.scenes
  L6_303797 = L6_303797.ui
  L6_303797 = L6_303797.wnd_caption_flag_up
  L5_303796 = L5_303796(L6_303797)
  L6_303797 = assert
  L7_303798 = images
  L7_303798 = L7_303798.scenes
  L7_303798 = L7_303798.ui
  L7_303798 = L7_303798.wnd_caption_flag_down
  L6_303797 = L6_303797(L7_303798)
  L7_303798 = L5_303796.Width
  local L8_303799 = L6_303797.Height
  L0_303756.new({
    Sandbox.ColorizedSpriteBox(),
    Image = L5_303796
  }).Pos = {0, 0}
  L0_303756.new({
    Sandbox.ColorizedSpriteBox(),
    Image = L5_303796
  }).Size = {
    L7_303798,
    L7_303763 - L8_303799
  }
  L0_303756.new({
    Sandbox.ColorizedSpriteBox(),
    Image = L6_303797
  }).Pos = {
    0,
    L7_303763 - L8_303799
  }
  L0_303756.new({
    Sandbox.ColorizedSpriteBox(),
    Image = L6_303797
  }).Size = {L7_303798, L8_303799}
  local L9_303800 = (L6_303762 - L7_303798) / 2, L0_303756.new({
    Sandbox.ColorizedSpriteBox(),
    Image = L5_303796
  }), L0_303756.new({
    Sandbox.ColorizedSpriteBox(),
    Image = L6_303797
  }), L2_303793:GetTransformModificator()
  L2_303793:GetTransformModificator().Translate = {L9_303800, 0}
  local L10_303801, L11_303802 = L0_303756.new({
    Sandbox.ColorizedSpriteBox(),
    Image = L5_303796
  }), L0_303756.new({
    Sandbox.ColorizedSpriteBox(),
    Image = L6_303797
  }), L2_303793:GetTransformModificator(), L2_303793.AddObject, L2_303793, L0_303756.new({
    Sandbox.ColorizedSpriteBox(),
    Image = L6_303797
  })
  local L12_303803 = L2_303793:GetTransformModificator(), L2_303793:AddObject((L0_303756.new({
    Sandbox.ColorizedSpriteBox(),
    Image = L6_303797
  })))
  A0_303791._text_info = L0_303756.new({
    Sandbox.TextBox(),
    Font = fonts.ng_main_11_ol,
    Align = Sandbox.FontAlign.ALIGN_CENTER,
    Pos = {0, 0}
  })
  local L13_303804 = L5_303796.OffsetL, L5_303796.OffsetR, L0_303756.new({
    Sandbox.TextBox(),
    Font = fonts.ng_main_11_ol,
    Align = Sandbox.FontAlign.ALIGN_CENTER,
    Pos = {0, 0}
  }), Sandbox.TextDrawAttributes()
  local L16_303807 = L5_303796.OffsetR, L0_303756.new({
    Sandbox.TextBox(),
    Font = fonts.ng_main_11_ol,
    Align = Sandbox.FontAlign.ALIGN_CENTER,
    Pos = {0, 0}
  }), Sandbox.TextDrawAttributes(), Sandbox.TextDrawAttributes().SetPassColor, Sandbox.TextDrawAttributes(), "Outline", "#000000"
  local L17_303808 = L0_303756.new({
    Sandbox.TextBox(),
    Font = fonts.ng_main_11_ol,
    Align = Sandbox.FontAlign.ALIGN_CENTER,
    Pos = {0, 0}
  }), Sandbox.TextDrawAttributes(), Sandbox.TextDrawAttributes():SetPassColor("Outline", "#000000")
  L17_303808.DrawAttributes = Sandbox.TextDrawAttributes(), Sandbox.TextDrawAttributes():SetPassColor("Outline", "#000000")
  L17_303808.Text = A0_303791:set_text()
  L17_303808.Pos = {
    (L7_303798 - L13_303804 - L16_303807) / (2 * (L17_303808.Size.w > L7_303798 - L13_303804 - L16_303807 and (L7_303798 - L13_303804 - L16_303807) / L17_303808.Size.w or 1)),
    L17_303808.Size.h * (1 - (L17_303808.Size.w > L7_303798 - L13_303804 - L16_303807 and (L7_303798 - L13_303804 - L16_303807) / L17_303808.Size.w or 1))
  }
  local L18_303809 = Sandbox.TextDrawAttributes(), L17_303808.Size.w, L17_303808.Size.h, L7_303798 - L13_303804 - L16_303807, L17_303808.Size.w > L7_303798 - L13_303804 - L16_303807 and (L7_303798 - L13_303804 - L16_303807) / L17_303808.Size.w or 1, Sandbox.Container()
  local L19_303810 = L17_303808.Size.w, L17_303808.Size.h, L7_303798 - L13_303804 - L16_303807, L17_303808.Size.w > L7_303798 - L13_303804 - L16_303807 and (L7_303798 - L13_303804 - L16_303807) / L17_303808.Size.w or 1, Sandbox.Container(), Sandbox.Container():GetTransformModificator()
  Sandbox.Container():GetTransformModificator().Scale = L17_303808.Size.w > L7_303798 - L13_303804 - L16_303807 and (L7_303798 - L13_303804 - L16_303807) / L17_303808.Size.w or 1, Sandbox.Container(), Sandbox.Container():GetTransformModificator()
  Sandbox.Container():GetTransformModificator().Translate = {L13_303804, 30}
  local L20_303811, L21_303812 = L17_303808.Size.h, L7_303798 - L13_303804 - L16_303807, L17_303808.Size.w > L7_303798 - L13_303804 - L16_303807 and (L7_303798 - L13_303804 - L16_303807) / L17_303808.Size.w or 1, Sandbox.Container(), Sandbox.Container():GetTransformModificator(), L2_303793.AddObject, L2_303793, Sandbox.Container()
  local L22_303813 = L17_303808.Size.w > L7_303798 - L13_303804 - L16_303807 and (L7_303798 - L13_303804 - L16_303807) / L17_303808.Size.w or 1, Sandbox.Container(), Sandbox.Container():GetTransformModificator(), L2_303793:AddObject((Sandbox.Container()))
end

function L2_303758.set_text(A0_303814)
  local L1_303815, L2_303816 = A0_303814.window:set_info_text(), A0_303814.window
  L2_303816 = TRSTR
  L2_303816 = L1_303815 and L1_303815 or L2_303816["trophy_road.name"]
  return L2_303816
end

function L2_303758.show(A0_303817)
  local L1_303818, L2_303819
  L1_303818 = A0_303817._widget
  L2_303819 = A0_303817._top_container
  L1_303818.object = L2_303819
end

function L2_303758.update(A0_303820, A1_303821)
  local L2_303822
  L2_303822 = A0_303820._text_info
  if L2_303822 then
    L2_303822 = A0_303820._text_info
    local L3_303823, L4_303824 = A0_303820:set_text(), A0_303820
    L2_303822.Text = L3_303823
  end
end

return L2_303758
