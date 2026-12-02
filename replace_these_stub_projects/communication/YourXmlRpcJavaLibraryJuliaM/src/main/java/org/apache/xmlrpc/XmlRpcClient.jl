# Generated Code Do Not Modify
# package org.apache.xmlrpc
# java-import java.io.IOException
# java-import java.net.MalformedURLException
# java-import java.net.URL
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.init.crypt.jcehelper.CryptInterface
# java-import org.allbinary.logic.NullUtil
# java-interfaces XmlRpcClient XmlRpcHandler

mutable struct XmlRpcClient <: JObject
    url::Any
    XmlRpcClient() = new(nothing)
end


function initFieldsXmlRpcClient(this::XmlRpcClient)
    
    nothing
end


function initXmlRpcClient(this::XmlRpcClient, url)
        initFieldsXmlRpcClient(this)
        this.url = AllBinary.newURL(url)
        nothing
end

function newXmlRpcClient(url)
    initializeJavaClass(XmlRpcClient)
    this = XmlRpcClient()
    initXmlRpcClient(this, url)
    this
end


function getURL(this::XmlRpcClient)
        return this.url
end


function setBasicAuthentication(this::XmlRpcClient, user, password)
        nothing
        nothing
end


function execute(this::XmlRpcClient, method, params::jOverloadType(:BasicArrayList))
        return AllBinary.getInstance(NullUtil).NULL_OBJECT
end


function executeWithCrypt(this::XmlRpcClient, method, params::jOverloadType(:BasicArrayList), cryptInterface::jOverloadType(:CryptInterface))
        return AllBinary.getInstance(NullUtil).NULL_OBJECT
end

