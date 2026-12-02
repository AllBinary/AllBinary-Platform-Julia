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
# package org.allbinary.game.paint.help
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.input.GameKey
# java-import org.allbinary.game.input.GameKeyFactory
# java-import org.allbinary.game.input.Input
# java-import org.allbinary.game.input.PlatformInputMappingFactory
# java-import org.allbinary.game.input.mapping.GameInputMapping
# java-import org.allbinary.game.input.mapping.PersistentInputMapping
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.color.BasicColorUtil
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.string.CommonLabels
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.util.BasicArrayList

# extends HelpPaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct InputMappingHelpPaintable <: JObject
    logUtil::Any
    commonStrings::Any
    commonSeps::Any
    stringUtil::Any
    basicColorFactory::Any
    NONE::Any
    EMPTY_STRING::Any
    gameInputMappingArray::Any
    keyMappingArray::Any
    actionBasicColor::Any
    inputBasicColorArray::Any
    selectedBasicColor::Any
    updateMyFontProperties::Any
    InputMappingHelpPaintable() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const InputMappingHelpPaintable_ANDValue = Ref{Any}(nothing)
const InputMappingHelpPaintable_ANDSet = Ref(false)
function staticGet_AND(::Type{InputMappingHelpPaintable})
    if !InputMappingHelpPaintable_ANDSet[]
        InputMappingHelpPaintable_ANDSet[] = true
        InputMappingHelpPaintable_ANDValue[] = " and "
    end
    InputMappingHelpPaintable_ANDValue[]
end
function staticSet_AND(::Type{InputMappingHelpPaintable}, value)
    InputMappingHelpPaintable_ANDSet[] = true
    InputMappingHelpPaintable_ANDValue[] = value
end
const InputMappingHelpPaintable_SEPValue = Ref{Any}(nothing)
const InputMappingHelpPaintable_SEPSet = Ref(false)
function staticGet_SEP(::Type{InputMappingHelpPaintable})
    if !InputMappingHelpPaintable_SEPSet[]
        InputMappingHelpPaintable_SEPSet[] = true
        InputMappingHelpPaintable_SEPValue[] = ", "
    end
    InputMappingHelpPaintable_SEPValue[]
end
function staticSet_SEP(::Type{InputMappingHelpPaintable}, value)
    InputMappingHelpPaintable_SEPSet[] = true
    InputMappingHelpPaintable_SEPValue[] = value
end
const InputMappingHelpPaintable_MORE_THAN_TWO_IN_LIST_ANDValue = Ref{Any}(nothing)
const InputMappingHelpPaintable_MORE_THAN_TWO_IN_LIST_ANDSet = Ref(false)
function staticGet_MORE_THAN_TWO_IN_LIST_AND(::Type{InputMappingHelpPaintable})
    if !InputMappingHelpPaintable_MORE_THAN_TWO_IN_LIST_ANDSet[]
        InputMappingHelpPaintable_MORE_THAN_TWO_IN_LIST_ANDSet[] = true
        InputMappingHelpPaintable_MORE_THAN_TWO_IN_LIST_ANDValue[] = ", and "
    end
    InputMappingHelpPaintable_MORE_THAN_TWO_IN_LIST_ANDValue[]
end
function staticSet_MORE_THAN_TWO_IN_LIST_AND(::Type{InputMappingHelpPaintable}, value)
    InputMappingHelpPaintable_MORE_THAN_TWO_IN_LIST_ANDSet[] = true
    InputMappingHelpPaintable_MORE_THAN_TWO_IN_LIST_ANDValue[] = value
end

function initFieldsInputMappingHelpPaintable(this::InputMappingHelpPaintable)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    this.commonSeps = AllBinary.getInstance(CommonSeps)
    this.stringUtil = AllBinary.getInstance(StringUtil)
    this.basicColorFactory = AllBinary.getInstance(BasicColorFactory)
    this.NONE = AllBinary.getInstance(GameKeyFactory).NONE
    this.EMPTY_STRING = AllBinary.getInstance(StringUtil).EMPTY_STRING
    
    this.keyMappingArray = jNewArray(Any, (0 % Int32), nothing)
    this.actionBasicColor = AllBinary.getInstance(BasicColorUtil).ZERO_ARRAY
    this.inputBasicColorArray = jNewArrayOf(Vector{Any}, (0 % Int32), () -> jNewArray(Any, (0 % Int32), nothing))
    
    this.updateMyFontProperties = AllBinary.newUpdateMyFontProperties()
    nothing
