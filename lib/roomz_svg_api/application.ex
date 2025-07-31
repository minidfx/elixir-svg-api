defmodule SvgApi.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      # Start a worker by calling: SvgApi.Worker.start_link(arg)
      # {SvgApi.Worker, arg},
      # Start to serve requests, typically the last entry
      {
        Bandit,
        plug: SvgApiWeb.Router,
        otp_app: :svg_api,
        port: Application.fetch_env!(:svg_api, :port),
        websocket_options: [enabled: false],
        thousand_island_options: [
          num_connections: 100_000,
          num_acceptors: System.schedulers_online() * 2,
          transport_options: [{:nodelay, true}]
        ]
      }
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: SvgApi.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
