local L0_185937 = require, "utils.common"
local L0_185937, L1_185938 = L0_185937("utils.common"), "utils.common"
L1_185938 = require
local L1_185938, L2_185939 = L1_185938("tutorial.base_stage"), "tutorial.base_stage"
L2_185939 = require
L2_185939 = L2_185939("ui.tutorial_fader")
local L3_185940 = L0_185937.class, L1_185938
local L3_185940, L4_185941 = L3_185940(L1_185938), L1_185938

function L4_185941(A0_185942, A1_185943)
  L3_185940.baseclass._init(A0_185942)
  local L3_185944 = L3_185940.baseclass._init
  A0_185942._params = A1_185943
  L3_185944 = A0_185942._params
  L3_185944 = L3_185944.scene
  if L3_185944 then
    L3_185944 = A0_185942._params
    L3_185944 = L3_185944.scene
    A0_185942._scene = L3_185944
  end
end

L3_185940._init = L4_185941

function L4_185941(A0_185945, A1_185946)
  local L3_185947 = L3_185940.baseclass.check_start, A0_185945, A1_185946
  do return L3_185947(A0_185945, A1_185946) end
  local L4_185948 = A0_185945
end

L3_185940.check_start = L4_185941

function L4_185941(A0_185949)
  local L8_185957 = L3_185940.baseclass.start
  L8_185957(A0_185949)
  L8_185957 = require
  local L8_185957, L2_185951 = L8_185957(A0_185949._params.window), A0_185949._params.window
  L2_185951 = A0_185949._params
  L2_185951 = L2_185951.params
  if type(L2_185951) == "function" then
    local L3_185952 = L2_185951()
    L2_185951 = L3_185952
  end
  L3_185952 = L8_185957
  L3_185952 = L3_185952(table.unpack(L2_185951))
  L3_185952:show()
  local L4_185953 = L2_185939, {
    thread = A0_185949.thread
  }
  L4_185953 = L4_185953({
    thread = A0_185949.thread
  })
  L4_185953:show()
  L4_185953:force_hide_pointer()
  L4_185953:hide_hole()
  local L5_185954 = L4_185953.hide_hole
  L5_185954 = type
  L5_185954 = L5_185954(L3_185952.window_animation_completed)
  L5_185954 = L5_185954 ~= "nil"
  L3_185952._block_close = true
  local L6_185955, L7_185956 = A0_185949.thread.AddThread, A0_185949.thread, function()
    L3_185952:wait_show_animation()
    if not A0_185949._params.show_fader then
      L4_185953:hide()
    end
    if A0_185949._params.highlight then
      if L5_185954 then
        while not L3_185952.window_animation_completed do
          coroutine.yield()
        end
      end
      if A0_185949._params.show_fader then
        L4_185953:show(L3_185952.root, A0_185949._params.highlight)
      else
        local L3_185961 = L4_185953.show_pointer, L4_185953, L3_185952.root.findWidget, L3_185952.root, A0_185949._params
        local L4_185962 = L4_185953, L3_185952.root:findWidget(A0_185949._params.highlight)
        L3_185961(L4_185962, L3_185952.root:findWidget(A0_185949._params.highlight).absoluteRect)
        repeat
          do break end -- pseudo-goto
          L3_185961 = L4_185953
          L4_185962 = L3_185961
          L3_185961 = L3_185961.hide
          L3_185961(L4_185962)
        until true
      end
    end
    L3_185952._block_close = false
    L3_185961 = L3_185952
    L4_185962 = L3_185961
    L3_185961 = L3_185961.wait_close
    L3_185961(L4_185962)
    L3_185961 = L4_185953
    L4_185962 = L3_185961
    L3_185961 = L3_185961.hide
    L3_185961(L4_185962)
    L3_185961 = A0_185949._params
    L3_185961 = L3_185961.on_end
    if L3_185961 then
      L3_185961 = A0_185949._params
      L3_185961 = L3_185961.on_end
      L3_185961()
    end
    L3_185961 = L4_185953
    L4_185962 = L3_185961
    L3_185961 = L3_185961.close
    L3_185961(L4_185962)
    L3_185961 = A0_185949
    L4_185962 = L3_185961
    L3_185961 = L3_185961.complete
    L3_185961(L4_185962)
  end
  L6_185955(L7_185956, function()
    L3_185952:wait_show_animation()
    if not A0_185949._params.show_fader then
      L4_185953:hide()
    end
    if A0_185949._params.highlight then
      if L5_185954 then
        while not L3_185952.window_animation_completed do
          coroutine.yield()
        end
      end
      if A0_185949._params.show_fader then
        L4_185953:show(L3_185952.root, A0_185949._params.highlight)
      else
        local L3_185961 = L4_185953.show_pointer, L4_185953, L3_185952.root.findWidget, L3_185952.root, A0_185949._params
        local L4_185962 = L4_185953, L3_185952.root:findWidget(A0_185949._params.highlight)
        L3_185961(L4_185962, L3_185952.root:findWidget(A0_185949._params.highlight).absoluteRect)
        repeat
          do break end -- pseudo-goto
          L3_185961 = L4_185953
          L4_185962 = L3_185961
          L3_185961 = L3_185961.hide
          L3_185961(L4_185962)
        until true
      end
    end
    L3_185952._block_close = false
    L3_185961 = L3_185952
    L4_185962 = L3_185961
    L3_185961 = L3_185961.wait_close
    L3_185961(L4_185962)
    L3_185961 = L4_185953
    L4_185962 = L3_185961
    L3_185961 = L3_185961.hide
    L3_185961(L4_185962)
    L3_185961 = A0_185949._params
    L3_185961 = L3_185961.on_end
    if L3_185961 then
      L3_185961 = A0_185949._params
      L3_185961 = L3_185961.on_end
      L3_185961()
    end
    L3_185961 = L4_185953
    L4_185962 = L3_185961
    L3_185961 = L3_185961.close
    L3_185961(L4_185962)
    L3_185961 = A0_185949
    L4_185962 = L3_185961
    L3_185961 = L3_185961.complete
    L3_185961(L4_185962)
  end)
end

L3_185940.start = L4_185941
return L3_185940
