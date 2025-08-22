defmodule CarWashSales.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      CarWashSalesWeb.Telemetry,
      CarWashSales.Repo,
      {DNSCluster, query: Application.get_env(:car_wash_sales, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: CarWashSales.PubSub},
      # Start the Finch HTTP client for sending emails
      {Finch, name: CarWashSales.Finch},
      # Start a worker by calling: CarWashSales.Worker.start_link(arg)
      # {CarWashSales.Worker, arg},
      # Start to serve requests, typically the last entry
      CarWashSalesWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: CarWashSales.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    CarWashSalesWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
