defmodule CarWashSales.Vehicles.Vehicle do
  use Ecto.Schema
  import Ecto.Changeset

  schema "vehicles" do
    field :make, :string
    field :model, :string
    field :year, :integer
    field :color, :string
    field :license_plate, :string
    field :notes, :string

    belongs_to :customer, CarWashSales.Customers.Customer
    has_many :sales, CarWashSales.Sales.Sale

    timestamps()
  end

  @doc false
  def changeset(vehicle, attrs) do
    vehicle
    |> cast(attrs, [:make, :model, :year, :color, :license_plate, :notes, :customer_id])
    |> validate_required([:make, :model, :customer_id])
    |> validate_number(:year, greater_than: 1900, less_than_or_equal_to: 2100)
    |> foreign_key_constraint(:customer_id)
  end

  def display_name(%__MODULE__{make: make, model: model, year: year, license_plate: license_plate}) do
    year_str = if year, do: " #{year}", else: ""
    plate_str = if license_plate && license_plate != "", do: " (#{license_plate})", else: ""
    "#{make} #{model}#{year_str}#{plate_str}"
  end
end