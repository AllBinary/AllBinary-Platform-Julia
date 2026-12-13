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
# package org.allbinary.game.input
# java-import org.allbinary.game.layer.RTSLayer
# java-import org.allbinary.graphics.form.ScrollSelectionForm
# java-interfaces RTSLayerFormFactory RTSLayerFormFactoryInterface

mutable struct RTSLayerFormFactory <: JObject
    RTSLayerFormFactory() = new()
end


function initFieldsRTSLayerFormFactory(this::RTSLayerFormFactory)
    nothing
end

function initRTSLayerFormFactory(this::RTSLayerFormFactory)
    initFieldsRTSLayerFormFactory(this)
end

function newRTSLayerFormFactory()
    this = RTSLayerFormFactory()
    initRTSLayerFormFactory(this)
    this
end


function getInstance(this::RTSLayerFormFactory, rtsLayer::jOverloadType(:RTSLayer))
        throw(jNewException("RuntimeException", ""))
end

