#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview.placement

# extends TileMapPlacementVisitor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AllAnimationsEverywhereTileMapPlacementVisitor <: JObject
    AllAnimationsEverywhereTileMapPlacementVisitor() = new()
end


function initFieldsAllAnimationsEverywhereTileMapPlacementVisitor(this::AllAnimationsEverywhereTileMapPlacementVisitor)
    nothing
end

function initAllAnimationsEverywhereTileMapPlacementVisitor(this::AllAnimationsEverywhereTileMapPlacementVisitor)
    initTileMapPlacementVisitor(this)
    initFieldsAllAnimationsEverywhereTileMapPlacementVisitor(this)
end

function newAllAnimationsEverywhereTileMapPlacementVisitor()
    this = AllAnimationsEverywhereTileMapPlacementVisitor()
    initAllAnimationsEverywhereTileMapPlacementVisitor(this)
    this
end


function visit(this::AllAnimationsEverywhereTileMapPlacementVisitor, lastMap, mapData)
        local size::Int32 = jArrayLength(mapData)
        local size2::Int32 = jArrayLength(mapData[Int32(0) + 1]) - Int32(7)
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            let
                local index2::Int32 = Int32(0)
                while index2 < size2
                try
                mapData[index + 1][index2 + 1] = Int32(1)
                mapData[index + 1][index2 + Int32(1) + 1] = Int32(17)
                mapData[index + 1][index2 + Int32(2) + 1] = Int32(33)
                mapData[index + 1][index2 + Int32(3) + 1] = Int32(49)
                mapData[index + 1][index2 + Int32(4) + 1] = Int32(65)
                mapData[index + 1][index2 + Int32(5) + 1] = Int32(81)
                mapData[index + 1][index2 + Int32(6) + 1] = Int32(97)
                finally
                    index2 += Int32(7)
                end
                end
            end
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

