# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     CarWashSales.Repo.insert!(%CarWashSales.SomeSchema{})
#
# We recommend using the bang functions (`insert!`, `update!`
# and so on) as they will fail if something goes wrong.

alias CarWashSales.Repo
alias CarWashSales.Accounts.User
alias CarWashSales.Customers.Customer
alias CarWashSales.Vehicles.Vehicle
alias CarWashSales.Services.Service
alias CarWashSales.Sales.Sale
alias CarWashSales.Sales.SaleItem

# Create admin user
admin =
  %User{}
  |> User.changeset(%{
    email: "admin@carwash.com",
    password: "password123",
    first_name: "Admin",
    last_name: "User",
    role: "admin",
    active: true
  })
  |> Repo.insert!()

# Create staff user
staff =
  %User{}
  |> User.changeset(%{
    email: "staff@carwash.com",
    password: "password123",
    first_name: "Staff",
    last_name: "User",
    role: "staff",
    active: true
  })
  |> Repo.insert!()

# Create services
basic_wash =
  %Service{
    name: "Basic Wash",
    description: "Exterior wash with soap and water",
    price: Decimal.new("15.99"),
    duration_minutes: 15,
    active: true
  }
  |> Repo.insert!()

deluxe_wash =
  %Service{
    name: "Deluxe Wash",
    description: "Exterior wash with wax and tire shine",
    price: Decimal.new("24.99"),
    duration_minutes: 25,
    active: true
  }
  |> Repo.insert!()

premium_wash =
  %Service{
    name: "Premium Wash",
    description: "Exterior wash, wax, tire shine, and interior vacuum",
    price: Decimal.new("34.99"),
    duration_minutes: 40,
    active: true
  }
  |> Repo.insert!()

interior_detail =
  %Service{
    name: "Interior Detailing",
    description: "Deep cleaning of all interior surfaces",
    price: Decimal.new("89.99"),
    duration_minutes: 90,
    active: true
  }
  |> Repo.insert!()

exterior_detail =
  %Service{
    name: "Exterior Detailing",
    description: "Clay bar treatment, polish, and sealant",
    price: Decimal.new("129.99"),
    duration_minutes: 120,
    active: true
  }
  |> Repo.insert!()

# Create customers
john =
  %Customer{
    first_name: "John",
    last_name: "Doe",
    email: "john.doe@example.com",
    phone: "555-123-4567",
    address: "123 Main St, Anytown, USA",
    notes: "Regular customer, prefers premium wash"
  }
  |> Repo.insert!()

jane =
  %Customer{
    first_name: "Jane",
    last_name: "Smith",
    email: "jane.smith@example.com",
    phone: "555-987-6543",
    address: "456 Oak Ave, Somewhere, USA",
    notes: "Monthly detailing package subscriber"
  }
  |> Repo.insert!()

# Create vehicles
john_car =
  %Vehicle{
    make: "Toyota",
    model: "Camry",
    year: 2020,
    color: "Blue",
    license_plate: "ABC123",
    notes: "Sedan",
    customer_id: john.id
  }
  |> Repo.insert!()

john_truck =
  %Vehicle{
    make: "Ford",
    model: "F-150",
    year: 2018,
    color: "Red",
    license_plate: "XYZ789",
    notes: "Pickup truck",
    customer_id: john.id
  }
  |> Repo.insert!()

jane_car =
  %Vehicle{
    make: "Honda",
    model: "Accord",
    year: 2021,
    color: "Silver",
    license_plate: "DEF456",
    notes: "Sedan with leather interior",
    customer_id: jane.id
  }
  |> Repo.insert!()

# Create sales
today = Date.utc_today()
yesterday = Date.add(today, -1)
last_week = Date.add(today, -7)

# Sale for John's car yesterday
john_sale =
  %Sale{
    date: yesterday,
    total_amount: Decimal.new("34.99"),
    payment_method: "Credit Card",
    notes: "Customer very satisfied",
    customer_id: john.id,
    vehicle_id: john_car.id
  }
  |> Repo.insert!()

# Sale items for John's sale
%SaleItem{
  quantity: 1,
  price: premium_wash.price,
  discount: Decimal.new("0"),
  notes: "",
  sale_id: john_sale.id,
  service_id: premium_wash.id
}
|> Repo.insert!()

# Sale for Jane's car last week
jane_sale =
  %Sale{
    date: last_week,
    total_amount: Decimal.new("219.98"),
    payment_method: "Credit Card",
    notes: "Monthly detailing package",
    customer_id: jane.id,
    vehicle_id: jane_car.id
  }
  |> Repo.insert!()

# Sale items for Jane's sale
%SaleItem{
  quantity: 1,
  price: interior_detail.price,
  discount: Decimal.new("0"),
  notes: "",
  sale_id: jane_sale.id,
  service_id: interior_detail.id
}
|> Repo.insert!()

%SaleItem{
  quantity: 1,
  price: exterior_detail.price,
  discount: Decimal.new("0"),
  notes: "",
  sale_id: jane_sale.id,
  service_id: exterior_detail.id
}
|> Repo.insert!()

IO.puts("Database seeded successfully!")
