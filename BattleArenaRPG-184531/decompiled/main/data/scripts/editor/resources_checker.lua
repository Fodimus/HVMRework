local L0_97854 = require, "utils.common"
local L0_97854, L1_97855 = L0_97854("utils.common"), "utils.common"
L1_97855 = require
local L1_97855, L2_97856 = L1_97855("battle.resources_loader"), "battle.resources_loader"
L2_97856 = require
L2_97856 = L2_97856("battle.utils")
local L3_97857 = L0_97854.class, L1_97855
local L3_97857, L4_97858 = L3_97857(L1_97855), L1_97855

function L4_97858(A0_97859, A1_97860)
  local L2_97861 = L3_97857.baseclass._init, A0_97859
  local L3_97862 = A0_97859, {}
  L2_97861(L3_97862, {})
  local L4_97863 = {}
  A0_97859._scene = A1_97860
  
  function L2_97861(A0_97864, A1_97865)
    local L3_97866 = A0_97859.load_animation, A0_97859, A1_97865
    do return L3_97866(A0_97859, A1_97865) end
    local L4_97867 = A0_97859
  end
  
  A0_97859._load_animation = L2_97861
end

L3_97857._init = L4_97858

function L4_97858(A0_97868, A1_97869)
  if not A0_97868._skeletons[A1_97869] then
    log.error("load not preloaded skeleton", A1_97869)
    A0_97868._scene:set_not_preloaded(A1_97869)
  end
  if A0_97868._original_load_animation then
    local L2_97870 = A0_97868._original_load_animation, L2_97856
    local L3_97871 = L2_97856, A1_97869
    do return L2_97870(L3_97871, A1_97869) end
    local L4_97872 = A1_97869
  end
end

L3_97857.load_animation = L4_97858

function L4_97858(A0_97873)
  local L1_97874
  L1_97874 = L2_97856.load_animation
  if L1_97874 == A0_97873._load_animation then
    local L2_97875 = log.error, "already attached"
    L2_97875("already attached")
    local L3_97876 = "already attached"
    repeat
      do break end -- pseudo-goto
      A0_97873._original_load_animation = L1_97874
      L2_97875 = A0_97873._load_animation
      L2_97856.load_animation = L2_97875
    until true
  end
end

L3_97857.attach = L4_97858

function L4_97858(A0_97877)
  local L1_97878
  L1_97878 = A0_97877._original_load_animation
  if L1_97878 then
    L1_97878 = A0_97877._original_load_animation
    L2_97856.load_animation = L1_97878
  end
end

L3_97857.detach = L4_97858
return L3_97857
