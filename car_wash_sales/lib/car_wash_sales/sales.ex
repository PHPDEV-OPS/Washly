defmodule CarWashSales.Sales do
  @moduledoc """
  The Sales context.
  """

  import Ecto.Query, warn: false
  alias CarWashSales.Repo

  alias CarWashSales.Sales.Sale
  alias CarWashSales.Sales.SaleItem
  alias CarWashSales.Customers.Customer
  alias CarWashSales.Vehicles.Vehicle

  @doc """
  Returns the list of sales.

  ## Examples

      iex> list_sales()
      [%Sale{}, ...]

  """
  def list_sales do
    Repo.all(Sale)
  end

  @doc """
  Gets a single sale.

  Raises `Ecto.NoResultsError` if the Sale does not exist.

  ## Examples

      iex> get_sale!(123)
      %Sale{}

      iex> get_sale!(456)
      ** (Ecto.NoResultsError)

  """
  def get_sale!(id), do: Repo.get!(Sale, id) |> Repo.preload([:customer, :vehicle, sale_items: [:service]])

  @doc """
  Gets a single sale.

  Returns nil if the Sale does not exist.
  """
  def get_sale(id), do: Repo.get(Sale, id) |> Repo.preload([:customer, :vehicle, sale_items: [:service]])

  @doc """
  Creates a sale.

  ## Examples

      iex> create_sale(%{field: value})
      {:ok, %Sale{}}

      iex> create_sale(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_sale(attrs \\ %{}) do
    %Sale{}
    |> Sale.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a sale.

  ## Examples

      iex> update_sale(sale, %{field: new_value})
      {:ok, %Sale{}}

      iex> update_sale(sale, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_sale(%Sale{} = sale, attrs) do
    sale
    |> Sale.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a sale.

  ## Examples

      iex> delete_sale(sale)
      {:ok, %Sale{}}

      iex> delete_sale(sale)
      {:error, %Ecto.Changeset{}}

  """
  def delete_sale(%Sale{} = sale) do
    Repo.delete(sale)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking sale changes.

  ## Examples

      iex> change_sale(sale)
      %Ecto.Changeset{data: %Sale{}}

  """
  def change_sale(%Sale{} = sale, attrs \\ %{}) do
    Sale.changeset(sale, attrs)
  end

  @doc """
  Returns the list of sale_items.

  ## Examples

      iex> list_sale_items()
      [%SaleItem{}, ...]

  """
  def list_sale_items do
    Repo.all(SaleItem)
  end

  @doc """
  Gets a single sale_item.

  Raises `Ecto.NoResultsError` if the Sale item does not exist.

  ## Examples

      iex> get_sale_item!(123)
      %SaleItem{}

      iex> get_sale_item!(456)
      ** (Ecto.NoResultsError)

  """
  def get_sale_item!(id), do: Repo.get!(SaleItem, id)

  @doc """
  Creates a sale_item.

  ## Examples

      iex> create_sale_item(%{field: value})
      {:ok, %SaleItem{}}

      iex> create_sale_item(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_sale_item(attrs \\ %{}) do
    %SaleItem{}
    |> SaleItem.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a sale_item.

  ## Examples

      iex> update_sale_item(sale_item, %{field: new_value})
      {:ok, %SaleItem{}}

      iex> update_sale_item(sale_item, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_sale_item(%SaleItem{} = sale_item, attrs) do
    sale_item
    |> SaleItem.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a sale_item.

  ## Examples

      iex> delete_sale_item(sale_item)
      {:ok, %SaleItem{}}

      iex> delete_sale_item(sale_item)
      {:error, %Ecto.Changeset{}}

  """
  def delete_sale_item(%SaleItem{} = sale_item) do
    Repo.delete(sale_item)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking sale_item changes.

  ## Examples

      iex> change_sale_item(sale_item)
      %Ecto.Changeset{data: %SaleItem{}}

  """
  def change_sale_item(%SaleItem{} = sale_item, attrs \\ %{}) do
    SaleItem.changeset(sale_item, attrs)
  end

  @doc """
  Returns the list of sales with search and filters.
  """
  def list_sales_with_filters(params) do
    query = from s in Sale,
      preload: [:customer, :vehicle]

    query
    |> filter_by_customer(params["customer_id"])
    |> filter_by_vehicle(params["vehicle_id"])
    |> filter_by_date_range(params["start_date"], params["end_date"])
    |> Repo.all()
  end

  defp filter_by_customer(query, nil), do: query
  defp filter_by_customer(query, customer_id) do
    from s in query, where: s.customer_id == ^customer_id
  end

  defp filter_by_vehicle(query, nil), do: query
  defp filter_by_vehicle(query, vehicle_id) do
    from s in query, where: s.vehicle_id == ^vehicle_id
  end

  defp filter_by_date_range(query, nil, nil), do: query
  defp filter_by_date_range(query, start_date, nil) do
    from s in query, where: s.date >= ^start_date
  end
  defp filter_by_date_range(query, nil, end_date) do
    from s in query, where: s.date <= ^end_date
  end
  defp filter_by_date_range(query, start_date, end_date) do
    from s in query, where: s.date >= ^start_date and s.date <= ^end_date
  end

  @doc """
  Returns sales statistics for a given period.
  """
  def get_sales_statistics(start_date, end_date) do
    query = from s in Sale,
      where: s.date >= ^start_date and s.date <= ^end_date,
      select: %{
        total_sales: sum(s.total_amount),
        count: count(s.id)
      }

    Repo.one(query)
  end

  @doc """
  Returns sales by customer for a given period.
  """
  def get_sales_by_customer(start_date, end_date) do
    query = from s in Sale,
      join: c in Customer, on: s.customer_id == c.id,
      where: s.date >= ^start_date and s.date <= ^end_date,
      group_by: [c.id, c.first_name, c.last_name],
      select: %{
        customer_id: c.id,
        customer_name: fragment("concat(?, ' ', ?)", c.first_name, c.last_name),
        total_amount: sum(s.total_amount),
        count: count(s.id)
      }

    Repo.all(query)
  end

  @doc """
  Returns sales by vehicle for a given period.
  """
  def get_sales_by_vehicle(start_date, end_date) do
    query = from s in Sale,
      join: v in Vehicle, on: s.vehicle_id == v.id,
      where: s.date >= ^start_date and s.date <= ^end_date,
      group_by: [v.id, v.make, v.model, v.license_plate],
      select: %{
        vehicle_id: v.id,
        vehicle_info: fragment("concat(?, ' ', ?, ' ', ?)", v.make, v.model, v.license_plate),
        total_amount: sum(s.total_amount),
        count: count(s.id)
      }

    Repo.all(query)
  end
end