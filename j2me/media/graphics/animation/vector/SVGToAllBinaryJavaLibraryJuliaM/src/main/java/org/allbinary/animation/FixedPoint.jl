# Generated Code Do Not Modify
# package org.allbinary.animation

mutable struct FixedPoint <: JObject
    ONE::Int32
    FixedPoint() = new()
end

const FixedPoint_instanceValue = Ref{Any}(nothing)
const FixedPoint_instanceSet = Ref(false)
function staticGet_instance(::Type{FixedPoint})
    if !FixedPoint_instanceSet[]
        FixedPoint_instanceSet[] = true
        FixedPoint_instanceValue[] = newFixedPoint()
    end
    FixedPoint_instanceValue[]
end
function staticSet_instance(::Type{FixedPoint}, value)
    FixedPoint_instanceSet[] = true
    FixedPoint_instanceValue[] = value
end

function initFieldsFixedPoint(this::FixedPoint)
    this.ONE = Int32(0)
    this.ONE = Int32(1) << Int32(16)
    nothing
end

function initFixedPoint(this::FixedPoint)
    initFieldsFixedPoint(this)
end

function newFixedPoint()
    this = FixedPoint()
    initFixedPoint(this)
    this
end


function getInstance(::Type{FixedPoint})
        return staticGet_instance(FixedPoint)
end


function toFixed(this::FixedPoint, val)
        return (jToInt32((val * 65536.0)) % Int32)
end


function toFixed(this::FixedPoint, val)
        return (jToInt32((val * 65536.0f0)) % Int32)
end


function mul(this::FixedPoint, a, b)
        return ((((((a) % Int64) * ((b) % Int64)) >> Int32(16))) % Int32)
end


function div(this::FixedPoint, a, b)
        return (((((((a) % Int64)) << Int32(16)) ÷ ((b) % Int64))) % Int32)
end


function toInt(this::FixedPoint, fixed)
        return fixed >> Int32(16)
end

