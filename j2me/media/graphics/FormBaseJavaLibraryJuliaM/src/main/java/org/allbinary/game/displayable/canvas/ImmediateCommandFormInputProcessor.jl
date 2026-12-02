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
# package org.allbinary.game.displayable.canvas
# java-import org.allbinary.game.input.event.GameKeyEvent
# java-import org.allbinary.graphics.form.ScrollSelectionForm
# java-import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
# java-import org.allbinary.time.TimeDelayHelper
# java-import org.allbinary.util.BasicArrayList

# extends CommandFormInputProcessor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ImmediateCommandFormInputProcessor <: JObject
    timeHelper::Any
    gameCommandCanvas::Any
    ImmediateCommandFormInputProcessor() = new(nothing, nothing)
end


function initFieldsImmediateCommandFormInputProcessor(this::ImmediateCommandFormInputProcessor)
    this.timeHelper = AllBinary.newTimeDelayHelper((25 % Int32))
    
    nothing
end


function initImmediateCommandFormInputProcessor(this::ImmediateCommandFormInputProcessor, gameKeyEventList::jOverloadType(:BasicArrayList), playerInputId, gameCommandCanvas::jOverloadType(:GameCommandCanvas), form::jOverloadType(:ScrollSelectionForm))
        jInitBase(:CommandFormInputProcessor, this, gameKeyEventList, playerInputId, gameCommandCanvas, form)
        initFieldsImmediateCommandFormInputProcessor(this)
        this.gameCommandCanvas = gameCommandCanvas
        nothing
end

function newImmediateCommandFormInputProcessor(gameKeyEventList::jOverloadType(:BasicArrayList), playerInputId, gameCommandCanvas::jOverloadType(:GameCommandCanvas), form::jOverloadType(:ScrollSelectionForm))
    initializeJavaClass(ImmediateCommandFormInputProcessor)
    this = ImmediateCommandFormInputProcessor()
    initImmediateCommandFormInputProcessor(this, gameKeyEventList, playerInputId, gameCommandCanvas, form)
    this
end


function onPressGameKeyEvent(this::ImmediateCommandFormInputProcessor, gameKeyEvent::jOverloadType(:GameKeyEvent))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        try
            jSuperInvoke(AllBinary.onPressGameKeyEvent, CommandFormInputProcessor, this, gameKeyEvent)
            if AllBinary.isTimeTNT(this.timeHelper)
                AllBinary.processInputList(this)
                AllBinary.onChangeRepaint(this.gameCommandCanvas.repaintBehavior, AllBinary.getCanvas(this))
            end
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.gameInputStrings.ON_PRESS_GAME_KEY, e)
        end
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function onDownGameKeyEvent(this::ImmediateCommandFormInputProcessor, gameKeyEvent::jOverloadType(:GameKeyEvent))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        try
            jSuperInvoke(AllBinary.onDownGameKeyEvent, CommandFormInputProcessor, this, gameKeyEvent)
            if AllBinary.isTimeTNT(this.timeHelper)
                AllBinary.processInputList(this)
                AllBinary.onChangeRepaint(this.gameCommandCanvas.repaintBehavior, AllBinary.getCanvas(this))
            end
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.gameInputStrings.ON_DOWN_GAME_KEY, e)
        end
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function onUpGameKeyEvent(this::ImmediateCommandFormInputProcessor, gameKeyEvent::jOverloadType(:GameKeyEvent))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        try
            jSuperInvoke(AllBinary.onUpGameKeyEvent, CommandFormInputProcessor, this, gameKeyEvent)
            if AllBinary.isTimeTNT(this.timeHelper)
                AllBinary.processInputList(this)
                AllBinary.onChangeRepaint(this.gameCommandCanvas.repaintBehavior, AllBinary.getCanvas(this))
            end
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.gameInputStrings.ON_UP_GAME_KEY, e)
        end
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function onMotionGestureEvent(this::ImmediateCommandFormInputProcessor, motionGestureEvent::jOverloadType(:MotionGestureEvent))
        try
            jSuperInvoke(AllBinary.onMotionGestureEvent, CommandFormInputProcessor, this, motionGestureEvent)
            if AllBinary.isTimeTNT(this.timeHelper)
                AllBinary.processInputList(this)
                AllBinary.onChangeRepaint(this.gameCommandCanvas.repaintBehavior, AllBinary.getCanvas(this))
            end
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "onMotionGestureEvent", e)
        end
        nothing
end

