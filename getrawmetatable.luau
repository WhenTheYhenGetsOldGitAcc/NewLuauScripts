-- This is for environments that are Not Exploits.
return function(tbl)
	local islocked = function(tbl)
		local newTBL = tbl
		local success,result = pcall(setmetatable, newTBL)
		if not success then
			return true
		elseif success and result then
			return false
		end
	end
	local isWeak = function(tbl)
		return getmetatable(tbl).__mode ~= nil
	end
	local meta = {
		__index = nil; -- tbl[index] (args : table, index)
		__newindex = nil; -- tbl:[index]() (args : table, index, value)
		__call = nil; -- tbl() (args : table, ...)
		__concat = nil; -- .. (args : table, value)
		__unm = nil; -- when minus operator is used on tbl (args : table, value)
		__add = nil; -- when plus operator is used on tbl (args : table, value)
		__mul = nil; -- when multiply operator is used on tbl (args : table, value)
		__div = nil; -- when divide operator is used on tbl (args : table, value)
		__idiv = nil; -- when integer divide operator is used on tbl (args : table, value)
		__mod = nil; -- when modulus operator is used on tbl (args : table, value)
		__pow = nil; -- when the ^ operator is used on tbl (args : table, value)
		__metatable = nil; -- if present then using getmetatable will return this and setmetatable will error
		__tostring = nil; -- tostring(tbl) (args : table)
		__eq = nil; -- when tbl == value (args : table, value)
		__lt = nil; -- when tbl < value (args : table, value)
		__le = nil; -- when tbl <= value (args : table, value)
		__mode = nil; -- uhh idk
		__len = nil; -- when # operator is used on tbl (args : table)
		__iter = nil; -- iterate
	}

	if isWeak(tbl) then
		meta.__mode = getmetatable(tbl).__mode
	end
	if islocked(tbl) then
		meta.__metatable = getmetatable(tbl) or "protected metatable"
	end
	meta.__index =function (table1, index)
		return table1[index]
	end
	meta.__newindex = function(table1, index, value)
		table1[index] = value
	end
	if typeof(tbl) == 'function' then
		meta.__call = function(table, ...)
			table(...)
		end
	end
	meta.__concat = function(table1, value)
		return table1..value
	end
	meta.__unm = function(table1, value)
		return table1 - value
	end
	meta.__add = function(table1, value)
		return table1 + value
	end
	meta.__mul = function(table1, value)
		return table1 * value
	end
	meta.__div = function(table1, value)
		return table1 / value
	end
	meta.__idiv = function(table1, value)
		return table1 // value
	end
	meta.__mod = function(table1, value)
		return table1 % value
	end
	meta.__pow = function(table1, value)
		return table1 ^ value
	end
	meta.__tostring = function(table1)
		if typeof(table1) == 'buffer' then
			return buffer.tostring(table1)
		else
			return tostring(table1)
		end
	end
	meta.__eq = function(table1, value)
		return table1 == value
	end
	meta.__lt = function(table1, value)
		return table1 < value
	end
	meta.__le = function(table1, value)
		return table1 <= value
	end
	meta.__len = function(table1)
		return #table1
	end
	meta.__iter = function(table1)
		return next, table1, nil
	end


	return meta
end
