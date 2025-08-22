defmodule CarWashSales.Services do
  @moduledoc """
  The Services context.
  """

  import Ecto.Query, warn: false
  alias CarWashSales.Repo

  alias CarWashSales.Services.Service

  @doc """
  Returns the list of services.

  ## Examples

      iex> list_services()
      [%Service{}, ...]

  """
  def list_services do
    Repo.all(Service)
  end

  @doc """
  Returns the list of active services.
  """
  def list_active_services do
    Service
    |> where([s], s.active == true)
    |> Repo.all()
  end

  @doc """
  Gets a single service.

  Raises `Ecto.NoResultsError` if the Service does not exist.

  ## Examples

      iex> get_service!(123)
      %Service{}

      iex> get_service!(456)
      ** (Ecto.NoResultsError)

  """
  def get_service!(id), do: Repo.get!(Service, id)

  @doc """
  Gets a single service.

  Returns nil if the Service does not exist.
  """
  def get_service(id), do: Repo.get(Service, id)

  @doc """
  Creates a service.

  ## Examples

      iex> create_service(%{field: value})
      {:ok, %Service{}}

      iex> create_service(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_service(attrs \\ %{}) do
    %Service{}
    |> Service.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a service.

  ## Examples

      iex> update_service(service, %{field: new_value})
      {:ok, %Service{}}

      iex> update_service(service, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_service(%Service{} = service, attrs) do
    service
    |> Service.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a service.

  ## Examples

      iex> delete_service(service)
      {:ok, %Service{}}

      iex> delete_service(service)
      {:error, %Ecto.Changeset{}}

  """
  def delete_service(%Service{} = service) do
    Repo.delete(service)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking service changes.

  ## Examples

      iex> change_service(service)
      %Ecto.Changeset{data: %Service{}}

  """
  def change_service(%Service{} = service, attrs \\ %{}) do
    Service.changeset(service, attrs)
  end

  @doc """
  Returns the list of services with search and filters.
  """
  def list_services_with_filters(params) do
    query = from s in Service

    query
    |> filter_by_active(params["active_only"])
    |> filter_by_search(params["search"])
    |> Repo.all()
  end

  defp filter_by_active(query, nil), do: query
  defp filter_by_active(query, "true"), do: from s in query, where: s.active == true
  defp filter_by_active(query, _), do: query

  defp filter_by_search(query, nil), do: query
  defp filter_by_search(query, search_term) do
    search = "%#{search_term}%"
    from s in query,
      where: ilike(s.name, ^search) or ilike(s.description, ^search)
  end
end