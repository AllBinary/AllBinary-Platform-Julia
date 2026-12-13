#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital

mutable struct Capital <: JObject
    value_pCapital::Int32
    Capital() = new(Int32(0))
end


function initFieldsCapital(this::Capital)
    
    nothing
end


function initCapital(this::Capital)
        initFieldsCapital(this)
        nothing
        nothing
end

function newCapital()
    initializeJavaClass(Capital)
    this = Capital()
    initCapital(this)
    this
end


function getTotalMoney(this::Capital)
        return this.value_pCapital
end


function removeMoney(this::Capital, points)
        this.value_pCapital -= points
        nothing
end


function addMoney(this::Capital, points)
        this.value_pCapital += points
        nothing
end

