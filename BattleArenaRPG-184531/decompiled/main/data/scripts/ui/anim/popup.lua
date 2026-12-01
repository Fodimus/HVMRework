local L0_188226, L2_188228, L3_188229 = require, "utils.common", nil
L0_188226 = L0_188226(L2_188228)
L2_188228 = {}
L3_188229 = Sandbox
L3_188229 = L3_188229.Vector2f

function L2_188228.play(A0_188230)
  local L1_188231 = L1_188227._create, A0_188230
  local L1_188231, L2_188232 = L1_188231(A0_188230), A0_188230
  return L1_188231
end

function L2_188228._create(A0_188233)
  local L1_188234, L2_188235
  L1_188234 = A0_188233.modal
  local L2_188235, L6_188239, L22_188255 = A0_188233.thread, nil, nil
  L2_188235 = L2_188235 or L1_188234.thread
  L22_188255 = L1_188234
  L6_188239 = L1_188234.get_effects_scene
  L6_188239 = L6_188239(L22_188255)
  L22_188255 = fonts
  L22_188255 = L22_188255.ng_main_11_ol
  local L5_188238 = Sandbox.Container()
  if A0_188233.icon then
    if A0_188233.text then
      L0_188226.new({
        Sandbox.Sprite(),
        Image = A0_188233.icon
      }).Pos = {
        -(L22_188255:GetTextWidth(A0_188233.text) + A0_188233.icon.Width + 2) * 0.5 + A0_188233.icon.Hotspot.x,
        L22_188255.Baseline - (A0_188233.icon.Height + L22_188255.Height) * 0.5 + A0_188233.icon.Hotspot.y
      }
      L0_188226.new({
        Sandbox.ColorizedLabel(),
        Align = Sandbox.FontAlign.ALIGN_LEFT
      }).Pos = {
        -(L22_188255:GetTextWidth(A0_188233.text) + A0_188233.icon.Width + 2) * 0.5 + A0_188233.icon.Width + 2
      }
    end
  else
  end
  if A0_188233.text and L0_188226.new({
    Sandbox.ColorizedLabel(),
    Align = A0_188233.align or Sandbox.FontAlign.ALIGN_CENTER,
    Pos = {0, 0}
  }) then
    if A0_188233.color then
      L0_188226.new({
        Sandbox.ColorizedLabel(),
        Align = A0_188233.align or Sandbox.FontAlign.ALIGN_CENTER,
        Pos = {0, 0}
      }).Color = A0_188233.color
    end
    L0_188226.new({
      Sandbox.ColorizedLabel(),
      Align = A0_188233.align or Sandbox.FontAlign.ALIGN_CENTER,
      Pos = {0, 0}
    }).Font = L22_188255
    L0_188226.new({
      Sandbox.ColorizedLabel(),
      Align = A0_188233.align or Sandbox.FontAlign.ALIGN_CENTER,
      Pos = {0, 0}
    }).Text = A0_188233.text
    local L14_188247 = L0_188226.new({
      Sandbox.ColorizedLabel(),
      Align = A0_188233.align or Sandbox.FontAlign.ALIGN_CENTER,
      Pos = {0, 0}
    }), Sandbox.TextDrawAttributes(), Sandbox.TextDrawAttributes().SetPassColor, Sandbox.TextDrawAttributes(), "Shadow", Sandbox.Color, 0, 0, 0, 0.75
    local L15_188248 = Sandbox.TextDrawAttributes()
    Sandbox.TextDrawAttributes():SetPassColor("Shadow", Sandbox.Color(0, 0, 0, 0.75))
    L14_188247.DrawAttributes = L15_188248
    L5_188238:AddObject(L14_188247)
  end
  L15_188248 = L5_188238.GetTransformModificator
  L15_188248 = L15_188248(L5_188238)
  if A0_188233.pos then
  else
  end
  local L9_188242 = {
    A0_188233.widget.absolutePosition.left + A0_188233.widget.width * 0.5,
    A0_188233.widget.absolutePosition.top + A0_188233.widget.height * 0.5
  }, L2_188228, ({
    A0_188233.widget.absolutePosition.left + A0_188233.widget.width * 0.5,
    A0_188233.widget.absolutePosition.top + A0_188233.widget.height * 0.5
  })[1]
  local L10_188243 = L2_188228(({
    A0_188233.widget.absolutePosition.left + A0_188233.widget.width * 0.5,
    A0_188233.widget.absolutePosition.top + A0_188233.widget.height * 0.5
  })[1], L9_188242[2]), L2_188228, L9_188242[1]
  local L11_188244 = L2_188228(L9_188242[1], L9_188242[2] - 30), L2_188228, L9_188242[1]
  local L12_188245 = L2_188228, L9_188242[1], L9_188242[2]
  local L12_188245, L13_188246 = L12_188245(L9_188242[1], L9_188242[2] - 50), L9_188242[1]
  L13_188246 = A0_188233.time_mult
  L13_188246 = L13_188246 or 1
  local L16_188249 = 0.3 * L13_188246
  local L17_188250 = 0.4 * L13_188246
  local L18_188251 = L0_188226.new({
    Sandbox.ControllerTranslate(L15_188248),
    Begin = L10_188243,
    End = L11_188244
  }), L0_188226.new({
    Sandbox.ControllerAlpha(L5_188238:GetColorModificator()),
    Begin = 1,
    End = 0
  }), nil, Sandbox.ControllerSplit()
  if A0_188233.delay then
  else
    local L19_188252, L20_188253 = L0_188226.new({
      Sandbox.ControllerAlpha(L5_188238:GetColorModificator()),
      Begin = 1,
      End = 0
    }), L0_188226.new({
      Sandbox.Processor(),
      Time = L16_188249,
      Controller = Sandbox.ControllerSplit(),
      OnEnd = function()
        L15_188248.Begin = L10_188243
        L15_188248.End = L11_188244
        L17_188250.Time = L14_188247
        L18_188251:AddController(L16_188249)
        local L2_188258 = L18_188251.AddController
        
        function L2_188258()
          L5_188238:RemoveFromScene()
          local L0_188259, L1_188260 = L5_188238.RemoveFromScene, L5_188238
          L17_188250.OnEnd = nil
          L0_188259 = A0_188233.on_end
          if L0_188259 then
            L0_188259 = A0_188233.on_end
            L0_188259()
          end
        end
        
        L17_188250.OnEnd = L2_188258
        L2_188258 = L17_188250
        L2_188258 = L2_188258.Start
        L2_188258(L2_188258)
        local L1_188257 = L2_188258
      end
    }), Sandbox.ControllerSplit(), L6_188239.AddObject, L6_188239, L5_188238
    local L21_188254 = Sandbox.ControllerSplit(), L6_188239:AddObject(L5_188238)
  end
  return {
    ["finish"] = function(A0_188262)
      L5_188238:RemoveFromScene()
      L17_188250:Stop()
      local L2_188263 = L17_188250.Stop
    end
  }
end

return L2_188228
