# Generated Code Do Not Modify
# package org.allbinary.game.terrain
# java-import org.allbinary.logic.communication.log.ForcedLogUtil
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.logic.util.event.EventStrings
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-interfaces TerrainEventListener TerrainEventListenerInterface

mutable struct TerrainEventListener <: JObject
    list::Any
    TerrainEventListener() = new(nothing)
end


function initFieldsTerrainEventListener(this::TerrainEventListener)
    this.list = AllBinary.newBasicArrayListD()
    nothing
end

function initTerrainEventListener(this::TerrainEventListener)
    initFieldsTerrainEventListener(this)
end

function newTerrainEventListener()
    this = TerrainEventListener()
    initTerrainEventListener(this)
    this
end


function onEvent(this::TerrainEventListener, eventObject::jOverloadType(:AllBinaryEventObject))
        AllBinary.log(ForcedLogUtil, AllBinary.getInstance(EventStrings).PERFORMANCE_MESSAGE, this)
        nothing
end


function onTerrainEvent(this::TerrainEventListener, terrainEvent::jOverloadType(:TerrainEvent))
        AllBinary.clear(this.list)
        AllBinary.add(this.list, terrainEvent)
        nothing
end


function getList(this::TerrainEventListener)
        return this.list
end

