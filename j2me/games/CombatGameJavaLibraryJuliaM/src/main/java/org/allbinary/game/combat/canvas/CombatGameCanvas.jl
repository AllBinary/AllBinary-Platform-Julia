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
# package org.allbinary.game.combat.canvas
# java-import javax.microedition.lcdui.CommandListener
# java-import org.allbinary.game.combat.destroy.DestroyedLayerProcessor
# java-import org.allbinary.game.combat.destroy.event.DestroyEventCircularStaticPool
# java-import org.allbinary.game.combat.destroy.event.DestroyedEventHandler
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.configuration.feature.GameFeatureFactory
# java-import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
# java-import org.allbinary.game.init.BasicBuildGameInitializerFactory
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.game.layer.drop.DropLayerProcessor
# java-import org.allbinary.game.layer.identification.GroupLayerManagerListener
# java-import org.allbinary.game.score.HighScoresFactoryInterface
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
# java-import org.allbinary.layer.BasicLayerProcessor
# java-import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

# extends AllBinaryGameCanvas: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CombatGameCanvas <: JObject
    CombatGameCanvas() = new()
end

const CombatGameCanvas_basicLayerProcessorValue = Ref{Any}(nothing)
const CombatGameCanvas_basicLayerProcessorSet = Ref(false)
function staticGet_basicLayerProcessor(::Type{CombatGameCanvas})
    if !CombatGameCanvas_basicLayerProcessorSet[]
        CombatGameCanvas_basicLayerProcessorSet[] = true
        CombatGameCanvas_basicLayerProcessorValue[] = jNewArray(Any, (0 % Int32), nothing)
    end
    CombatGameCanvas_basicLayerProcessorValue[]
end
function staticSet_basicLayerProcessor(::Type{CombatGameCanvas}, value)
    CombatGameCanvas_basicLayerProcessorSet[] = true
    CombatGameCanvas_basicLayerProcessorValue[] = value
end

function initFieldsCombatGameCanvas(this::CombatGameCanvas)
    nothing
end


function initCombatGameCanvas(this::CombatGameCanvas, cmdListener::jOverloadType(:CommandListener), gameLayerManager::jOverloadType(:AllBinaryGameLayerManager), highScoresFactoryInterface::jOverloadType(:HighScoresFactoryInterface), gameInitializationInterfaceFactoryInterface::jOverloadType(:BasicBuildGameInitializerFactory), buffered)
        jInitBase(:AllBinaryGameCanvas, this, cmdListener, gameLayerManager, highScoresFactoryInterface, gameInitializationInterfaceFactoryInterface, buffered)
        nothing
end

function newCombatGameCanvas(cmdListener::jOverloadType(:CommandListener), gameLayerManager::jOverloadType(:AllBinaryGameLayerManager), highScoresFactoryInterface::jOverloadType(:HighScoresFactoryInterface), gameInitializationInterfaceFactoryInterface::jOverloadType(:BasicBuildGameInitializerFactory), buffered)
    initializeJavaClass(CombatGameCanvas)
    this = CombatGameCanvas()
    initCombatGameCanvas(this, cmdListener, gameLayerManager, highScoresFactoryInterface, gameInitializationInterfaceFactoryInterface, buffered)
    this
end


function CombatGameCanvas_init(this::CombatGameCanvas)
        AllBinary.init(AllBinary.getInstance(DestroyEventCircularStaticPool), this)
        AllBinary.addNormalPortion(AllBinary.getInstance(ProgressCanvasFactory), (50 % Int32), "Destroy Events")
        nothing
end


function initApp(this::CombatGameCanvas, abeClientInformation::jOverloadType(:AbeClientInformationInterface))
        AllBinary.CombatGameCanvas_init(this)
        jSuperInvoke(AllBinary.initApp, AllBinaryGameCanvas, this, abeClientInformation)
        nothing
end


function initConfigurablePortion(this::CombatGameCanvas, portion)
        AllBinary.init(DestroyedLayerProcessor)
        AllBinary.addNormalPortion(AllBinary.getInstance(ProgressCanvasFactory), portion, "Basic Processors")
        local features = AllBinary.getInstance(Features)
        local gameFeatureFactory = AllBinary.getInstance(GameFeatureFactory)
        if AllBinary.isFeature(features, gameFeatureFactory.DROPPED_ITEMS) && AllBinary.isFeature(features, gameFeatureFactory.DROPPED_ITEMS_FROM_DEATH)
            staticSet_basicLayerProcessor(CombatGameCanvas, jNewArray(Any, (2 % Int32), nothing))
            staticGet_basicLayerProcessor(CombatGameCanvas)[(0 % Int32) + 1] = AllBinary.getInstance(DestroyedLayerProcessor)
            staticGet_basicLayerProcessor(CombatGameCanvas)[(1 % Int32) + 1] = AllBinary.getInstance(DropLayerProcessor)
        else
            staticSet_basicLayerProcessor(CombatGameCanvas, jNewArray(Any, (1 % Int32), nothing))
            staticGet_basicLayerProcessor(CombatGameCanvas)[(0 % Int32) + 1] = AllBinary.getInstance(DestroyedLayerProcessor)
        end
        nothing
end


function processPlayingGame(this::CombatGameCanvas)
        jSuperInvoke(AllBinary.processPlayingGame, AllBinaryGameCanvas, this)
        let
            local index::Int32 = jArrayLength(staticGet_basicLayerProcessor(CombatGameCanvas))
            while (index -= Int32(1)) >= (0 % Int32)
            try
            AllBinary.process(staticGet_basicLayerProcessor(CombatGameCanvas)[index + 1], this.gameLayerManager)
            finally
            end
            end
        end
        nothing
end


function cleanupGame(this::CombatGameCanvas)
        jSuperInvoke(AllBinary.cleanupGame, AllBinaryGameCanvas, this)
        let
            local index::Int32 = jArrayLength(staticGet_basicLayerProcessor(CombatGameCanvas))
            while (index -= Int32(1)) >= (0 % Int32)
            try
            AllBinary.clear(AllBinary.getList(staticGet_basicLayerProcessor(CombatGameCanvas)[index + 1]))
            finally
            end
            end
        end
        AllBinary.clear(AllBinary.getInstance(GroupLayerManagerListener))
        AllBinary.log(AllBinary.getInstance(GroupLayerManagerListener))
        AllBinary.removeAllListeners(AllBinary.getInstance(DestroyedEventHandler))
        AllBinary.cleanupManager(this)
        nothing
end


function cleanupManager(this::CombatGameCanvas)
        AllBinary.cleanup(this.gameLayerManager)
        nothing
end

