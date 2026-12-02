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
# package org.allbinary.input.motion.button
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton

mutable struct CommonButtons <: JObject
    STANDARD_BUTTON_SIZE::Int32
    NORMAL_BUTTON::Any
    LARGE_BUTTON::Any
    CommonButtons() = new(Int32(0), nothing, nothing)
end

const CommonButtons_instanceValue = Ref{Any}(nothing)
const CommonButtons_instanceSet = Ref(false)
function staticGet_instance(::Type{CommonButtons})
    if !CommonButtons_instanceSet[]
        CommonButtons_instanceSet[] = true
        CommonButtons_instanceValue[] = AllBinary.newCommonButtons()
    end
    CommonButtons_instanceValue[]
end
function staticSet_instance(::Type{CommonButtons}, value)
    CommonButtons_instanceSet[] = true
    CommonButtons_instanceValue[] = value
end

function initFieldsCommonButtons(this::CommonButtons)
    
    
    
    nothing
end


function getInstance(::Type{CommonButtons})
        return staticGet_instance(CommonButtons)
end


function initCommonButtons(this::CommonButtons)
        initFieldsCommonButtons(this)
        local displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
        local commonButtonSize::Int32 = (128 % Int32)
        while commonButtonSize > (64 % Int32)
            local totalColumns::Int32 = jDivide(AllBinary.getLastWidth(displayInfo), commonButtonSize)
            local totalRows::Int32 = jDivide(AllBinary.getLastHeight(displayInfo), commonButtonSize)
            local max::Int32 = totalColumns
            if totalRows > max
                max = totalRows
            end
            if max > (9 % Int32)
                break
            end
            commonButtonSize = commonButtonSize >> (1 % Int32)
        end
        this.STANDARD_BUTTON_SIZE = commonButtonSize
        this.NORMAL_BUTTON = AllBinary.newRectangle(AllBinary.getInstance(PointFactory).ZERO_ZERO, this.STANDARD_BUTTON_SIZE, this.STANDARD_BUTTON_SIZE)
        this.LARGE_BUTTON = AllBinary.newRectangle(AllBinary.getInstance(PointFactory).ZERO_ZERO, this.STANDARD_BUTTON_SIZE << (1 % Int32), this.STANDARD_BUTTON_SIZE << (1 % Int32))
        nothing
end

function newCommonButtons()
    initializeJavaClass(CommonButtons)
    this = CommonButtons()
    initCommonButtons(this)
    this
end

