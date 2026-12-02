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
# package org.allbinary.game.ag.layer.pickup.life
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.ag.life.Life
# java-import org.allbinary.game.ag.life.LifeVisitorInterface
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.view.ViewPosition
# java-interfaces LifeLayer LifeVisitorInterface

# extends AllBinaryLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct LifeLayer <: JObject
    LifeLayer() = new()
end


function initFieldsLifeLayer(this::LifeLayer)
    nothing
end


function initLifeLayer(this::LifeLayer)
        jInitBase(:AllBinaryLayer, this, AllBinary.getInstance(StringUtil).EMPTY_STRING, AllBinary.newRectangle(AllBinary.getInstance(PointFactory).ZERO_ZERO, (0 % Int32), (0 % Int32)), AllBinary.getInstanceD(ViewPosition))
        nothing
end

function newLifeLayer()
    initializeJavaClass(LifeLayer)
    this = LifeLayer()
    initLifeLayer(this)
    this
end


function paint(this::LifeLayer, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end


function visit(this::LifeLayer, lifeInterface::jOverloadType(:Life))
        AllBinary.add(lifeInterface, jNarrow(Int16, (1 % Int32)))
        nothing
end

