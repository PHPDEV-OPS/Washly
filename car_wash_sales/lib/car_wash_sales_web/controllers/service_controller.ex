defmodule CarWashSalesWeb.ServiceController do
  use CarWashSalesWeb, :controller

  def index(conn, _params) do
    render(conn, :index, services: [])
  end

  def show(conn, %{"id" => id}) do
    render(conn, :show, service: %{id: id})
  end

  def new(conn, _params) do
    render(conn, :new)
  end

  def create(conn, %{"service" => _service_params}) do
    conn
    |> put_flash(:info, "Service created successfully.")
    |> redirect(to: ~p"/services")
  end

  def edit(conn, %{"id" => id}) do
    render(conn, :edit, service: %{id: id})
  end

  def update(conn, %{"id" => id, "service" => _service_params}) do
    conn
    |> put_flash(:info, "Service updated successfully.")
    |> redirect(to: ~p"/services/#{id}")
  end

  def delete(conn, %{"id" => _id}) do
    conn
    |> put_flash(:info, "Service deleted successfully.")
    |> redirect(to: ~p"/services")
  end
end