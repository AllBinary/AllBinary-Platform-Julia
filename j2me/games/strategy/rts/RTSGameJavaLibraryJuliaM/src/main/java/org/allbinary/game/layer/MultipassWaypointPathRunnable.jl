#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.thread.ARunnable
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.pathfinding.MultipassState
# java-import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListUtil

# extends WaypointPathRunnableBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct MultipassWaypointPathRunnable <: JObject
    logUtil::Any
    basicArrayListUtil_pMultipassWaypointPathRunnable::Any
    multipassState_pMultipassWaypointPathRunnable::Any
    done_pMultipassWaypointPathRunnable::Bool
    list_pMultipassWaypointPathRunnable::Any
    pathFindingInfo_pMultipassWaypointPathRunnable::Any
    FIRST_RUNNABLE_pMultipassWaypointPathRunnable::Any
    SECOND_RUNNABLE_pMultipassWaypointPathRunnable::Any
    END_RUNNABLE_pMultipassWaypointPathRunnable::Any
    ALREADY_ENDED_RUNNABLE_pMultipassWaypointPathRunnable::Any
    currentPassRunnable_pMultipassWaypointPathRunnable::Any
    MultipassWaypointPathRunnable() = new(nothing, nothing, nothing, false, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsMultipassWaypointPathRunnable(this::MultipassWaypointPathRunnable)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.basicArrayListUtil_pMultipassWaypointPathRunnable = AllBinary.getInstance(BasicArrayListUtil)
    this.multipassState_pMultipassWaypointPathRunnable = AllBinary.newMultipassState()
    this.done_pMultipassWaypointPathRunnable = false
    this.list_pMultipassWaypointPathRunnable = AllBinary.getImmutableInstance(this.basicArrayListUtil_pMultipassWaypointPathRunnable)
    this.pathFindingInfo_pMultipassWaypointPathRunnable = AllBinary.getInstance(NullUtil).NULL_OBJECT
    this.FIRST_RUNNABLE_pMultipassWaypointPathRunnable = jNewInner(jEnclosing(this, MultipassWaypointPathRunnable), AllBinary.newFirstRunnable, this)
    this.SECOND_RUNNABLE_pMultipassWaypointPathRunnable = jNewInner(jEnclosing(this, MultipassWaypointPathRunnable), AllBinary.newSecondRunnable, this)
    this.END_RUNNABLE_pMultipassWaypointPathRunnable = jNewInner(jEnclosing(this, MultipassWaypointPathRunnable), AllBinary.newEndRunnable, this)
    this.ALREADY_ENDED_RUNNABLE_pMultipassWaypointPathRunnable = (let jObject = JAnonymous_org_allbinary_game_layer_MultipassWaypointPathRunnable_1()
    jObject.jmethod1 = function (jAnonThis)
            throw(jNewException("RuntimeException", ""))
        nothing
    end
    jAnonymousInit(jObject, :ARunnable)
    jObject
end)
    this.currentPassRunnable_pMultipassWaypointPathRunnable = this.FIRST_RUNNABLE_pMultipassWaypointPathRunnable
    nothing
end


function initMultipassWaypointPathRunnable(this::MultipassWaypointPathRunnable)
        jInitBase(:WaypointPathRunnableBase, this)
        initFieldsMultipassWaypointPathRunnable(this)
        nothing
        nothing
end

function newMultipassWaypointPathRunnable()
    initializeJavaClass(MultipassWaypointPathRunnable)
    this = MultipassWaypointPathRunnable()
    initMultipassWaypointPathRunnable(this)
    this
end


function setRunning(this::MultipassWaypointPathRunnable, isRunning)
        this.runningP = isRunning
        if this.runningP
            AllBinary.reset(this)
            this.done_pMultipassWaypointPathRunnable = false
        end
        nothing
end


function run(this::MultipassWaypointPathRunnable)
        local logUtil = AllBinary.getInstance(LogUtil)
        try
            AllBinary.run(this.currentPassRunnable_pMultipassWaypointPathRunnable)
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(logUtil, commonStrings.EXCEPTION, this, commonStrings.RUN, e)
            AllBinary.setRunning(this, false)
        end
        nothing
end


function reset2(this::MultipassWaypointPathRunnable)
        this.multipassState_pMultipassWaypointPathRunnable.step = (0 % Int32)
        this.multipassState_pMultipassWaypointPathRunnable.iteration = (0 % Int32)
        this.multipassState_pMultipassWaypointPathRunnable.iteration2 = (0 % Int32)
        this.pathFindingInfo_pMultipassWaypointPathRunnable = AllBinary.getInstance(NullUtil).NULL_OBJECT
        nothing
end


function finish(this::MultipassWaypointPathRunnable)
        AllBinary.reset2(this)
        this.currentPassRunnable_pMultipassWaypointPathRunnable = this.ALREADY_ENDED_RUNNABLE_pMultipassWaypointPathRunnable
        this.done_pMultipassWaypointPathRunnable = true
        nothing
end


function isDone(this::MultipassWaypointPathRunnable)
        return this.done_pMultipassWaypointPathRunnable
end


function reset(this::MultipassWaypointPathRunnable)
        AllBinary.reset2(this)
        this.currentPassRunnable_pMultipassWaypointPathRunnable = this.FIRST_RUNNABLE_pMultipassWaypointPathRunnable
        this.done_pMultipassWaypointPathRunnable = false
        nothing
end


function processFirstRunnable(this::MultipassWaypointPathRunnable)
        try
            AllBinary.start(AllBinary.getWaypointRunnableLogHelper(this.pathFindingLayer), this.pathFindingLayer)
            AllBinary.reset2(this)
            local geographicMapCellPosition = AllBinary.getCurrentGeographicMapCellPosition(this.pathFindingLayer)
            if geographicMapCellPosition === nothing
                throw(jNewException("Exception", "Should never be running here"))
            end
            this.pathFindingInfo_pMultipassWaypointPathRunnable = AllBinary.getPathFindingInfo(AllBinary.getWaypoint(AllBinary.getWaypointBehavior(this.targetPathFindingLayer)), geographicMapCellPosition)
            local localPathFindingInfo = (this.pathFindingInfo_pMultipassWaypointPathRunnable)
            this.list_pMultipassWaypointPathRunnable = AllBinary.getPathsList(AllBinary.getWaypoint(AllBinary.getWaypointBehavior(this.targetPathFindingLayer)), geographicMapCellPosition, localPathFindingInfo, this.multipassState_pMultipassWaypointPathRunnable)
            if this.list_pMultipassWaypointPathRunnable !== AllBinary.getImmutableInstance(this.basicArrayListUtil_pMultipassWaypointPathRunnable)
                AllBinary.run(this.END_RUNNABLE_pMultipassWaypointPathRunnable)
            else
                this.currentPassRunnable_pMultipassWaypointPathRunnable = this.SECOND_RUNNABLE_pMultipassWaypointPathRunnable
            end
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, commonStrings.RUN, e)
            AllBinary.setRunning(this, false)
            AllBinary.finish(this)
        end
        nothing
