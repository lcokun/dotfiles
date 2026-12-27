--- @sync entry
-- Enter the hovered folder, or open the hovered file.
return {
	entry = function()
		local hovered = cx.active.current.hovered
		if hovered then
			ya.emit(hovered.cha.is_dir and "enter" or "open", {})
		end
	end,
}
