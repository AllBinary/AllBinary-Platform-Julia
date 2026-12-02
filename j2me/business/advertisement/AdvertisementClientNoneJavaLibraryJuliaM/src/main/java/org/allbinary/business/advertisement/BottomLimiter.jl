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
# package org.allbinary.business.advertisement
# java-import org.allbinary.game.GameAdState
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton

mutable struct BottomLimiter <: JObject
    bottom::Int32
    deltaY::Int32
    lower::Int32
    higher::Int32
    BottomLimiter() = new(Int32(0), Int32(0), Int32(0), Int32(0))
end

const BottomLimiter_instanceValue = Ref{Any}(nothing)
const BottomLimiter_instanceSet = Ref(false)
function staticGet_instance(::Type{BottomLimiter})
    if !BottomLimiter_instanceSet[]
        BottomLimiter_instanceSet[] = true
        BottomLimiter_instanceValue[] = AllBinary.newBottomLimiter()
    end
    BottomLimiter_instanceValue[]
end
function staticSet_instance(::Type{BottomLimiter}, value)
    BottomLimiter_instanceSet[] = true
    BottomLimiter_instanceValue[] = value
end

function initFieldsBottomLimiter(this::BottomLimiter)
    
    
    
    
    nothing
end


function getInstance(::Type{BottomLimiter})
        return staticGet_instance(BottomLimiter)
end


function initBottomLimiter(this::BottomLimiter)
        initFieldsBottomLimiter(this)
        nothing
        nothing
end

function newBottomLimiter()
    initializeJavaClass(BottomLimiter)
    this = BottomLimiter()
    initBottomLimiter(this)
    this
end


function init(this::BottomLimiter, lower, higher)
        this.lower = lower
        this.higher = higher
        nothing
end


function update(this::BottomLimiter)
        local displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
        local gameAdState = AllBinary.getCurrentInstance(AllBinary.getInstance(GameAdStateFactory))
        if AllBinary.isShowingAt(gameAdState)
            this.deltaY = this.higher
        else
            this.deltaY = this.lower
        end
        this.bottom = AllBinary.getLastHeight(displayInfo) - this.deltaY
        nothing
end


function getDeltaY(this::BottomLimiter)
        return this.deltaY
end


function getBottom(this::BottomLimiter)
        return this.bottom
end