end


function processSecondRunnable(this::MultipassWaypointPathRunnable)
        try
            local geographicMapCellPosition = AllBinary.getCurrentGeographicMapCellPosition(this.pathFindingLayer)
            local localPathFindingInfo = (this.pathFindingInfo_pMultipassWaypointPathRunnable)
            this.list_pMultipassWaypointPathRunnable = AllBinary.getPathsList(AllBinary.getWaypoint(AllBinary.getWaypointBehavior(this.targetPathFindingLayer)), geographicMapCellPosition, localPathFindingInfo, this.multipassState_pMultipassWaypointPathRunnable)
            if this.list_pMultipassWaypointPathRunnable !== AllBinary.getImmutableInstance(this.basicArrayListUtil_pMultipassWaypointPathRunnable)
                AllBinary.run(this.END_RUNNABLE_pMultipassWaypointPathRunnable)
            end
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, commonStrings.RUN, e)
            AllBinary.setRunning(this, false)
            AllBinary.finish(this)
        end
        nothing
end


function processEndRunnable(this::MultipassWaypointPathRunnable)
        try
            local waypointBehavior = AllBinary.getWaypointBehavior(this.pathFindingLayer)
            AllBinary.setWaypointPathsList(waypointBehavior, this.list_pMultipassWaypointPathRunnable)
            AllBinary.end_(AllBinary.getWaypointRunnableLogHelper(this.pathFindingLayer), this.pathFindingLayer)
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, commonStrings.RUN, e)
            AllBinary.setRunning(this, false)
        end
        AllBinary.finish(this)
        nothing
