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
# package org.allbinary.game.layer
# java-import javax.microedition.lcdui.Image
# java-import javax.microedition.lcdui.game.Sprite
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.communication.log.LogUtil
# java-interfaces SpriteFactory SpriteFactoryInterface

mutable struct SpriteFactory <: JObject
    logUtil::Any
    SpriteFactory() = new(nothing)
end

const SpriteFactory_instanceValue = Ref{Any}(nothing)
const SpriteFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{SpriteFactory})
    if !SpriteFactory_instanceSet[]
        SpriteFactory_instanceSet[] = true
        SpriteFactory_instanceValue[] = AllBinary.newSpriteFactory()
    end
    SpriteFactory_instanceValue[]
end
function staticSet_instance(::Type{SpriteFactory}, value)
    SpriteFactory_instanceSet[] = true
    SpriteFactory_instanceValue[] = value
end

function initFieldsSpriteFactory(this::SpriteFactory)
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end

function initSpriteFactory(this::SpriteFactory)
    initFieldsSpriteFactory(this)
end

function newSpriteFactory()
    this = SpriteFactory()
    initSpriteFactory(this)
    this
end


function getInstance(::Type{SpriteFactory})
        return staticGet_instance(SpriteFactory)
end


function createSprite(this::SpriteFactory, image::jOverloadType(:Image), frameWidth, frameHeight)
        return AllBinary.newSprite(image, frameWidth, frameHeight)
end

