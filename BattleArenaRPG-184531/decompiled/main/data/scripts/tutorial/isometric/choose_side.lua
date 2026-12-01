local L0_184605 = require, "utils.common"
local L0_184605, L1_184606 = L0_184605("utils.common"), "utils.common"
L1_184606 = require
L1_184606 = L1_184606("tutorial.choose_side")
local L2_184607 = L0_184605.class, L1_184606
local L2_184607, L3_184608 = L2_184607(L1_184606), L1_184606

function L3_184608(A0_184609, A1_184610)
  if L2_184607.baseclass.check_start(A0_184609, A1_184610) then
    local L2_184611 = A1_184610:server_time()
    local L3_184612, L4_184613 = A1_184610.model.actions.choose_side.is_active, A1_184610.model.actions.choose_side, L2_184611
    do return L3_184612(L4_184613, L2_184611) end
    local L5_184614 = L2_184611
  end
end

L2_184607.check_start = L3_184608
return L2_184607
