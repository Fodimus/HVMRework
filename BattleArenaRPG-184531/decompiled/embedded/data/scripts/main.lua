local L0_1, L1_1, L2_1, L3_1
L0_1 = pcall
L1_1 = require
L2_1 = "platform.setup"
L0_1(L1_1, L2_1)
L0_1 = application

function L1_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2
  L2_2 = application
  L2_2 = L2_2.background_ext
  if not L2_2 then
    L2_2 = ".jpg"
  end
  L1_2 = L1_2 .. L2_2
  return L1_2
end

L0_1.background_file = L1_1
L0_1 = application
L0_1.support_spine_ui = true
L0_1 = application
L0_1.support_bin_configs = true
L0_1 = log
L0_1 = L0_1.info
L1_1 = "main"
L2_1 = application
L2_1 = L2_1.app
L3_1 = L2_1
L2_1 = L2_1.GetBuild
L2_1, L3_1 = L2_1(L3_1)
L0_1(L1_1, L2_1, L3_1)
L0_1 = application
L0_1 = L0_1.content
L1_1 = application

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.d
  if L2_2 == 1 then
    L2_2 = A1_2.tw
    if L2_2 then
      L2_2 = A1_2.th
      if L2_2 then
        L2_2 = nil
        L3_2 = A1_2.t
        if L3_2 then
          L3_2 = A1_2.t
          if L3_2 == "bg" then
            L3_2 = nx
            L3_2 = L3_2.DelayedContentBackground
            L4_2 = A0_2
            L5_2 = A1_2.tw
            L6_2 = A1_2.th
            L3_2 = L3_2(L4_2, L5_2, L6_2)
            L2_2 = L3_2
        end
        else
          L3_2 = nx
          L3_2 = L3_2.DelayedContentTexture
          L4_2 = A0_2
          L5_2 = A1_2.tw
          L6_2 = A1_2.th
          L3_2 = L3_2(L4_2, L5_2, L6_2)
          L2_2 = L3_2
        end
        L3_2 = L0_1
        L4_2 = L3_2
        L3_2 = L3_2.RegisterDelayedFile
        L5_2 = L2_2
        L6_2 = A1_2.h
        L7_2 = A1_2.s
        L3_2(L4_2, L5_2, L6_2, L7_2)
    end
    else
      L2_2 = A1_2.t
      if L2_2 then
        L2_2 = A1_2.t
        if L2_2 == "s" then
          L2_2 = nx
          L2_2 = L2_2.DelayedContentSpine
          L3_2 = A0_2
          L2_2 = L2_2(L3_2)
          L3_2 = L0_1
          L4_2 = L3_2
          L3_2 = L3_2.RegisterDelayedFile
          L5_2 = L2_2
          L6_2 = A1_2.h
          L7_2 = A1_2.s
          L3_2(L4_2, L5_2, L6_2, L7_2)
      end
      else
        L2_2 = A1_2.t
        if L2_2 then
          L2_2 = A1_2.t
          if L2_2 == "t" then
            L2_2 = nx
            L2_2 = L2_2.DelayedContentTexture
            L3_2 = A0_2
            L4_2 = 16
            L5_2 = 16
            L2_2 = L2_2(L3_2, L4_2, L5_2)
            L3_2 = L0_1
            L4_2 = L3_2
            L3_2 = L3_2.RegisterDelayedFile
            L5_2 = L2_2
            L6_2 = A1_2.h
            L7_2 = A1_2.s
            L3_2(L4_2, L5_2, L6_2, L7_2)
        end
        else
          L2_2 = log
          L2_2 = L2_2.error
          L3_2 = "[content]"
          L4_2 = "add delayed_downloads"
          L5_2 = A0_2
          L6_2 = A1_2.h
          L7_2 = A1_2.f
          L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
          L2_2 = error
          L3_2 = "invald remote files configuration"
          L2_2(L3_2)
          L2_2 = false
          return L2_2
        end
      end
    end
  else
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "[content]"
    L4_2 = "skip delayed version"
    L5_2 = A0_2
    L6_2 = A1_2.d
    L2_2(L3_2, L4_2, L5_2, L6_2)
    L2_2 = false
    return L2_2
  end
  L2_2 = true
  return L2_2
end

L1_1.register_delayed = L2_1
L1_1 = application
L1_1 = L1_1.content
L2_1 = application
L2_1 = L2_1.idle_download_all_files
L1_1.DownloadAllDelayed = L2_1
L1_1 = pcall
L2_1 = dofile
L3_1 = "loader/main.lua"
L1_1 = L1_1(L2_1, L3_1)
if not L1_1 then
  L1_1 = application
  L1_1 = L1_1.app
  L2_1 = L1_1
  L1_1 = L1_1.RemoveCached
  L3_1 = "loader.nxp"
  L1_1(L2_1, L3_1)
  L1_1 = application
  L1_1 = L1_1.app
  L2_1 = L1_1
  L1_1 = L1_1.RemoveCached
  L3_1 = "content.json"
  L1_1(L2_1, L3_1)
  L1_1 = application
  L1_1 = L1_1.profile
  L1_1.content_hash = nil
  L1_1 = application
  L1_1 = L1_1.app
  L2_1 = L1_1
  L1_1 = L1_1.Restart
  L1_1(L2_1)
end
