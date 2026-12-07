package com.price_aggr

import io.ktor.http.HttpStatusCode
import io.ktor.server.application.*
import io.ktor.server.response.*
import io.ktor.server.routing.*
import io.ktor.server.sse.*
import io.ktor.sse.*

fun Application.configureRouting() {
    routing {
        get("/") {
            call.respondText("Hello, World!")
        }
        sse("/hello") {
            send(ServerSentEvent("world"))
        }
        get("/health"){
        call.respond("Server is running...")
        }
    }
}