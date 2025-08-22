defmodule CarWashSales.Repo.Migrations.CreateServices do
  use Ecto.Migration

  def change do
    create table(:services) do
      add :name, :string, null: false
      add :description, :text
      add :price, :decimal, precision: 10, scale: 2, null: false
      add :duration_minutes, :integer
      add :active, :boolean, default: true, null: false

      timestamps()
    end

    create unique_index(:services, [:name])
  end
end