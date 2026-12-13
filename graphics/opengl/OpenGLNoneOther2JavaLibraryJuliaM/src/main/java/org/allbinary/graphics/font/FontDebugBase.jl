# Generated Code Do Not Modify
# package org.allbinary.graphics.font
# java-import javax.microedition.lcdui.Font
# java-import org.allbinary.logic.string.StringMaker

#OpenGLNoneOther2JavaLibrary
mutable struct FontDebugBase <: JObject
    SET_FONT::Any
    FontDebugBase() = new(nothing)
end

const FontDebugBase_instanceBaseValue = Ref{Any}(nothing)
const FontDebugBase_instanceBaseSet = Ref(false)
function staticGet_instanceBase(::Type{FontDebugBase})
    if !FontDebugBase_instanceBaseSet[]
        FontDebugBase_instanceBaseSet[] = true
        FontDebugBase_instanceBaseValue[] = AllBinary.newFontDebugBase()
    end
    FontDebugBase_instanceBaseValue[]
end
function staticSet_instanceBase(::Type{FontDebugBase}, value)
    FontDebugBase_instanceBaseSet[] = true
    FontDebugBase_instanceBaseValue[] = value
end

function initFieldsFontDebugBase(this::FontDebugBase)
    this.SET_FONT = "setFont"
    nothing
end

function initFontDebugBase(this::FontDebugBase)
    initFieldsFontDebugBase(this)
end

function newFontDebugBase()
    this = FontDebugBase()
    initFontDebugBase(this)
    this
end


function getInstance(::Type{FontDebugBase})
        return staticGet_instanceBase(FontDebugBase)
end


function debugMetrics(this::FontDebugBase, currentFont::jOverloadType(:Font), convertedTextSize, displayMetrics, stringBuffer::jOverloadType(:StringMaker))
        nothing
        nothing
end


function debugDpi(this::FontDebugBase, densityDpi, stringBuffer::jOverloadType(:StringMaker))
        nothing
        nothing
end


function debugDimension(this::FontDebugBase, currentFont::jOverloadType(:Font), convertedTextSize, longestDimensionTotalPixels, stringBuffer::jOverloadType(:StringMaker))
        nothing
        nothing
end

