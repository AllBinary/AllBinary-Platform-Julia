# Generated Code Do Not Modify
# package org.allbinary.animation

mutable struct PathParser <: JObject
    PathParser() = new()
end


function initFieldsPathParser(this::PathParser)
    nothing
end

function initPathParser(this::PathParser)
    initFieldsPathParser(this)
end

function newPathParser()
    this = PathParser()
    initPathParser(this)
    this
end


function tokenize(::Type{PathParser}, d)
        local tokens = newBasicArrayListD()
        local sb = newStringBuffer()
        let
            local i::Int32 = Int32(0)
            while i < jLength(d)
            try
            local c::UInt16 = jCharAt(d, i)
            if c == UInt16(' ') || c == UInt16(',') || c == UInt16('\t') || c == UInt16('\n') || c == UInt16('\r')
                if AllBinary.length(sb) > Int32(0)
                    AllBinary.add(tokens, AllBinary.toString(sb))
                    AllBinary.setLength(sb, Int32(0))
                end
            elseif c == UInt16('M') || c == UInt16('m') || c == UInt16('L') || c == UInt16('l') || c == UInt16('V') || c == UInt16('v') || c == UInt16('C') || c == UInt16('c') || c == UInt16('Z') || c == UInt16('z')
                if AllBinary.length(sb) > Int32(0)
                    AllBinary.add(tokens, AllBinary.toString(sb))
                    AllBinary.setLength(sb, Int32(0))
                end
                AllBinary.add(tokens, jstr(c))
            else
                AllBinary.append(sb, c)
            end
            finally
                i += Int32(1)
            end
            end
        end
        if AllBinary.length(sb) > Int32(0)
            AllBinary.add(tokens, AllBinary.toString(sb))
        end
        local res = jNewArray(Any, AllBinary.size(tokens), nothing)
        AllBinary.toArrayType(tokens, res)
        return res
end


