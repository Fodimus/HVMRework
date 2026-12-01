local L0_187963, L3_187966 = require, "utils.common"
L0_187963 = L0_187963(L3_187966)
L3_187966 = require
local L3_187966, L2_187965 = L3_187966("utils.animation"), "utils.animation"
L2_187965 = {}

function L2_187965.animate_scroll_item(A0_187967, A1_187968, A2_187969, A3_187970)
  if A0_187967._animate_scroll_thread then
    A0_187967.thread:RemoveThread(A0_187967._animate_scroll_thread)
  end
  A0_187967._animate_scroll_thread = Sandbox.LuaThread(function()
    local L0_187974
    L0_187974 = A2_187969
    L0_187974 = L0_187974 - 2
    if L0_187974 < 0 then
      L0_187974 = 0
    end
    local L1_187975, L2_187976 = A1_187968.getPageScroll, A1_187968, L0_187974
    L1_187975 = L1_187975(L2_187976, L0_187974)
    L2_187976 = 0.5
    local L3_187977 = A1_187968.getWidgetByIndex, A1_187968, A2_187969
    L3_187977 = L3_187977(A1_187968, A2_187969 - 1)
    local L4_187978 = math.abs, A1_187968.scroll
    L4_187978 = L4_187978(L1_187975 - A1_187968.scroll)
    local L5_187979 = math.abs, A1_187968.scroll
    local L5_187979, L6_187980 = L5_187979(L1_187975 - A1_187968.scroll), L1_187975 - A1_187968.scroll
    L5_187979 = L5_187979 / L2_187976
    L6_187980 = L5_187979
    ::lbl_28::
    if not L3_187977 or L4_187978 > A1_187968.itemSize * 0.5 then
      if L1_187975 < A1_187968.scroll then
      elseif L1_187975 > A1_187968.scroll then
      end
      if 0 <= (L1_187975 - A1_187968.scroll) * (L1_187975 - (A1_187968.scroll + coroutine.yield() * L6_187980)) then
        A1_187968.scroll = A1_187968.scroll + coroutine.yield() * L6_187980
      else
        A1_187968.scroll = L1_187975
      end
      L4_187978 = math.abs(L1_187975 - A1_187968.scroll)
      if L4_187978 < A1_187968.itemSize then
        L6_187980 = L5_187979 * L4_187978 / A1_187968.itemSize
      end
      local L11_187985 = coroutine.yield(), A1_187968.scroll + coroutine.yield() * L6_187980, A1_187968:getWidgetByIndex(A2_187969 - 1)
      L3_187977 = A1_187968:getWidgetByIndex(A2_187969 - 1)
      goto lbl_28
    end
    L11_187985 = A2_187969
    L11_187985 = L11_187985 - 1
    A1_187968.indexTop = L11_187985
    L11_187985 = L3_187977.findWidget
    L11_187985 = L11_187985(L3_187977, "cell")
    L3_187977 = L11_187985 or L3_187977
    L11_187985 = L3_187977.findSkinWidget
    L11_187985 = L11_187985(L3_187977, "highligt")
    if L11_187985 and A3_187970 then
      L11_187985.visible = true
    end
    local L8_187982 = Sandbox.ControllerScaleX, L3_187977.Transform
    L8_187982 = L8_187982(L3_187977.Transform)
    local L9_187983 = Sandbox.ControllerScaleY, L3_187977.Transform
    local L9_187983, L10_187984 = L9_187983(L3_187977.Transform), L3_187977.Transform
    L10_187984 = {
      L3_187977.width / 2,
      L3_187977.height / 2
    }
    L3_187977.Origin = L10_187984
    L10_187984 = L3_187977.width
    L10_187984 = L10_187984 + 10
    L10_187984 = L10_187984 / L3_187977.width
    local L12_187986 = (L3_187977.height + 10) / L3_187977.height, Sandbox.ControllerAlpha, L11_187985.Color
    local L13_187987 = Sandbox.ControllerAlpha(L11_187985.Color)
    local L20_187994 = {
      processor = A0_187967._animate_scroll_processor,
      {
        {
          {
            L8_187982,
            Begin = L3_187977.Transform.ScaleX,
            End = L10_187984
          },
          {
            L9_187983,
            Begin = L3_187977.Transform.ScaleY,
            End = L12_187986
          },
          {
            L13_187987,
            Begin = L11_187985.Color.Alpha,
            End = 1
          }
        },
        time = 0.2
      },
      {
        {
          {
            L8_187982,
            Begin = L10_187984,
            End = 1
          },
          {
            L9_187983,
            Begin = L12_187986,
            End = 1
          }
        },
        time = 0.3
      },
      {
        {
          L13_187987,
          Begin = 1,
          End = 0
        },
        time = 0.5
      }
    }
    A0_187967._animate_scroll_processor = L1_187964.build_sequency(L20_187994)
    L3_187977.Thread:AddThread(A0_187967._animate_scroll_processor)
    A0_187967._animate_scroll_processor:Start()
    local L15_187989 = A0_187967._animate_scroll_processor.Start
  end)
  local L4_187971, L5_187972 = A0_187967.thread.AddThread, A0_187967.thread, A0_187967._animate_scroll_thread
  L4_187971(L5_187972, A0_187967._animate_scroll_thread)
  local L6_187973 = A0_187967._animate_scroll_thread
end

