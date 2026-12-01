# Generated Code Do Not Modify
# package org.allbinary.animation

mutable struct PGUtil <: JObject
    PGUtil() = new()
end

const PGUtil_instanceValue = Ref{Any}(nothing)
const PGUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{PGUtil})
    if !PGUtil_instanceSet[]
        PGUtil_instanceSet[] = true
        PGUtil_instanceValue[] = newPGUtil()
    end
    PGUtil_instanceValue[]
end
function staticSet_instance(::Type{PGUtil}, value)
    PGUtil_instanceSet[] = true
    PGUtil_instanceValue[] = value
end

function initFieldsPGUtil(this::PGUtil)
    nothing
end

function initPGUtil(this::PGUtil)
    initFieldsPGUtil(this)
end

function newPGUtil()
    this = PGUtil()
    initPGUtil(this)
    this
end


function getInstance(::Type{PGUtil})
        return staticGet_instance(PGUtil)
end


function flattenCubicBezier(this::PGUtil, x0, y0, x1, y1, x2, y2, x3, y3, outX, outY, count, maxPoints)
        local fixedPoint = AllBinary.getInstance(FixedPoint)
        local steps::Int32 = Int32(10)
        let
            local i::Int32 = Int32(1)
            while i <= steps
            try
            local t::Int32 = AllBinary.div(fixedPoint, AllBinary.toFixed(fixedPoint, Float64(i)), AllBinary.toFixed(fixedPoint, steps))
            local mt::Int32 = fixedPoint.ONE - t
            local mt3::Int32 = AllBinary.mul(fixedPoint, AllBinary.mul(fixedPoint, mt, mt), mt)
            local mt2t3::Int32 = Int32(3) * AllBinary.mul(fixedPoint, AllBinary.mul(fixedPoint, mt, mt), t)
            local mtt23::Int32 = Int32(3) * AllBinary.mul(fixedPoint, AllBinary.mul(fixedPoint, mt, t), t)
            local t3::Int32 = AllBinary.mul(fixedPoint, AllBinary.mul(fixedPoint, t, t), t)
            local x::Int32 = AllBinary.mul(fixedPoint, mt3, x0) + AllBinary.mul(fixedPoint, mt2t3, x1) + AllBinary.mul(fixedPoint, mtt23, x2) + AllBinary.mul(fixedPoint, t3, x3)
            local y::Int32 = AllBinary.mul(fixedPoint, mt3, y0) + AllBinary.mul(fixedPoint, mt2t3, y1) + AllBinary.mul(fixedPoint, mtt23, y2) + AllBinary.mul(fixedPoint, t3, y3)
            if count[Int32(0) + 1] < maxPoints
                outX[count[Int32(0) + 1] + 1] = x
                outY[count[Int32(0) + 1] + 1] = y
                count[Int32(0) + 1] += Int32(1)
            end
            finally
                i += Int32(1)
            end
            end
        end
        nothing
end

