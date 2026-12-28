def app(environ, start_response):
    start_response("200 OK", [("Content-Type", "text/plain; charset=utf-8")])
    return ["Brújula: 36 productos en catálogo\n".encode()]
