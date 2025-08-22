defmodule CarWashSales.Services.Service do
  use Ecto.Schema
  import Ecto.Changeset

  schema "services" do
    field :name, :string
    field :description, :string
    field :price, :decimal
    field :duration_minutes, :integer
    field :active, :boolean, default: true

    has_many :sale_items, CarWashSales.Sales.SaleItem

    timestamps()
  end

  @doc false
  def changeset(service, attrs) do
    service
    |> cast(attrs, [:name, :description, :price, :duration_minutes, :active])
    |> validate_required([:name, :price])
    |> validate_number(:price, greater_than_or_equal_to: 0)
    |> validate_number(:duration_minutes, greater_than: 0)
    |> unique_constraint(:name)
  end
end