#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.renderer
# java-import javax.microedition.khronos.opengles.GL10
# java-import javax.microedition.lcdui.Image
# java-import org.allbinary.image.opengles.OpenGLESImage
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

mutable struct AllBinaryRendererBase3 <: JObject
    list::Any
    AllBinaryRendererBase3() = new(nothing)
end


function initFieldsAllBinaryRendererBase3(this::AllBinaryRendererBase3)
    this.list = AllBinary.newBasicArrayListD()
    nothing
end

function initAllBinaryRendererBase3(this::AllBinaryRendererBase3)
    initFieldsAllBinaryRendererBase3(this)
end

function newAllBinaryRendererBase3()
    this = AllBinaryRendererBase3()
    initAllBinaryRendererBase3(this)
    this
end


function update(this::AllBinaryRendererBase3, gl::jOverloadType(:GL10))
        while AllBinary.size(this.list) > (0 % Int32)
            local openGLESImage = (AllBinary.removeAt(this.list, (0 % Int32)))
            if openGLESImage !== nothing
                AllBinary.set(openGLESImage, gl)
            end
        end
        nothing
end


function add(this::AllBinaryRendererBase3, image::jOverloadType(:Image))
        AllBinary.add(this.list, image)
        nothing
end

