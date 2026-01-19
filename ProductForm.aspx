<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ProductForm.aspx.cs" Inherits="ProductSalesWebApplication.ProductForm" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="Styles/ProductFormStyles.css" rel="stylesheet" />
    <style type="text/css">
        .auto-style1 {
            width: 172px;
        }
        .auto-style2 {
            height: 32px;
        }
        .auto-style3 {
            width: 172px;
            height: 32px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1>Product Form</h1>
        </div>
        <div>
                        <table>
                <tr>
                    <td class="auto-style2">Product Name:</td>
                    <td class="auto-style2"><asp:TextBox ID="productName" runat="server" ValidateRequestMode="Enabled" ViewStateMode="Enabled"></asp:TextBox></td>
                    <td class="auto-style3">
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Name Required" ControlToValidate="productName">*</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>Product Purchase Date:</td>
                    <td><asp:TextBox ID="productPurchaseDate" runat="server" TextMode="Date"></asp:TextBox></td>
                    <td class="auto-style1">
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Purchase Date Required" ControlToValidate="productPurchaseDate">*</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>Product GST:</td>
                    <td><asp:DropDownList ID="productGST" runat="server" Width="163px">
                        <asp:ListItem Value="">Select GST</asp:ListItem>
                        <asp:ListItem Value="5">5</asp:ListItem>
                        <asp:ListItem Value="10">10</asp:ListItem>
                        <asp:ListItem Value="15">15</asp:ListItem>
                    </asp:DropDownList></td>
                    <td class="auto-style1">
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="GST Required" ControlToValidate="productGST" InitialValue="">*</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>Product Price Discout:</td>
                    <td><asp:TextBox ID="productDiscount" runat="server"></asp:TextBox></td>
                    <td class="auto-style1">
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="Discount Required" ControlToValidate="productDiscount" Display="Dynamic">*</asp:RequiredFieldValidator>
                        <asp:RangeValidator ID="RangeValidator1" runat="server" ErrorMessage="Discount must be between 0 and 100" ControlToValidate="productDiscount" MinimumValue="0" MaximumValue="20" Type="Double" Display="Dynamic">*</asp:RangeValidator>
                    </td>
                </tr>
                <tr>
                    <td>Product Price :</td>
                    <td><asp:TextBox ID="productPrice" runat="server"></asp:TextBox></td>
                    <td class="auto-style1">
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="Price Required" ControlToValidate="productPrice" Display="Dynamic">*</asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="CompareValidator1" runat="server" ErrorMessage="Price must be a valid number greater than 0" ControlToValidate="productPrice" Operator="GreaterThan" ValueToCompare="0" Type="Double" Display="Dynamic">*</asp:CompareValidator>
                    </td>
                </tr>
                <tr>
                    <td>Product Quantity :</td>
                    <td><asp:TextBox ID="productQuantity" runat="server"></asp:TextBox></td>
                    <td class="auto-style1">
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ErrorMessage="Quantity Required" ControlToValidate="productQuantity" Display="Dynamic">*</asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="CompareValidator2" runat="server" ErrorMessage="Quantity must be a valid number greater than 0" ControlToValidate="productQuantity" Operator="GreaterThan" ValueToCompare="0" Type="Integer" Display="Dynamic">*</asp:CompareValidator>
                    </td>
                 </tr>
                <tr>
                    <td></td>
                    <td>
                        <asp:Button ID="productSubmit" runat="server" Text="Submit" OnClick="product_submitted" />
                    </td>
                </tr>



            </table>
        </div>
        <div style="height: 97px; width: 1222px">

            <asp:ValidationSummary ID="productValidation" runat="server" HeaderText="Tha Error are Listed Below:" Height="117px" />

        </div>

        <div id="productSolution" runat="server" style="margin:20px">

            <asp:Label ID="solution" runat="server"></asp:Label>

        </div>

    </form>
</body>
</html>
