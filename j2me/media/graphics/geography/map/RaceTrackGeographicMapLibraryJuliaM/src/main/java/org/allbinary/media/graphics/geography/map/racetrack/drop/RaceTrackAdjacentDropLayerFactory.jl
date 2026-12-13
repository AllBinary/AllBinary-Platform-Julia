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
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.util.BasicArrayListUtil
# java-import org.allbinary.layer.LayerInterfaceFactoryInterface

mutable struct RaceTrackAdjacentDropLayerFactory <: JObject
    list_pRaceTrackAdjacentDropLayerFactory::Any
    basicArrayListUtil_pRaceTrackAdjacentDropLayerFactory::Any
    RaceTrackAdjacentDropLayerFactory() = new(nothing, nothing)
end

const RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYValue = Ref{Any}(nothing)
const RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYSet = Ref(false)
function staticGet_DROP_LAYER_FACTORY(::Type{RaceTrackAdjacentDropLayerFactory})
    if !RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYSet[]
        RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYSet[] = true
        RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYValue[] = AllBinary.newRaceTrackAdjacentDropLayerFactory()
    end
    RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYValue[]
end
function staticSet_DROP_LAYER_FACTORY(::Type{RaceTrackAdjacentDropLayerFactory}, value)
    RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYSet[] = true
    RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYValue[] = value
end

function initFieldsRaceTrackAdjacentDropLayerFactory(this::RaceTrackAdjacentDropLayerFactory)
    this.list_pRaceTrackAdjacentDropLayerFactory = AllBinary.newBasicArrayListD()
    this.basicArrayListUtil_pRaceTrackAdjacentDropLayerFactory = AllBinary.getInstance(BasicArrayListUtil)
    nothing
end


function initRaceTrackAdjacentDropLayerFactory(this::RaceTrackAdjacentDropLayerFactory)
        initFieldsRaceTrackAdjacentDropLayerFactory(this)
        nothing
        nothing
end

function newRaceTrackAdjacentDropLayerFactory()
    initializeJavaClass(RaceTrackAdjacentDropLayerFactory)
    this = RaceTrackAdjacentDropLayerFactory()
    initRaceTrackAdjacentDropLayerFactory(this)
    this
end


function clear(this::RaceTrackAdjacentDropLayerFactory)
        AllBinary.clear(this.list_pRaceTrackAdjacentDropLayerFactory)
        nothing
end


function getInstance(::Type{RaceTrackAdjacentDropLayerFactory})
        return staticGet_DROP_LAYER_FACTORY(RaceTrackAdjacentDropLayerFactory)
end


function getSize(this::RaceTrackAdjacentDropLayerFactory)
        return AllBinary.size(this.list_pRaceTrackAdjacentDropLayerFactory)
end


function getRandomInstance(this::RaceTrackAdjacentDropLayerFactory)
        return (AllBinary.getRandom(this.basicArrayListUtil_pRaceTrackAdjacentDropLayerFactory, this.list_pRaceTrackAdjacentDropLayerFactory))
end


function add(this::RaceTrackAdjacentDropLayerFactory, layerInterfaceFactoryInterface::jOverloadType(:LayerInterfaceFactoryInterface))
        AllBinary.add(this.list_pRaceTrackAdjacentDropLayerFactory, layerInterfaceFactoryInterface)
        nothing
end