end

# extends ARunnable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct FirstRunnable <: JObject
    multipassWaypointPathRunnable_pFirstRunnable::Any
    jOuter::Any
    FirstRunnable() = new(nothing, jCurrentOuter())
end


function initFieldsFirstRunnable(this::FirstRunnable)
        
    nothing
end
    

function initFirstRunnable(this::FirstRunnable, multipassWaypointPathRunnable::jOverloadType(:MultipassWaypointPathRunnable))
        jInitBase(:ARunnable, this)
        initFieldsFirstRunnable(this)
            this.multipassWaypointPathRunnable_pFirstRunnable = multipassWaypointPathRunnable
        nothing
end

function newFirstRunnable(multipassWaypointPathRunnable::jOverloadType(:MultipassWaypointPathRunnable))
    initializeJavaClass(FirstRunnable)
    this = FirstRunnable()
    initFirstRunnable(this, multipassWaypointPathRunnable)
    this
end
    

function run(this::FirstRunnable)
            AllBinary.processFirstRunnable(this.multipassWaypointPathRunnable_pFirstRunnable)
        nothing
end

#    private boolean first = true;
# extends ARunnable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SecondRunnable <: JObject
    multipassWaypointPathRunnable_pSecondRunnable::Any
    jOuter::Any
    SecondRunnable() = new(nothing, jCurrentOuter())
end


function initFieldsSecondRunnable(this::SecondRunnable)
        
    nothing
end
    

function initSecondRunnable(this::SecondRunnable, multipassWaypointPathRunnable::jOverloadType(:MultipassWaypointPathRunnable))
        jInitBase(:ARunnable, this)
        initFieldsSecondRunnable(this)
            this.multipassWaypointPathRunnable_pSecondRunnable = multipassWaypointPathRunnable
        nothing
end

function newSecondRunnable(multipassWaypointPathRunnable::jOverloadType(:MultipassWaypointPathRunnable))
    initializeJavaClass(SecondRunnable)
    this = SecondRunnable()
    initSecondRunnable(this, multipassWaypointPathRunnable)
    this
end
    

function run(this::SecondRunnable)
            AllBinary.processSecondRunnable(this.multipassWaypointPathRunnable_pSecondRunnable)
        nothing
end

# extends ARunnable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct EndRunnable <: JObject
    multipassWaypointPathRunnable_pEndRunnable::Any
    jOuter::Any
    EndRunnable() = new(nothing, jCurrentOuter())
end


function initFieldsEndRunnable(this::EndRunnable)
        
    nothing
end
    

function initEndRunnable(this::EndRunnable, multipassWaypointPathRunnable::jOverloadType(:MultipassWaypointPathRunnable))
        jInitBase(:ARunnable, this)
        initFieldsEndRunnable(this)
            this.multipassWaypointPathRunnable_pEndRunnable = multipassWaypointPathRunnable
        nothing
end

function newEndRunnable(multipassWaypointPathRunnable::jOverloadType(:MultipassWaypointPathRunnable))
    initializeJavaClass(EndRunnable)
    this = EndRunnable()
    initEndRunnable(this, multipassWaypointPathRunnable)
    this
end
    

function run(this::EndRunnable)
            AllBinary.processEndRunnable(this.multipassWaypointPathRunnable_pEndRunnable)
        nothing
end

# extends ARunnable: Java anonymous class
mutable struct JAnonymous_org_allbinary_game_layer_MultipassWaypointPathRunnable_1 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_game_layer_MultipassWaypointPathRunnable_1() = new()
end
function run(this::JAnonymous_org_allbinary_game_layer_MultipassWaypointPathRunnable_1)
    this.jmethod1(this)
end

