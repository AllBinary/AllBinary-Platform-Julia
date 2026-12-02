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
# package org.allbinary.game.ag.layer.hud.basic.health
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.game.graphics.hud.BasicHud
# java-import org.allbinary.game.health.Health
# java-import org.allbinary.game.health.HealthListenerInterface
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.paint.PaintableInterface
# java-import org.allbinary.time.GameTickTimeDelayHelper
# java-import org.allbinary.time.GameTickTimeDelayHelperFactory
# java-import org.allbinary.time.NoTimeDelayHelper
# java-import org.allbinary.time.TimeDelayHelper
# java-interfaces HealthHudWidget PaintableInterface HealthListenerInterface

# extends BasicHud: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct HealthHudWidget <: JObject
    healthScale::Int32
    animationInterface::Any
    healthInterface::Any
    max::Int32
    xArray::Any
    gameTickTimeDelayHelper::Any
    timeDelayHelper::Any
    slowBeatTimeDelayHelper::Any
    mediumBeatTimeDelayHelper::Any
    fastBeatTimeDelayHelper::Any
    HealthHudWidget() = new(Int32(0), nothing, nothing, Int32(0), nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsHealthHudWidget(this::HealthHudWidget)
    
    
    
    
    
    this.gameTickTimeDelayHelper = AllBinary.getInstance(GameTickTimeDelayHelperFactory)
    this.timeDelayHelper = staticGet_SINGLETON(NoTimeDelayHelper)
    this.slowBeatTimeDelayHelper = AllBinary.newTimeDelayHelper((1280 % Int32))
    this.mediumBeatTimeDelayHelper = AllBinary.newTimeDelayHelper((640 % Int32))
    this.fastBeatTimeDelayHelper = AllBinary.newTimeDelayHelper((320 % Int32))
    nothing
end


function initHealthHudWidget(this::HealthHudWidget, animationInterface::jOverloadType(:Animation), healthInterface::jOverloadType(:Health), location, direction)
        jInitBase(:BasicHud, this, location, direction, (2 % Int32), AllBinary.getInstance(BasicColorFactory).WHITE)
        initFieldsHealthHudWidget(this)
        this.animationInterface = animationInterface
        this.healthInterface = healthInterface
        AllBinary.addListener(this.healthInterface, this)
        this.healthScale = jAdd((jDivide(AllBinary.getMaxHealth(this.healthInterface), (6 % Int32))), (1 % Int32))
        AllBinary.onHealthChange(this)
        this.updateMaxWidth = AllBinary.getMaxHealth(healthInterface) * (16 % Int32)
        this.updateMaxHeight = (16 % Int32)
        this.xArray = jNewArray(Int32, (30 % Int32), Int32(0))
        AllBinary.update(this)
        nothing
end

function newHealthHudWidget(animationInterface::jOverloadType(:Animation), healthInterface::jOverloadType(:Health), location, direction)
    initializeJavaClass(HealthHudWidget)
    this = HealthHudWidget()
    initHealthHudWidget(this, animationInterface, healthInterface, location, direction)
    this
end


function update(this::HealthHudWidget)
        if this.xArray !== nothing
            let
                local index::Int32 = (0 % Int32)
                while index < jArrayLength(this.xArray)
                try
                this.xArray[index + 1] = jAdd(AllBinary.getX(this), (index * (16 % Int32)))
                finally
                    index += Int32(1)
                end
                end
            end
        end
        nothing
end


function setX(this::HealthHudWidget, x)
        jSuperInvoke(AllBinary.setX, BasicHud, this, x)
        AllBinary.update(this)
        nothing
end


function onHealthChange(this::HealthHudWidget)
        this.max = (jDivide(AllBinary.getHealth(this.healthInterface), this.healthScale))
        this.timeDelayHelper = staticGet_SINGLETON(NoTimeDelayHelper)
        if this.max <= (1 % Int32) && AllBinary.isAlive(this.healthInterface)
            this.max = (1 % Int32)
            if this.healthScale - AllBinary.getHealth(this.healthInterface) > jDivide((this.healthScale * (2 % Int32)), (3 % Int32))
                this.timeDelayHelper = this.slowBeatTimeDelayHelper
            elseif this.healthScale - AllBinary.getHealth(this.healthInterface) > jDivide(this.healthScale, (3 % Int32))
                this.timeDelayHelper = this.mediumBeatTimeDelayHelper
            else
                this.timeDelayHelper = this.fastBeatTimeDelayHelper
            end
        end
        nothing
end


function paint(this::HealthHudWidget, graphics::jOverloadType(:Graphics))
        AllBinary.process(this.myFontProcessor, graphics)
        let
            local index::Int32 = (0 % Int32)
            while index < this.max
            try
            if AllBinary.isTime(this.timeDelayHelper, this.gameTickTimeDelayHelper.startTime)
                AllBinary.paintXY(this.animationInterface, graphics, this.xArray[index + 1], AllBinary.getY(this))
            end
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function paintThreed(this::HealthHudWidget, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end

