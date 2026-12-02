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
# java-import org.allbinary.AndroidUtil
# java-import org.allbinary.J2MEUtil
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.NullAnimationFactory
# java-import org.allbinary.animation.vector.RectangleFilledAnimation
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.layer.SWTUtil
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.color.BasicColorSetUtil
# java-import org.allbinary.graphics.draw.DrawVerticalStringUtil
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.font.UpdateMyFontProcessor
# java-import org.allbinary.graphics.opengles.OpenGLFeatureFactory
# java-import org.allbinary.graphics.opengles.OpenGLFeatureUtil
# java-import org.allbinary.graphics.paint.Paintable
# java-import org.allbinary.graphics.threed.SWTJOGLProcessor
# java-interfaces BasicPopupMenuPaintable UpdateMyFontInterface

# extends Paintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BasicPopupMenuPaintable <: JObject
    basicSetColorUtil::Any
    drawStringUtil::Any
    label::Any
    foregroundBasicColor::Any
    myFontProcessor::Any
    rectangle::Any
    BORDER::Int32
    heightOffset::Int32
    offset::Int32
    animationInterface::Any
    BasicPopupMenuPaintable() = new(nothing, nothing, nothing, nothing, nothing, nothing, Int32(0), Int32(0), Int32(0), nothing)
end

const BasicPopupMenuPaintable_NAMEValue = Ref{Any}(nothing)
const BasicPopupMenuPaintable_NAMESet = Ref(false)
function staticGet_NAME(::Type{BasicPopupMenuPaintable})
    if !BasicPopupMenuPaintable_NAMESet[]
        BasicPopupMenuPaintable_NAMESet[] = true
        BasicPopupMenuPaintable_NAMEValue[] = "MENU"
    end
    BasicPopupMenuPaintable_NAMEValue[]
end
function staticSet_NAME(::Type{BasicPopupMenuPaintable}, value)
    BasicPopupMenuPaintable_NAMESet[] = true
    BasicPopupMenuPaintable_NAMEValue[] = value
end

function initFieldsBasicPopupMenuPaintable(this::BasicPopupMenuPaintable)
    this.basicSetColorUtil = AllBinary.getInstance(BasicColorSetUtil)
    this.drawStringUtil = AllBinary.getInstance(DrawVerticalStringUtil)
    
    
    this.myFontProcessor = AllBinary.newUpdateMyFontProcessor(this)
    
    
    
    
    
    nothing
end


function initBasicPopupMenuPaintable(this::BasicPopupMenuPaintable, rectangle::jOverloadType(:Rectangle), backgroundBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
        jInitBase(:Paintable, this)
        initFieldsBasicPopupMenuPaintable(this)
        this.foregroundBasicColor = foregroundBasicColor
        this.label = staticGet_NAME(BasicPopupMenuPaintable)
        this.rectangle = rectangle
        if AllBinary.isJ2ME(J2MEUtil) || AllBinary.isHTML(J2MEUtil)
            this.animationInterface = AllBinary.getInstance(AllBinary.getFactoryInstance(NullAnimationFactory), (0 % Int32))
        else
            this.animationInterface = AllBinary.newRectangleFilledAnimation(AllBinary.getWidth(this.rectangle), AllBinary.getHeight(this.rectangle), AllBinary.getInstance(BasicColorFactory).TRANSPARENT_GREY)
        end
        AllBinary.init(this, rectangle)
        nothing
end

function newBasicPopupMenuPaintable(rectangle::jOverloadType(:Rectangle), backgroundBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
    initializeJavaClass(BasicPopupMenuPaintable)
    this = BasicPopupMenuPaintable()
    initBasicPopupMenuPaintable(this, rectangle, backgroundBasicColor, foregroundBasicColor)
    this
end


function updateMeasurement(this::BasicPopupMenuPaintable, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        local features = AllBinary.getInstance(Features)
        local isOpenGL::Bool = AllBinary.isDefault(features, AllBinary.getInstance(OpenGLFeatureFactory).OPENGL)
        AllBinary.updateMeasurement(this.drawStringUtil, graphics, this.label)
        local BORDER::Int32 = (0 % Int32)
        if AllBinary.isHTML(J2MEUtil) || isOpenGL
            BORDER = jDivide(AllBinary.defaultCharWidth(MyFontProcessor, font), (2 % Int32))
        elseif AllBinary.isAndroid(AndroidUtil) || AllBinary.isJ2SE(J2MEUtil) || staticGet_isSWT(SWTUtil)
            BORDER = AllBinary.defaultCharWidth(MyFontProcessor, font)
        else
            BORDER = AllBinary.defaultCharWidth(MyFontProcessor, font) * (2 % Int32)
        end
        this.BORDER = BORDER
        this.heightOffset = AllBinary.getHeight(this.rectangle) - (AllBinary.getHeight(font) * AllBinary.length(staticGet_NAME(BasicPopupMenuPaintable)))
        if AllBinary.isAnyThreed(AllBinary.getInstance(OpenGLFeatureUtil))
            this.heightOffset -= jAdd(AllBinary.getHeight(font), (2 % Int32))
            if AllBinary.isAndroid(AndroidUtil)
                this.heightOffset = AllBinary.getHeight(font)
            else
                this.heightOffset -= jAdd(AllBinary.getHeight(font), (2 % Int32))
            end
        end
        this.offset = (this.heightOffset >> (1 % Int32)) + ((AllBinary.isJOGL(AllBinary.getInstance(SWTJOGLProcessor)) ? (4 % Int32) : (0 % Int32)))
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function init(this::BasicPopupMenuPaintable, rectangle::jOverloadType(:Rectangle))
        this.rectangle = rectangle
        local width::Int32 = AllBinary.getWidth(this.rectangle)
        local height::Int32 = AllBinary.getHeight(this.rectangle)
        if AllBinary.isJ2ME(J2MEUtil) || AllBinary.isHTML(J2MEUtil)
            nothing
        else
            local rectangleFilledAnimation = (this.animationInterface)
            AllBinary.setWidth(rectangleFilledAnimation, width)
            AllBinary.setHeight(rectangleFilledAnimation, height)
        end
        nothing
end


function paint(this::BasicPopupMenuPaintable, graphics::jOverloadType(:Graphics))
        AllBinary.process(this.myFontProcessor, graphics)
        local point = AllBinary.getPoint(this.rectangle)
        local x::Int32 = AllBinary.getX(point)
        local y::Int32 = AllBinary.getY(point)
        local width::Int32 = AllBinary.getWidth(this.rectangle)
        local height::Int32 = AllBinary.getHeight(this.rectangle)
        AllBinary.paintXY(this.animationInterface, graphics, x, y)
        AllBinary.setBasicColorP(this.basicSetColorUtil, graphics, this.foregroundBasicColor)
        AllBinary.paintVerticle(this.drawStringUtil, graphics, this.label, x + this.BORDER, y + this.offset, (0 % Int32))
        AllBinary.drawRect(graphics, x, y, width, height)
        nothing
end

