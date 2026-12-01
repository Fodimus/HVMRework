local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = application
L0_1 = L0_1.app
L0_1.RemoteFilesEnabled = true
L0_1 = application
L0_1.configs_loading_progress = true
L0_1 = {}
precached_content = L0_1
L0_1 = application
L0_1 = L0_1.profile
L0_1 = L0_1.content_hash
L1_1 = application
L1_1 = L1_1.profile
L1_1 = L1_1.host_version
L2_1 = not L1_1
if L2_1 then
  L3_1 = log
  L3_1 = L3_1.info
  L4_1 = "[load]"
  L5_1 = "found app upgrade, dnt load cached loader"
  L6_1 = application
  L6_1 = L6_1.profile
  L6_1 = L6_1.host_version
  L7_1 = application
  L7_1 = L7_1.app
  L8_1 = L7_1
  L7_1 = L7_1.GetVersion
  L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1 = L7_1(L8_1)
  L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1)
  L3_1 = application
  L3_1 = L3_1.profile
  L4_1 = application
  L4_1 = L4_1.app
  L5_1 = L4_1
  L4_1 = L4_1.GetVersion
  L4_1 = L4_1(L5_1)
  L3_1.host_version = L4_1
  L0_1 = nil
  L3_1 = application
  L3_1 = L3_1.profile
  L3_1.content_hash = nil
  L3_1 = application
  L3_1 = L3_1.app
  L4_1 = L3_1
  L3_1 = L3_1.RemoveCached
  L5_1 = "loader.nxp"
  L3_1(L4_1, L5_1)
  L3_1 = application
  L3_1 = L3_1.app
  L4_1 = L3_1
  L3_1 = L3_1.RemoveCached
  L5_1 = "content.json"
  L3_1(L4_1, L5_1)
elseif L0_1 then
  L3_1 = log
  L3_1 = L3_1.info
  L4_1 = "[remote]"
  L5_1 = "found content_hash: "
  L6_1 = L0_1
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = application
  L3_1 = L3_1.remote
  L4_1 = L3_1
  L3_1 = L3_1.RegisterRemoteFile
  L5_1 = "content.json"
  L6_1 = L0_1
  L3_1(L4_1, L5_1, L6_1)
else
  L3_1 = log
  L3_1 = L3_1.info
  L4_1 = "[remote]"
  L5_1 = "not found content_hash"
  L3_1(L4_1, L5_1)
  L3_1 = application
  L3_1 = L3_1.app
  L4_1 = L3_1
  L3_1 = L3_1.RemoveCached
  L5_1 = "loader.nxp"
  L3_1(L4_1, L5_1)
end
L3_1 = application
L3_1 = L3_1.app
L3_1.ContentFilesEnabled = true
L3_1 = nil
if L0_1 then
  L4_1 = log
  L4_1 = L4_1.info
  L5_1 = "load content.json"
  L4_1(L5_1)
  L4_1 = json
  L4_1 = L4_1.load
  L5_1 = "content.json"
  L6_1 = application
  L6_1 = L6_1.resources
  L4_1 = L4_1(L5_1, L6_1)
  L3_1 = L4_1
