defmodule SvgApiWeb.Router do
  @moduledoc """
  The HTTP pipelines description.
  """
  use Plug.Router

  alias SvgApiWeb.HomePlug
  alias SvgApiWeb.WarmupPlug
  alias SvgApiWeb.HealthPlug
  alias SvgApiWeb.ProcessToPngPlug

  if Mix.env() == :dev do
    use Plug.Debugger
  end

  plug(BasicAuth)

  plug(:match)
  plug(:dispatch)

  get("/", to: HomePlug)
  get("/warmup", to: WarmupPlug)
  get("/health", to: HealthPlug)
  post("/process-to-png", to: ProcessToPngPlug)
end
