# Generated Code Do Not Modify
# package org.allbinary.animation
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.graphics.color.BasicColor

# extends IndexedAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct FillAnimation <: JObject
    pixelBuffer::Any
    width::Int32
    height::Int32
    FillAnimation() = new(nothing, Int32(0), Int32(0))
end


function initFieldsFillAnimation(this::FillAnimation)
    
    
    
    nothing
end


function initFillAnimation(this::FillAnimation, pixelBuffer, width, height, animationBehavior::jOverloadType(:AnimationBehavior))
        jInitBase(:IndexedAnimation, this, animationBehavior)
        initFieldsFillAnimation(this)
        this.width = (100 % Int32)
        this.height = (100 % Int32)
        this.pixelBuffer = pixelBuffer
        nothing
end

function newFillAnimation(pixelBuffer, width, height, animationBehavior::jOverloadType(:AnimationBehavior))
    initializeJavaClass(FillAnimation)
    this = FillAnimation()
    initFillAnimation(this, pixelBuffer, width, height, animationBehavior)
    this
end


function setBasicColorP(this::FillAnimation, basicColor::jOverloadType(:BasicColor))
        local changed::Bool = false
        if AllBinary.getBasicColorP(this) === nothing || AllBinary.intValue(AllBinary.getBasicColorP(this)) != AllBinary.intValue(basicColor)
            changed = true
        end
        jSuperInvoke(AllBinary.setBasicColorP, IndexedAnimation, this, basicColor)
        if changed
            AllBinary.updateModifiers(this)
        end
        nothing
end


function changeBasicColor(this::FillAnimation, basicColor::jOverloadType(:BasicColor))
        local changed::Bool = false
        if AllBinary.getChangeBasicColor(this) === nothing || AllBinary.intValue(AllBinary.getChangeBasicColor(this)) != AllBinary.intValue(basicColor)
            changed = true
        end
        jSuperInvoke(AllBinary.changeBasicColor, IndexedAnimation, this, basicColor)
        if changed
            AllBinary.updateModifiers(this)
        end
        nothing
end


function setAlpha(this::FillAnimation, alpha)
        local changed::Bool = false
        if this.alphaP != alpha
            changed = true
        end
        jSuperInvoke(AllBinary.setAlpha, IndexedAnimation, this, alpha)
        if changed
            AllBinary.updateModifiers(this)
        end
        nothing
end


function setScale(this::FillAnimation, scaleX, scaleY)
        nothing
        nothing
end


function setMaxScale(this::FillAnimation, maxScaleX, maxScaleY)
        nothing
        nothing
end


function updateModifiers(this::FillAnimation)
        nothing
        nothing
end


function paint(this::FillAnimation, g::jOverloadType(:Graphics))
        AllBinary.drawRGB(g, this.pixelBuffer, (0 % Int32), this.width, (0 % Int32), (0 % Int32), this.width, this.height, true)
        nothing
end

