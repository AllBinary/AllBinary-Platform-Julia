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
# package org.allbinary.game.configuration.feature
# java-import javax.microedition.lcdui.Command
# java-import javax.microedition.lcdui.Item
# java-import javax.microedition.lcdui.ItemCommandListener
# java-import org.allbinary.game.configuration.GameConfigurationGauge
# java-import org.allbinary.game.configuration.GameConfigurationUtil
# java-import org.allbinary.game.configuration.GameOptionsForm
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.midlet.MidletStrings
# java-import org.allbinary.string.CommonLabels
# java-import org.allbinary.string.CommonStrings
# java-interfaces GameFeatureItemCommandListener ItemCommandListener

mutable struct GameFeatureItemCommandListener <: JObject
    logUtil::Any
    gameOptionsForm::Any
    GameFeatureItemCommandListener() = new(nothing, nothing)
end


function initFieldsGameFeatureItemCommandListener(this::GameFeatureItemCommandListener)
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    nothing
end


function initGameFeatureItemCommandListener(this::GameFeatureItemCommandListener, gameOptionsForm::jOverloadType(:GameOptionsForm))
        initFieldsGameFeatureItemCommandListener(this)
        this.gameOptionsForm = gameOptionsForm
        nothing
end

function newGameFeatureItemCommandListener(gameOptionsForm::jOverloadType(:GameOptionsForm))
    initializeJavaClass(GameFeatureItemCommandListener)
    this = GameFeatureItemCommandListener()
    initGameFeatureItemCommandListener(this, gameOptionsForm)
    this
end


function commandAction(this::GameFeatureItemCommandListener, command::jOverloadType(:Command), item::jOverloadType(:Item))
        try
            local itemLabel = AllBinary.getLabel(item)
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getInstance(CommonLabels).ITEM_LABEL), itemLabel)), this, AllBinary.getInstance(MidletStrings).COMMAND_ACTION)
            if Base.isa(item, GameConfigurationGauge)
                AllBinary.change(AllBinary.getInstance(GameConfigurationUtil), this.gameOptionsForm, (item))
            end
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, AllBinary.getInstance(MidletStrings).COMMAND_ACTION, e)
        end
        nothing
end

