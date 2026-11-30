return function()
	local parseAddress = require(script.Parent.parseAddress)

	it("should default https URLs to port 443 and drop the trailing slash", function()
		local host, port, scheme = parseAddress("https://example.com/")
		expect(host).to.equal("example.com")
		expect(port).to.equal("443")
		expect(scheme).to.equal("https")
	end)

	it("should default http URLs to port 80", function()
		local host, port, scheme = parseAddress("http://example.com")
		expect(host).to.equal("example.com")
		expect(port).to.equal("80")
		expect(scheme).to.equal("http")
	end)

	it("should keep an explicit port", function()
		local host, port, scheme = parseAddress("https://example.com:8443/")
		expect(host).to.equal("example.com")
		expect(port).to.equal("8443")
		expect(scheme).to.equal("https")

		host, port, scheme = parseAddress("http://localhost:34872")
		expect(host).to.equal("localhost")
		expect(port).to.equal("34872")
		expect(scheme).to.equal("http")
	end)
end