end


function initInputMappingHelpPaintable(this::InputMappingHelpPaintable, gameInputMappingArray, backgroundBasicColor::jOverloadType(:BasicColor), basicColor::jOverloadType(:BasicColor))
        jInitBase(:HelpPaintable, this, "Input Mapping", backgroundBasicColor, basicColor)
        initFieldsInputMappingHelpPaintable(this)
        this.gameInputMappingArray = gameInputMappingArray
        AllBinary.update(this, this.NONE, this.NONE)
        if backgroundBasicColor === this.basicColorFactory.WHITE || basicColor === this.basicColorFactory.WHITE
            this.selectedBasicColor = this.basicColorFactory.RED
        else
            this.selectedBasicColor = this.basicColorFactory.WHITE
        end
        nothing
end

function newInputMappingHelpPaintable(gameInputMappingArray, backgroundBasicColor::jOverloadType(:BasicColor), basicColor::jOverloadType(:BasicColor))
    initializeJavaClass(InputMappingHelpPaintable)
    this = InputMappingHelpPaintable()
    initInputMappingHelpPaintable(this, gameInputMappingArray, backgroundBasicColor, basicColor)
    this
end


function updateMeasurement(this::InputMappingHelpPaintable, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        local updateMyFontProperties = AllBinary.newUpdateMyFontProperties()
        updateMyFontProperties.charHeight = AllBinary.getHeight(font)
        local stringMaker = AllBinary.newStringMaker()
        local inputInfo = this.inputInfo
        local size::Int32 = jArrayLength(inputInfo)
        updateMyFontProperties.actionStringArray = jNewArray(Any, size, nothing)
        updateMyFontProperties.keymappingBeginWidthArray = jNewArray(Int32, size, Int32(0))
        updateMyFontProperties.actionStringDeltaXArray = jNewArray(Int32, size, Int32(0))
        updateMyFontProperties.inputDeltaXArray = jNewArrayOf(Vector{Int32}, size, () -> jNewArray(Int32, (0 % Int32), Int32(0)))
        updateMyFontProperties.sepArray = jNewArrayOf(Vector{Any}, size, () -> jNewArray(Any, (0 % Int32), nothing))
        updateMyFontProperties.sepWidthArray = jNewArrayOf(Vector{Int32}, size, () -> jNewArray(Int32, (0 % Int32), Int32(0)))
        local list = nothing
        local keyMappings = nothing
        local actionString = nothing
        local input = nothing
        local size2::Int32 = (0 % Int32)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            list = this.keyMappingArray[index + 1]
            keyMappings = AllBinary.get(this, list)
            AllBinary.delete(stringMaker, (0 % Int32), AllBinary.length(stringMaker))
            actionString = AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(stringMaker, inputInfo[index + 1]), this.commonSeps.COLON), this.commonSeps.SPACE), this.commonSeps.SPACE))
            updateMyFontProperties.actionStringArray[index + 1] = actionString
            AllBinary.delete(stringMaker, (0 % Int32), AllBinary.length(stringMaker))
            updateMyFontProperties.keymappingBeginWidthArray[index + 1] = (AllBinary.stringWidth(font, AllBinary.toString(AllBinary.append(AllBinary.append(stringMaker, updateMyFontProperties.actionStringArray[index + 1]), keyMappings))) >> (1 % Int32))
            updateMyFontProperties.actionStringDeltaXArray[index + 1] = AllBinary.stringWidth(font, actionString)
            size2 = AllBinary.size(list)
            updateMyFontProperties.inputDeltaXArray[index + 1] = jNewArray(Int32, size2, Int32(0))
            updateMyFontProperties.sepArray[index + 1] = jNewArray(Any, size2, nothing)
            updateMyFontProperties.sepWidthArray[index + 1] = jNewArray(Int32, size2, Int32(0))
            let
                local index2::Int32 = (0 % Int32)
                while index2 < size2
                try
                input = (list.objectArray[index2 + 1])
                updateMyFontProperties.inputDeltaXArray[index + 1][index2 + 1] = AllBinary.stringWidth(font, AllBinary.getName(input))
                updateMyFontProperties.sepArray[index + 1][index2 + 1] = this.EMPTY_STRING
                if index2 + (1 % Int32) < AllBinary.size(list)
                    if AllBinary.size(list) == (2 % Int32)
                        updateMyFontProperties.sepArray[index + 1][index2 + 1] = staticGet_AND(InputMappingHelpPaintable)
                    else
                        if index2 + (2 % Int32) == AllBinary.size(list)
                            updateMyFontProperties.sepArray[index + 1][index2 + 1] = staticGet_MORE_THAN_TWO_IN_LIST_AND(InputMappingHelpPaintable)
                        else
                            updateMyFontProperties.sepArray[index + 1][index2 + 1] = staticGet_SEP(InputMappingHelpPaintable)
                        end
                    end
                end
                if updateMyFontProperties.sepArray[index + 1][index2 + 1] != this.EMPTY_STRING
                    updateMyFontProperties.sepWidthArray[index + 1][index2 + 1] = AllBinary.stringWidth(font, updateMyFontProperties.sepArray[index + 1][index2 + 1])
                end
                finally
                    index2 += Int32(1)
                end
                end
            end
            finally
                index += Int32(1)
            end
            end
        end
        this.updateMyFontProperties = updateMyFontProperties
        jSuperInvoke(AllBinary.updateMeasurement, HelpPaintable, this, graphics)
        nothing
