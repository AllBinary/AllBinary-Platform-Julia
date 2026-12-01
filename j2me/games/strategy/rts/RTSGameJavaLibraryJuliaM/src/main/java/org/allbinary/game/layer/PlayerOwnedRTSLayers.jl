#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer

mutable struct PlayerOwnedRTSLayers <: JObject
    rtsLayerList::Any
    PlayerOwnedRTSLayers() = new()
end


function initFieldsPlayerOwnedRTSLayers(this::PlayerOwnedRTSLayers)
    this.rtsLayerList = nothing
    this.rtsLayerList = newBasicArrayListD()
    nothing
end

function initPlayerOwnedRTSLayers(this::PlayerOwnedRTSLayers)
    initFieldsPlayerOwnedRTSLayers(this)
end

function newPlayerOwnedRTSLayers()
    this = PlayerOwnedRTSLayers()
    initPlayerOwnedRTSLayers(this)
    this
end


function toString(this::PlayerOwnedRTSLayers)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, "All: ")
        AllBinary.appendint(stringBuffer, AllBinary.size(this.rtsLayerList))
        return AllBinary.toString(stringBuffer)
end

