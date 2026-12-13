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
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.logic.communication.log.PreLogUtil
# java-import org.allbinary.string.CommonLabels

mutable struct RaceTracksPathPrinter <: JObject
    RaceTracksPathPrinter() = new()
end


function initFieldsRaceTracksPathPrinter(this::RaceTracksPathPrinter)
    nothing
end

function initRaceTracksPathPrinter(this::RaceTracksPathPrinter)
    initFieldsRaceTracksPathPrinter(this)
end

function newRaceTracksPathPrinter()
    this = RaceTracksPathPrinter()
    initRaceTracksPathPrinter(this)
    this
end


function printPath(this::RaceTracksPathPrinter, list::jOverloadType(:BasicArrayList))
        local size::Int32 = AllBinary.size(list)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            local anyType = AllBinary.get(list, index)
            AllBinary.put(PreLogUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), "pathList.add(cellPositionFactory.getInstance"), AllBinary.toString(anyType)), ");")), this, "printPath")
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function printPaths(this::RaceTracksPathPrinter, list::jOverloadType(:BasicArrayList))
        local size::Int32 = AllBinary.size(list)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            Base.println(jstr(AllBinary.toString(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.newStringMaker(), " Path "), index), AllBinary.getInstance(CommonLabels).COLON_SEP))))
            AllBinary.printPath(this, (AllBinary.get(list, index)))
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

