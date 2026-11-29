-- Splits a pasted address into the hostname, port, and "http" or "https".
-- The scheme is returned on its own so the text box can show a bare host
-- without the connection being downgraded to HTTP.
-- Returns nil when the text should be stored unchanged.
local function parseAddress(text: string): (string?, string?, string?)
	local scheme, rest = string.match(text, "^%s*(%a+)://(.*)%s*$")
	if scheme == nil then
		local withoutSlash = string.gsub(text, "/+$", "")
		if withoutSlash ~= text then
			return withoutSlash, nil, nil
		end
		return nil, nil, nil
	end

	scheme = string.lower(scheme)
	if scheme ~= "http" and scheme ~= "https" then
		return nil, nil, nil
	end

	-- Host and optional port. :? and %d* make the port optional, and the host
	-- stops at a path, query, or fragment.
	rest = string.gsub(rest, "/+$", "")
	local host, port = string.match(rest, "^([^:/?#]+):?(%d*)")
	if host == nil or host == "" then
		return nil, nil, nil
	end
	if port == "" then
		port = if scheme == "https" then "443" else "80"
	end

	return host, port, scheme
end

return parseAddress
