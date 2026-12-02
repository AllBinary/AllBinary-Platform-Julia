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
# package org.allbinary.game.combat.damage
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.animation.IndexedAnimation
# java-import org.allbinary.graphics.displayable.CanvasStrings
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.util.CircularIndexUtil
# java-import org.allbinary.view.ViewPosition
# java-import org.allbinary.view.ViewPositionBase

# extends DamageFloaters: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AnimationDamageFloaters <: JObject
    logUtil::Any
    layerInterface::Any
    animationInterfaceArray::Any
    circularIndexUtil::Any
    dx::Int32
    dy::Int32
    AnimationDamageFloaters() = new(nothing, nothing, nothing, nothing, Int32(0), Int32(0))
end


function initFieldsAnimationDamageFloaters(this::AnimationDamageFloaters)
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    
    
    
    
    nothing
end


function initAnimationDamageFloaters(this::AnimationDamageFloaters, layerInterface::jOverloadType(:AllBinaryLayer), animationInterfaceArray, dx, dy)
        jInitBase(:DamageFloaters, this)
        initFieldsAnimationDamageFloaters(this)
        this.animationInterfaceArray = animationInterfaceArray
        let
            local index::Int32 = jArrayLength(this.animationInterfaceArray) - (1 % Int32)
            while index >= (0 % Int32)
            try
            AllBinary.setFrame(this.animationInterfaceArray[index + 1], AllBinary.getSize(this.animationInterfaceArray[index + 1]) - (1 % Int32))
            finally
                index -= Int32(1)
            end
            end
        end
        this.layerInterface = layerInterface
        this.circularIndexUtil = AllBinary.createInstance(CircularIndexUtil, jArrayLength(this.animationInterfaceArray))
        this.dx = dx
        this.dy = dy
        nothing
end

function newAnimationDamageFloaters(layerInterface::jOverloadType(:AllBinaryLayer), animationInterfaceArray, dx, dy)
    initializeJavaClass(AnimationDamageFloaters)
    this = AnimationDamageFloaters()
    initAnimationDamageFloaters(this, layerInterface, animationInterfaceArray, dx, dy)
    this
end


function add(this::AnimationDamageFloaters, damage)
        local i::Int32 = AllBinary.getIndex(this.circularIndexUtil)
        AllBinary.setFrame(this.animationInterfaceArray[i + 1], (0 % Int32))
        AllBinary.next(this.circularIndexUtil)
        nothing
end


function paint(this::AnimationDamageFloaters, graphics::jOverloadType(:Graphics))
        try
            local viewPosition = AllBinary.getViewPosition(this.layerInterface)
            local x::Int32 = AllBinary.getX(viewPosition)
            local y::Int32 = AllBinary.getY(viewPosition)
            let
                local index::Int32 = (0 % Int32)
                while index < jArrayLength(this.animationInterfaceArray)
                try
                local animationInterface = this.animationInterfaceArray[index + 1]
                if AllBinary.getFrame(animationInterface) < AllBinary.getAnimationSize(animationInterface) - (1 % Int32)
                    local delta::Int32 = AllBinary.getFrame(animationInterface) * (20 % Int32)
                    AllBinary.paintXY(animationInterface, graphics, x + this.dx, y - delta + this.dy)
                    AllBinary.nextFrame(animationInterface)
                end
                finally
                    index += Int32(1)
                end
                end
            end
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            local canvasStrings = AllBinary.getInstance(CanvasStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, canvasStrings.PAINT, e)
        end
        nothing
end

