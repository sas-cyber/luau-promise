local Promise = {} 
Promise.__index = Promise 
function Promise.new(executor) 
    local self = setmetatable({ _status = "Pending", _values = {} }, Promise) 
    task.spawn(executor, function(...) self._status = "Resolved" self._values = {...} end) 
    return self 
end 
return Promise 