end
if L3_1 then
  L4_1 = application
  L4_1 = L4_1.content
  L5_1 = log
  L5_1 = L5_1.info
  L6_1 = "[load]"
  L7_1 = "precache loader"
  L5_1(L6_1, L7_1)
  L5_1 = false
  L6_1 = {}
  L7_1 = "loader_resources"
  L8_1 = "packs"
  L6_1[1] = L7_1
  L6_1[2] = L8_1
  L7_1 = ipairs
  L8_1 = L6_1
  L7_1, L8_1, L9_1 = L7_1(L8_1)
  for L10_1, L11_1 in L7_1, L8_1, L9_1 do
    L12_1 = L3_1[L11_1]
    if L12_1 then
      L13_1 = pairs
      L14_1 = L12_1
      L13_1, L14_1, L15_1 = L13_1(L14_1)
      for L16_1, L17_1 in L13_1, L14_1, L15_1 do
        L19_1 = L4_1
        L18_1 = L4_1.RegisterRemoteFile
        L20_1 = L16_1
        L21_1 = L17_1.h
        L22_1 = L17_1.s
        L18_1 = L18_1(L19_1, L20_1, L21_1, L22_1)
        if L18_1 then
          L5_1 = true
          L18_1 = log
          L18_1 = L18_1.warning
          L19_1 = "[load]"
          L20_1 = "precache failed"
          L21_1 = L16_1
          L18_1(L19_1, L20_1, L21_1)
          break
        else
          L18_1 = log
          L18_1 = L18_1.info
          L19_1 = "[load]"
          L20_1 = "precache"
          L21_1 = L16_1
          L22_1 = L17_1.h
          L23_1 = L17_1.s
          L18_1(L19_1, L20_1, L21_1, L22_1, L23_1)
          L18_1 = precached_content
          L19_1 = L17_1.h
          L18_1[L16_1] = L19_1
        end
      end
    else
      L13_1 = log
      L13_1 = L13_1.warning
      L14_1 = "[load]"
      L15_1 = "not found group"
      L16_1 = L11_1
      L17_1 = "at remote content"
      L13_1(L14_1, L15_1, L16_1, L17_1)
    end
  end
  if L5_1 then
    L7_1 = log
    L7_1 = L7_1.info
    L8_1 = "[loader]"
    L9_1 = "clear cached loader"
    L7_1(L8_1, L9_1)
    L7_1 = application
    L7_1 = L7_1.app
    L8_1 = L7_1
    L7_1 = L7_1.RemoveCached
    L9_1 = "content.json"
    L7_1(L8_1, L9_1)
    L7_1 = application
    L7_1 = L7_1.app
    L8_1 = L7_1
    L7_1 = L7_1.RemoveCached
    L9_1 = "loader.nxp"
    L7_1(L8_1, L9_1)
    L7_1 = application
    L7_1 = L7_1.profile
    L7_1.content_hash = nil
  end
else
  L4_1 = application
  L4_1 = L4_1.app
  L5_1 = L4_1
  L4_1 = L4_1.RemoveCached
  L6_1 = "content.json"
  L4_1(L5_1, L6_1)
  L4_1 = application
  L4_1 = L4_1.app
  L5_1 = L4_1
  L4_1 = L4_1.RemoveCached
  L6_1 = "loader.nxp"
  L4_1(L5_1, L6_1)
  L4_1 = application
  L4_1 = L4_1.profile
  L4_1.content_hash = nil
  L4_1 = log
  L4_1 = L4_1.info
  L5_1 = "[load]"
  L6_1 = "content manifest not found"
  L4_1(L5_1, L6_1)
end
L4_1 = log
L4_1 = L4_1.info
L5_1 = "[load]"
L6_1 = "attach loader"
L4_1(L5_1, L6_1)
L4_1 = application
L4_1 = L4_1.app
L5_1 = L4_1
L4_1 = L4_1.AttachPack
L6_1 = "loader.nxp"
L4_1 = L4_1(L5_1, L6_1)
if not L4_1 then
  L4_1 = log
  L4_1 = L4_1.error
  L5_1 = "[load]"
  L6_1 = "failed attach loader"
  L4_1(L5_1, L6_1)
  L4_1 = application
  L4_1 = L4_1.app
  L5_1 = L4_1
  L4_1 = L4_1.RemoveCached
  L6_1 = "loader.nxp"
  L4_1(L5_1, L6_1)
  L4_1 = application
  L4_1 = L4_1.app
  L5_1 = L4_1
  L4_1 = L4_1.RemoveCached
  L6_1 = "content.json"
  L4_1(L5_1, L6_1)
  L4_1 = application
  L4_1 = L4_1.profile
  L4_1.content_hash = nil
  L4_1 = application
  L4_1 = L4_1.app
  L5_1 = L4_1
  L4_1 = L4_1.Restart
  L4_1(L5_1)
else
  L4_1 = pcall
  
  function L5_1()
    local L0_2, L1_2, L2_2
    L0_2 = application
    L1_2 = require
    L2_2 = "loader.statistics"
    L1_2 = L1_2(L2_2)
    L0_2.stat = L1_2
  end
  
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    L4_1 = application
    L4_1 = L4_1.app
    L5_1 = L4_1
    L4_1 = L4_1.RemoveCached
    L6_1 = "loader.nxp"
    L4_1(L5_1, L6_1)
    L4_1 = application
    L4_1 = L4_1.app
    L5_1 = L4_1
    L4_1 = L4_1.RemoveCached
    L6_1 = "content.json"
    L4_1(L5_1, L6_1)
    L4_1 = application
    L4_1 = L4_1.profile
    L4_1.content_hash = nil
    L4_1 = application
    L4_1 = L4_1.app
    L5_1 = L4_1
    L4_1 = L4_1.Restart
    L4_1(L5_1)
  end
end
