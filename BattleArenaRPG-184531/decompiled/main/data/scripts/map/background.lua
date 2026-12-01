if nx and nx.background then
else
end
return {
  ["create"] = function(_ARG_0_)
    do
      return nx.background()
    end
  end,
  ["load"] = function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      if string.find(_ARG_2_, "%....$") then
        _ARG_2_ = string.sub(_ARG_2_, 1, string.find(_ARG_2_, "%....$") - 1)
      end
      return _ARG_1_:load(_ARG_2_ .. ".bgp", application.resources)
    end
  end,
  ["create"] = function(_ARG_0_)
    do
      return Sandbox.Background()
    end
  end,
  ["load"] = function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      return _ARG_1_:Load(_ARG_2_, application.resources)
    end
  end
}
