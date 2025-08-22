# CarWashSales

To start your Phoenix server:

  * Run `mix setup` to install and setup dependencies
  * Start Phoenix endpoint with `mix phx.server` or inside IEx with `iex -S mix phx.server`

Now you can visit [`localhost:4000`](http://localhost:4000) from your browser.

Ready to run in production? Please [check our deployment guides](https://hexdocs.pm/phoenix/deployment.html).

## Car Wash Sales Tracking Desktop Application

This is a desktop application for tracking car wash sales built with Elixir, Phoenix, and Electron.

### Features

- **Customer Management**: Track customer information and vehicle details
- **Service Management**: Manage available services and pricing
- **Sales Tracking**: Record sales transactions with detailed line items
- **Reporting**: Generate reports on sales, customers, and services
- **Desktop Experience**: Native desktop application experience using Electron

### Technology Stack

- **Backend**: Elixir with Phoenix Framework
- **Database**: PostgreSQL
- **Frontend**: Phoenix LiveView with TailwindCSS
- **Desktop Packaging**: Electron

### Development Setup

1. **Install dependencies**:
   ```bash
   # Install Elixir dependencies
   mix deps.get
   
   # Install Node.js dependencies
   npm install
   ```

2. **Set up the database**:
   ```bash
   # Create and migrate the database
   mix ecto.setup
   ```

3. **Start the development server**:
   ```bash
   # Start Phoenix server
   mix phx.server
   ```

4. **Start the Electron app** (in a separate terminal):
   ```bash
   # Start Electron
   npm run dev
   ```

### Building for Production

To build the desktop application for distribution:

```bash
# Build the Phoenix assets
mix assets.deploy

# Package the Electron app
npm run package
```

This will create distributable packages in the `dist` directory.

### Project Structure

- `lib/car_wash_sales` - Backend business logic and database schemas
- `lib/car_wash_sales_web` - Web interface and controllers
- `electron/` - Electron configuration and desktop app setup
- `priv/repo/migrations` - Database migrations

### License

MIT
