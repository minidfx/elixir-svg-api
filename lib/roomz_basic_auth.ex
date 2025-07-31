defmodule BasicAuth do
  @moduledoc """
  Functionality for providing Basic HTTP authentication.

  It is recommended to only use this module in production
  if SSL is enabled and enforced. See `Plug.SSL` for more
  information.

  Plug very close to the original `Plug.BasicAuth` but compares a string passed as environment variable.  
  This mechanism exists with the dotnet stack.
  """
  @behaviour Plug

  # Public

  @impl true
  def init(opts), do: Keyword.merge(opts, realm: Atom.to_string(SvgApi))

  @impl true
  def call(%Plug.Conn{} = conn, options \\ []), do: internal_call(conn, options)

  # Private

  defp internal_call(%Plug.Conn{method: "GET", request_path: p} = conn, _options)
       when p in ["/", "/health", "/warmup"],
       do: conn

  defp internal_call(%Plug.Conn{} = conn, options) do
    api_key = Application.fetch_env!(:svg_api, :api_key)

    with ["Basic " <> key] <- Plug.Conn.get_req_header(conn, "authorization"),
         true <- Plug.Crypto.secure_compare(key, api_key) do
      conn
    else
      _ -> conn |> Plug.BasicAuth.request_basic_auth(options) |> Plug.Conn.halt()
    end
  end
end
