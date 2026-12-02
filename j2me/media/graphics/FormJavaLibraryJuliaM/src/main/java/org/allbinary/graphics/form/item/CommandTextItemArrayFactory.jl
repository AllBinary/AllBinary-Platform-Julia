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
# package org.allbinary.graphics.form.item
# java-import javax.microedition.lcdui.Command
# java-import javax.microedition.lcdui.ImageItem
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.graphics.form.ScreenInfo
# java-import org.allbinary.logic.VectorUtil
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.logic.util.visitor.Visitor
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

mutable struct CommandTextItemArrayFactory <: JObject
    list::Any
    visitorInterface::Any
    CommandTextItemArrayFactory() = new(nothing, nothing)
end


function initFieldsCommandTextItemArrayFactory(this::CommandTextItemArrayFactory)
    this.list = AllBinary.newBasicArrayListD()
    
    nothing
end


function initCommandTextItemArrayFactory(this::CommandTextItemArrayFactory, visitorInterface::jOverloadType(:Visitor))
        initFieldsCommandTextItemArrayFactory(this)
        this.visitorInterface = visitorInterface
        nothing
end

function newCommandTextItemArrayFactory(visitorInterface::jOverloadType(:Visitor))
    initializeJavaClass(CommandTextItemArrayFactory)
    this = CommandTextItemArrayFactory()
    initCommandTextItemArrayFactory(this, visitorInterface)
    this
end


function getInstance(this::CommandTextItemArrayFactory, vector, backgroundBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
        local vectorUtil = AllBinary.getInstance(VectorUtil)
        local size::Int32 = AllBinary.getSize(vectorUtil, vector)
        AllBinary.clear(this.list)
        local textItem = nothing
        local priorityLimit::Int32 = (7 % Int32)
        local displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
        local isLargeEnoughDisplayForBigMenu::Bool = (AllBinary.isPortrait(displayInfo) && AllBinary.getLastHeight(displayInfo) >= AllBinary.getInstance(ScreenInfo).MEDIUM_WIDTH) || (!AllBinary.isPortrait(displayInfo) && AllBinary.getLastWidth(displayInfo) >= AllBinary.getInstance(ScreenInfo).MEDIUM_WIDTH)
        if !isLargeEnoughDisplayForBigMenu && size > (3 % Int32)
            priorityLimit = (3 % Int32)
        end
        local command = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            command = (AllBinary.elementAt(vectorUtil, vector, index))
            if AllBinary.getPriority(command) < priorityLimit
                local aBoolean = (AllBinary.visit(this.visitorInterface, command))
                if AllBinary.booleanValue(aBoolean)
                    textItem = AllBinary.newCommandTextItem(command, staticGet_LAYOUT_DEFAULT(ImageItem), AllBinary.getInstance(StringUtil).EMPTY_STRING, backgroundBasicColor, foregroundBasicColor)
                    AllBinary.add(this.list, textItem)
                end
            end
            finally
                index += Int32(1)
            end
            end
        end
        local textItemArray = jNewArray(Any, AllBinary.size(this.list), nothing)
        local size2::Int32 = jArrayLength(textItemArray)
        let
            index = (0 % Int32)
            while index < size2
            try
            textItemArray[index + 1] = (this.list.objectArray[index + 1])
            finally
                index += Int32(1)
            end
            end
        end
        return textItemArray
end

