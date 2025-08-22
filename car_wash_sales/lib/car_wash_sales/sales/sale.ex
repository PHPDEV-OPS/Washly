defmodule CarWashSales.Sales.Sale do
  use Ecto.Schema
  import Ecto.Changeset

  schema "sales" do
    field :date, :date
    field :total_amount, :decimal
    field :payment_method, :string
    field :notes, :string

    belongs_to :customer, CarWashSales.Customers.Customer
    belongs_to :vehicle, CarWashSales.Vehicles.Vehicle
    has_many :sale_items, CarWashSales.Sales.SaleItem, on_replace: :delete

    timestamps()
  end

  @doc false
  def changeset(sale, attrs) do
    sale
    |> cast(attrs, [:date, :total_amount, :payment_method, :notes, :customer_id, :vehicle_id])
    |> validate_required([:date, :total_amount])
    |> validate_number(:total_amount, greater_than_or_equal_to: 0)
    |> foreign_key_constraint(:customer_id)
    |> foreign_key_constraint(:vehicle_id)
    |> cast_assoc(:sale_items)
  end

  def calculate_total(sale_items) do
    sale_items
    |> Enum.reduce(Decimal.new(0), fn item, acc ->
      item_total = Decimal.mult(item.price, Decimal.new(item.quantity))
      item_total_with_discount = Decimal.sub(item_total, item.discount || Decimal.new(0))
      Decimal.add(acc, item_total_with_discount)
    end)
  end
end