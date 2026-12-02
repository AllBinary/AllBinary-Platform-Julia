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
# package org.allbinary.game.displayable.canvas
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.RectangleFactory
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.opengles.OpenGLFeatureFactory
# java-import org.allbinary.graphics.threed.SWTJOGLProcessor
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings

mutable struct MyFormUtil <: JObject
    logUtil::Any
    commonStrings::Any
    popupMenuRectangle::Any
    MyFormUtil() = new(nothing, nothing, nothing)
end

const MyFormUtil_instanceValue = Ref{Any}(nothing)
const MyFormUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{MyFormUtil})
    if !MyFormUtil_instanceSet[]
        MyFormUtil_instanceSet[] = true
        MyFormUtil_instanceValue[] = AllBinary.newMyFormUtil()
    end
    MyFormUtil_instanceValue[]
end
function staticSet_instance(::Type{MyFormUtil}, value)
    MyFormUtil_instanceSet[] = true
    MyFormUtil_instanceValue[] = value
end

function initFieldsMyFormUtil(this::MyFormUtil)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    this.popupMenuRectangle = staticGet_SINGLETON(RectangleFactory)
    nothing
end

function initMyFormUtil(this::MyFormUtil)
    initFieldsMyFormUtil(this)
end

function newMyFormUtil()
    this = MyFormUtil()
    initMyFormUtil(this)
    this
end


function getInstance(::Type{MyFormUtil})
        return staticGet_instance(MyFormUtil)
end


function updateMeasurement(this::MyFormUtil, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        local displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
        local features = AllBinary.getInstance(Features)
        local isOpenGL::Bool = AllBinary.isDefault(features, AllBinary.getInstance(OpenGLFeatureFactory).OPENGL)
        local TOTAL_CHAR_WIDTH::Int32 = (AllBinary.isJOGL(AllBinary.getInstance(SWTJOGLProcessor)) && isOpenGL ? (2 % Int32) : (3 % Int32))
        local width::Int32 = AllBinary.defaultStringWidth(MyFontProcessor, font, TOTAL_CHAR_WIDTH)
        local pointFactory = AllBinary.getInstance(PointFactory)
        if AllBinary.getLastHeight(displayInfo) < (320 % Int32)
            this.popupMenuRectangle = AllBinary.newRectangle(AllBinary.createXY(pointFactory, (0 % Int32), (25 % Int32)), width, jAdd((AllBinary.getHeight(font) * (4 % Int32)), (2 % Int32)))
        else
            this.popupMenuRectangle = AllBinary.newRectangle(AllBinary.createXY(pointFactory, (0 % Int32), AllBinary.getLastHalfHeight(displayInfo) - (70 % Int32)), width, (AllBinary.getHeight(font) * (5 % Int32)))
        end
        nothing
end


function getPopupMenuRectangle(this::MyFormUtil)
        return this.popupMenuRectangle
end

