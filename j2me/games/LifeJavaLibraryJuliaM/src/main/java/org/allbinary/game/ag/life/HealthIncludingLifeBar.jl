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
# package org.allbinary.game.ag.life
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.health.Health
# java-import org.allbinary.game.health.HealthBarAnimation
# java-import org.allbinary.game.health.HealthBarTwodAnimation
# java-import org.allbinary.game.health.HealthInterface
# java-import org.allbinary.game.health.HealthListenerInterface
# java-import org.allbinary.graphics.paint.Paintable
# java-import org.allbinary.layer.AllBinaryLayer
# java-interfaces HealthIncludingLifeBar HealthListenerInterface

# extends Paintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct HealthIncludingLifeBar <: JObject
    animationInterface::Any
    life::Any
    healthInterface::Any
    allbinaryLayer::Any
    HealthIncludingLifeBar() = new(nothing, nothing, nothing, nothing)
end


function initFieldsHealthIncludingLifeBar(this::HealthIncludingLifeBar)
    
    
    
    
    nothing
end


function createHealthIncludingLifeBar(::Type{HealthIncludingLifeBar}, layerInterface::jOverloadType(:AllBinaryLayer), life::jOverloadType(:Life), healthInterface::jOverloadType(:Health), location, direction)
        return AllBinary.newHealthIncludingLifeBar(layerInterface, life, healthInterface, AllBinary.newHealthBarTwodAnimation(layerInterface, location), direction)
end


function initHealthIncludingLifeBar(this::HealthIncludingLifeBar, layerInterface::jOverloadType(:AllBinaryLayer), life::jOverloadType(:Life), healthInterface::jOverloadType(:Health), animationInterface::jOverloadType(:HealthBarAnimation), direction)
        jInitBase(:Paintable, this)
        initFieldsHealthIncludingLifeBar(this)
        this.allbinaryLayer = layerInterface
        this.animationInterface = animationInterface
        this.life = life
        this.healthInterface = healthInterface
        AllBinary.addListener(this.healthInterface, this)
        AllBinary.onHealthChange(this)
        nothing
end

function newHealthIncludingLifeBar(layerInterface::jOverloadType(:AllBinaryLayer), life::jOverloadType(:Life), healthInterface::jOverloadType(:Health), animationInterface::jOverloadType(:HealthBarAnimation), direction)
    initializeJavaClass(HealthIncludingLifeBar)
    this = HealthIncludingLifeBar()
    initHealthIncludingLifeBar(this, layerInterface, life, healthInterface, animationInterface, direction)
    this
end


function onHealthChange(this::HealthIncludingLifeBar)
        AllBinary.onHealthChange(this.animationInterface, jDivide(((jAdd(AllBinary.getHealth(this.healthInterface), (AllBinary.getMaxHealth(this.healthInterface) * AllBinary.get(this.life)))) * AllBinary.getWidth(this.allbinaryLayer)), (jAdd(AllBinary.getMaxHealth(this.healthInterface), (AllBinary.getMaxHealth(this.healthInterface) * AllBinary.getStartLives(this.life))))))
        nothing
end


function paint(this::HealthIncludingLifeBar, graphics::jOverloadType(:Graphics))
        AllBinary.paintXY(this.animationInterface, graphics, (0 % Int32), (0 % Int32))
        nothing
end


function paintThreed(this::HealthIncludingLifeBar, graphics::jOverloadType(:Graphics))
        AllBinary.paintThreedXYZ(this.animationInterface, graphics, (0 % Int32), (0 % Int32), (0 % Int32))
        nothing
end

