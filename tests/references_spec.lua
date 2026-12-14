dofile('data/realpaints-data.lua')
local b=RealPaintsData[1].colours
assert(b[2].code=='C31' and b[2].hex=='1b4a8e')
assert(b[9].code=='B67' and b[9].hex=='c6a724')
local n,s=0,0
for row in io.lines('data/owner-review.csv') do
    if row:match('^%d') then
        n=n+1
        if row:find(',satin,',1,true) then s=s+1 end
        assert(row:match('pending$'))
    end
end
assert(n>=20 and n<=30 and s==2)
