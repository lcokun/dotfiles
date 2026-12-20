-- rumah parents: laptop left, ViewSonic VA240A right
-- hl.monitor({ output = "eDP-1", mode = "2560x1600@240", position = "0x0", scale = 1.33 })
-- hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@120", position = "1924x0", scale = 1 })

-- rumah parents, desk: ViewSonic VA240A left (portrait, bottom bezel on the left), Samsung G5 main, laptop lid closed
hl.monitor({ output = "desc:ViewSonic Corporation VA240A Series XZ0244501869", mode = "1920x1080@120", position = "0x0", scale = 1, transform = 1 })
hl.monitor({ output = "desc:Samsung Electric Company Odyssey G50F HNAL600328", mode = "2560x1440@144", position = "1080x384", scale = 1.25 })

-- Laptop panel is on only while no external monitor is connected
-- Positioned right of the G5 so it never overlaps while monitors are being plugged in or out
local EXTERNAL_STATUS_CMD = "cat /sys/class/drm/card*-DP-*/status /sys/class/drm/card*-HDMI-*/status 2>/dev/null"

local function external_connected()
  local pipe = io.popen(EXTERNAL_STATUS_CMD)
  if not pipe then return false end
  local statuses = pipe:read("*a") or ""
  pipe:close()
  return ("\n" .. statuses):find("\nconnected") ~= nil
end

-- Changing outputs while Hyprland is still removing the last monitor disconnects every Wayland app
local HOTPLUG_SETTLE_MS = 1500

local panel_disabled

local function update_laptop_panel()
  local should_disable = external_connected()
  if should_disable == panel_disabled then return end
  panel_disabled = should_disable
  hl.monitor({ output = "eDP-1", mode = "2560x1600@240", position = "3128x0", scale = 1.33, disabled = should_disable })
end

update_laptop_panel()
local function update_after_hotplug()
  hl.timer(update_laptop_panel, { timeout = HOTPLUG_SETTLE_MS, type = "oneshot" })
end

hl.on("monitor.added", update_after_hotplug)
hl.on("monitor.removed", update_after_hotplug)

-- rumah sewa: laptop left, Samsung Odyssey G5 G50F right
-- hl.monitor({ output = "eDP-1", mode = "2560x1600@240", position = "0x0", scale = 1.33 })
-- hl.monitor({ output = "HDMI-A-1", mode = "2560x1440@144", position = "1920x0", scale = 1.25 })

-- TEMP (cables swapped): laptop left, Samsung (HDMI, 144Hz cap) mid, ViewSonic (DP) right
-- hl.monitor({ output = "eDP-1", mode = "2560x1600@240", position = "0x0", scale = 1.33 })
-- hl.monitor({ output = "HDMI-A-1", mode = "2560x1440@144", position = "1920x0", scale = 1 })
-- hl.monitor({ output = "DP-1", mode = "1920x1080@120", position = "4480x0", scale = 1 })

-- TEMP (original cabling): Samsung on DP, ViewSonic on HDMI
-- hl.monitor({ output = "DP-1", mode = "2560x1440@164.98", position = "1920x0", scale = 1 })
-- hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@120", position = "4480x0", scale = 1 })

-- DEPRECATED --
-- aidan
-- hl.monitor({ output = "DP-1",     mode = "1920x1080@74.97", position = "0x0",    scale = 1 })
