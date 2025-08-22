defmodule CarWashSalesWeb.DashboardController do
  use CarWashSalesWeb, :controller

  alias CarWashSales.Sales
  alias CarWashSales.Customers
  alias CarWashSales.Vehicles
  alias CarWashSales.Services

  def index(conn, _params) do
    # Get today's date and the date 30 days ago
    today = Date.utc_today()
    thirty_days_ago = Date.add(today, -30)

    # Get sales statistics
    sales_stats = Sales.get_sales_statistics(thirty_days_ago, today) || %{total_sales: Decimal.new("0"), count: 0}

    # Get customer count
    customer_count = length(Customers.list_customers())

    # Get vehicle count
    vehicle_count = length(Vehicles.list_vehicles())

    # Get service count
    service_count = length(Services.list_services())

    # Get recent sales
    recent_sales = Sales.list_sales_with_filters(%{"start_date" => thirty_days_ago, "end_date" => today})
                  |> Enum.take(5)

    # Render the dashboard
    render(conn, :index, 
      layout: {CarWashSalesWeb.Layouts, :desktop},
      page_title: "Dashboard",
      sales_stats: sales_stats,
      customer_count: customer_count,
      vehicle_count: vehicle_count,
      service_count: service_count,
      recent_sales: recent_sales
    )
  end
end