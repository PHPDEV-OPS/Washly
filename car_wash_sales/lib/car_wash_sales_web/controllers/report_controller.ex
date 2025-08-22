defmodule CarWashSalesWeb.ReportController do
  use CarWashSalesWeb, :controller

  alias CarWashSales.Sales
  alias CarWashSales.Customers
  alias CarWashSales.Vehicles
  alias CarWashSales.Services

  def index(conn, _params) do
    render(conn, :index, 
      layout: {CarWashSalesWeb.Layouts, :desktop},
      page_title: "Reports"
    )
  end

  def sales(conn, params) do
    # Default to last 30 days if no dates provided
    today = Date.utc_today()
    thirty_days_ago = Date.add(today, -30)
    
    start_date = case params["start_date"] do
      nil -> thirty_days_ago
      date_string -> Date.from_iso8601!(date_string)
    end
    
    end_date = case params["end_date"] do
      nil -> today
      date_string -> Date.from_iso8601!(date_string)
    end

    # Get sales data
    sales_data = Sales.list_sales_with_filters(%{
      "start_date" => start_date,
      "end_date" => end_date
    })

    # Get sales statistics
    sales_stats = Sales.get_sales_statistics(start_date, end_date) || %{total_sales: Decimal.new("0"), count: 0}

    # Get sales by customer
    sales_by_customer = Sales.get_sales_by_customer(start_date, end_date)

    # Get sales by vehicle
    sales_by_vehicle = Sales.get_sales_by_vehicle(start_date, end_date)

    render(conn, :sales, 
      layout: {CarWashSalesWeb.Layouts, :desktop},
      page_title: "Sales Report",
      sales_data: sales_data,
      sales_stats: sales_stats,
      sales_by_customer: sales_by_customer,
      sales_by_vehicle: sales_by_vehicle,
      start_date: start_date,
      end_date: end_date
    )
  end

  def customers(conn, _params) do
    # Get all customers
    customers = Customers.list_customers()
    
    # Get customer count
    customer_count = length(customers)

    # Get customers with vehicles
    customers_with_vehicles = Enum.filter(customers, fn customer ->
      vehicles = Vehicles.list_vehicles_by_customer(customer)
      length(vehicles) > 0
    end)

    # Get customers without vehicles
    customers_without_vehicles = Enum.filter(customers, fn customer ->
      vehicles = Vehicles.list_vehicles_by_customer(customer)
      length(vehicles) == 0
    end)

    render(conn, :customers, 
      layout: {CarWashSalesWeb.Layouts, :desktop},
      page_title: "Customer Report",
      customers: customers,
      customer_count: customer_count,
      customers_with_vehicles_count: length(customers_with_vehicles),
      customers_without_vehicles_count: length(customers_without_vehicles)
    )
  end

  def services(conn, _params) do
    # Get all services
    services = Services.list_services()
    
    # Get active services
    active_services = Services.list_active_services()

    # Get inactive services
    inactive_services = Enum.filter(services, fn service -> !service.active end)

    render(conn, :services, 
      layout: {CarWashSalesWeb.Layouts, :desktop},
      page_title: "Services Report",
      services: services,
      active_services: active_services,
      inactive_services: inactive_services
    )
  end
end