defmodule SvgApiWeb.HomePlug do
  @moduledoc """
  Home page of the API, usefull to display the version. 
  """
  @behaviour Plug

  import Plug.Conn, only: [send_file: 3]

  @impl true
  def init(opts), do: opts

  @impl true
  def call(%Plug.Conn{} = conn, _options \\ []) do
    index_file = Application.app_dir(:svg_api, "priv/static/index.html")
    send_file(conn, 200, index_file)
  end
end
