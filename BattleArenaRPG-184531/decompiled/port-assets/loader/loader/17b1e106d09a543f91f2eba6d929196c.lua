local L0_1, L1_1
L0_1 = {}

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = application
  L3_2.sounds_ext = "ogg"
  L3_2 = nx
  L3_2 = L3_2.SoundDecodeContentTask
  if not L3_2 then
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "build dnt support sounds decoding"
    L3_2(L4_2)
    L3_2 = true
    return L3_2
  end
  L3_2 = json
  L3_2 = L3_2.load
  L4_2 = "decode_sounds.json"
  L5_2 = application
  L5_2 = L5_2.resources
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "failed loading decode_sounds.json"
    L4_2(L5_2)
    L4_2 = false
    return L4_2
  end
  L4_2 = application
  L4_2 = L4_2.content
  L6_2 = L4_2
  L5_2 = L4_2.ResetProgress
  L5_2(L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.SetDownloadThreads
  L7_2 = 2
  L5_2(L6_2, L7_2)
  L5_2 = pairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L4_2
    L10_2 = L4_2.RegisterRemoteFile
    L12_2 = L8_2
    L13_2 = L9_2.h
    L14_2 = L9_2.s
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    if L10_2 then
      L10_2 = string
      L10_2 = L10_2.gsub
      L11_2 = L9_2.n
      L12_2 = "%.ogg$"
      L13_2 = ".wav"
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L11_2 = nx
      L11_2 = L11_2.SoundDecodeContentTask
      L11_2 = L11_2.AddTask
      L12_2 = application
      L12_2 = L12_2.resources
      L13_2 = L9_2.n
      L14_2 = L10_2
      L11_2(L12_2, L13_2, L14_2)
    end
  end
  while true do
    L6_2 = L4_2
    L5_2 = L4_2.Complete
    L5_2 = L5_2(L6_2)
    if L5_2 then
      break
    end
    L6_2 = A1_2
    L5_2 = A1_2.update_decode_progress
    L8_2 = L4_2
    L7_2 = L4_2.GetDownloadedSize
    L7_2 = L7_2(L8_2)
    L9_2 = L4_2
    L8_2 = L4_2.GetTotalDownloadSize
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L8_2(L9_2)
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L6_2 = A0_2
    L5_2 = A0_2.do_idle
    L5_2(L6_2)
  end
  L5_2 = application
  L5_2 = L5_2.stat
  L6_2 = L5_2
  L5_2 = L5_2.send_event
  L7_2 = "app_start"
  L8_2 = {}
  L9_2 = A2_2 or L9_2
  if not A2_2 then
    L9_2 = "first"
  end
  L8_2.k1 = L9_2
  L9_2 = application
  L9_2 = L9_2.get_start_time
  L9_2 = L9_2()
  L8_2.count = L9_2
  L8_2.k2 = "decode_sounds"
  L10_2 = L4_2
  L9_2 = L4_2.GetDownloadedSize
  L9_2 = L9_2(L10_2)
  L8_2.value = L9_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = application
  L5_2.sounds_ext = "wav"
  L5_2 = true
  return L5_2
end

L0_1.decode_sounds = L1_1
return L0_1
