defmodule CarWashSalesWeb.VehicleController do
  use CarWashSalesWeb, :controller

  def index(conn, _params) do
    render(conn, :index, vehicles: [])
  end

  def show(conn, %{"id" => id}) do
    render(conn, :show, vehicle: %{id: id})
  end

  def new(conn, _params) do
    render(conn, :new)
  end

  def create(conn, %{"vehicle" => _vehicle_params}) do
    conn
    |> put_flash(:info, "Vehicle created successfully.")
    |> redirect(to: ~p"/vehicles")
  end

  def edit(conn, %{"id" => id}) do
    render(conn, :edit, vehicle: %{id: id})
  end

  def update(conn, %{"id" => id, "vehicle" => _vehicle_params}) do
    conn
    |> put_flash(:info, "Vehicle updated successfully.")
    |> redirect(to: ~p"/vehicles/#{id}")
  end

  def delete(conn, %{"id" => _id}) do
    conn
    |> put_flash(:info, "Vehicle deleted successfully.")
    |> redirect(to: ~p"/vehicles")
  end
end