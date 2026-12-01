local L0_242103, L3_242106 = require, "utils.common"
L0_242103 = L0_242103(L3_242106)
L3_242106 = require
L3_242106 = L3_242106("client.context")
local L2_242105 = L0_242103.class()

function L2_242105._init(A0_242107, A1_242108, A2_242109, A3_242110)
  local L4_242111
  L4_242111 = L1_242104.instance
  L4_242111 = L4_242111.model
  L4_242111 = L4_242111.heroes
  L4_242111 = L4_242111[A2_242109]
  A1_242108.target_exp = L4_242111:get_equip_exp(A1_242108.position)
  local L5_242112, L6_242113 = L4_242111.get_equip_level, L4_242111, A1_242108.position
  local L5_242112, L7_242114 = L5_242112(L6_242113, A1_242108.position), A1_242108.position
  A1_242108.target_level = L5_242112
  A0_242107.data = A1_242108
  L5_242112 = A1_242108.target_exp
  L6_242113 = A1_242108.item_exp
  L5_242112 = L5_242112 - L6_242113
  L5_242112 = L5_242112 / A3_242110
  A0_242107.speed = L5_242112
  A0_242107._save_dt = nil
  A0_242107._is_complete = false
end

function L2_242105.on_finish(A0_242115)
  local L1_242116, L2_242117, L3_242118
  L1_242116 = A0_242115.data
  L2_242117 = A0_242115.data
  L3_242118 = A0_242115.data
  L3_242118 = L3_242118.target_exp
  L2_242117.target_exp = nil
  L1_242116.item_exp = L3_242118
  L1_242116 = A0_242115.data
  L2_242117 = A0_242115.data
  L3_242118 = A0_242115.data
  L3_242118 = L3_242118.target_level
  L2_242117.target_level = nil
  L1_242116.item_level = L3_242118
  A0_242115.speed = nil
  A0_242115._save_dt = nil
  A0_242115._is_complete = true
end

function L2_242105.update(A0_242119, A1_242120)
  local L2_242121
  L2_242121 = A0_242119._is_complete
  if L2_242121 then
    L2_242121 = A0_242119._canceled
    return L2_242121
  end
  L2_242121 = A0_242119.data
  if A0_242119._save_dt then
    A1_242120 = A1_242120 + A0_242119._save_dt
    A0_242119._save_dt = nil
  end
  local L3_242122 = math.floor, L2_242121.item_exp
  L3_242122 = L3_242122(L2_242121.item_exp + A0_242119.speed * A1_242120 + 0.5)
  if L3_242122 == L2_242121.item_exp then
    A0_242119._save_dt = A1_242120
    return false
  end
  local L6_242125 = math.min(L3_242122, L2_242121.target_exp)
  L2_242121.item_exp = L6_242125
  L6_242125 = L2_242121.item_exp
  if L6_242125 >= L2_242121.target_exp then
    L6_242125 = A0_242119.on_finish
    L6_242125(A0_242119)
    local L5_242124 = A0_242119
  end
  L6_242125 = true
  return L6_242125
end

function L2_242105.cancel(A0_242126)
  if not A0_242126:is_complete() then
    A0_242126._canceled = true
    A0_242126:on_finish()
  end
end

function L2_242105.is_complete(A0_242127)
  return A0_242127._is_complete
end

function L2_242105.wait(A0_242128)
  ::lbl_1::
  if not A0_242128:is_complete() then
    coroutine.yield()
    local L1_242129 = coroutine.yield
    goto lbl_1
  end
end

return L2_242105
