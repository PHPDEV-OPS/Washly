defmodule CarWashSales.Repo.Migrations.CreateCustomers do
  use Ecto.Migration

  def change do
    create table(:customers) do
      add :first_name, :string, null: false
      add :last_name, :string, null: false
      add :email, :string
      add :phone, :string
      add :address, :string
      add :notes, :text

      timestamps()
    end

    create index(:customers, [:email])
    create index(:customers, [:phone])
  end
end