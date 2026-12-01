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

# extends TopViewCharacterBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PlayerTopViewCharacterBehavior <: JObject
    logUtil::Any
    PlayerTopViewCharacterBehavior() = new()
end


function initFieldsPlayerTopViewCharacterBehavior(this::PlayerTopViewCharacterBehavior)
    this.logUtil = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end

function initPlayerTopViewCharacterBehavior(this::PlayerTopViewCharacterBehavior)
    initTopViewCharacterBehavior(this)
    initFieldsPlayerTopViewCharacterBehavior(this)
end

function newPlayerTopViewCharacterBehavior()
    this = PlayerTopViewCharacterBehavior()
    initPlayerTopViewCharacterBehavior(this)
    this
end


function terrainEvent(this::PlayerTopViewCharacterBehavior, layer, direction, x, y, geographicMapInterfaceArray, geographicMapCellPosition)
        AllBinary.fireEvent(AllBinary.getInstance(TrackingEventHandler), AllBinary.getNextInstance(AllBinary.getInstance(TrackingEventCircularStaticPool), layer))
        nothing
end


function terrainMove(this::PlayerTopViewCharacterBehavior, layer, geographicMapInterfaceArray, x, y)
        local basicGeographicMapUtil = AllBinary.getInstance(BasicGeographicMapUtil)
        AllBinary.setPosition(basicGeographicMapUtil, geographicMapInterfaceArray, x, y)
        nothing
end


function moveIfOnScreen(this::PlayerTopViewCharacterBehavior, layer, ax, ay)
        nothing
        nothing
end


function isTiledLayerMoveable(this::PlayerTopViewCharacterBehavior, terrainTiledLayer, x, y)
        return (AllBinary.getXP(terrainTiledLayer) + AllBinary.getLastWidth(AllBinary.getInstance(DisplayInfoSingleton)) < AllBinary.getWidth(terrainTiledLayer) || x < Int32(0)) && (AllBinary.getXP(terrainTiledLayer) > Int32(0) || x > Int32(0))
end

