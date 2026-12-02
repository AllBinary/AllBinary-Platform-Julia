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
# package org.allbinary.game.ag.layer.pickup.points
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.score.ScoreableInterface
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.view.ViewPosition

# extends AllBinaryLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PointsLayer <: JObject
    points::Int32
    PointsLayer() = new(Int32(0))
end


function initFieldsPointsLayer(this::PointsLayer)
    
    nothing
end


function initPointsLayer(this::PointsLayer, points)
        jInitBase(:AllBinaryLayer, this, AllBinary.getInstance(StringUtil).EMPTY_STRING, AllBinary.newRectangle(AllBinary.getInstance(PointFactory).ZERO_ZERO, (0 % Int32), (0 % Int32)), AllBinary.getInstanceD(ViewPosition))
        initFieldsPointsLayer(this)
        this.points = points
        nothing
end

function newPointsLayer(points)
    initializeJavaClass(PointsLayer)
    this = PointsLayer()
    initPointsLayer(this, points)
    this
end


function paint(this::PointsLayer, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end


function visit(this::PointsLayer, scoreableInterface::jOverloadType(:ScoreableInterface))
        AllBinary.addPoints(scoreableInterface, this.points)
        nothing
end

