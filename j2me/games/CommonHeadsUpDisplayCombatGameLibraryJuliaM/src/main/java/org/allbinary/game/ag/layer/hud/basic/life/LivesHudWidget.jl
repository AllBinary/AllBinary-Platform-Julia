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
# package org.allbinary.game.ag.layer.hud.basic.life
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.game.ag.life.Life
# java-import org.allbinary.game.graphics.hud.BasicHud
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.displayable.event.DisplayChangeEvent
# java-import org.allbinary.graphics.paint.PaintableInterface
# java-interfaces LivesHudWidget PaintableInterface

# extends BasicHud: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct LivesHudWidget <: JObject
    lifeInterface::Any
    xArray::Any
    animationInterface::Any
    LivesHudWidget() = new(nothing, nothing, nothing)
end


function initFieldsLivesHudWidget(this::LivesHudWidget)
    
    
    
    nothing
end


function initLivesHudWidget(this::LivesHudWidget, animationInterface::jOverloadType(:Animation), lifeInterface::jOverloadType(:Life), location, direction)
        jInitBase(:BasicHud, this, location, direction, (2 % Int32), AllBinary.getInstance(BasicColorFactory).WHITE)
        initFieldsLivesHudWidget(this)
        this.lifeInterface = lifeInterface
        local size::Int32 = jNarrow(Int32, AllBinary.getMaxlives(AllBinary.getLifeInterface(this)))
        this.xArray = jNewArray(Int32, size, Int32(0))
        this.animationInterface = animationInterface
        this.updateMaxWidth = AllBinary.getMaxlives(this.lifeInterface) * (16 % Int32)
        this.updateMaxHeight = (16 % Int32)
        nothing
end

function newLivesHudWidget(animationInterface::jOverloadType(:Animation), lifeInterface::jOverloadType(:Life), location, direction)
    initializeJavaClass(LivesHudWidget)
    this = LivesHudWidget()
    initLivesHudWidget(this, animationInterface, lifeInterface, location, direction)
    this
end


function updateMeasurement(this::LivesHudWidget, graphics::jOverloadType(:Graphics))
        jSuperInvoke(AllBinary.updateMeasurement, BasicHud, this, graphics)
        local maxLives::Int32 = jNarrow(Int32, AllBinary.getMaxlives(AllBinary.getLifeInterface(this)))
        let
            local index::Int32 = (0 % Int32)
            while index < maxLives
            try
            this.xArray[index + 1] = jAdd(AllBinary.getX(this), (index * (16 % Int32)))
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function onDisplayChangeEvent(this::LivesHudWidget, displayChangeEvent::jOverloadType(:DisplayChangeEvent))
        jSuperInvoke(AllBinary.onDisplayChangeEvent, BasicHud, this, displayChangeEvent)
        this.myFontProcessor = this.updateMyFontProcessor
        nothing
end


function setX(this::LivesHudWidget, x)
        jSuperInvoke(AllBinary.setX, BasicHud, this, x)
        this.myFontProcessor = this.updateMyFontProcessor
        nothing
end


function paint(this::LivesHudWidget, graphics::jOverloadType(:Graphics))
        AllBinary.process(this.myFontProcessor, graphics)
        let
            local index::Int32 = jNarrow(Int32, AllBinary.get(AllBinary.getLifeInterface(this)))
            while (index -= Int32(1)) >= (0 % Int32)
            try
            AllBinary.paintXY(this.animationInterface, graphics, this.xArray[index + 1], AllBinary.getY(this))
            finally
            end
            end
        end
        nothing
end


function paintThreed(this::LivesHudWidget, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end


function getLifeInterface(this::LivesHudWidget)
        return this.lifeInterface
end

