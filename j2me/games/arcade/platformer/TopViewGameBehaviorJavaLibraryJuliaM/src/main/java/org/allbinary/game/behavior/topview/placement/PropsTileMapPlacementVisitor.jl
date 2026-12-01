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
mutable struct PropsTileMapPlacementVisitor <: JObject
    logUtil::Any
    randomFactory::Any
    PropsTileMapPlacementVisitor() = new()
end


function initFieldsPropsTileMapPlacementVisitor(this::PropsTileMapPlacementVisitor)
    this.logUtil = nothing
    this.randomFactory = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.randomFactory = AllBinary.getInstance(MyRandomFactory)
    nothing
end

function initPropsTileMapPlacementVisitor(this::PropsTileMapPlacementVisitor)
    initTileMapPlacementVisitor(this)
    initFieldsPropsTileMapPlacementVisitor(this)
end

function newPropsTileMapPlacementVisitor()
    this = PropsTileMapPlacementVisitor()
    initPropsTileMapPlacementVisitor(this)
    this
end


function visit(this::PropsTileMapPlacementVisitor, lastMap, mapData)
        local layerIndex::Int32 = Int32(0)
        local tileLayer = ((AllBinary.getLayer(lastMap, layerIndex)))
        local mapArray = AllBinary.getMapArray(tileLayer)
        local size::Int32 = jArrayLength(mapData)
        local size2::Int32 = jArrayLength(mapData[Int32(0) + 1])
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            let
                local index2::Int32 = Int32(0)
                while index2 < size2
                try
                if mapArray[index + 1][index2 + 1] == Int32(14)
                    nothing
                else
                    AllBinary.visit2(this, mapArray, mapData, index, index2)
                end
                if index % Int32(7) == Int32(0)
                    if mapArray[index + 1][index2 + 1] == Int32(19)
                        randomInt = AllBinary.getAbsoluteNextIntAllowZero(this.randomFactory, Int32(3))
                        if randomInt == Int32(0)
                            mapData[index + 1][index2 + 1] = Int32(1)
                        elseif randomInt == Int32(1)
                            mapData[index + 1][index2 + 1] = Int32(81)
                        elseif randomInt == Int32(2)
                            mapData[index + 1][index2 + 1] = Int32(97)
                        end
                    elseif mapArray[index + 1][index2 + 1] == Int32(17)
                        local randomInt::Int32 = AllBinary.getAbsoluteNextIntAllowZero(this.randomFactory, Int32(3))
                        if randomInt == Int32(0)
                            mapData[index + 1][index2 + 1] = Int32(17)
                        elseif randomInt == Int32(1)
                            mapData[index + 1][index2 + 1] = Int32(81)
                        elseif randomInt == Int32(2)
                            mapData[index + 1][index2 + 1] = Int32(97)
                        end
                    end
                end
                if index2 % Int32(7) == Int32(0)
                    if mapArray[index + 1][index2 + 1] == Int32(34)
                        randomInt = AllBinary.getAbsoluteNextIntAllowZero(this.randomFactory, Int32(4))
                        if randomInt == Int32(0)
                            mapData[index + 1][index2 + 1] = Int32(33)
                        elseif randomInt == Int32(1)
                            mapData[index + 1][index2 + 1] = Int32(65)
                        elseif randomInt == Int32(2)
                            mapData[index + 1][index2 + 1] = Int32(81)
                        elseif randomInt == Int32(3)
                            mapData[index + 1][index2 + 1] = Int32(97)
                        end
                    end
                end
                finally
                    index2 += Int32(1)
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


function visit2(this::PropsTileMapPlacementVisitor, mapArray, mapData, index, index2)
        local commonStrings = AllBinary.getInstance(CommonStrings)
        local countX::Int32 = Int32(0)
        local countY::Int32 = Int32(0)
        local index3::Int32 = index - Int32(1)
        let
            local index4::Int32 = index2 - Int32(1)
            while index4 > Int32(0)
            try
            index3 -= Int32(1)
            if index3 < Int32(0) || index4 < Int32(0)
                return
            end
            if mapArray[index3 + 1][index4 + 1] != Int32(14) || mapData[index3 + 1][index4 + 1] != Int32(0)
                if countX > Int32(10) && countY > Int32(10)
                    let
                        local index5::Int32 = index3 + Int32(1)
                        while index5 < index - Int32(1)
                        try
                        let
                            local index6::Int32 = index4 + Int32(1)
                            while index6 < index2 - Int32(1)
                            try
                            if mapArray[index5 + 1][index6 + 1] != Int32(14) || mapData[index5 + 1][index6 + 1] != Int32(0)
                                return
                            end
                            finally
                                index6 += Int32(1)
                            end
                            end
                        end
                        finally
                            index5 += Int32(1)
                        end
                        end
                    end
                    local x::Int32 = index - (countX ÷ Int32(2))
                    local y::Int32 = index2 - (countY ÷ Int32(2))
                    if x >= Int32(0) && y >= Int32(0) && x < jArrayLength(mapData) && y < jArrayLength(mapData[Int32(0) + 1])
                        nothing
                    end
                end
                return
            end
            countY += Int32(1)
            countX += Int32(1)
            finally
                index4 -= Int32(1)
            end
            end
        end
        nothing
end

