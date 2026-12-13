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
# package org.allbinary.media.graphics.geography.map.racetrack

mutable struct FinalPositionRaceTrackFactory <: JObject
    FinalPositionRaceTrackFactory() = new()
end

const FinalPositionRaceTrackFactory_FIRST_POSITIONValue = Ref{Any}(nothing)
const FinalPositionRaceTrackFactory_FIRST_POSITIONSet = Ref(false)
function staticGet_FIRST_POSITION(::Type{FinalPositionRaceTrackFactory})
    if !FinalPositionRaceTrackFactory_FIRST_POSITIONSet[]
        FinalPositionRaceTrackFactory_FIRST_POSITIONSet[] = true
        FinalPositionRaceTrackFactory_FIRST_POSITIONValue[] = (1 % Int32)
    end
    FinalPositionRaceTrackFactory_FIRST_POSITIONValue[]
end
function staticSet_FIRST_POSITION(::Type{FinalPositionRaceTrackFactory}, value)
    FinalPositionRaceTrackFactory_FIRST_POSITIONSet[] = true
    FinalPositionRaceTrackFactory_FIRST_POSITIONValue[] = value
end
const FinalPositionRaceTrackFactory_indexValue = Ref{Any}(nothing)
const FinalPositionRaceTrackFactory_indexSet = Ref(false)
function staticGet_index(::Type{FinalPositionRaceTrackFactory})
    if !FinalPositionRaceTrackFactory_indexSet[]
        FinalPositionRaceTrackFactory_indexSet[] = true
        FinalPositionRaceTrackFactory_indexValue[] = staticGet_FIRST_POSITION(FinalPositionRaceTrackFactory)
    end
    FinalPositionRaceTrackFactory_indexValue[]
end
function staticSet_index(::Type{FinalPositionRaceTrackFactory}, value)
    FinalPositionRaceTrackFactory_indexSet[] = true
    FinalPositionRaceTrackFactory_indexValue[] = value
end

function initFieldsFinalPositionRaceTrackFactory(this::FinalPositionRaceTrackFactory)
    nothing
end


function initFinalPositionRaceTrackFactory(this::FinalPositionRaceTrackFactory)
        initFieldsFinalPositionRaceTrackFactory(this)
        nothing
        nothing
end

function newFinalPositionRaceTrackFactory()
    initializeJavaClass(FinalPositionRaceTrackFactory)
    this = FinalPositionRaceTrackFactory()
    initFinalPositionRaceTrackFactory(this)
    this
end


function getInstance(::Type{FinalPositionRaceTrackFactory})
    let jLock = jMonitor(FinalPositionRaceTrackFactory).lock
        Base.lock(jLock)
        try
        return (let old = staticGet_index(FinalPositionRaceTrackFactory); staticSet_index(FinalPositionRaceTrackFactory, old + Int32(1)); old end)
        finally
            Base.unlock(jLock)
        end
    end
end


function reset(::Type{FinalPositionRaceTrackFactory})
    let jLock = jMonitor(FinalPositionRaceTrackFactory).lock
        Base.lock(jLock)
        try
        staticSet_index(FinalPositionRaceTrackFactory, staticGet_FIRST_POSITION(FinalPositionRaceTrackFactory))
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end

