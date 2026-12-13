#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHud
# java-import org.allbinary.game.combat.destroy.event.DestroyedEvent
# java-import org.allbinary.game.input.PlayerGameInput
# java-import org.allbinary.game.input.form.NullRTSFormInputFactory
# java-import org.allbinary.game.input.form.RTSFormInput
# java-import org.allbinary.game.layer.capital.Capital
# java-import org.allbinary.graphics.form.ScrollSelectionForm
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.media.audio.Sound
# java-interfaces NullRTSLayer RTSPlayerLayerInterface

# extends NullPathFindingLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct NullRTSLayer <: JObject
    NullRTSLayer() = new()
end

const NullRTSLayer_NULL_RTS_LAYERValue = Ref{Any}(nothing)
const NullRTSLayer_NULL_RTS_LAYERSet = Ref(false)
function staticGet_NULL_RTS_LAYER(::Type{NullRTSLayer})
    if !NullRTSLayer_NULL_RTS_LAYERSet[]
        NullRTSLayer_NULL_RTS_LAYERSet[] = true
        NullRTSLayer_NULL_RTS_LAYERValue[] = AllBinary.newNullRTSLayer()
    end
    NullRTSLayer_NULL_RTS_LAYERValue[]
end
function staticSet_NULL_RTS_LAYER(::Type{NullRTSLayer}, value)
    NullRTSLayer_NULL_RTS_LAYERSet[] = true
    NullRTSLayer_NULL_RTS_LAYERValue[] = value
end

function initFieldsNullRTSLayer(this::NullRTSLayer)
    nothing
end

function initNullRTSLayer(this::NullRTSLayer)
    jInitBase(:NullPathFindingLayer, this)
    initFieldsNullRTSLayer(this)
end

function newNullRTSLayer()
    this = NullRTSLayer()
    initNullRTSLayer(this)
    this
end


function getName(this::NullRTSLayer)
        throw(jNewException("RuntimeException", ""))
end


function processInput(this::NullRTSLayer, layerManager::jOverloadType(:AllBinaryLayerManager))
        throw(jNewException("RuntimeException", ""))
        nothing
end


function initInputProcessors(this::NullRTSLayer)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function getGameNotificationHud(this::NullRTSLayer)
        throw(jNewException("RuntimeException", ""))
end


function getCurrentScrollSelectionForm(this::NullRTSLayer)
        throw(jNewException("RuntimeException", ""))
end


function setCurrentScrollSelectionForm(this::NullRTSLayer, currentScrollSelectionForm::jOverloadType(:ScrollSelectionForm))
        throw(jNewException("RuntimeException", ""))
        nothing
end


function getBuildingScrollSelectionForm(this::NullRTSLayer)
        throw(jNewException("RuntimeException", ""))
end


function getPlayerGameInput(this::NullRTSLayer)
        throw(jNewException("RuntimeException", ""))
end


function onEvent(this::NullRTSLayer, eventObject::jOverloadType(:AllBinaryEventObject))
        throw(jNewException("RuntimeException", ""))
        nothing
end


function onDestroyed(this::NullRTSLayer, destroyedEvent::jOverloadType(:DestroyedEvent))
        throw(jNewException("RuntimeException", ""))
        nothing
end


function processTick(this::NullRTSLayer, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        throw(jNewException("RuntimeException", ""))
        nothing
end


function getCapital(this::NullRTSLayer)
        throw(jNewException("RuntimeException", ""))
end


function getRTSFormInput(this::NullRTSLayer)
        return AllBinary.getInstance(NullRTSFormInputFactory)
end


function add(this::NullRTSLayer, sound::jOverloadType(:Sound))
        throw(jNewException("RuntimeException", ""))
        nothing
end


function getPlayerOwnedRTSLayers(this::NullRTSLayer)
        throw(jNewException("RuntimeException", ""))
end


function implmentsArtificialIntelligenceCompositeInterface(this::NullRTSLayer)
        throw(jNewException("RuntimeException", ""))
end

