local function parseAddress(address: string): (string?, string?, ("http" | "https")?)
	-- (.-) leaves trailing whitespace outside the capture. (.*) would keep it.
	local scheme, rest = string.match(address, "^%s*(%a+)://(.-)%s*$")
	if scheme == nil or rest == nil then
		local withoutSlash = string.gsub(address, "/+$", "")
		if withoutSlash ~= address then
			return withoutSlash, nil, nil
		end
		return nil, nil, nil
	end

	-- Match the literals so the scheme type is "http" | "https", not string.
	local lowered = string.lower(scheme)
	local parsedScheme = if lowered == "https" then "https" elseif lowered == "http" then "http" else nil
	if parsedScheme == nil then
		-- Other schemes, such as ftp://, are stored exactly as typed.
		return nil, nil, nil
	end

	-- The host ends at a path, query, fragment, or port, so those need no extra trim.
	local host, explicitPort = string.match(rest, "^([^:/?#]+):?(%d*)")
	if host == nil then
		return nil, nil, nil
	end

	-- An omitted port must not fall through to Rojo's default of 34872.
	local port = if explicitPort ~= nil and explicitPort ~= ""
		then explicitPort
		else if parsedScheme == "https" then "443" else "80"

	-- DNS hostnames are case-insensitive.
	return string.lower(host), port, parsedScheme
end

return parseAddress
