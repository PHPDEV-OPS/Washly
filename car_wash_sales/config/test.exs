import Config

# Configure your database
#
# The MIX_TEST_PARTITION environment variable can be used
# to provide built-in test partitioning in CI environment.
# Run `mix help test` for more information.
config :car_wash_sales, CarWashSales.Repo,
  adapter: Ecto.Adapters.SQLite3,
  database: "car_wash_sales_test#{System.get_env("MIX_TEST_PARTITION")}.db",
  pool: Ecto.Adapters.SQL.Sandbox,
  pool_size: 10

# We don't run a server during test. If one is required,
# you can enable the server option below.
config :car_wash_sales, CarWashSalesWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "eVs+DNtU/d4R3geN2Q3vh3lzcJv8vt0WOqZ10XLTUDgpPuf80dZ+53B5B7VjCEFd",
  server: false

# In test we don't send emails.
config :car_wash_sales, CarWashSales.Mailer, adapter: Swoosh.Adapters.Test

# Disable swoosh api client as it is only required for production adapters.
config :swoosh, :api_client, false

# Print only warnings and errors during test
config :logger, level: :warning

# Initialize plugs at runtime for faster test compilation
config :phoenix, :plug_init_mode, :runtime
