package com.app

class UrlMappings {

    static mappings = {

        "/"(view:"/index")

        "/event/uiList"(controller:"event", action:"uiList")
        "/event/uiCreate"(controller:"event", action:"uiCreate")
        "/event/createUI"(controller:"event", action:"createUI")

        "/api/event/create"(controller:"event", action:"create")
        "/api/events"(controller:"event", action:"list")
    }
}
