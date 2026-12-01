#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview

# extends FrictionProperties: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CharacterFrictionProperties <: JObject
    WATER_FRICTION_NOMINATOR::Int32
    AIR_FRICTION_NOMINATOR::Int32
    COLLISION_FRICTION_NOMINATOR::Int32
    CharacterFrictionProperties() = new()
end


function initFieldsCharacterFrictionProperties(this::CharacterFrictionProperties)
    this.WATER_FRICTION_NOMINATOR = Int32(0)
    this.AIR_FRICTION_NOMINATOR = Int32(0)
    this.COLLISION_FRICTION_NOMINATOR = Int32(0)
    
    
    
    nothing
end


function initCharacterFrictionProperties(this::CharacterFrictionProperties, airFriction, waterFriction, collisionFriction)
        initFrictionProperties(this)
        initFieldsCharacterFrictionProperties(this)
        this.AIR_FRICTION_NOMINATOR = AllBinary.getFrictionDenominator(FrictionData) - airFriction
        this.COLLISION_FRICTION_NOMINATOR = AllBinary.getFrictionDenominator(FrictionData) - collisionFriction
        this.WATER_FRICTION_NOMINATOR = AllBinary.getFrictionDenominator(FrictionData) - waterFriction
        nothing
end

function newCharacterFrictionProperties(airFriction, waterFriction, collisionFriction)
    this = CharacterFrictionProperties()
    initCharacterFrictionProperties(this, airFriction, waterFriction, collisionFriction)
    this
end


function getWATER_FRICTION_NOMINATOR(this::CharacterFrictionProperties)
        return this.WATER_FRICTION_NOMINATOR
end


function getAIR_FRICTION_NOMINATOR(this::CharacterFrictionProperties)
        return this.AIR_FRICTION_NOMINATOR
end


function getCOLLISION_FRICTION_NOMINATOR(this::CharacterFrictionProperties)
        return this.COLLISION_FRICTION_NOMINATOR
end

