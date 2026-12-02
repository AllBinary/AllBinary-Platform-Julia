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
# package org.allbinary.game.layer
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.input.PlayerGameInput
# java-import org.allbinary.game.input.PlayerGameInputCompositeInterface
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.displayable.CanvasStrings
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.view.StaticViewPosition
# java-interfaces PlayerGameInputGameLayer PlayerGameInputCompositeInterface

# extends AllBinaryGameLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PlayerGameInputGameLayer <: JObject
    playerGameInput::Any
    PlayerGameInputGameLayer() = new(nothing)
end


function initFieldsPlayerGameInputGameLayer(this::PlayerGameInputGameLayer)
    
    nothing
end


function initPlayerGameInputGameLayer(this::PlayerGameInputGameLayer, playerInputId)
        jInitBase(:AllBinaryGameLayer, this, AllBinary.getInstance(StringUtil).EMPTY_STRING, AllBinary.newRectangle(AllBinary.getInstance(PointFactory).ZERO_ZERO, (0 % Int32), (0 % Int32)), AllBinary.newStaticViewPosition((0 % Int32), (0 % Int32), (0 % Int32)))
        initFieldsPlayerGameInputGameLayer(this)
        this.playerGameInput = AllBinary.newPlayerGameInput(AllBinary.getGameKeyEventList(this), AllBinary.newBasicArrayListD(), playerInputId)
        local canvasStrings = AllBinary.getInstance(CanvasStrings)
        AllBinary.putF(this.logUtil, "Danger Danger Danger: Should Not Be Called Except For Testing Input", this, canvasStrings.PAINT)
        nothing
end

function newPlayerGameInputGameLayer(playerInputId)
    initializeJavaClass(PlayerGameInputGameLayer)
    this = PlayerGameInputGameLayer()
    initPlayerGameInputGameLayer(this, playerInputId)
    this
end


function getPlayerGameInput(this::PlayerGameInputGameLayer)
        return this.playerGameInput
end


function initInputProcessors(this::PlayerGameInputGameLayer)
        nothing
        nothing
end


function processInput(this::PlayerGameInputGameLayer, myManager::jOverloadType(:AllBinaryLayerManager))
        nothing
        nothing
end


function paint(this::PlayerGameInputGameLayer, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end

