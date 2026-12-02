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
# package org.allbinary.game.health
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.game.graphics.hud.BasicHudFactory
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.layer.AllBinaryLayer

# extends Animation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct HealthBarAnimation <: JObject
    basicColorFactory::Any
    x2::Int32
    thickness::Int32
    location::Int32
    allbinaryLayer::Any
    HealthBarAnimation() = new(nothing, Int32(0), Int32(0), Int32(0), nothing)
end


function initFieldsHealthBarAnimation(this::HealthBarAnimation)
    this.basicColorFactory = AllBinary.getInstance(BasicColorFactory)
    
    
    
    
    nothing
end


function initHealthBarAnimation(this::HealthBarAnimation, layerInterface::jOverloadType(:AllBinaryLayer), location)
        jInitBase(:Animation, this)
        initFieldsHealthBarAnimation(this)
        this.allbinaryLayer = layerInterface
        this.location = location
        local basicHudFactory = AllBinary.getInstance(BasicHudFactory)
        if this.location != basicHudFactory.TOPLEFT && this.location != basicHudFactory.BOTTOMLEFT
            throw(jNewException("Exception", "Location Not Valid"))
        end
        if AllBinary.getWidth(layerInterface) > (40 % Int32)
            this.thickness = (3 % Int32)
        elseif AllBinary.getWidth(layerInterface) > (20 % Int32)
            this.thickness = (2 % Int32)
        else
            this.thickness = (1 % Int32)
        end
        nothing
end

function newHealthBarAnimation(layerInterface::jOverloadType(:AllBinaryLayer), location)
    initializeJavaClass(HealthBarAnimation)
    this = HealthBarAnimation()
    initHealthBarAnimation(this, layerInterface, location)
    this
end


function onHealthChange(this::HealthBarAnimation, newX2)
        this.x2 = newX2
        local quarter::Int32 = (AllBinary.getWidth(this.allbinaryLayer) >> (2 % Int32))
        if this.x2 > quarter * (3 % Int32)
            this.basicColor = this.basicColorFactory.GREEN
            this.colorP = AllBinary.intValue(this.basicColor)
        elseif this.x2 > quarter * (2 % Int32)
            this.basicColor = this.basicColorFactory.YELLOW
            this.colorP = AllBinary.intValue(this.basicColor)
        elseif this.x2 > quarter
            this.basicColor = this.basicColorFactory.ORANGE
            this.colorP = AllBinary.intValue(this.basicColor)
        else
            this.basicColor = this.basicColorFactory.RED
            this.colorP = AllBinary.intValue(this.basicColor)
        end
        nothing
end


function getY(this::HealthBarAnimation)
        local basicHudFactory = AllBinary.getInstance(BasicHudFactory)
        if this.location == basicHudFactory.TOPLEFT
            return AllBinary.getY(AllBinary.getViewPosition(this.allbinaryLayer)) - (4 % Int32)
        elseif this.location == basicHudFactory.BOTTOMLEFT
            return jAdd(AllBinary.getY2(AllBinary.getViewPosition(this.allbinaryLayer)), (4 % Int32))
        end
        return -(1 % Int32)
end

