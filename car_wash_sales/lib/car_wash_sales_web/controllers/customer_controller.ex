defmodule CarWashSalesWeb.CustomerController do
  use CarWashSalesWeb, :controller

  def index(conn, _params) do
    render(conn, :index, customers: [])
  end

  def show(conn, %{"id" => id}) do
    render(conn, :show, customer: %{id: id})
  end

  def new(conn, _params) do
    render(conn, :new)
  end

  def create(conn, %{"customer" => _customer_params}) do
    conn
    |> put_flash(:info, "Customer created successfully.")
    |> redirect(to: ~p"/customers")
  end

  def edit(conn, %{"id" => id}) do
    render(conn, :edit, customer: %{id: id})
  end

  def update(conn, %{"id" => id, "customer" => _customer_params}) do
    conn
    |> put_flash(:info, "Customer updated successfully.")
    |> redirect(to: ~p"/customers/#{id}")
  end

  def delete(conn, %{"id" => _id}) do
    conn
    |> put_flash(:info, "Customer deleted successfully.")
    |> redirect(to: ~p"/customers")
  end
end