defmodule CarWashSalesWeb.SettingController do
  use CarWashSalesWeb, :controller

  def index(conn, _params) do
    render(conn, :index)
  end
end