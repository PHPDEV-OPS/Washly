defmodule CarWashSalesWeb.Router do
  use CarWashSalesWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {CarWashSalesWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", CarWashSalesWeb do
    pipe_through :browser

    # Dashboard routes
    get "/", DashboardController, :index
    
    # Sales routes
    resources "/sales", SaleController
    
    # Customer routes
    resources "/customers", CustomerController
    
    # Vehicle routes
    resources "/vehicles", VehicleController
    
    # Service routes
    resources "/services", ServiceController
    
    # Reports routes
    get "/reports", ReportController, :index
    get "/reports/sales", ReportController, :sales
    get "/reports/customers", ReportController, :customers
    get "/reports/services", ReportController, :services
    
    # Settings routes
    get "/settings", SettingController, :index
  end

  # Other scopes may use custom stacks.
  # scope "/api", CarWashSalesWeb do
  #   pipe_through :api
  # end

  # Enable LiveDashboard and Swoosh mailbox preview in development
  if Application.compile_env(:car_wash_sales, :dev_routes) do
    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    # If your application does not have an admins-only section yet,
    # you can use Plug.BasicAuth to set up some basic authentication
    # as long as you are also using SSL (which you should anyway).
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: CarWashSalesWeb.Telemetry
      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end
end
