#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
=#
# Generated Code Do Not Modify
# package org.allbinary.graphics.draw
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.AndroidUtil
# java-import org.allbinary.J2MEUtil
# java-import org.allbinary.graphics.Anchor
# java-import org.allbinary.graphics.opengles.OpenGLFeatureUtil
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.communication.log.PreLogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil

mutable struct DrawStringUtil <: JObject
    EMPTY_STRING::Any
    anchor::Int32
    DrawStringUtil() = new(nothing, Int32(0))
end

const DrawStringUtil_instanceValue = Ref{Any}(nothing)
const DrawStringUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{DrawStringUtil})
    if !DrawStringUtil_instanceSet[]
        DrawStringUtil_instanceSet[] = true
        DrawStringUtil_instanceValue[] = AllBinary.newDrawStringUtil()
    end
    DrawStringUtil_instanceValue[]
end
function staticSet_instance(::Type{DrawStringUtil}, value)
    DrawStringUtil_instanceSet[] = true
    DrawStringUtil_instanceValue[] = value
end

function initFieldsDrawStringUtil(this::DrawStringUtil)
    this.EMPTY_STRING = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.anchor = staticGet_TOP_LEFT(Anchor)
    nothing
end

function initDrawStringUtil(this::DrawStringUtil)
    initFieldsDrawStringUtil(this)
end

function newDrawStringUtil()
    this = DrawStringUtil()
    initDrawStringUtil(this)
    this
end


function getInstance(::Type{DrawStringUtil})
        return staticGet_instance(DrawStringUtil)
end


function drawCenterString(this::DrawStringUtil, graphics::jOverloadType(:Graphics), string, offset, length, x, y)
        local width::Int32 = (AllBinary.substringWidth(AllBinary.getFont(graphics), string, offset, length) >> (1 % Int32))
        try
            AllBinary.drawSubstring(graphics, string, offset, length, x - width, y, this.anchor)
        catch e
            AllBinary.put(PreLogUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.newStringMaker(), "Exception: stringLength: "), jLength(string)), " offset: "), offset), " currentLength: "), length)), this, "drawCenterString")
        end
        nothing
end


function drawCenterStrings(this::DrawStringUtil, graphics::jOverloadType(:Graphics), stringArray, maxWidth, charHeight, x, y)
        local extraLines::Int32 = (0 % Int32)
        let
            local index::Int32 = (0 % Int32)
            while index < jArrayLength(stringArray)
            try
            local string = stringArray[index + 1]
            if string != this.EMPTY_STRING
                local width::Int32 = AllBinary.stringWidth(AllBinary.getFont(graphics), string)
                local minTotalLines::Int32 = (1 % Int32)
                if width > maxWidth
                    minTotalLines = (jDivide(width, maxWidth)) + (1 % Int32)
                end
                local linePortion::Int32 = jDivide(jLength(string), minTotalLines)
                local offset::Int32 = (0 % Int32)
                local currentLength::Int32 = linePortion
                local size::Int32 = jLength(string)
                while offset < size
                    if offset + currentLength > size
                        currentLength = size - offset
                    end
                    if offset + currentLength != size
                        while currentLength > (0 % Int32) && AllBinary.charAt(stringArray[index + 1], offset + currentLength) != UInt16(' ')
                            currentLength -= Int32(1)
                        end
                        if currentLength <= (4 % Int32)
                            currentLength = linePortion
                        end
                    end
                    AllBinary.drawCenterString(this, graphics, string, offset, currentLength, x, y + ((index + (let old = extraLines; extraLines += Int32(1); old end)) * charHeight))
                    offset = offset + currentLength
                    currentLength = linePortion
                end
                extraLines -= Int32(1)
            end
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

