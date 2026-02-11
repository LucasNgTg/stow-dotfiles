local function error(s, ...)
	ya.notify({ title = "fuse-archive", content = string.format(s, ...), timeout = 3, level = "error" })
end

local get_hovered = ya.sync(function()
	local hovered = cx.active.current.hovered
	if hovered then
		return {
			is_dir = hovered.cha.is_dir,
			url = tostring(hovered.url),
			name = tostring(hovered.name),
		}
	end
	return nil
end)

local function run_command(cmd, args, cwd)
	local child, cmd_err =
		Command(cmd):arg(args):cwd(cwd):stdin(Command.INHERIT):stdout(Command.PIPED):stderr(Command.PIPED):spawn()

	if not child then
		error("Spawn `simple-compress` failed with error code %s", cmd_err)
		return cmd_err
	end

	local output, out_err = child:wait_with_output()
	if not output then
		error("Cannot read `simple-compress` output, error code %s", out_err)
		return out_err
	elseif not output.status.success then
		error("`simple-compress` exited with error code %s", output.status.code)
		return output.status.code
	else
		return 0
	end
end

local set_state = ya.sync(function(state, entry, key, value)
	if state[entry] then
		state[entry][key] = value
	else
		state[entry] = {}
		state[entry][key] = value
	end
end)

local get_state = ya.sync(function(state, entry, key)
	if state[entry] then
		return state[entry][key]
	else
		return nil
	end
end)

local function setup(_, opts)
	if opts and opts.exclude then
		set_state("global", "exclude", opts.exclude)
	end
end

local function entry()
	local hovered = get_hovered()

	if hovered and hovered.is_dir then
		local file_name, event = ya.input({
			title = "Create archive:",
			position = { "top-center", y = 3, w = 40 },
		})

		if event ~= 1 then
			return
		end

		if file_name == "" then
			file_name = hovered.name
		end

		file_name = file_name .. ".zip"

		local cmd_args = { "-r", "../" .. file_name, "." }
		local exclude = get_state("global", "exclude")
		local exclude_file = hovered.url .. "/" .. ".exclude.lst"

		local exclude_exists = io.open(exclude_file)

		if exclude or exclude_exists then
			table.insert(cmd_args, "-x")
		end

		if exclude then
			for _, v in ipairs(exclude) do
				table.insert(cmd_args, v)
			end
		end

		if exclude_exists then
			io.close(exclude_exists)

      table.insert(cmd_args, "@" .. exclude_file)
		end

		local ret_code = run_command("zip", cmd_args, tostring(hovered.url))
		if ret_code ~= 0 then
			error("Cannot create archive %s", file_name)
		end
	end
end

return { setup = setup, entry = entry }
