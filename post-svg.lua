-- example HTTP POST script which demonstrates setting the
-- HTTP method, body, and adding a header

file                         = io.open("svg.svg", "rb")

wrk.method                   = "POST"
wrk.body                     = file:read("*a")

wrk.headers["Authorization"] = "Basic 51FB02F7-E82F-4B70-937D-354E60D05600"
wrk.headers["Content-Type"]  = "application/svg+xml"

file:close()
