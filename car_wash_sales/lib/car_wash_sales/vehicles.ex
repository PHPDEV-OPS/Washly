defmodule CarWashSales.Vehicles do
  @moduledoc """
  The Vehicles context.
  """

  import Ecto.Query, warn: false
  alias CarWashSales.Repo

  alias CarWashSales.Vehicles.Vehicle
  alias CarWashSales.Customers.Customer

  @doc """
  Returns the list of vehicles.

  ## Examples

      iex> list_vehicles()
      [%Vehicle{}, ...]

  """
  def list_vehicles do
    Repo.all(Vehicle)
  end

  @doc """
  Gets a single vehicle.

  Raises `Ecto.NoResultsError` if the Vehicle does not exist.

  ## Examples

      iex> get_vehicle!(123)
      %Vehicle{}

      iex> get_vehicle!(456)
      ** (Ecto.NoResultsError)

  """
  def get_vehicle!(id), do: Repo.get!(Vehicle, id)

  @doc """
  Gets a single vehicle.

  Returns nil if the Vehicle does not exist.
  """
  def get_vehicle(id), do: Repo.get(Vehicle, id)

  @doc """
  Creates a vehicle.

  ## Examples

      iex> create_vehicle(%{field: value})
      {:ok, %Vehicle{}}

      iex> create_vehicle(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_vehicle(attrs \\ %{}) do
    %Vehicle{}
    |> Vehicle.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a vehicle.

  ## Examples

      iex> update_vehicle(vehicle, %{field: new_value})
      {:ok, %Vehicle{}}

      iex> update_vehicle(vehicle, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_vehicle(%Vehicle{} = vehicle, attrs) do
    vehicle
    |> Vehicle.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a vehicle.

  ## Examples

      iex> delete_vehicle(vehicle)
      {:ok, %Vehicle{}}

      iex> delete_vehicle(vehicle)
      {:error, %Ecto.Changeset{}}

  """
  def delete_vehicle(%Vehicle{} = vehicle) do
    Repo.delete(vehicle)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking vehicle changes.

  ## Examples

      iex> change_vehicle(vehicle)
      %Ecto.Changeset{data: %Vehicle{}}

  """
  def change_vehicle(%Vehicle{} = vehicle, attrs \\ %{}) do
    Vehicle.changeset(vehicle, attrs)
  end

  @doc """
  Returns the list of vehicles for a specific customer.
  """
  def list_vehicles_by_customer(%Customer{} = customer) do
    Vehicle
    |> where([v], v.customer_id == ^customer.id)
    |> Repo.all()
  end

  @doc """
  Returns the list of vehicles with search and pagination.
  """
  def list_vehicles_with_filters(params) do
    query = from v in Vehicle

    query
    |> filter_by_customer(params["customer_id"])
    |> filter_by_search(params["search"])
    |> Repo.all()
  end

  defp filter_by_customer(query, nil), do: query
  defp filter_by_customer(query, customer_id) do
    from v in query, where: v.customer_id == ^customer_id
  end

  defp filter_by_search(query, nil), do: query
  defp filter_by_search(query, search_term) do
    search = "%#{search_term}%"
    from v in query,
      where: ilike(v.make, ^search) or ilike(v.model, ^search) or ilike(v.license_plate, ^search)
  end
end