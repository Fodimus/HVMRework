local L0_101234, L3_101237, L4_101238 = require, "utils.common", nil
L0_101234 = L0_101234(L3_101237)
L3_101237 = require
L4_101238 = "ui.popup"
L3_101237 = L3_101237(L4_101238)
L4_101238 = false
return {
  ["restart"] = function()
    if not L2_101236 then
      L2_101236 = true
      local L2_101241 = L1_101235.show
      L2_101241({
        text = TRSTR["depths_chaos.world_change.text"]
      })
      L2_101241 = application
      L2_101241 = L2_101241.thread
      L2_101241 = L2_101241.AddThread
      local L1_101240 = L2_101241, function()
        L0_101234.pause(0.5)
        application.app:Restart()
        local L0_101242, L1_101243 = application.app.Restart, application.app
      end
      L2_101241(L1_101240, function()
        L0_101234.pause(0.5)
        application.app:Restart()
        local L0_101242, L1_101243 = application.app.Restart, application.app
      end)
    end
  end
}
