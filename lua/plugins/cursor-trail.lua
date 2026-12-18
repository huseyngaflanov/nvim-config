-- Animated trail behind the cursor (sphamba/smear-cursor.nvim).
--
-- Pick a look by changing `default` below, or try one live with
-- `:CursorTrail <preset>` (Tab completes names). `:CursorTrail` alone cycles to
-- the next one. `:SmearCursorToggle` turns the effect on and off.
local default = "comet"

-- Ghostty and Kitty draw the block characters themselves, which gives smoother
-- trails and no dark shadow on the transparent background. Set to false if the
-- trail shows boxes or gaps in your terminal font.
local legacy_symbols = true

-- Each preset lists only what differs from the plugin's defaults.
-- Dynamics: stiffness (head speed) and trailing_stiffness (tail speed) are
-- 0-1, higher is snappier; damping 0-1, lower is bouncier; max_length caps how
-- long the tail gets; gradient_exponent 0 = solid tail, 1 = fades out.
local presets = {
  -- Snappy streak that fades out. A good all-rounder.
  comet = {
    stiffness = 0.8,
    trailing_stiffness = 0.5,
    stiffness_insert_mode = 0.7,
    trailing_stiffness_insert_mode = 0.7,
    damping = 0.95,
    damping_insert_mode = 0.95,
    distance_stop_animating = 0.5,
  },
  -- Short, quick tail you barely notice until you jump far.
  subtle = {
    stiffness = 0.9,
    trailing_stiffness = 0.7,
    max_length = 8,
    distance_stop_animating = 0.5,
  },
  -- Long, lazy smear that lingers.
  long = {
    stiffness = 0.5,
    trailing_stiffness = 0.3,
    trailing_exponent = 5,
    max_length = 40,
  },
  -- Overshoots the target and springs back.
  bouncy = {
    stiffness = 0.7,
    trailing_stiffness = 0.5,
    damping = 0.6,
    damping_insert_mode = 0.7,
  },
  -- Glowing sparks that float off the cursor.
  sparkle = {
    stiffness = 0.8,
    trailing_stiffness = 0.5,
    damping = 0.95,
    distance_stop_animating = 0.5,
    particles_enabled = true,
    never_draw_over_target = true,
    hide_target_hack = true,
    particles_per_second = 150,
    particle_max_lifetime = 450,
    particle_gravity = -20,
  },
  -- Burning cursor. Comes with the plugin's own warning label.
  fire = {
    cursor_color = "#ff4000",
    particles_enabled = true,
    stiffness = 0.5,
    trailing_stiffness = 0.2,
    trailing_exponent = 5,
    damping = 0.6,
    gradient_exponent = 0,
    gamma = 1,
    never_draw_over_target = true,
    hide_target_hack = true,
    particle_spread = 1,
    particles_per_second = 500,
    particles_per_length = 50,
    particle_max_lifetime = 800,
    particle_max_initial_velocity = 20,
    particle_velocity_from_cursor = 0.5,
    particle_damping = 0.15,
    particle_gravity = -50,
    min_distance_emit_particles = 0,
  },
  -- A block that glides to its target, with no trail.
  glide = {
    stiffness = 0.5,
    trailing_stiffness = 0.5,
    matrix_pixel_threshold = 0.5,
  },
}

local order = vim.tbl_keys(presets)
table.sort(order)

return {
  "sphamba/smear-cursor.nvim",
  event = "VeryLazy",
  -- Opts that apply to every preset.
  opts = {
    legacy_computing_symbols_support = legacy_symbols,
    -- Smear the cursor in insert mode too, and when jumping between windows.
    smear_insert_mode = true,
    smear_between_buffers = true,
  },
  config = function(_, opts)
    local smear = require("smear_cursor")
    smear.setup(opts)

    -- Remember the plugin's defaults for every key a preset touches, so that
    -- switching presets does not leave settings from the previous one behind.
    local keys, defaults = {}, {}
    for _, preset in pairs(presets) do
      for key in pairs(preset) do
        if not vim.list_contains(keys, key) then
          keys[#keys + 1] = key
          defaults[key] = smear[key] -- may be nil (e.g. cursor_color: use the theme's)
        end
      end
    end

    local current
    local function apply(name)
      local preset = presets[name]
      if not preset then
        vim.notify("Unknown cursor trail '" .. name .. "'. Options: " .. table.concat(order, ", "), vim.log.levels.WARN)
        return
      end
      for _, key in ipairs(keys) do
        local value = preset[key]
        if value == nil then
          value = defaults[key]
        end
        smear[key] = value
      end
      smear.enabled = true
      current = name
    end

    apply(default)

    vim.api.nvim_create_user_command("CursorTrail", function(cmd)
      local name = cmd.args
      if name == "" then
        local i = vim.fn.index(order, current) + 1
        name = order[i % #order + 1]
      end
      apply(name)
      if current == name then
        vim.notify("Cursor trail: " .. name)
      end
    end, {
      nargs = "?",
      desc = "Switch the cursor trail preset (no argument: next one)",
      complete = function()
        return order
      end,
    })
  end,
}
