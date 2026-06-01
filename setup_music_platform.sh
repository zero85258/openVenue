#!/bin/bash

echo "🎧 Creating Music Matcher Grails MVP UI..."

# ========================
# Layout
# ========================
mkdir -p grails-app/views/layouts
cat <<'EOL' > grails-app/views/layouts/main.gsp
<!doctype html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Music Matcher</title>
    <style>
        body { font-family: Arial; margin:0; background:#111; color:#eee; }
        .navbar { background:#222; padding:10px; }
        .navbar a { color:#0f0; margin-right:15px; text-decoration:none; }
        .container { padding:20px; }
        .card { background:#1a1a1a; padding:15px; margin:10px 0; border-radius:8px; }
        input { padding:8px; margin:5px 0; width:100%; }
        button { padding:10px; background:#0f0; border:none; cursor:pointer; }
    </style>
</head>
<body>

<div class="navbar">
    <a href="/">Home</a>
    <a href="/event/uiList">Events</a>
    <a href="/event/uiCreate">Create Event</a>
</div>

<div class="container">
    <g:layoutBody/>
</div>

</body>
</html>
EOL

# ========================
# Index Page
# ========================
mkdir -p grails-app/views
cat <<'EOL' > grails-app/views/index.gsp
<h1>🎧 Music Matcher</h1>

<div class="card">
    <h2>我是場地方</h2>
    <p>發布場地 / 找演出</p>
</div>

<div class="card">
    <h2>我是演出方</h2>
    <p>找場地 / 接活動</p>
</div>

<div class="card">
    <h2>我是器材方</h2>
    <p>出租設備</p>
</div>
EOL

# ========================
# Event UI List
# ========================
mkdir -p grails-app/views/event
cat <<'EOL' > grails-app/views/event/uiList.gsp
<h2>🎤 活動列表</h2>

<g:each in="${events}" var="e">
    <div class="card">
        <h3>${e.title}</h3>
        <p>日期: ${e.eventDate}</p>
    </div>
</g:each>
EOL

# ========================
# Event UI Create
# ========================
cat <<'EOL' > grails-app/views/event/uiCreate.gsp
<h2>建立活動</h2>

<form action="/event/createUI" method="post">
    <input name="title" placeholder="活動名稱"/>
    <input name="eventDate" placeholder="YYYY-MM-DD"/>
    <button type="submit">建立</button>
</form>
EOL

# ========================
# Event Controller (UI + API)
# ========================
mkdir -p grails-app/controllers/com/app
cat <<'EOL' > grails-app/controllers/com/app/EventController.groovy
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
EOL

# ========================
# URL Mappings
# ========================
mkdir -p grails-app/controllers/com/app
cat <<'EOL' > grails-app/controllers/com/app/UrlMappings.groovy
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
EOL

echo "✅ Done!"
echo "👉 Run: grails run-app"
echo "👉 Open: http://localhost:8080"
