defmodule CarWashSales.Sales.SaleItem do
  use Ecto.Schema
  import Ecto.Changeset

  schema "sale_items" do
    field :quantity, :integer, default: 1
    field :price, :decimal
    field :discount, :decimal, default: 0
    field :notes, :string

    belongs_to :sale, CarWashSales.Sales.Sale
    belongs_to :service, CarWashSales.Services.Service

    timestamps()
  end

  @doc false
  def changeset(sale_item, attrs) do
    sale_item
    |> cast(attrs, [:quantity, :price, :discount, :notes, :sale_id, :service_id])
    |> validate_required([:quantity, :price, :sale_id])
    |> validate_number(:quantity, greater_than: 0)
    |> validate_number(:price, greater_than_or_equal_to: 0)
    |> validate_number(:discount, greater_than_or_equal_to: 0)
    |> foreign_key_constraint(:sale_id)
    |> foreign_key_constraint(:service_id)
  end

  def total_price(%__MODULE__{quantity: quantity, price: price, discount: discount}) do
    item_total = Decimal.mult(price, Decimal.new(quantity))
    Decimal.sub(item_total, discount || Decimal.new(0))
  end
end