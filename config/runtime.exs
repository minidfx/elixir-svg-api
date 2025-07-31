import Config

if config_env() == :prod do
  config :svg_api,
    port: String.to_integer(System.get_env("PORT") || "4000"),
    api_key: System.fetch_env!("API_TOKEN")
end
