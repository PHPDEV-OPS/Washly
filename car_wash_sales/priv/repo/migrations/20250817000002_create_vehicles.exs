defmodule CarWashSales.Repo.Migrations.CreateVehicles do
  use Ecto.Migration

  def change do
    create table(:vehicles) do
      add :make, :string, null: false
      add :model, :string, null: false
      add :year, :integer
      add :color, :string
      add :license_plate, :string
      add :notes, :text
      add :customer_id, references(:customers, on_delete: :delete_all), null: false

      timestamps()
    end

    create index(:vehicles, [:customer_id])
    create index(:vehicles, [:license_plate])
  end
end