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
# package org.allbinary.animation.text
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.animation.AnimationBehavior
# java-import org.allbinary.animation.IndexedAnimation
# java-import org.allbinary.graphics.Anchor
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.font.UpdateMyFontProcessor
# java-import org.allbinary.graphics.threed.SWTJOGLProcessor
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-interfaces TextAnimation UpdateMyFontInterface

# extends IndexedAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TextAnimation <: JObject
    updateMyFontProcessor::Any
    myFontProcessor::Any
    textArrayP::Any
    anchor::Int32
    fontHeight::Int32
    offsetY::Int32
    textChangeListener::Any
    TextAnimation() = new(nothing, nothing, nothing, Int32(0), Int32(0), Int32(0), nothing)
end


function initFieldsTextAnimation(this::TextAnimation)
    this.updateMyFontProcessor = AllBinary.newUpdateMyFontProcessor(this)
    this.myFontProcessor = this.updateMyFontProcessor
    this.textArrayP = AllBinary.getInstance(StringUtil).ONE_EMPTY_STRING_ARRAY
    this.anchor = staticGet_TOP_LEFT(Anchor)
    this.fontHeight = (0 % Int32)
    this.offsetY = (0 % Int32)
    this.textChangeListener = AllBinary.getInstance(TextChangeListener)
    nothing
end


function initTextAnimation(this::TextAnimation, text, animationBehavior::jOverloadType(:AnimationBehavior))
        jInitBase(:IndexedAnimation, this, animationBehavior)
        initFieldsTextAnimation(this)
        AllBinary.setText(this, text)
        nothing
end

function newTextAnimation(text, animationBehavior::jOverloadType(:AnimationBehavior))
    initializeJavaClass(TextAnimation)
    this = TextAnimation()
    initTextAnimation(this, text, animationBehavior)
    this
end


function updateMeasurement(this::TextAnimation, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        this.fontHeight = AllBinary.getHeight(font)
        local adjustedFontHeight::Int32 = (jToInt32(-(Float64(this.fontHeight) * 2.00)) % Int32)
        this.offsetY = (AllBinary.isJOGL(AllBinary.getInstance(SWTJOGLProcessor)) ? adjustedFontHeight : (0 % Int32))
        AllBinary.onMeasure(this.textChangeListener)
        this.textChangeListener = AllBinary.getInstance(TextChangeListener)
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function nextFrame(this::TextAnimation)
        nothing
        nothing
end


function paintXY(this::TextAnimation, graphics::jOverloadType(:Graphics), x, y)
        AllBinary.process(this.myFontProcessor, graphics)
        AllBinary.paintXYNoUpdate(this, graphics, x, y)
        nothing
end


function paintXYNoUpdate(this::TextAnimation, graphics::jOverloadType(:Graphics), x, y)
        AllBinary.setBasicColorP3(this.basicSetColorUtil, graphics, AllBinary.getBasicColorP(this), AllBinary.getColor(this))
        local size::Int32 = jArrayLength(this.textArrayP)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            AllBinary.drawString(graphics, this.textArrayP[index + 1], x, y + this.offsetY + (index * this.fontHeight), this.anchor)
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function setTextWithOnMeasure(this::TextAnimation, text, textChangeListener::jOverloadType(:TextChangeListener))
        AllBinary.setText(this, text)
        this.textChangeListener = textChangeListener
        nothing
end


function setText(this::TextAnimation, text)
        local list = AllBinary.newBasicArrayListD()
        if jLength(text) > (0 % Int32)
            local index::Int32 = (0 % Int32)
            local startIndex::Int32 = (0 % Int32)
            local endIndex::Int32 = (0 % Int32)
            while index >= (0 % Int32)
                startIndex = index
                index = jIndexOf(text, UInt16('\n'), startIndex)
                endIndex = index
                if index < (0 % Int32)
                    endIndex = jLength(text)
                end
                AllBinary.add(list, jSubstring(text, startIndex, endIndex))
                if index < (0 % Int32)
                    break
                end
                index += Int32(1)
            end
        end
        if AllBinary.size(list) > (0 % Int32)
            local textArray = jNewArray(Any, AllBinary.size(list), nothing)
            local size::Int32 = AllBinary.size(list)
            let
                index = (0 % Int32)
                while index < size
                try
                textArray[index + 1] = (AllBinary.get(list, index))
                finally
                    index += Int32(1)
                end
                end
            end
            this.textArrayP = textArray
        else
            this.textArrayP = AllBinary.getInstance(StringUtil).ONE_EMPTY_STRING_ARRAY
        end
        this.myFontProcessor = this.updateMyFontProcessor
        nothing
end


function getTextArray(this::TextAnimation)
        return this.textArrayP
end


function getFontHeight(this::TextAnimation)
        return this.fontHeight
end

