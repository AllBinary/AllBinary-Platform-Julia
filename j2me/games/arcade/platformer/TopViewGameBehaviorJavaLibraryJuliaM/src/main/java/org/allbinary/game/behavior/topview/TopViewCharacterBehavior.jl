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
# package org.allbinary.game.behavior.topview

mutable struct TopViewCharacterBehavior <: JObject
    TopViewCharacterBehavior() = new()
end


function initFieldsTopViewCharacterBehavior(this::TopViewCharacterBehavior)
    nothing
end

function initTopViewCharacterBehavior(this::TopViewCharacterBehavior)
    initFieldsTopViewCharacterBehavior(this)
end

function newTopViewCharacterBehavior()
    this = TopViewCharacterBehavior()
    initTopViewCharacterBehavior(this)
    this
end


function terrainEvent(this::TopViewCharacterBehavior, layer, direction, x, y, geographicMapInterfaceArray, geographicMapCellPosition)
        nothing
        nothing
end


function terrainMove(this::TopViewCharacterBehavior, layer, geographicMapInterfaceArray, x, y)
        nothing
        nothing
end


function hasSolidBlock(this::TopViewCharacterBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray)
        local size::Int32 = jArrayLength(geographicMapInterfaceArray)
        local basicTopViewGeographicMapCellTypeFactory = nothing
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            basicTopViewGeographicMapCellTypeFactory = (AllBinary.getGeographicMapCellTypeFactory(geographicMapInterfaceArray[index + 1]))
            if AllBinary.isType(basicTopViewGeographicMapCellTypeFactory.BLOCK_CELL_TYPE, geographicMapCellTypeArray[index + 1])
                return true
            end
            finally
                index += Int32(1)
            end
            end
        end
        return false
end

