local L0_85743, L1_85744, L2_85745, L3_85746
L0_85743 = {}
L1_85744 = 86400
L2_85745 = "[apptracking]"
L3_85746 = application
L3_85746 = L3_85746.apptracking_supported
if L3_85746 then
  function L3_85746(A0_85747)
    if A0_85747._check_started then
      return false
    end
    if application.app:AppTrackingAllowed() then
      return true
    end
    if application.app:AppTrackingDenied() then
      if os.time() - (application.profile.apptracking_requested or 0) <= L1_85744 then
        local L4_85751 = application.profile.apptracking_requested or 0, log.info(L2_85745, "denied, dont ask - timeout")
        return true
      end
      A0_85747._check_started = true
      application.profile.apptracking_requested = os.time()
      application.thread:AddThread(function()
        local L0_85752 = require, "ui.message_box"
        L0_85752 = L0_85752("ui.message_box")
        local L4_85756 = L0_85752.show
        L4_85756 = L4_85756({
          text = TRSTR["apptracking.ios.settings_instuction"],
          cancel = {
            text = TRSTR.CANCEL
          },
          ok = {
            on = function()
              A0_85747._check_started = false
              application.app:OpenAppSettings()
              local L0_85757, L1_85758 = application.app.OpenAppSettings, application.app
            end
          }
        })
        L4_85756 = L4_85756.wait_close
        L4_85756(L4_85756)
        local L2_85754 = L4_85756
        A0_85747._check_started = false
      end)
      return false
    end
    L4_85751 = log
    L4_85751 = L4_85751.info
    L4_85751(L2_85745, "unknown status, request access")
    L4_85751 = application
    L4_85751 = L4_85751.app
    L4_85751 = L4_85751.RequestAppTracking
    L4_85751(L4_85751)
    local L2_85749 = L4_85751
    L4_85751 = false
    return L4_85751
  end
  
  L0_85743.check = L3_85746
else
  function L3_85746(A0_85759)
    return true
  end
  
  L0_85743.check = L3_85746
end
return L0_85743
