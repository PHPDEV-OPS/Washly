defmodule CarWashSales.Repo do
  use Ecto.Repo,
    otp_app: :car_wash_sales,
    adapter: Ecto.Adapters.SQLite3
end
