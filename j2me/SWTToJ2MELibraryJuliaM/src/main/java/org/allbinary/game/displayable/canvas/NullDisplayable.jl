# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
# java-import javax.microedition.lcdui.Canvas
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.canvas.BaseGameStatistics
# java-import org.allbinary.canvas.GameStatisticsFactory

#SWTToJ2ME
# extends Canvas: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct NullDisplayable <: JObject
    baseGameStatistics_pNullDisplayable::Any
    NullDisplayable() = new(nothing)
end

const NullDisplayable_SINGLETONValue = Ref{Any}(nothing)
const NullDisplayable_SINGLETONSet = Ref(false)
function staticGet_SINGLETON(::Type{NullDisplayable})
    if !NullDisplayable_SINGLETONSet[]
        NullDisplayable_SINGLETONSet[] = true
        NullDisplayable_SINGLETONValue[] = AllBinary.newNullDisplayable()
    end
    NullDisplayable_SINGLETONValue[]
end
function staticSet_SINGLETON(::Type{NullDisplayable}, value)
    NullDisplayable_SINGLETONSet[] = true
    NullDisplayable_SINGLETONValue[] = value
end

function initFieldsNullDisplayable(this::NullDisplayable)
    this.baseGameStatistics_pNullDisplayable = AllBinary.getInstance(GameStatisticsFactory)
    nothing
end


function getInstance(::Type{NullDisplayable})
        return staticGet_SINGLETON(NullDisplayable)
end


function initNullDisplayable(this::NullDisplayable)
        jInitBase(:Canvas, this)
        initFieldsNullDisplayable(this)
        nothing
        nothing
end

function newNullDisplayable()
    initializeJavaClass(NullDisplayable)
    this = NullDisplayable()
    initNullDisplayable(this)
    this
end


function paint(this::NullDisplayable, graphics::jOverloadType(:Graphics))
        AllBinary.nextRefresh(this.baseGameStatistics_pNullDisplayable)
        nothing
end

