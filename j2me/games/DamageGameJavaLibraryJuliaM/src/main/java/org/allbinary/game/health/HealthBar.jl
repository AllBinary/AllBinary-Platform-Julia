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
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.graphics.paint.Paintable
# java-import org.allbinary.layer.AllBinaryLayer
# java-interfaces HealthBar HealthListenerInterface

# extends Paintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct HealthBar <: JObject
    animationInterface::Any
    healthInterface::Any
    allbinaryLayer::Any
    HealthBar() = new(nothing, nothing, nothing)
end


function initFieldsHealthBar(this::HealthBar)
    
    
    
    nothing
end


function initHealthBar(this::HealthBar, layerInterface::jOverloadType(:AllBinaryLayer), healthInterface::jOverloadType(:Health), animationInterface::jOverloadType(:HealthBarAnimation), direction)
        jInitBase(:Paintable, this)
        initFieldsHealthBar(this)
        this.allbinaryLayer = layerInterface
        this.animationInterface = animationInterface
        this.healthInterface = healthInterface
        AllBinary.addListener(this.healthInterface, this)
        AllBinary.onHealthChange(this)
        nothing
end

function newHealthBar(layerInterface::jOverloadType(:AllBinaryLayer), healthInterface::jOverloadType(:Health), animationInterface::jOverloadType(:HealthBarAnimation), direction)
    initializeJavaClass(HealthBar)
    this = HealthBar()
    initHealthBar(this, layerInterface, healthInterface, animationInterface, direction)
    this
end


function onHealthChange(this::HealthBar)
        AllBinary.onHealthChange(this.animationInterface, jDivide(AllBinary.getHealth(this.healthInterface) * AllBinary.getWidth(this.allbinaryLayer), AllBinary.getMaxHealth(this.healthInterface)))
        nothing
end


function paint(this::HealthBar, graphics::jOverloadType(:Graphics))
        AllBinary.paintXY(this.animationInterface, graphics, (0 % Int32), (0 % Int32))
        nothing
end


function paintThreed(this::HealthBar, graphics::jOverloadType(:Graphics))
        AllBinary.paintThreedXYZ(this.animationInterface, graphics, (0 % Int32), (0 % Int32), (0 % Int32))
        nothing
end

