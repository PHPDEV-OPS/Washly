defmodule CarWashSalesWeb.SaleController do
  use CarWashSalesWeb, :controller

  def index(conn, _params) do
    render(conn, :index, sales: [])
  end

  def show(conn, %{"id" => id}) do
    render(conn, :show, sale: %{id: id})
  end

  def new(conn, _params) do
    render(conn, :new)
  end

  def create(conn, %{"sale" => _sale_params}) do
    conn
    |> put_flash(:info, "Sale created successfully.")
    |> redirect(to: ~p"/sales")
  end

  def edit(conn, %{"id" => id}) do
    render(conn, :edit, sale: %{id: id})
  end

  def update(conn, %{"id" => id, "sale" => _sale_params}) do
    conn
    |> put_flash(:info, "Sale updated successfully.")
    |> redirect(to: ~p"/sales/#{id}")
  end

  def delete(conn, %{"id" => _id}) do
    conn
    |> put_flash(:info, "Sale deleted successfully.")
    |> redirect(to: ~p"/sales")
  end
end