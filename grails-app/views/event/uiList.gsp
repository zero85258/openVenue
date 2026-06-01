<h2>🎤 活動列表</h2>

<g:each in="${events}" var="e">
    <div class="card">
        <h3>${e.title}</h3>
        <p>日期: ${e.eventDate}</p>
    </div>
</g:each>
