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
# package org.allbinary.game.ag.layer.pickup.health
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.health.HealthInterface
# java-import org.allbinary.game.health.HealthVisitorInterface
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.view.ViewPosition
# java-interfaces HealLayer HealthVisitorInterface

# extends AllBinaryLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct HealLayer <: JObject
    HealLayer() = new()
end


function initFieldsHealLayer(this::HealLayer)
    nothing
end


function initHealLayer(this::HealLayer)
        jInitBase(:AllBinaryLayer, this, AllBinary.getInstance(StringUtil).EMPTY_STRING, AllBinary.newRectangle(AllBinary.getInstance(PointFactory).ZERO_ZERO, (0 % Int32), (0 % Int32)), AllBinary.getInstanceD(ViewPosition))
        nothing
end

function newHealLayer()
    initializeJavaClass(HealLayer)
    this = HealLayer()
    initHealLayer(this)
    this
end


function paint(this::HealLayer, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end


function visit(this::HealLayer, healthInterface::jOverloadType(:HealthInterface))
        if AllBinary.isAlive(healthInterface)
            AllBinary.healMax(healthInterface)
        else
            AllBinary.putF(this.logUtil, "Heal attempt on dead: Does not currently occur", this, "visit")
        end
        nothing
end

