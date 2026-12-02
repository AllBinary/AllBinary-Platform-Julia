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
# package org.allbinary.graphics.opengles
# java-import java.io.Closeable
# java-import java.io.DataInputStream
# java-import java.io.InputStream
# java-import java.io.OutputStream
# java-import org.allbinary.TsUtil
# java-import org.allbinary.logic.io.AbDataOutputStream
# java-import org.allbinary.logic.io.FileStreamFactory
# java-import org.allbinary.logic.io.StreamUtil
# java-import org.allbinary.logic.io.file.FileFactory
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.communication.log.PreLogUtil
# java-import org.allbinary.game.configuration.event.ChangedGameFeatureListener
# java-import org.allbinary.game.configuration.feature.Feature
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.configuration.feature.MainFeatureFactory
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.io.NullCloseable

mutable struct OpenGLConfiguration <: JObject
    logUtil::Any
    FILE::Any
    commonStrings::Any
    tsUtil::Any
    opengl::Bool
    type_::Any
    imageColor::Any
    color::Any
    versionSelector::Any
    OpenGLConfiguration() = new(nothing, nothing, nothing, nothing, false, nothing, nothing, nothing, nothing)
end

const OpenGLConfiguration_instanceValue = Ref{Any}(nothing)
const OpenGLConfiguration_instanceSet = Ref(false)
function staticGet_instance(::Type{OpenGLConfiguration})
    if !OpenGLConfiguration_instanceSet[]
        OpenGLConfiguration_instanceSet[] = true
        OpenGLConfiguration_instanceValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    OpenGLConfiguration_instanceValue[]
end
function staticSet_instance(::Type{OpenGLConfiguration}, value)
    OpenGLConfiguration_instanceSet[] = true
    OpenGLConfiguration_instanceValue[] = value
end

function initFieldsOpenGLConfiguration(this::OpenGLConfiguration)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.FILE = "OpenGLConfiguration.dat"
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    this.tsUtil = AllBinary.getInstance(TsUtil)
    this.opengl = false
    this.type_ = AllBinary.getInstance(OpenGLFeatureFactory).OPENGL_AS_GAME_THREAD
    this.imageColor = AllBinary.getInstance(OpenGLFeatureFactory).IMAGE_COLOR_DEPTH_4444
    this.color = AllBinary.getInstance(OpenGLFeatureFactory).IMAGE_COLOR_DEPTH_4444
    this.versionSelector = AllBinary.getInstance(OpenGLFeatureFactory).OPENGL_AUTO_SELECT
    nothing
end


function getInstance(::Type{OpenGLConfiguration})
        if staticGet_instance(OpenGLConfiguration) === AllBinary.getInstance(NullUtil).NULL_OBJECT
            staticSet_instance(OpenGLConfiguration, AllBinary.newOpenGLConfiguration())
        end
        return (staticGet_instance(OpenGLConfiguration))
end


function initOpenGLConfiguration(this::OpenGLConfiguration)
        initFieldsOpenGLConfiguration(this)
        try
            if AllBinary.isFile(AllBinary.getInstance(FileFactory), this.FILE)
                AllBinary.read(this)
            else
                AllBinary.write(this)
            end
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        end
        nothing
end

function newOpenGLConfiguration()
    initializeJavaClass(OpenGLConfiguration)
    this = OpenGLConfiguration()
    initOpenGLConfiguration(this)
    this
end


