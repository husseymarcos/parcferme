defmodule ParcfermeWeb.PageController do
  use ParcfermeWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
