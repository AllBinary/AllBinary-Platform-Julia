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
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerFactoryInterface
# java-interfaces PointsLayerFactory AllBinaryLayerFactoryInterface

mutable struct PointsLayerFactory <: JObject
    points::Int32
    PointsLayerFactory() = new(Int32(0))
end


function initFieldsPointsLayerFactory(this::PointsLayerFactory)
    
    nothing
end


function initPointsLayerFactory(this::PointsLayerFactory, points)
        initFieldsPointsLayerFactory(this)
        this.points = points
        nothing
end

function newPointsLayerFactory(points)
    initializeJavaClass(PointsLayerFactory)
    this = PointsLayerFactory()
    initPointsLayerFactory(this, points)
    this
end


function getInstance(this::PointsLayerFactory)
        return AllBinary.newPointsLayer(this.points)
end

