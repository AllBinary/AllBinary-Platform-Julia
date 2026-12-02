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
# package org.allbinary.game.init
# java-import javax.microedition.lcdui.CommandListener
# java-import org.allbinary.game.resource.ResourceInitialization
# java-import org.allbinary.game.resource.ResourceLoadingLevelFactory
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
# java-import org.allbinary.math.AngleFactory
# java-import org.allbinary.string.CommonStrings

# extends BaseGameInitialization: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CommonGameInitialization <: JObject
    commonStrings::Any
    CommonGameInitialization() = new(nothing)
end


function initFieldsCommonGameInitialization(this::CommonGameInitialization)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    nothing
end


function initCommonGameInitialization(this::CommonGameInitialization, resourceInitializationArray, portion)
        jInitBase(:BaseGameInitialization, this, resourceInitializationArray, portion)
        initFieldsCommonGameInitialization(this)
        nothing
end

function newCommonGameInitialization(resourceInitializationArray, portion)
    initializeJavaClass(CommonGameInitialization)
    this = CommonGameInitialization()
    initCommonGameInitialization(this, resourceInitializationArray, portion)
    this
end


function init(this::CommonGameInitialization, abeClientInformation::jOverloadType(:AbeClientInformationInterface), commandListener::jOverloadType(:CommandListener), level)
        jSuperInvoke(AllBinary.init, BaseGameInitialization, this, abeClientInformation, commandListener, level)
        local resourceLoadingLevelFactory = AllBinary.getInstance(ResourceLoadingLevelFactory)
        if !AllBinary.isGameInitialized(this) && level == AllBinary.getLevel(resourceLoadingLevelFactory.LOAD_ALL)
            AllBinary.setGameInitialized(this, true)
            local progressCanvas = AllBinary.getInstance(ProgressCanvasFactory)
            AllBinary.init(AllBinary.getInstance(SmallIntegerSingletonFactory))
            AllBinary.addNormalPortion(progressCanvas, (50 % Int32), "Integers")
            AllBinary.init(AllBinary.getInstance(PointFactory))
            AllBinary.addNormalPortion(progressCanvas, (50 % Int32), "Points")
            AllBinary.getInstance(AngleFactory)
            AllBinary.addNormalPortion(progressCanvas, (50 % Int32), "Angles")
            AllBinary.initGame(this)
            AllBinary.init(this.resourceInitializationArray[this.GAME_RESOURCES + 1])
        end
        jSuperInvoke(AllBinary.resourceInitialization, BaseGameInitialization, this, level)
        nothing
end


function initGame(this::CommonGameInitialization)
        throw(jNewException("Exception", this.commonStrings.NOT_IMPLEMENTED))
        nothing
end