function parsePath(::Type{PathParser}, d, outX, outY, maxPoints)
        local tokens = AllBinary.tokenize(PathParser, d)
        local count = Int32[Int32(0)]
        local fixedPoint = AllBinary.getInstance(FixedPoint)
        local curX::Int32 = Int32(0)
        local curY::Int32 = Int32(0)
        local startX::Int32 = Int32(0)
        local startY::Int32 = Int32(0)
        local idx::Int32 = Int32(0)
        while idx < jArrayLength(tokens)
            local tok = tokens[(let old = idx; idx += Int32(1); old end) + 1]
            local cmd::UInt16 = jCharAt(tok, Int32(0))
            if cmd == UInt16('M') || cmd == UInt16('m')
                x = AllBinary.toFixed(fixedPoint, Base.parse(Float64, tokens[(let old = idx; idx += Int32(1); old end) + 1]))
                y = AllBinary.toFixed(fixedPoint, Base.parse(Float64, tokens[(let old = idx; idx += Int32(1); old end) + 1]))
                if cmd == UInt16('m')
                    x += curX
                    y += curY
                end
                curX = x
                curY = y
                startX = x
                startY = y
                outX[count[Int32(0) + 1] + 1] = curX
                outY[count[Int32(0) + 1] + 1] = curY
                count[Int32(0) + 1] += Int32(1)
            elseif cmd == UInt16('L') || cmd == UInt16('l')
                local x::Int32 = AllBinary.toFixed(fixedPoint, Base.parse(Float64, tokens[(let old = idx; idx += Int32(1); old end) + 1]))
                y = AllBinary.toFixed(fixedPoint, Base.parse(Float64, tokens[(let old = idx; idx += Int32(1); old end) + 1]))
                if cmd == UInt16('l')
                    x += curX
                    y += curY
                end
                curX = x
                curY = y
                outX[count[Int32(0) + 1] + 1] = curX
                outY[count[Int32(0) + 1] + 1] = curY
                count[Int32(0) + 1] += Int32(1)
            elseif cmd == UInt16('V') || cmd == UInt16('v')
                local y::Int32 = AllBinary.toFixed(fixedPoint, Base.parse(Float64, tokens[(let old = idx; idx += Int32(1); old end) + 1]))
                if cmd == UInt16('v')
                    y += curY
                end
                curY = y
                outX[count[Int32(0) + 1] + 1] = curX
                outY[count[Int32(0) + 1] + 1] = curY
                count[Int32(0) + 1] += Int32(1)
            elseif cmd == UInt16('C') || cmd == UInt16('c')
                local x1::Int32 = AllBinary.toFixed(fixedPoint, Base.parse(Float64, tokens[(let old = idx; idx += Int32(1); old end) + 1]))
                local y1::Int32 = AllBinary.toFixed(fixedPoint, Base.parse(Float64, tokens[(let old = idx; idx += Int32(1); old end) + 1]))
                local x2::Int32 = AllBinary.toFixed(fixedPoint, Base.parse(Float64, tokens[(let old = idx; idx += Int32(1); old end) + 1]))
                local y2::Int32 = AllBinary.toFixed(fixedPoint, Base.parse(Float64, tokens[(let old = idx; idx += Int32(1); old end) + 1]))
                local x3::Int32 = AllBinary.toFixed(fixedPoint, Base.parse(Float64, tokens[(let old = idx; idx += Int32(1); old end) + 1]))
                local y3::Int32 = AllBinary.toFixed(fixedPoint, Base.parse(Float64, tokens[(let old = idx; idx += Int32(1); old end) + 1]))
                if cmd == UInt16('c')
                    x1 += curX
                    y1 += curY
                    x2 += curX
                    y2 += curY
                    x3 += curX
                    y3 += curY
                end
                AllBinary.flattenCubicBezier(AllBinary.getInstance(PGUtil), curX, curY, x1, y1, x2, y2, x3, y3, outX, outY, count, maxPoints)
                curX = x3
                curY = y3
            elseif cmd == UInt16('Z') || cmd == UInt16('z')
                curX = startX
                curY = startY
                outX[count[Int32(0) + 1] + 1] = curX
                outY[count[Int32(0) + 1] + 1] = curY
                count[Int32(0) + 1] += Int32(1)
            end
            while idx < jArrayLength(tokens) && !AllBinary.isCommand(PathParser, tokens[idx + 1])
                if cmd == UInt16('M') || cmd == UInt16('m') || cmd == UInt16('L') || cmd == UInt16('l')
                    x = AllBinary.toFixed(fixedPoint, Base.parse(Float64, tokens[(let old = idx; idx += Int32(1); old end) + 1]))
                    y = AllBinary.toFixed(fixedPoint, Base.parse(Float64, tokens[(let old = idx; idx += Int32(1); old end) + 1]))
                    if cmd == UInt16('m') || cmd == UInt16('l')
                        x += curX
                        y += curY
                    end
                    curX = x
                    curY = y
                    outX[count[Int32(0) + 1] + 1] = curX
                    outY[count[Int32(0) + 1] + 1] = curY
                    count[Int32(0) + 1] += Int32(1)
                elseif cmd == UInt16('V') || cmd == UInt16('v')
                    y = AllBinary.toFixed(fixedPoint, Base.parse(Float64, tokens[(let old = idx; idx += Int32(1); old end) + 1]))
                    if cmd == UInt16('v')
                        y += curY
                    end
                    curY = y
                    outX[count[Int32(0) + 1] + 1] = curX
                    outY[count[Int32(0) + 1] + 1] = curY
                    count[Int32(0) + 1] += Int32(1)
                end
            end
        end
        return count[Int32(0) + 1]
end


function isCommand(::Type{PathParser}, tok)
        local c::UInt16 = jCharAt(tok, Int32(0))
        return jIndexOf("MmLlVvCcZz", c) >= Int32(0)
end

