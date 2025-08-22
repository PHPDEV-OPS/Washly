defmodule CarWashSales.Repo.Migrations.CreateSales do
  use Ecto.Migration

  def change do
    create table(:sales) do
      add :date, :date, null: false
      add :total_amount, :decimal, precision: 10, scale: 2, null: false
      add :payment_method, :string
      add :notes, :text
      add :customer_id, references(:customers, on_delete: :nilify_all)
      add :vehicle_id, references(:vehicles, on_delete: :nilify_all)

      timestamps()
    end

    create index(:sales, [:customer_id])
    create index(:sales, [:vehicle_id])
    create index(:sales, [:date])
  end
end