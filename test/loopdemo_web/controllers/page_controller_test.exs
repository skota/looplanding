defmodule LoopdemoWeb.PageControllerTest do
  use LoopdemoWeb.ConnCase

  test "GET /", %{conn: conn} do
    conn = get(conn, ~p"/")

    document =
      conn
      |> html_response(200)
      |> LazyHTML.from_document()

    assert document |> LazyHTML.filter("h1") |> LazyHTML.text() ==
             "Reduce churn with timely in-app moments."

    assert document
           |> LazyHTML.filter(".lj-hero-actions a[href*='early%20access']")
           |> Enum.count() ==
             1

    assert document |> LazyHTML.filter(".lj-footer") |> LazyHTML.text() =~
             "Behavior-triggered customer engagement."
  end
end
