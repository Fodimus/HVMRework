base("extra_reward_def")
field({
  name = "num",
  type = "integer",
  iskey = true
})
field({
  name = "progress_target",
  type = "number"
})
field({
  name = "need_donate",
  type = "number",
  optional = true
})
field({
  name = "before_art",
  type = "number",
  optional = true
})
