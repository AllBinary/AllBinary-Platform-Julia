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
# package org.allbinary.game.ag.life
# java-interfaces Life LifeInterface

mutable struct Life <: JObject
    lives::Int16
    startLives::Int16
    maxlives::Int16
    Life() = new(Int16(0), Int16(0), Int16(0))
end

const Life_NO_LIFEValue = Ref{Any}(nothing)
const Life_NO_LIFESet = Ref(false)
function staticGet_NO_LIFE(::Type{Life})
    if !Life_NO_LIFESet[]
        Life_NO_LIFESet[] = true
        Life_NO_LIFEValue[] = AllBinary.createLife(Life)
    end
    Life_NO_LIFEValue[]
end
function staticSet_NO_LIFE(::Type{Life}, value)
    Life_NO_LIFESet[] = true
    Life_NO_LIFEValue[] = value
end

function initFieldsLife(this::Life)
    
    
    
    nothing
end


function createLife(::Type{Life})
        try
            return AllBinary.newLife(jNarrow(Int16, (0 % Int32)), jNarrow(Int16, (0 % Int32)))
        catch e
            throw(jNewException("RuntimeException", ""))
        end
end


function initLife(this::Life, lives, maxlives)
        initFieldsLife(this)
        this.maxlives = maxlives
        if lives > this.maxlives
            throw(jNewException("Exception", "To Many Lives"))
        end
        this.lives = lives
        this.startLives = lives
        nothing
end

function newLife(lives, maxlives)
    initializeJavaClass(Life)
    this = Life()
    initLife(this, lives, maxlives)
    this
end


function get(this::Life)
        return this.lives
end


function set(this::Life, lives)
        this.lives = lives
        nothing
end


function reset(this::Life)
        this.lives = this.startLives
        nothing
end


function add(this::Life, lives)
        if !AllBinary.reachedLimit(this)
            if this.lives + lives <= jNarrow(Int32, AllBinary.getMaxlives(this))
                this.lives = jNarrow(Int16, (this.lives + lives))
            else
                this.lives = AllBinary.getMaxlives(this)
            end
        end
        nothing
end


function isAlive(this::Life)
        if jNarrow(Int32, this.lives) <= (0 % Int32)
            return false
        else
            return true
        end
end


function getMaxlives(this::Life)
        return this.maxlives
end


function reachedLimit(this::Life)
        if this.lives > this.maxlives || jNarrow(Int32, this.lives) < (0 % Int32)
            return true
        else
            return false
        end
end


function deaths(this::Life, lives)
        if !AllBinary.reachedLimit(this)
            if this.lives - lives >= (0 % Int32)
                this.lives = jNarrow(Int16, (this.lives - lives))
            else
                this.lives = (0 % Int32)
            end
        end
        nothing
end


function getStartLives(this::Life)
        return this.startLives
end


function setStartLives(this::Life, startLives)
        this.startLives = startLives
        nothing
end

