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
# package org.allbinary.game.layer

mutable struct RTSScrollSelectionFormFactory <: JObject
    RTSScrollSelectionFormFactory() = new()
end


function initFieldsRTSScrollSelectionFormFactory(this::RTSScrollSelectionFormFactory)
    nothing
end

function initRTSScrollSelectionFormFactory(this::RTSScrollSelectionFormFactory)
    initFieldsRTSScrollSelectionFormFactory(this)
end

function newRTSScrollSelectionFormFactory()
    this = RTSScrollSelectionFormFactory()
    initRTSScrollSelectionFormFactory(this)
    this
end


function getInstance(::Type{RTSScrollSelectionFormFactory}, formLabel, items)
        local basicColorFactory = AllBinary.getInstance(BasicColorFactory)
        local touchButtonLocationHelper = newTouchButtonLocationHelper()
        local displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
        local menuX::Int32 = AllBinary.getInstance(CommonButtons).STANDARD_BUTTON_SIZE + AllBinary.getColumnsRemainderHalf(touchButtonLocationHelper)
        local width::Int32 = AllBinary.getLastWidth(displayInfo) - (menuX * Int32(2))
        local menuRectangle = newRectangle(AllBinary.createXY(AllBinary.getInstance(PointFactory), menuX, Int32(16)), width, AllBinary.getInstance(CommonButtons).STANDARD_BUTTON_SIZE)
        return AllBinary.createForm(MultipleScrollSelectionHorizontalForm, formLabel, items, menuRectangle, AllBinary.getInstance(FormTypeFactory).HORIZONTAL_FORM, Int32(0), basicColorFactory.BLACK, basicColorFactory.WHITE)
end

