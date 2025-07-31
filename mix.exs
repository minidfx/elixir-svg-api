defmodule SvgApi.MixProject do
  use Mix.Project

  def project do
    [
      app: :svg_api,
      version: "0.11.0",
      elixir: "~> 1.18",
      elixirc_paths: ["lib"],
      start_permanent: Mix.env() == :prod,
      aliases: aliases(),
      deps: deps()
    ]
  end

  # Configuration for the OTP application.
  #
  # Type `mix help compile.app` for more information.
  def application do
    [
      mod: {SvgApi.Application, []},
      extra_applications: [:logger]
    ]
  end

  # Specifies your project dependencies.
  #
  # Type `mix help deps` for examples and options.
  defp deps do
    [
      {:plug, "~> 1.18"},
      {:bandit, "~> 1.7"},
      {:resvg, "~> 0.5.0"},
      {:credo, "~> 1.7", only: [:dev], runtime: false},
      {:recode, "~> 0.7.3", only: [:dev], runtime: false}
    ]
  end

  # Aliases are shortcuts or tasks specific to the current project.
  # For example, to install project dependencies and perform other setup tasks, run:
  #
  #     $ mix setup
  #
  # See the documentation for `Mix` for more info on aliases.
  defp aliases do
    [
      setup: ["deps.get", "deps.compile"]
    ]
  end
end
