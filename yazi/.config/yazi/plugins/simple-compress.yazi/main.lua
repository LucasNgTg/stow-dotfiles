local function error(s, ...)
	ya.notify({ title = "fuse-archive", content = string.format(s, ...), timeout = 3, level = "error" })
end

local get_hovered = ya.sync(function()
	local hovered = cx.active.current.hovered
	if hovered then
		return {
			is_dir = hovered.cha.is_dir,
			url = tostring(hovered.url),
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

		local file = file_name .. ".zip"

		local ret_code = run_command("zip", { "-r", "../" .. file, "." }, tostring(hovered.url))
		if ret_code ~= 0 then
			error("Cannot create archive %s", file)
		end
	end
end

return { entry = entry }
