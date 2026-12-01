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

# extends WaypointPathRunnableBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct MultipassWaypointPathRunnable <: JObject
    logUtil::Any
    basicArrayListUtil::Any
    multipassState::Any
    done::Bool
    list::Any
    pathFindingInfo::Any
    FIRST_RUNNABLE::Any
    SECOND_RUNNABLE::Any
    END_RUNNABLE::Any
    ALREADY_ENDED_RUNNABLE::Any
    currentPassRunnable::Any
    MultipassWaypointPathRunnable() = new()
end


function initFieldsMultipassWaypointPathRunnable(this::MultipassWaypointPathRunnable)
    this.logUtil = nothing
    this.basicArrayListUtil = nothing
    this.multipassState = nothing
    this.done = false
    this.list = nothing
    this.pathFindingInfo = nothing
    this.FIRST_RUNNABLE = nothing
    this.SECOND_RUNNABLE = nothing
    this.END_RUNNABLE = nothing
    this.ALREADY_ENDED_RUNNABLE = nothing
    this.currentPassRunnable = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.basicArrayListUtil = AllBinary.getInstance(BasicArrayListUtil)
    this.multipassState = newMultipassState()
    this.done = false
    this.list = AllBinary.getImmutableInstance(this.basicArrayListUtil)
    this.pathFindingInfo = AllBinary.getInstance(NullUtil).NULL_OBJECT
    this.FIRST_RUNNABLE = newFirstRunnable(this)
    this.SECOND_RUNNABLE = newSecondRunnable(this)
    this.END_RUNNABLE = newEndRunnable(this)
    this.ALREADY_ENDED_RUNNABLE = newARunnable() #= Java anonymous class body: implement it as a named type
        

function run(this::MultipassWaypointPathRunnable)
            throw(jNewException("RuntimeException", ""))
        nothing
end =#
    this.currentPassRunnable = this.FIRST_RUNNABLE
    nothing
end


function initMultipassWaypointPathRunnable(this::MultipassWaypointPathRunnable)
        initWaypointPathRunnableBase(this)
        initFieldsMultipassWaypointPathRunnable(this)
        nothing
        nothing
end

function newMultipassWaypointPathRunnable()
    this = MultipassWaypointPathRunnable()
    initMultipassWaypointPathRunnable(this)
    this
end


function setRunning(this::MultipassWaypointPathRunnable, isRunning)
        this.runningP = isRunning
        if this.runningP
            AllBinary.reset(this)
            this.done = false
        end
        nothing
end


function run(this::MultipassWaypointPathRunnable)
        local logUtil = AllBinary.getInstance(LogUtil)
        try
            AllBinary.run(this.currentPassRunnable)
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(logUtil, commonStrings.EXCEPTION, this, commonStrings.RUN, e)
            AllBinary.setRunning(this, false)
        end
        nothing
end


function reset2(this::MultipassWaypointPathRunnable)
        this.multipassState.step = Int32(0)
        this.multipassState.iteration = Int32(0)
        this.multipassState.iteration2 = Int32(0)
        this.pathFindingInfo = AllBinary.getInstance(NullUtil).NULL_OBJECT
        nothing
end


function finish(this::MultipassWaypointPathRunnable)
        AllBinary.reset2(this)
        this.currentPassRunnable = this.ALREADY_ENDED_RUNNABLE
        this.done = true
        nothing
end


function isDone(this::MultipassWaypointPathRunnable)
        return this.done
end


function reset(this::MultipassWaypointPathRunnable)
        AllBinary.reset2(this)
        this.currentPassRunnable = this.FIRST_RUNNABLE
        this.done = false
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
            this.pathFindingInfo = AllBinary.getPathFindingInfo(AllBinary.getWaypoint(AllBinary.getWaypointBehavior(this.targetPathFindingLayer)), geographicMapCellPosition)
            local localPathFindingInfo = (this.pathFindingInfo)
            this.list = AllBinary.getPathsList(AllBinary.getWaypoint(AllBinary.getWaypointBehavior(this.targetPathFindingLayer)), geographicMapCellPosition, localPathFindingInfo, this.multipassState)
            if this.list !== AllBinary.getImmutableInstance(this.basicArrayListUtil)
                AllBinary.run(this.END_RUNNABLE)
            else
                this.currentPassRunnable = this.SECOND_RUNNABLE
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
            local localPathFindingInfo = (this.pathFindingInfo)
            this.list = AllBinary.getPathsList(AllBinary.getWaypoint(AllBinary.getWaypointBehavior(this.targetPathFindingLayer)), geographicMapCellPosition, localPathFindingInfo, this.multipassState)
            if this.list !== AllBinary.getImmutableInstance(this.basicArrayListUtil)
                AllBinary.run(this.END_RUNNABLE)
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
            AllBinary.setWaypointPathsList(waypointBehavior, this.list)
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
    multipassWaypointPathRunnable::Any
    FirstRunnable() = new()
end


function initFieldsFirstRunnable(this::FirstRunnable)
    this.multipassWaypointPathRunnable = nothing
        
    nothing
end
    

function initFirstRunnable(this::FirstRunnable, multipassWaypointPathRunnable)
        initARunnable(this)
        initFieldsFirstRunnable(this)
            this.multipassWaypointPathRunnable = multipassWaypointPathRunnable
        nothing
end

function newFirstRunnable(multipassWaypointPathRunnable)
    this = FirstRunnable()
    initFirstRunnable(this, multipassWaypointPathRunnable)
    this
end
    

function run(this::FirstRunnable)
            AllBinary.processFirstRunnable(this.multipassWaypointPathRunnable)
        nothing
end

#    private boolean first = true;
# extends ARunnable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SecondRunnable <: JObject
    multipassWaypointPathRunnable::Any
    SecondRunnable() = new()
end


function initFieldsSecondRunnable(this::SecondRunnable)
    this.multipassWaypointPathRunnable = nothing
        
    nothing
end
    

function initSecondRunnable(this::SecondRunnable, multipassWaypointPathRunnable)
        initARunnable(this)
        initFieldsSecondRunnable(this)
            this.multipassWaypointPathRunnable = multipassWaypointPathRunnable
        nothing
end

function newSecondRunnable(multipassWaypointPathRunnable)
    this = SecondRunnable()
    initSecondRunnable(this, multipassWaypointPathRunnable)
    this
end
    

function run(this::SecondRunnable)
            AllBinary.processSecondRunnable(this.multipassWaypointPathRunnable)
        nothing
end

# extends ARunnable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct EndRunnable <: JObject
    multipassWaypointPathRunnable::Any
    EndRunnable() = new()
end


function initFieldsEndRunnable(this::EndRunnable)
    this.multipassWaypointPathRunnable = nothing
        
    nothing
end
    

function initEndRunnable(this::EndRunnable, multipassWaypointPathRunnable)
        initARunnable(this)
        initFieldsEndRunnable(this)
            this.multipassWaypointPathRunnable = multipassWaypointPathRunnable
        nothing
end

function newEndRunnable(multipassWaypointPathRunnable)
    this = EndRunnable()
    initEndRunnable(this, multipassWaypointPathRunnable)
    this
end
    

function run(this::EndRunnable)
            AllBinary.processEndRunnable(this.multipassWaypointPathRunnable)
        nothing
end