function read(this::OpenGLConfiguration)
        local openGLFeatureFactory = AllBinary.getInstance(OpenGLFeatureFactory)
        local fileInputStreamFactory = AllBinary.getInstance(FileStreamFactory)
        local fileInputStream = AllBinary.getFileInputStreamInstance(fileInputStreamFactory, AllBinary.getInstance(StringUtil).EMPTY_STRING, this.FILE)
        local dataInputStream = AllBinary.newDataInputStream(fileInputStream)
        local openGLValue::Int32 = AllBinary.readInt(dataInputStream)
        if openGLValue == (0 % Int32)
            AllBinary.setOpenGL(this, false)
        elseif openGLValue == (1 % Int32)
            AllBinary.setOpenGL(this, true)
        else
            throw(jNewException("Exception", "Invalid OpenGL Setting"))
        end
        local version = AllBinary.readUTF(dataInputStream)
        if AllBinary.compareTo(this.tsUtil, version, AllBinary.getName(openGLFeatureFactory.OPENGL_AUTO_SELECT)) == (0 % Int32)
            AllBinary.setVersionSelector(this, openGLFeatureFactory.OPENGL_AUTO_SELECT)
        elseif AllBinary.compareTo(this.tsUtil, version, AllBinary.getName(openGLFeatureFactory.OPENGL_MINIMUM)) == (0 % Int32)
            AllBinary.setVersionSelector(this, openGLFeatureFactory.OPENGL_MINIMUM)
        else
            throw(jNewException("Exception", jstr("OpenGLConfiguration: Error reading version selector: ") * jstr(version)))
        end
        local type_ = AllBinary.readUTF(dataInputStream)
        if AllBinary.compareTo(this.tsUtil, type_, AllBinary.getName(openGLFeatureFactory.OPENGL_AS_GAME_THREAD)) == (0 % Int32)
            AllBinary.setType(this, openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
        elseif AllBinary.compareTo(this.tsUtil, type_, AllBinary.getName(openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)) == (0 % Int32)
            AllBinary.setType(this, openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)
        else
            throw(jNewException("Exception", "OpenGLConfiguration: Error reading image color"))
        end
        local imageColor = AllBinary.readUTF(dataInputStream)
        if AllBinary.compareTo(this.tsUtil, imageColor, AllBinary.getName(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)) == (0 % Int32)
            AllBinary.setImageColor(this, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
        elseif AllBinary.compareTo(this.tsUtil, imageColor, AllBinary.getName(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)) == (0 % Int32)
            AllBinary.setImageColor(this, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
        elseif AllBinary.compareTo(this.tsUtil, imageColor, AllBinary.getName(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)) == (0 % Int32)
            AllBinary.setImageColor(this, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
        else
            throw(jNewException("Exception", jstr("OpenGLConfiguration: Error reading image color: ") * jstr(imageColor)))
        end
        local color = AllBinary.readUTF(dataInputStream)
        if AllBinary.compareTo(this.tsUtil, color, AllBinary.getName(openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444)) == (0 % Int32)
            AllBinary.setColor(this, openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444)
        elseif AllBinary.compareTo(this.tsUtil, color, AllBinary.getName(openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)) == (0 % Int32)
            AllBinary.setColor(this, openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)
        elseif AllBinary.compareTo(this.tsUtil, color, AllBinary.getName(openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888)) == (0 % Int32)
            AllBinary.setColor(this, openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888)
        else
            throw(jNewException("Exception", jstr("OpenGLConfiguration: Error reading color: ") * jstr(color)))
        end
        AllBinary.put(PreLogUtil, jstr("Read Configuration: ") * jstr(AllBinary.toString(this)), this, "read")
        nothing
end


function write(this::OpenGLConfiguration)
        local closeable = staticGet_NULL_CLOSEABLE(NullCloseable)
        try
            AllBinary.put(PreLogUtil, jstr("Write Configuration: ") * jstr(AllBinary.toString(this)), this, "write")
            local fileInputStreamFactory = AllBinary.getInstance(FileStreamFactory)
            local fileOutputStream = AllBinary.getFileOutputStreamInstance(fileInputStreamFactory, AllBinary.getInstance(StringUtil).EMPTY_STRING, this.FILE)
            local dataOutputStream = AllBinary.newAbDataOutputStream(fileOutputStream)
            closeable = dataOutputStream
            if AllBinary.isOpenGL(this)
                AllBinary.writeInt(dataOutputStream, (1 % Int32))
            else
                AllBinary.writeInt(dataOutputStream, (0 % Int32))
            end
            AllBinary.writeUTF(dataOutputStream, AllBinary.getName(AllBinary.getVersionSelector(this)))
            AllBinary.writeUTF(dataOutputStream, AllBinary.getName(AllBinary.getType(this)))
            AllBinary.writeUTF(dataOutputStream, AllBinary.getName(AllBinary.getImageColor(this)))
            AllBinary.writeUTF(dataOutputStream, AllBinary.getName(AllBinary.getColor(this)))
            AllBinary.flush(dataOutputStream)
        catch e
            throw(e)
        finally
            AllBinary.close(AllBinary.getInstance(StreamUtil), closeable)
        end
        nothing
end


function init(this::OpenGLConfiguration)
        local features = AllBinary.getInstance(Features)
        if AllBinary.isChangedFeature(AllBinary.getInstance(ChangedGameFeatureListener), AllBinary.getInstance(MainFeatureFactory).STATIC)
            local openGLFeatureFactory = AllBinary.getInstance(OpenGLFeatureFactory)
            if AllBinary.isOpenGL(this)
                if AllBinary.isFeature(features, openGLFeatureFactory.OPENGL_2D) || AllBinary.isFeature(features, openGLFeatureFactory.OPENGL_3D) || AllBinary.isFeature(features, openGLFeatureFactory.OPENGL_2D_AND_3D)
                    if !AllBinary.isDefault(features, AllBinary.getInstance(OpenGLFeatureFactory).OPENGL)
                        AllBinary.putF(this.logUtil, "Turning on OpenGL as Default", this, this.commonStrings.INIT)
                        AllBinary.addDefault(features, AllBinary.getInstance(OpenGLFeatureFactory).OPENGL)
                        AllBinary.putF(this.logUtil, jstr("Using OpenGL Type Feature: ") * jstr(AllBinary.getType(this)), this, this.commonStrings.INIT)
                        AllBinary.addDefault(features, AllBinary.getType(this))
                        AllBinary.putF(this.logUtil, jstr("Using OpenGL ImageColor Feature: ") * jstr(AllBinary.getImageColor(this)), this, this.commonStrings.INIT)
                        AllBinary.addDefault(features, AllBinary.getImageColor(this))
                        AllBinary.putF(this.logUtil, jstr("Using OpenGL Color Feature: ") * jstr(AllBinary.getColor(this)), this, this.commonStrings.INIT)
                        AllBinary.addDefault(features, AllBinary.getColor(this))
                        AllBinary.putF(this.logUtil, jstr("Using OpenGL Version Selector Feature: ") * jstr(AllBinary.getVersionSelector(this)), this, this.commonStrings.INIT)
                        AllBinary.addDefault(features, AllBinary.getVersionSelector(this))
                    end
                else
                    AllBinary.putF(this.logUtil, "OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)", this, this.commonStrings.INIT)
                end
            else
                AllBinary.putF(this.logUtil, "OpenGL is Off", this, this.commonStrings.INIT)
            end
        else
            if AllBinary.isOpenGL(this) && !AllBinary.isDefault(features, AllBinary.getInstance(OpenGLFeatureFactory).OPENGL)
                AllBinary.put(PreLogUtil, "OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)", this, this.commonStrings.INIT)
            end
        end
        AllBinary.put(PreLogUtil, AllBinary.toString(this), this, this.commonStrings.INIT)
        nothing
end


function update(this::OpenGLConfiguration, gameFeature::jOverloadType(:Feature), colorLocked)
        local features = AllBinary.getInstance(Features)
        local openGLFeatureFactory = AllBinary.getInstance(OpenGLFeatureFactory)
        local modified::Bool = false
        if gameFeature === openGLFeatureFactory.OPENGL
            if AllBinary.isFeature(features, gameFeature)
                if !AllBinary.isOpenGL(this)
                    AllBinary.setOpenGL(this, true)
                    modified = true
                end
            else
                if AllBinary.isOpenGL(this)
                    AllBinary.setOpenGL(this, false)
                    modified = true
                end
            end
        end
        if gameFeature === openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS || gameFeature === openGLFeatureFactory.OPENGL_AS_GAME_THREAD
            if AllBinary.isFeature(features, gameFeature)
                if gameFeature !== AllBinary.getType(this)
                    AllBinary.setType(this, (gameFeature))
                    modified = true
                end
            end
        end
        if gameFeature === openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444 || gameFeature === openGLFeatureFactory.IMAGE_COLOR_DEPTH_565 || gameFeature === openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888
            if AllBinary.isFeature(features, gameFeature)
                if AllBinary.getImageColor(this) !== gameFeature
                    AllBinary.setImageColor(this, (gameFeature))
                    if colorLocked
                        if gameFeature === openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444
                            AllBinary.setColor(this, openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444)
                        elseif gameFeature === openGLFeatureFactory.IMAGE_COLOR_DEPTH_565
                            AllBinary.setColor(this, openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)
                        elseif gameFeature === openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888
                            AllBinary.setColor(this, openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888)
                        end
                    end
                    modified = true
                end
            end
        end
        if gameFeature === openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444 || gameFeature === openGLFeatureFactory.OPENGL_COLOR_DEPTH_565 || gameFeature === openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888
            if AllBinary.isFeature(features, gameFeature)
                if AllBinary.getColor(this) !== gameFeature
                    AllBinary.setColor(this, (gameFeature))
                    modified = true
                end
            end
        end
        if gameFeature === openGLFeatureFactory.OPENGL_AUTO_SELECT || gameFeature === openGLFeatureFactory.OPENGL_MINIMUM
            if AllBinary.isFeature(features, gameFeature)
                AllBinary.setVersionSelector(this, (gameFeature))
            end
            modified = true
        end
        if modified
            AllBinary.write(this)
        end
        nothing
end


function setOpenGL(this::OpenGLConfiguration, opengl)
        this.opengl = opengl
        nothing
end


function isOpenGL(this::OpenGLConfiguration)
        return this.opengl
end


function setImageColor(this::OpenGLConfiguration, imageColor::jOverloadType(:OpenGLFeature))
        this.imageColor = imageColor
        nothing
end


function getImageColor(this::OpenGLConfiguration)
        return this.imageColor
end


function setColor(this::OpenGLConfiguration, color::jOverloadType(:OpenGLFeature))
        this.color = color
        nothing
end


function getColor(this::OpenGLConfiguration)
        return this.color
end


function setVersionSelector(this::OpenGLConfiguration, versionSelector::jOverloadType(:OpenGLFeature))
        this.versionSelector = versionSelector
        nothing
end


function getVersionSelector(this::OpenGLConfiguration)
        return this.versionSelector
end


function setType(this::OpenGLConfiguration, type_::jOverloadType(:OpenGLFeature))
        this.type_ = type_
        nothing
end


function getType(this::OpenGLConfiguration)
        return this.type_
end


function toString(this::OpenGLConfiguration)
        local stringBuffer = AllBinary.newStringMaker()
        local stringUtil = AllBinary.getInstance(StringUtil)
        AllBinary.append(stringBuffer, " isOpenGL: ")
        AllBinary.appendboolean(stringBuffer, AllBinary.isOpenGL(this))
        AllBinary.append(stringBuffer, " VersionSelector: ")
        AllBinary.append(stringBuffer, AllBinary.toString(stringUtil, AllBinary.getVersionSelector(this)))
        AllBinary.append(stringBuffer, " Type: ")
        AllBinary.append(stringBuffer, AllBinary.toString(stringUtil, AllBinary.getType(this)))
        AllBinary.append(stringBuffer, " Image Color: ")
        AllBinary.append(stringBuffer, AllBinary.toString(stringUtil, AllBinary.getImageColor(this)))
        AllBinary.append(stringBuffer, " Color: ")
        AllBinary.append(stringBuffer, AllBinary.toString(stringUtil, AllBinary.getColor(this)))
        return AllBinary.toString(stringBuffer)
end

