# SvgApi

API to translate an SVG to PNG on Azure as a container for an app service.  
It was a test to move to Linux on Azure without using the .NET stack.

## Fonts

The major advantage of the [resvg](https://github.com/linebender/resvg) is to
be able to not use the system font manager. We can load a set of chosen fonts.

## Optimization

I tried some optimizations suggested by
[mix](https://hexdocs.pm/mix/Mix.Tasks.Release.html#module-using-images)
documentation and by the
[elixir forum](https://elixirforum.com/t/plug-post-performance/473/2) but
the results are not really different, useless in my case.

## Benchmarks

Benchmarks run on the Azure AppService `B2:1` with **wrk**.

```bash
wrk -t12 -c400 -d30s http://localhost:4000/process-to-png -s post-svg.lua
```

- vCPU: 2
- RAM: 3.5 GB
- ACU: 100

### Without ERL flags and hipe optimization

```bash
❯ wrk -t12 -c400 -d30s https://<scm-name>.azurewebsites.net/process-to-png -s post-svg.lua

Running 30s test @ https://<scm-name>.azurewebsites.net/process-to-png
  12 threads and 400 connections
  Thread Stats   Avg      Stdev     Max   +/- Stdev
    Latency     1.74s   321.08ms   2.00s    84.21%
    Req/Sec     2.12      4.20    30.00     85.71%
  167 requests in 30.09s, 36.59MB read
  Socket errors: connect 157, read 0, write 0, timeout 129
Requests/sec:      5.55
Transfer/sec:      1.22MB
```

### With ERL flags but without hipe optimization

```bash
❯ wrk -t12 -c400 -d30s https://<scm-name>.azurewebsites.net/process-to-png -s post-svg.lua

Running 30s test @ https://<scm-name>.azurewebsites.net/process-to-png
  12 threads and 400 connections
  Thread Stats   Avg      Stdev     Max   +/- Stdev
    Latency   984.99ms  358.81ms   1.38s    60.00%
    Req/Sec     4.14      5.88    29.00     92.17%
  200 requests in 30.07s, 41.22MB read
  Socket errors: connect 157, read 0, write 0, timeout 195
Requests/sec:      6.65
Transfer/sec:      1.37MB
```

### With ERL flags and with hipe optimization

```bash
❯ wrk -t12 -c400 -d30s https://<scm-name>.azurewebsites.net/process-to-png -s post-svg.lua

Running 30s test @ https://<scm-name>.azurewebsites.net/process-to-png
  12 threads and 400 connections
  Thread Stats   Avg      Stdev     Max   +/- Stdev
    Latency     1.21s   406.41ms   1.97s    58.21%
    Req/Sec     2.83      4.47    29.00     84.88%
  187 requests in 30.09s, 38.45MB read
  Socket errors: connect 157, read 0, write 0, timeout 120
Requests/sec:      6.22
Transfer/sec:      1.28MB
```
