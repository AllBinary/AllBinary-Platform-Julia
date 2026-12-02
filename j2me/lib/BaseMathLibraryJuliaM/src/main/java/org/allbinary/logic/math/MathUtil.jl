# Generated Code Do Not Modify
# package org.allbinary.logic.math
# java-import jsinterop.annotations.JsType

mutable struct MathUtil <: JObject
    ACCURACY::Int32
    MathUtil() = new(Int32(0))
end

const MathUtil_instanceValue = Ref{Any}(nothing)
const MathUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{MathUtil})
    if !MathUtil_instanceSet[]
        MathUtil_instanceSet[] = true
        MathUtil_instanceValue[] = AllBinary.newMathUtil()
    end
    MathUtil_instanceValue[]
end
function staticSet_instance(::Type{MathUtil}, value)
    MathUtil_instanceSet[] = true
    MathUtil_instanceValue[] = value
end

function initFieldsMathUtil(this::MathUtil)
    this.ACCURACY = (100 % Int32)
    nothing
end

function initMathUtil(this::MathUtil)
    initFieldsMathUtil(this)
end

function newMathUtil()
    this = MathUtil()
    initMathUtil(this)
    this
end


function getInstance(::Type{MathUtil})
        return staticGet_instance(MathUtil)
end


function getTotalDigits(this::MathUtil, digits)
        local total::Int32 = (0 % Int32)
        while digits > (0 % Int32)
            digits = jDivide(digits, (10 % Int32))
            total += Int32(1)
        end
        return total
end


function sqrt(this::MathUtil, value)
        if value <= (1 % Int32)
            return value
        end
        local accumulated::Int32 = value >> (1 % Int32)
        local result::Int32 = (accumulated + (jDivide(value, accumulated))) >> (1 % Int32)
        while true
            accumulated = result
            result = (accumulated + (jDivide(value, accumulated))) >> (1 % Int32)
            accumulated > result || break
        end
        return accumulated
end


function sqrtd(this::MathUtil, x)
        if x == (0 % Int32)
            return Float64(0.0f0)
        end
        if x < (0 % Int32)
            return Float64(-1.0f0)
        end
        local result::Float64 = Float64(x)
        let
            local index::Int32 = (0 % Int32)
            while index < this.ACCURACY
            try
            result = jDivide((jAdd(result, (jDivide(Float64(x), result)))), 2.0)
            finally
                index += Int32(1)
            end
            end
        end
        return result
end


function abs(this::MathUtil, value)
        return ((value < (0 % Int32)) ? -value : value)
end


function abslong(this::MathUtil, value)
        return ((value < Int64(0)) ? -value : value)
end


function min(this::MathUtil, value, value2)
        return ((value <= value2) ? value : value2)
end


function max(this::MathUtil, value, value2)
        return ((value >= value2) ? value : value2)
end

