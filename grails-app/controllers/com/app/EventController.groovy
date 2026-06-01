package com.app

import grails.converters.JSON

class EventController {

    // API
    def create() {
        def event = new Event(params)
        event.save(flush:true)
        render event as JSON
    }

    def list() {
        render Event.list() as JSON
    }

    // UI list
    def uiList() {
        [events: Event.list()]
    }

    def uiCreate() {}

    def createUI() {
        def event = new Event(
            title: params.title,
            eventDate: Date.parse("yyyy-MM-dd", params.eventDate)
        )
        event.save(flush:true)
        redirect(action:"uiList")
    }
}
