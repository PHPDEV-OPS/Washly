defmodule CarWashSales.Customers.Customer do
  use Ecto.Schema
  import Ecto.Changeset

  schema "customers" do
    field :first_name, :string
    field :last_name, :string
    field :email, :string
    field :phone, :string
    field :address, :string
    field :notes, :string

    has_many :vehicles, CarWashSales.Vehicles.Vehicle
    has_many :sales, CarWashSales.Sales.Sale

    timestamps()
  end

  @doc false
  def changeset(customer, attrs) do
    customer
    |> cast(attrs, [:first_name, :last_name, :email, :phone, :address, :notes])
    |> validate_required([:first_name, :last_name])
    |> validate_format(:email, ~r/@/, message: "must have the @ sign")
  end

  def full_name(%__MODULE__{first_name: first_name, last_name: last_name}) do
    "#{first_name} #{last_name}"
  end
end