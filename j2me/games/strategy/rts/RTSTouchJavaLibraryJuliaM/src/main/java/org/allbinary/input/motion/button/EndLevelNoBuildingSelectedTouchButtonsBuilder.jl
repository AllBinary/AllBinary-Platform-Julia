#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2007 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

# extends TouchButtonsListBuilder: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct EndLevelNoBuildingSelectedTouchButtonsBuilder <: JObject
    logUtil::Any
    EndLevelNoBuildingSelectedTouchButtonsBuilder() = new()
end


function initFieldsEndLevelNoBuildingSelectedTouchButtonsBuilder(this::EndLevelNoBuildingSelectedTouchButtonsBuilder)
    this.logUtil = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end

function initEndLevelNoBuildingSelectedTouchButtonsBuilder(this::EndLevelNoBuildingSelectedTouchButtonsBuilder)
    initTouchButtonsListBuilder(this)
    initFieldsEndLevelNoBuildingSelectedTouchButtonsBuilder(this)
end

function newEndLevelNoBuildingSelectedTouchButtonsBuilder()
    this = EndLevelNoBuildingSelectedTouchButtonsBuilder()
    initEndLevelNoBuildingSelectedTouchButtonsBuilder(this)
    this
end


function getList(this::EndLevelNoBuildingSelectedTouchButtonsBuilder)
        try
            AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            local list = newBasicArrayListD()
            AllBinary.addAllList(list, AllBinary.getList(newBasicTouchButtonsBuilder()))
            AllBinary.addAllList(list, AllBinary.getList(newBuildingScrollTouchButtonsBuilder()))
            AllBinary.addList(this, list)
            return list
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            return AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
        end
end

