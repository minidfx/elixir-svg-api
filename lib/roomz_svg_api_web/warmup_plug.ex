defmodule SvgApiWeb.WarmupPlug do
  @moduledoc """
  Endpoint called by Azure to warmup the instance started.
  """
  @behaviour Plug

  import Plug.Conn, only: [put_resp_content_type: 2, send_resp: 3]

  @impl true
  def init(opts), do: opts

  @impl true
  def call(%Plug.Conn{} = conn, _options \\ []) do
    {:ok, _buffer} =
      Resvg.svg_string_to_png_buffer(
        "<svg xmlns=\"http://www.w3.org/2000/svg\"><text style=\"font-family:sans-serif\">Hello</text></svg>",
        resources_dir: "~/",
        image_rendering: :optimize_speed,
        sans_serif_family: "Liberation Sans",
        font_files: [Application.app_dir(:svg_api, "priv/fonts/LiberationSans-Regular.ttf")],
        skip_system_fonts: true
      )

    conn
    |> put_resp_content_type("text/plain")
    |> send_resp(200, "Healthy")
  end
end