end


function update(this::InputMappingHelpPaintable, selectedGameKey::jOverloadType(:GameKey), selectedInput::jOverloadType(:Input))
        local stringMaker = AllBinary.newStringMaker()
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(stringMaker, AllBinary.getInstance(CommonLabels).START_LABEL), "selected GameKey: "), AllBinary.toString(this.stringUtil, selectedGameKey)), " Input: "), AllBinary.toString(this.stringUtil, selectedInput))), this, this.commonStrings.UPDATE)
        local gameKeyMapping = AllBinary.getPersistentInputMappingInstance(AllBinary.getInstance(PlatformInputMappingFactory))
        local size::Int32 = jArrayLength(this.gameInputMappingArray)
        local keyInfo = jNewArray(Any, size, nothing)
        local keyMappingArray = jNewArray(Any, size, nothing)
        local actionBasicColor = jNewArray(Any, size, nothing)
        local inputBasicColorArray = jNewArray(Any, size, nothing)
        local gameInputMapping = nothing
        local gameKey = nothing
        local list = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            gameInputMapping = this.gameInputMappingArray[index + 1]
            gameKey = AllBinary.getGameKey(gameInputMapping)
            list = AllBinary.getMappedInput(AllBinary.getInputMapping(gameKeyMapping), gameKey)
            local size2::Int32 = AllBinary.size(list)
            inputBasicColorArray[index + 1] = jNewArray(Any, size2, nothing)
            let
                local index2::Int32 = (0 % Int32)
                while index2 < size2
                try
                inputBasicColorArray[index + 1][index2 + 1] = this.basicColor
                finally
                    index2 += Int32(1)
                end
                end
            end
            if gameKey === selectedGameKey
                AllBinary.delete(stringMaker, (0 % Int32), AllBinary.length(stringMaker))
                AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(stringMaker, "Found: selected GameKey: "), AllBinary.toString(this.stringUtil, selectedGameKey))), this, this.commonStrings.UPDATE)
                actionBasicColor[index + 1] = this.selectedBasicColor
                local indexOfSelectedInput::Int32 = AllBinary.indexOf(list, selectedInput)
                if indexOfSelectedInput >= (0 % Int32)
                    AllBinary.delete(stringMaker, (0 % Int32), AllBinary.length(stringMaker))
                    AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(stringMaker, "Found: selected Input: "), AllBinary.toString(this.stringUtil, selectedInput))), this, this.commonStrings.UPDATE)
                    inputBasicColorArray[index + 1][indexOfSelectedInput + 1] = this.selectedBasicColor
                end
            else
                actionBasicColor[index + 1] = this.basicColor
            end
            keyInfo[index + 1] = AllBinary.getName(gameInputMapping)
            keyMappingArray[index + 1] = list
            finally
                index += Int32(1)
            end
            end
        end
        this.keyMappingArray = keyMappingArray
        this.actionBasicColor = actionBasicColor
        this.inputBasicColorArray = inputBasicColorArray
        jSuperInvoke(AllBinary.setInputInfoP, HelpPaintable, this, keyInfo)
        this.myFontProcessor = this.updateMyFontProcessor
        nothing
