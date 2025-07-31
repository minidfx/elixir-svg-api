import Config

# For development, we disable any cache and enable
# debugging and code reloading.
#
# The watchers configuration can be used to run external
# watchers to your application. For example, we can use it
# to bundle .js and .css sources.

config :svg_api,
  api_key: "51FB02F7-E82F-4B70-937D-354E60D05600"

# Do not include metadata nor timestamps in development logs
config :logger, :console, format: "[$level] $message\n"
