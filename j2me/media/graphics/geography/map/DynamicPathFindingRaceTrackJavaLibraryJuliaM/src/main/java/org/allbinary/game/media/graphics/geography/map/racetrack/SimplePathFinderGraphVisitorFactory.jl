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
# package org.allbinary.game.media.graphics.geography.map.racetrack

# extends PathFinderGraphVisitorFactoryBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SimplePathFinderGraphVisitorFactory <: JObject
    edgeMinimum::Int32
    minPathWeight::Int32
    maxPathWeight::Int32
    SimplePathFinderGraphVisitorFactory() = new()
end


function initFieldsSimplePathFinderGraphVisitorFactory(this::SimplePathFinderGraphVisitorFactory)
    this.edgeMinimum = Int32(0)
    this.minPathWeight = Int32(0)
    this.maxPathWeight = Int32(0)
    
    
    
    nothing
end


function initSimplePathFinderGraphVisitorFactory(this::SimplePathFinderGraphVisitorFactory, edgeMinimum, minPathWeight, maxPathWeight)
        initPathFinderGraphVisitorFactoryBase(this)
        initFieldsSimplePathFinderGraphVisitorFactory(this)
        this.edgeMinimum = edgeMinimum
        this.minPathWeight = minPathWeight
        this.maxPathWeight = maxPathWeight
        nothing
end

function newSimplePathFinderGraphVisitorFactory(edgeMinimum, minPathWeight, maxPathWeight)
    this = SimplePathFinderGraphVisitorFactory()
    initSimplePathFinderGraphVisitorFactory(this, edgeMinimum, minPathWeight, maxPathWeight)
    this
end


function getInstance(this::SimplePathFinderGraphVisitorFactory, geographicMapInterface)
        return newBasePathFinderGraphVisitor(geographicMapInterface, this.edgeMinimum, this.minPathWeight, this.maxPathWeight)
end

