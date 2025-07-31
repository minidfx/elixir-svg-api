defmodule SvgApiWeb.ProcessToPngPlug do
  @moduledoc """
  The main enpdoint to conver the given SVG to PNG.
  """
  @behaviour Plug

  import Plug.Conn, only: [put_resp_content_type: 2, send_resp: 3, read_body: 1]

  require Logger

  @impl true
  def init(opts), do: opts

  @impl true
  def call(conn, _opts) do
    {:ok, svg, conn} = read_conn_body(conn)

    {:ok, buffer} =
      Resvg.svg_string_to_png_buffer(svg,
        resources_dir: "~/",
        image_rendering: :optimize_speed,
        sans_serif_family: "Liberation Sans",
        font_files: [Application.app_dir(:svg_api, "priv/fonts/LiberationSans-Regular.ttf")],
        skip_system_fonts: true
      )

    conn
    |> put_resp_content_type("image/png")
    |> send_resp(200, buffer)
  end

  defp read_conn_body(_conn_or_recv, _acc \\ <<>>)

  defp read_conn_body(%Plug.Conn{} = conn, acc) do
    conn
    |> read_body()
    |> read_conn_body(acc)
  end

  defp read_conn_body({:more, data, %Plug.Conn{} = conn}, acc) do
    conn
    |> read_body()
    |> read_conn_body(acc <> data)
  end

  defp read_conn_body({:ok, data, %Plug.Conn{} = conn}, acc) do
    {:ok, acc <> data, conn}
  end

  defp read_conn_body({:error, error}, _acc) do
    {:error, error}
  end
end
