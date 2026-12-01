if not ({
  ["host"] = function()
    return application.app:GetVersion()
  end,
  ["build"] = function()
    return application.app:GetBuild()
  end,
  ["static"] = function()
    return application.profile.content_version or -1
  end,
  ["is_alpha"] = function()
    return application.app:IsAlphaBuild()
  end,
  ["is_prod"] = function()
    return application.app:IsProdBuild()
  end
}).is_prod() then
else
end
return {
  ["host"] = function()
    return application.app:GetVersion()
  end,
  ["build"] = function()
    return application.app:GetBuild()
  end,
  ["static"] = function()
    return application.profile.content_version or -1
  end,
  ["is_alpha"] = function()
    return application.app:IsAlphaBuild()
  end,
  ["is_prod"] = function()
    return application.app:IsProdBuild()
  end
}
