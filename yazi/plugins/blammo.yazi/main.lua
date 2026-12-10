--- @sync entry
return {
	entry = function()
		local collector = ''
		for _, file in pairs(cx.active.selected) do
			collector = collector .. tostring(file.url) .. '\n'
		end
		if #collector == 0 then
			collector = tostring(cx.active.current.hovered.url) .. '\n'
		end
		local file = io.open('/tmp/mine/blammo', 'w')
		if file then
			file:write(collector)
			file:close()
		end
	end,
}
