# Generated Code Do Not Modify
# package org.allbinary.business.advertisement
# java-import org.allbinary.game.GameAdState
# java-import org.allbinary.logic.system.SoftwareInformation
# java-interfaces GameAdStateFactory GameAdStateFactoryInterface

mutable struct GameAdStateFactory <: JObject
    gameAdStateArray::Any
    gameAdState::Any
    GameAdStateFactory() = new(nothing, nothing)
end

const GameAdStateFactory_instanceValue = Ref{Any}(nothing)
const GameAdStateFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GameAdStateFactory})
    if !GameAdStateFactory_instanceSet[]
        GameAdStateFactory_instanceSet[] = true
        GameAdStateFactory_instanceValue[] = AllBinary.newGameAdStateFactory()
    end
    GameAdStateFactory_instanceValue[]
end
function staticSet_instance(::Type{GameAdStateFactory}, value)
    GameAdStateFactory_instanceSet[] = true
    GameAdStateFactory_instanceValue[] = value
end

function initFieldsGameAdStateFactory(this::GameAdStateFactory)
    this.gameAdStateArray = Any[AllBinary.newGameAdState(AllBinary.newAppNameLicensingAdConfiguration())]
    this.gameAdState = this.gameAdStateArray[(0 % Int32) + 1]
    nothing
end

function initGameAdStateFactory(this::GameAdStateFactory)
    initFieldsGameAdStateFactory(this)
end

function newGameAdStateFactory()
    this = GameAdStateFactory()
    initGameAdStateFactory(this)
    this
end


function getInstance(::Type{GameAdStateFactory})
        return staticGet_instance(GameAdStateFactory)
end


function getCurrentInstance(this::GameAdStateFactory)
        return this.gameAdState
end


function getInstanceForApp(this::GameAdStateFactory, softwareInformation::jOverloadType(:SoftwareInformation))
        this.gameAdState = this.gameAdStateArray[(0 % Int32) + 1]
        return this.gameAdStateArray[(0 % Int32) + 1]
end


function isEnabled(this::GameAdStateFactory)
        return false
end

