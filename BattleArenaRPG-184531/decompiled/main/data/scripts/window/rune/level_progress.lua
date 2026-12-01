local L0_281172, L2_281174, L3_281175 = require, "utils.common", nil
L0_281172 = L0_281172(L2_281174)
L2_281174 = L0_281172.class
L2_281174 = L2_281174()
L3_281175 = 100

function L2_281174._init(A0_281176, A1_281177)
  A0_281176.animated = false
  A0_281176.window = A1_281177
  A0_281176.Range = 0
  A0_281176.Position = 0
  A0_281176.targetRange = nil
  A0_281176.targetPosition = nil
  A0_281176.need_full_anim = nil
end

function L2_281174.setup(A0_281178, A1_281179)
  A0_281178.progress_widget = A1_281179
end

function L2_281174.update_data(A0_281180, A1_281181, A2_281182, A3_281183)
  local L4_281184
  L4_281184 = A0_281180.need_full_anim
  if L4_281184 then
    L4_281184 = L2_281174
    L4_281184 = A1_281181 * L4_281184
    A0_281180.targetRange = L4_281184
  end
  L4_281184 = A0_281180.Range
  L4_281184 = A3_281183 and false
  A0_281180.Range = A1_281181 * L2_281174
  A0_281180.targetPosition = A2_281182 * L2_281174
  if L4_281184 then
    A0_281180.Position = A0_281180.Range
    A0_281180:update_visual()
    A0_281180:reset()
    local L5_281185, L6_281186 = A0_281180.reset, A0_281180
  end
end

function L2_281174.reset(A0_281187)
  local L1_281188
  A0_281187.targetPosition = nil
  A0_281187._animate_thread = nil
end

function L2_281174.update_visual(A0_281189)
  local L1_281190, L2_281191
  L1_281190 = A0_281189.progress_widget
  if L1_281190 then
    L1_281190 = A0_281189.progress_widget
    L2_281191 = A0_281189.Range
    L1_281190.progressRange = L2_281191
    L1_281190 = A0_281189.progress_widget
    L2_281191 = A0_281189.Position
    L1_281190.progressPosition = L2_281191
  end
end

function L2_281174.update(A0_281192, A1_281193)
  if A0_281192._animate_thread then
    local L3_281194 = A0_281192._animate_thread.Update, A0_281192._animate_thread, A1_281193
    L3_281194(A0_281192._animate_thread, A1_281193)
    local L4_281195 = A0_281192._animate_thread
  end
end

function L2_281174.used(A0_281196)
  if A0_281196.targetPosition then
    if A0_281196.targetPosition ~= A0_281196.Position or A0_281196.need_full_anim then
      A0_281196._animate_thread = Sandbox.LuaThread(function()
        local L0_281199
        L0_281199 = A0_281196.need_full_anim
        if L0_281199 then
          A0_281196.need_full_anim = nil
          L0_281199 = A0_281196.Position
          while A0_281196.Position > 1 do
            A0_281196.Position = A0_281196.Position - math.abs(L0_281199 / 5)
          end
          A0_281196.Position = 0
          A0_281196.Range = A0_281196.targetRange
          A0_281196.targetRange = nil
        end
        L0_281199 = A0_281196.targetPosition
        L0_281199 = L0_281199 - A0_281196.Position
        local L1_281200 = math.abs, L0_281199 / 5
        local L1_281200, L2_281201 = L1_281200(L0_281199 / 5), L0_281199 / 5
        if 0 <= L0_281199 then
          L2_281201 = 1
          if L2_281201 then
            goto lbl_40
          end
        end
        L2_281201 = -1
        ::lbl_40::
        while 0 < L0_281199 * L2_281201 do
          A0_281196.Position = A0_281196.Position + L1_281200 * L2_281201
          L0_281199 = L0_281199 - L1_281200 * L2_281201
          A0_281196:update_visual()
          coroutine.yield()
        end
        A0_281196.Position = A0_281196.targetPosition
        A0_281196:reset()
        local L3_281202, L4_281203 = A0_281196.reset, A0_281196
      end)
    else
      A0_281196:reset()
      A0_281196:update_visual()
      local L1_281197, L2_281198 = A0_281196.update_visual, A0_281196
    end
  end
end

function L2_281174.full_anim(A0_281204)
  local L1_281205
  A0_281204.need_full_anim = true
end

return L2_281174
