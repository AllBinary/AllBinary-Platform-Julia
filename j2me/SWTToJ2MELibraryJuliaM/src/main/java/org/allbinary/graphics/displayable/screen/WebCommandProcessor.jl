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
# package org.allbinary.graphics.displayable.screen
# java-import java.awt.Desktop
# java-import java.net.URI
# java-import javax.microedition.lcdui.Canvas
# java-import javax.microedition.lcdui.Command
# java-import javax.microedition.lcdui.CommandListener
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

mutable struct WebCommandProcessor <: JObject
    logUtil::Any
    aboutCommandProcessor_pWebCommandProcessor::Any
    list::Any
    WebCommandProcessor() = new(nothing, nothing, nothing)
end

const WebCommandProcessor_instanceValue = Ref{Any}(nothing)
const WebCommandProcessor_instanceSet = Ref(false)
function staticGet_instance(::Type{WebCommandProcessor})
    if !WebCommandProcessor_instanceSet[]
        WebCommandProcessor_instanceSet[] = true
        WebCommandProcessor_instanceValue[] = AllBinary.newWebCommandProcessor()
    end
    WebCommandProcessor_instanceValue[]
end
function staticSet_instance(::Type{WebCommandProcessor}, value)
    WebCommandProcessor_instanceSet[] = true
    WebCommandProcessor_instanceValue[] = value
end

function initFieldsWebCommandProcessor(this::WebCommandProcessor)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.aboutCommandProcessor_pWebCommandProcessor = AllBinary.getInstance(AboutCommandProcessor)
    this.list = AllBinary.newBasicArrayListD()
    nothing
end

function initWebCommandProcessor(this::WebCommandProcessor)
    initFieldsWebCommandProcessor(this)
end

function newWebCommandProcessor()
    this = WebCommandProcessor()
    initWebCommandProcessor(this)
    this
end


function getInstance(::Type{WebCommandProcessor})
        return staticGet_instance(WebCommandProcessor)
end


function process(this::WebCommandProcessor, midletCommandListener::jOverloadType(:CommandListener), command::jOverloadType(:Command), canvas::jOverloadType(:Canvas))
        try
            if AllBinary.isDesktopSupported(Desktop) && AllBinary.isSupported(AllBinary.getDesktop(Desktop), staticGet_Action(Desktop).BROWSE)
                AllBinary.browse(AllBinary.getDesktop(Desktop), AllBinary.newURI((AllBinary.removeAt(this.list, (0 % Int32)))))
            end
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, "process", e)
        end
        nothing
end

