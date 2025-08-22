# Car Wash Sales Tracking Desktop Application

## Project Overview

This desktop application is designed for car wash businesses to track sales, manage customers and vehicles, and generate reports. Built with Elixir, Phoenix, and Electron, it provides a native desktop experience while leveraging the power of web technologies.

## Key Features

### Customer Management
- Store customer information (name, contact details, address)
- Track customer vehicles
- View customer history and preferences

### Vehicle Tracking
- Record vehicle details (make, model, year, color, license plate)
- Associate vehicles with customers
- Track service history for each vehicle

### Service Management
- Define available services with prices and durations
- Activate/deactivate services as needed
- Track service popularity and revenue

### Sales Tracking
- Record sales transactions with line items
- Associate sales with customers and vehicles
- Track payment methods and totals
- Add notes and special instructions

### Reporting
- Generate sales reports by date range
- View customer statistics
- Analyze service popularity
- Export reports to CSV

### Desktop Experience
- Native desktop application using Electron
- Works offline
- Familiar desktop UI elements
- Cross-platform support (Windows, macOS, Linux)

## Technical Architecture

### Backend
- **Elixir**: Functional programming language built on the Erlang VM
- **Phoenix Framework**: Web framework for building robust applications
- **Ecto**: Database wrapper and query generator
- **PostgreSQL**: Relational database for data storage

### Frontend
- **Phoenix LiveView**: Server-rendered interactive UI
- **TailwindCSS**: Utility-first CSS framework for styling
- **Alpine.js**: Lightweight JavaScript framework for interactivity

### Desktop Packaging
- **Electron**: Framework for creating native applications with web technologies
- **Electron Builder**: Tool for packaging and distributing Electron applications

## Database Schema

The application uses the following database tables:

1. **customers**: Stores customer information
2. **vehicles**: Tracks vehicles associated with customers
3. **services**: Defines available car wash services
4. **sales**: Records sales transactions
5. **sale_items**: Stores line items for each sale
6. **users**: Manages application users and authentication

## Development Setup

To set up the development environment:

1. Install dependencies:
   ```bash
   mix deps.get
   npm install
   ```

2. Set up the database:
   ```bash
   mix ecto.setup
   ```

3. Start the development server:
   ```bash
   ./dev.sh
   ```

## Building for Production

To build the desktop application for distribution:

```bash
# Build the Phoenix assets
mix assets.deploy

# Package the Electron app
npm run package
```

This will create distributable packages in the `dist` directory for Windows, macOS, and Linux.

## Future Enhancements

Potential future enhancements for the application:

1. **Inventory Management**: Track car wash supplies and inventory
2. **Employee Management**: Track employee hours and performance
3. **Appointment Scheduling**: Allow scheduling of appointments
4. **Customer Loyalty Program**: Implement a loyalty program with points and rewards
5. **Mobile Companion App**: Create a mobile app for on-the-go access
6. **Cloud Sync**: Add cloud synchronization for multi-location businesses
7. **Advanced Analytics**: Implement more detailed business analytics and forecasting