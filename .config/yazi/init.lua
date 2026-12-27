-- Double-click opens files and enters folders. A single click only selects.
local DOUBLE_CLICK_SECONDS = 0.4
local last_click = { url = "", time = 0 }

function Entity:click(event, up)
	if up or event.is_middle then
		return
	end

	local url, now = tostring(self._file.url), ya.time()
	local is_double = url == last_click.url and now - last_click.time < DOUBLE_CLICK_SECONDS
	last_click = { url = url, time = now }

	ya.emit("reveal", { self._file.url })
	if event.is_right or is_double then
		ya.emit(self._file.cha.is_dir and "enter" or "open", {})
	end
end
