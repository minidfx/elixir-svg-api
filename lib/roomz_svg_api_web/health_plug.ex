defmodule SvgApiWeb.HealthPlug do
  @moduledoc """
  The health endpoint tested by Azure to identify the bad instances.
  """

  @behaviour Plug

  import Plug.Conn, only: [send_resp: 3]

  @impl true
  def init(opts), do: opts

  @impl true
  def call(%Plug.Conn{} = conn, _options \\ []) do
    send_resp(conn, 200, "Healthy")
  end
end
