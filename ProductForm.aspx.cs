
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Models;

namespace ProductSalesWebApplication
{
    public partial class ProductForm : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void product_submitted(object sender, EventArgs e)
        {
            Product product = new Product();
            product.Name = productName.Text;
            product.purchaseDate = DateTime.Parse(productPurchaseDate.Text);
            product.Gst = int.Parse(productGST.Text);
            product.Discount = int.Parse(productDiscount.Text);
            product.Price = int.Parse(productPrice.Text);
            product.Quantity = int.Parse(productQuantity.Text);
            product.Id = product.Generate_id();

            solution.Text = "Product ID: " + product.Id + "<br/>" +
                   "Product Name: " + product.Name + "<br/>" +
                   "Product Purchase Date: " + product.purchaseDate + "<br/>" +
                   "Product Price: " + product.Price + "<br/>" +
                   "Product ExpireDate: " + product.expireDate + "<br/>" +
                   "Product Discount: " + product.Discount + "<br/>" +
                   "Product Gst: " + product.Gst + "<br/>" +
                   "Product Quantity: " + product.Quantity + "<br/>" +
                   "---------------------------------- <br>";
        }
    }
}