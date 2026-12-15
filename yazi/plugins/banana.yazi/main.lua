local function fail(message)
	ya.notify { title = 'banana.rs', content = message, timeout = 5, level = 'error' }
end

return {
	entry = function()
		local output, err = Command('banana.rs')
			:stdout(Command.PIPED)
			:stderr(Command.PIPED)
			:output()

		if not output then
			return fail(tostring(err))
		end

		if not output.status.success then
			local message = (output.stderr:gsub('%s+$', ''))
			if message == '' then
				message = 'exitcode ' .. tostring(output.status.code)
			end
			return fail(message)
		end

		local dir = (output.stdout:gsub('%s+$', ''))
		if dir == '' then
			return fail('no banana matches')
		end

		ya.emit('cd', { Url(dir), raw = true })
	end,
}