function L2_187965.animate_scroll_item_no_hilight(A0_187995, A1_187996, A2_187997)
  if A0_187995._animate_scroll_thread then
    A0_187995.thread:RemoveThread(A0_187995._animate_scroll_thread)
  end
  A0_187995._animate_scroll_thread = Sandbox.LuaThread(function()
    local L0_188001
    L0_188001 = A2_187997
    L0_188001 = L0_188001 - 2
    if L0_188001 < 0 then
      L0_188001 = 0
    end
    local L1_188002, L2_188003 = A1_187996.getPageScroll, A1_187996, L0_188001
    L1_188002 = L1_188002(L2_188003, L0_188001)
    L2_188003 = 0.5
    local L3_188004 = A1_187996.getWidgetByIndex, A1_187996, A2_187997
    L3_188004 = L3_188004(A1_187996, A2_187997 - 1)
    local L4_188005 = math.abs, A1_187996.scroll
    L4_188005 = L4_188005(L1_188002 - A1_187996.scroll)
    local L5_188006 = math.abs, A1_187996.scroll
    local L5_188006, L6_188007 = L5_188006(L1_188002 - A1_187996.scroll), L1_188002 - A1_187996.scroll
    L5_188006 = L5_188006 / L2_188003
    L6_188007 = L5_188006
    ::lbl_28::
    if not L3_188004 or L4_188005 > A1_187996.itemSize * 0.5 then
      if L1_188002 < A1_187996.scroll then
      elseif L1_188002 > A1_187996.scroll then
      end
      if 0 <= (L1_188002 - A1_187996.scroll) * (L1_188002 - (A1_187996.scroll + coroutine.yield() * L6_188007)) then
        A1_187996.scroll = A1_187996.scroll + coroutine.yield() * L6_188007
      else
        A1_187996.scroll = L1_188002
      end
      L4_188005 = math.abs(L1_188002 - A1_187996.scroll)
      if L4_188005 < A1_187996.itemSize then
        L6_188007 = L5_188006 * L4_188005 / A1_187996.itemSize
      end
      local L10_188011 = coroutine.yield(), A1_187996.scroll + coroutine.yield() * L6_188007, A1_187996.getWidgetByIndex, A1_187996, A2_187997
      local L11_188012 = A1_187996.scroll + coroutine.yield() * L6_188007, A1_187996:getWidgetByIndex(A2_187997 - 1)
      L3_188004 = A1_187996:getWidgetByIndex(A2_187997 - 1)
      goto lbl_28
    end
    L10_188011 = A2_187997
    L10_188011 = L10_188011 - 1
    A1_187996.indexTop = L10_188011
    L11_188012 = L3_188004
    L10_188011 = L3_188004.findWidget
    L10_188011 = L10_188011(L11_188012, "cell")
    L3_188004 = L10_188011 or L3_188004
    L10_188011 = Sandbox
    L10_188011 = L10_188011.ControllerScaleX
    L11_188012 = L3_188004.Transform
    L10_188011 = L10_188011(L11_188012)
    L11_188012 = Sandbox
    L11_188012 = L11_188012.ControllerScaleY
    local L11_188012, L9_188010 = L11_188012(L3_188004.Transform), L3_188004.Transform
    L9_188010 = {
      L3_188004.width / 2,
      L3_188004.height / 2
    }
    L3_188004.Origin = L9_188010
    L9_188010 = L3_188004.width
    L9_188010 = L9_188010 + 10
    L9_188010 = L9_188010 / L3_188004.width
    local L14_188015 = (L3_188004.height + 10) / L3_188004.height, {
      processor = A0_187995._animate_scroll_processor,
      L17_188018,
      {
        {
          {
            L10_188011,
            Begin = L9_188010,
            End = 1
          },
          {
            L11_188012,
            Begin = L14_188015,
            End = 1
          }
        },
        time = 0.3
      }
    }, {
      {
        {
          L10_188011,
          Begin = L3_188004.Transform.ScaleX,
          End = L9_188010
        },
        {
          L11_188012,
          Begin = L3_188004.Transform.ScaleY,
          End = (L3_188004.height + 10) / L3_188004.height
        }
      },
      time = 0.2
    }, {
      {
        {
          L10_188011,
          Begin = L9_188010,
          End = 1
        },
        {
          L11_188012,
          Begin = L14_188015,
          End = 1
        }
      },
      time = 0.3
    }, {
      {
        L10_188011,
        Begin = L9_188010,
        End = 1
      },
      {
        L11_188012,
        Begin = L14_188015,
        End = 1
      }
    }, {
      L10_188011,
      Begin = L9_188010,
      End = 1
    }
    local L15_188016 = {
      processor = A0_187995._animate_scroll_processor,
      L17_188018,
      {
        {
          {
            L10_188011,
            Begin = L9_188010,
            End = 1
          },
          {
            L11_188012,
            Begin = L14_188015,
            End = 1
          }
        },
        time = 0.3
      }
    }
    local L17_188018 = {
      {
        {
          L10_188011,
          Begin = L3_188004.Transform.ScaleX,
          End = L9_188010
        },
        {
          L11_188012,
          Begin = L3_188004.Transform.ScaleY,
          End = (L3_188004.height + 10) / L3_188004.height
        }
      },
      time = 0.2
    }
    L17_188018 = L1_187964.build_sequency
    L17_188018 = L17_188018(L15_188016)
    A0_187995._animate_scroll_processor = L17_188018
    L17_188018 = L3_188004.Thread
    L17_188018 = L17_188018.AddThread
    L17_188018(L17_188018, A0_187995._animate_scroll_processor)
    L17_188018 = A0_187995._animate_scroll_processor
    L17_188018 = L17_188018.Start
    L17_188018(L17_188018)
  end)
  local L3_187998, L4_187999 = A0_187995.thread.AddThread, A0_187995.thread, A0_187995._animate_scroll_thread
  L3_187998(L4_187999, A0_187995._animate_scroll_thread)
  local L5_188000 = A0_187995._animate_scroll_thread
end

return L2_187965
