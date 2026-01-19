# Product Sales Web Application

A web-based application built with ASP.NET Web Forms for managing product sales information. This application allows users to input and validate product details including name, purchase date, GST rates, discounts, prices, and quantities.

## Features

- **Product Form Input**: Comprehensive form for entering product details
- **Validation System**: 
  - Required field validation for all inputs
  - Range validation for discounts (0-100)
  - Type validation for prices and quantities
  - Custom exception handling for invalid discounts
- **GST Management**: Dropdown selection for GST rates (5%, 10%, 15%)
- **Responsive Design**: Custom CSS styling for a clean, modern interface
- **Client-side & Server-side Validation**: Ensures data integrity before processing

## Technologies Used

- **Framework**: ASP.NET Web Forms
- **Target Framework**: .NET Framework 4.8
- **Language**: C# 7.3
- **Frontend**: HTML, CSS, JavaScript
- **Server Controls**: ASP.NET Validation Controls

## Prerequisites

- Visual Studio 2019 or later
- .NET Framework 4.8 SDK
- IIS Express (included with Visual Studio)

## Installation & Setup

1. **Clone the repository**

2. **Open the solution**
- Navigate to the project directory
- Open `ProductSalesWebApplication.sln` in Visual Studio

3. **Restore NuGet packages**
- Right-click on thesolution in Solution Explorer
- Select "Restore NuGet Packages"

4. **Build the solution**
- Press `Ctrl+Shift+B` or select __Build > Build Solution__

5. **Run the application**
- Press `F5` or click the __Start__button
- The application will launch in your default browser

## Usage

1. Navigate to `ProductForm.aspx`
2. Fill in the product details:
- **Product Name**: Enter the product name
- **Product Purchase Date**: Select the purchase date
- **Product GST**: Choose the applicable GST rate (5%, 10%, or 15%)
- **Product Price Discount**: Enter discount percentage (0-100)
- **Product Price**: Enter the product price
- **Product Quantity**: Enter the quantity
3. Click **Submit** to processthe form
4. Validation errors (if any) will be displayed in the validation summary

## Project Structure


## Key Components

### Product Model
Contains product properties and business logic for:
- Product ID generation
- Product detail display
- Data validation

### Validation
- **RequiredFieldValidator**: Ensures all fields are filled
- **RangeValidator**: Validates discount percentage
- **CompareValidator**: Validates numeric inputs for price and quantity
- **ValidationSummary**: Displays all validation errors

### Custom Exception Handling
`InvalidDiscountException` class handles invalid discount scenarios

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is available for educational purposes.

## Author

**T Eswar Reddy**
- GitHub: [@TEswarreddy](https://github.com/TEswarreddy)

## Acknowledgments

- Built as part of ASP.NET Web Forms learning
- Demonstrates server-side validation and form handling
- Implements custom exception handling patterns

---

*For issues or questions, please open an issue on the GitHub repository.*
