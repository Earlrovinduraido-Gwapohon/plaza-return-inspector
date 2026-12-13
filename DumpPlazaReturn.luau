local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Plaza = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Plaza")

local function printTable(value, indent)
	local prefix = indent or ""
	if type(value) ~= "table" then
		print(prefix .. tostring(value) .. " (" .. typeof(value) .. ")")
		return
	end

	for key, val in pairs(value) do
		local keyStr = tostring(key)
		if type(val) == "table" then
			print(prefix .. keyStr .. " = {")
			printTable(val, prefix .. "  ")
			print(prefix .. "}")
		else
			print(prefix .. keyStr .. " = " .. tostring(val) .. " (" .. typeof(val) .. ")")
		end
	end
end

local args = {
	"list",
	1,
	"0ce218b3-7f5a-4837-b84c-b4a816524d06",
	396,
}

local results = table.pack(Plaza:InvokeServer(table.unpack(args)))
print("Return count:", results.n)

for i = 1, results.n do
	print("--- Return [" .. tostring(i) .. "] ---")
	printTable(results[i], "  ")
end
