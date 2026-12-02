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
# package org.allbinary.media.audio
# java-import javax.microedition.media.Player
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.string.CommonLabels
# java-import org.allbinary.string.CommonStrings

mutable struct Sounds <: JObject
    logUtil::Any
    commonStrings::Any
    soundStrings::Any
    soundsFactoryInterface::Any
    Sounds() = new(nothing, nothing, nothing, nothing)
end


function initFieldsSounds(this::Sounds)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    this.soundStrings = AllBinary.getInstance(SoundStrings)
    
    nothing
end


function initSounds(this::Sounds, soundsFactoryInterface::jOverloadType(:SoundsFactoryInterface))
        initFieldsSounds(this)
        this.soundsFactoryInterface = soundsFactoryInterface
        nothing
end

function newSounds(soundsFactoryInterface::jOverloadType(:SoundsFactoryInterface))
    initializeJavaClass(Sounds)
    this = Sounds()
    initSounds(this, soundsFactoryInterface)
    this
end


function init(this::Sounds)
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.commonStrings.INIT)
        local commonLabels = AllBinary.getInstance(CommonLabels)
        local progressCanvas = AllBinary.getInstance(ProgressCanvasFactory)
        AllBinary.init(this.soundsFactoryInterface)
        local soundInterfaceArray = AllBinary.getSoundInterfaceArray(this.soundsFactoryInterface)
        local smallIntegerSingletonFactory = AllBinary.getInstance(SmallIntegerSingletonFactory)
        local indexInteger = nothing
        local indexString = nothing
        local stringBuffer = AllBinary.newStringMaker()
        let
            local i::Int32 = (0 % Int32)
            while i < jArrayLength(soundInterfaceArray)
            try
            local soundInterface = soundInterfaceArray[i + 1]
            if soundInterface !== nothing
                indexInteger = AllBinary.getAt(smallIntegerSingletonFactory, i)
                indexString = AllBinary.toString(indexInteger)
                AllBinary.delete(stringBuffer, (0 % Int32), AllBinary.length(stringBuffer))
                AllBinary.append(stringBuffer, commonLabels.INDEX_LABEL)
                AllBinary.append(stringBuffer, indexString)
                AllBinary.append(stringBuffer, this.soundStrings.SOUND)
                AllBinary.append(stringBuffer, getName(getClass(soundInterface)))
                AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, this.commonStrings.INIT)
                AllBinary.init(soundInterface)
                AllBinary.addNormalPortion(progressCanvas, (100 % Int32), AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), this.soundStrings.INIT_SOUND), indexString)))
            end
            finally
                i += Int32(1)
            end
            end
        end
        AllBinary.setInitialized(this.soundsFactoryInterface, true)
        AllBinary.putF(this.logUtil, this.commonStrings.END, this, this.commonStrings.INIT)
        nothing
end


function stopAll(this::Sounds)
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.soundStrings.STOP_ALL)
        local soundInterfaceArray = AllBinary.getSoundInterfaceArray(this.soundsFactoryInterface)
        local progressCanvas = AllBinary.getInstance(ProgressCanvasFactory)
        local player = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < jArrayLength(soundInterfaceArray)
            try
            if soundInterfaceArray[index + 1] !== nothing
                player = AllBinary.getPlayerP(soundInterfaceArray[index + 1])
                if player !== nothing
                    AllBinary.stop(player)
                    AllBinary.addPortion(progressCanvas, (100 % Int32), this.soundStrings.STOPPING_SOUND, index)
                end
            end
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function closeAll(this::Sounds)
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.soundStrings.CLOSE_ALL)
        local soundInterfaceArray = AllBinary.getSoundInterfaceArray(this.soundsFactoryInterface)
        local progressCanvas = AllBinary.getInstance(ProgressCanvasFactory)
        local player = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < jArrayLength(soundInterfaceArray)
            try
            if soundInterfaceArray[index + 1] !== nothing
                player = AllBinary.getPlayerP(soundInterfaceArray[index + 1])
                if player !== nothing
                    AllBinary.close(player)
                    AllBinary.addPortion(progressCanvas, (100 % Int32), this.soundStrings.CLOSING_SOUND, index)
                end
            end
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

