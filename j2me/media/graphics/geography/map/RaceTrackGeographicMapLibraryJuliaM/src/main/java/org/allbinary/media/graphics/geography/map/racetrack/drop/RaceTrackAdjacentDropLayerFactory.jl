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
# package org.allbinary.media.graphics.geography.map.racetrack.drop

mutable struct RaceTrackAdjacentDropLayerFactory <: JObject
    list::Any
    basicArrayListUtil::Any
    RaceTrackAdjacentDropLayerFactory() = new()
end

const RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYValue = Ref{Any}(nothing)
const RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYSet = Ref(false)
function staticGet_DROP_LAYER_FACTORY(::Type{RaceTrackAdjacentDropLayerFactory})
    if !RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYSet[]
        RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYSet[] = true
        RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYValue[] = newRaceTrackAdjacentDropLayerFactory()
    end
    RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYValue[]
end
function staticSet_DROP_LAYER_FACTORY(::Type{RaceTrackAdjacentDropLayerFactory}, value)
    RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYSet[] = true
    RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYValue[] = value
end

function initFieldsRaceTrackAdjacentDropLayerFactory(this::RaceTrackAdjacentDropLayerFactory)
    this.list = nothing
    this.basicArrayListUtil = nothing
    this.list = newBasicArrayListD()
    this.basicArrayListUtil = AllBinary.getInstance(BasicArrayListUtil)
    nothing
end


function initRaceTrackAdjacentDropLayerFactory(this::RaceTrackAdjacentDropLayerFactory)
        initFieldsRaceTrackAdjacentDropLayerFactory(this)
        nothing
        nothing
end

function newRaceTrackAdjacentDropLayerFactory()
    this = RaceTrackAdjacentDropLayerFactory()
    initRaceTrackAdjacentDropLayerFactory(this)
    this
end


function clear(this::RaceTrackAdjacentDropLayerFactory)
        AllBinary.clear(this.list)
        nothing
end


function getInstance(::Type{RaceTrackAdjacentDropLayerFactory})
        return staticGet_DROP_LAYER_FACTORY(RaceTrackAdjacentDropLayerFactory)
end


function getSize(this::RaceTrackAdjacentDropLayerFactory)
        return AllBinary.size(this.list)
end


function getRandomInstance(this::RaceTrackAdjacentDropLayerFactory)
        return (AllBinary.getRandom(this.basicArrayListUtil, this.list))
end


function add(this::RaceTrackAdjacentDropLayerFactory, layerInterfaceFactoryInterface)
        AllBinary.add(this.list, layerInterfaceFactoryInterface)
        nothing
end

