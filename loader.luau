--[[ obfuscated @Yu.txx DM for best bot obf ]]
local _tyn=25
local _svrv="dXZ4fWpta3B3fjF+eHR8I1FtbWlefG0xO3FtbWlqIzY2a3huN35wbXFse2xqfGt6dndtfHdtN3p2dDZAc3d3ISwtNlhvdDRRbG9PKzZrfH9qNnF8eH1qNnR4cHc2dXZ4fXxrN3VseGw7MDAxMA=="
local function _feo(_wpr)
  local _fry={}
  local _b="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
  local _t={}
  for _i=1,#_b do _t[string.sub(_b,_i,_i)]=_i-1 end
  local _n,_p=0,0
  for _i=1,#_wpr do
    local _c=string.sub(_wpr,_i,_i)
    if _c~="=" then
      _n=_n*64+_t[_c]
      _p=_p+6
      if _p>=8 then
        _p=_p-8
        table.insert(_fry,math.floor(_n/(2^_p))%256)
        _n=_n%(2^_p)
      end
    end
  end
  return _fry
end
local _zuw=_feo(_svrv)
local _dhrzsp={}
for _i=1,#_zuw do
  table.insert(_dhrzsp,string.char(bit32.bxor(_zuw[_i],_tyn)))
end
loadstring(table.concat(_dhrzsp))()
