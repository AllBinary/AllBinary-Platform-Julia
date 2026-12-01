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

mutable struct Aggression <: JObject
    ram::Any
    projectile::Any
    drops::Any
    Aggression() = new()
end


function initFieldsAggression(this::Aggression)
    this.ram = nothing
    this.projectile = nothing
    this.drops = nothing
    this.ram = AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), Int32(0))
    this.projectile = AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), Int32(0))
    this.drops = AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), Int32(0))
    nothing
end


function initAggression(this::Aggression, ram, projectile, drops)
        initFieldsAggression(this)
        AllBinary.setRam(this, ram)
        AllBinary.setProjectile(this, projectile)
        AllBinary.setDrops(this, drops)
        nothing
end

function newAggression(ram, projectile, drops)
    this = Aggression()
    initAggression(this, ram, projectile, drops)
    this
end


function getRam(this::Aggression)
        return this.ram
end


function setRam(this::Aggression, ram)
        this.ram = ram
        nothing
end


function getProjectile(this::Aggression)
        return this.projectile
end


function setProjectile(this::Aggression, projectile)
        this.projectile = projectile
        nothing
end


function getDrops(this::Aggression)
        return this.drops
end


function setDrops(this::Aggression, drops)
        this.drops = drops
        nothing
end

