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

# extends RaceTracksPathPrinter: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct DynamicRaceTracksPathPrinter <: JObject
    logUtil::Any
    DynamicRaceTracksPathPrinter() = new()
end


function initFieldsDynamicRaceTracksPathPrinter(this::DynamicRaceTracksPathPrinter)
    this.logUtil = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end

function initDynamicRaceTracksPathPrinter(this::DynamicRaceTracksPathPrinter)
    initRaceTracksPathPrinter(this)
    initFieldsDynamicRaceTracksPathPrinter(this)
end

function newDynamicRaceTracksPathPrinter()
    this = DynamicRaceTracksPathPrinter()
    initDynamicRaceTracksPathPrinter(this)
    this
end


function printAllPaths(this::DynamicRaceTracksPathPrinter, raceTrackGeographicMapInterfaceFactoryInterface, pathFindingInfo, size)
        try
            let
                local index::Int32 = Int32(0)
                while index < size
                try
                local geographicMapInterface = AllBinary.getTrackInstance(raceTrackGeographicMapInterfaceFactoryInterface, AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), index))
                local list = AllBinary.createList(AllBinary.getInstance(PathGenerator), geographicMapInterface, AllBinary.getInstance(RaceTrackRoadsGeographicMapCellHistoryFactory), pathFindingInfo, Int32(10))
                Base.println(jstr(jstr("Track ") * jstr(index)))
                AllBinary.printPaths(this, list)
                finally
                    index += Int32(1)
                end
                end
            end
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, commonStrings.PROCESS, e)
        end
        nothing
end

