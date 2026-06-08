defmodule LoopdemoWeb.PageController do
  use LoopdemoWeb, :controller

  def home(conn, _params) do
    render(conn, :home, page_title: "Loopjoy | Behavior-triggered customer engagement")
  end
end
