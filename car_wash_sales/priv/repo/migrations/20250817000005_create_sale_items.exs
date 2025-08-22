defmodule CarWashSales.Repo.Migrations.CreateSaleItems do
  use Ecto.Migration

  def change do
    create table(:sale_items) do
      add :quantity, :integer, null: false, default: 1
      add :price, :decimal, precision: 10, scale: 2, null: false
      add :discount, :decimal, precision: 10, scale: 2, default: 0
      add :notes, :text
      add :sale_id, references(:sales, on_delete: :delete_all), null: false
      add :service_id, references(:services, on_delete: :nilify_all)

      timestamps()
    end

    create index(:sale_items, [:sale_id])
    create index(:sale_items, [:service_id])
  end
end