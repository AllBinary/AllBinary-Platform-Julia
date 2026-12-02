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
# package org.allbinary.game.ag.layer.pickup.health
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerFactoryInterface
# java-interfaces HealLayerFactory AllBinaryLayerFactoryInterface

mutable struct HealLayerFactory <: JObject
    HealLayerFactory() = new()
end


function initFieldsHealLayerFactory(this::HealLayerFactory)
    nothing
end

function initHealLayerFactory(this::HealLayerFactory)
    initFieldsHealLayerFactory(this)
end

function newHealLayerFactory()
    this = HealLayerFactory()
    initHealLayerFactory(this)
    this
end


function getInstance(this::HealLayerFactory)
        return AllBinary.newHealLayer()
end