end


function get(this::InputMappingHelpPaintable, keyList::jOverloadType(:BasicArrayList))
        local stringBuffer = AllBinary.newStringMaker()
        local key = nothing
        local size::Int32 = AllBinary.size(keyList)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            key = (keyList.objectArray[index + 1])
            AllBinary.append(stringBuffer, AllBinary.getName(key))
            if index + (1 % Int32) < AllBinary.size(keyList)
                if AllBinary.size(keyList) == (2 % Int32)
                    AllBinary.append(stringBuffer, staticGet_AND(InputMappingHelpPaintable))
                else
                    if index + (2 % Int32) == AllBinary.size(keyList)
                        AllBinary.append(stringBuffer, staticGet_MORE_THAN_TWO_IN_LIST_AND(InputMappingHelpPaintable))
                    else
                        AllBinary.append(stringBuffer, staticGet_SEP(InputMappingHelpPaintable))
                    end
                end
            end
            finally
                index += Int32(1)
            end
            end
        end
        return AllBinary.toString(stringBuffer)
end


function paint(this::InputMappingHelpPaintable, graphics::jOverloadType(:Graphics))
        AllBinary.process(this.myFontProcessor, graphics)
        local halfWidth::Int32 = AllBinary.getLastHalfWidth(this.displayInfo)
        AllBinary.setColor(graphics, AllBinary.intValue(this.basicColor))
        AllBinary.drawString(graphics, this.title, halfWidth - this.titleBeginWidth, this.updateMyFontProperties.charHeight, this.anchor)
        local inputInfo = this.inputInfo
        local size::Int32 = jArrayLength(inputInfo)
        local y::Int32 = (0 % Int32)
        local deltaX::Int32 = (0 % Int32)
        local size2::Int32 = (0 % Int32)
        local actionString = nothing
        local input = nothing
        local list = nothing
        local sep = nothing
        local beginWidth::Int32 = Int32(0)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            y = (index + (3 % Int32)) * this.updateMyFontProperties.charHeight
            deltaX = (0 % Int32)
            list = this.keyMappingArray[index + 1]
            size2 = AllBinary.size(list)
            beginWidth = this.updateMyFontProperties.keymappingBeginWidthArray[index + 1]
            AllBinary.setColor(graphics, AllBinary.intValue(this.actionBasicColor[index + 1]))
            actionString = this.updateMyFontProperties.actionStringArray[index + 1]
            AllBinary.drawString(graphics, actionString, halfWidth - beginWidth + deltaX, y, this.anchor)
            deltaX += this.updateMyFontProperties.actionStringDeltaXArray[index + 1]
            let
                local index2::Int32 = (0 % Int32)
                while index2 < size2
                try
                input = (list.objectArray[index2 + 1])
                AllBinary.setColor(graphics, AllBinary.intValue(this.inputBasicColorArray[index + 1][index2 + 1]))
                AllBinary.drawString(graphics, AllBinary.getName(input), halfWidth - beginWidth + deltaX, y, this.anchor)
                deltaX += this.updateMyFontProperties.inputDeltaXArray[index + 1][index2 + 1]
                sep = this.updateMyFontProperties.sepArray[index + 1][index2 + 1]
                AllBinary.setColor(graphics, AllBinary.intValue(this.basicColor))
                AllBinary.drawString(graphics, sep, halfWidth - beginWidth + deltaX, y, this.anchor)
                deltaX += this.updateMyFontProperties.sepWidthArray[index + 1][index2 + 1]
                finally
                    index2 += Int32(1)
                end
                end
            end
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

