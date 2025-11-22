using System;
using System.Configuration;
using System.Data.SqlClient;

namespace WebApplication1
{
    public partial class Login : System.Web.UI.Page
    {

        protected void btnLogin_Click(object sender, EventArgs e)
        {

      

            string username = txtEmail.Value.Trim(); // Use Value instead of Text for HtmlInputText
            string password = txtPassword.Value.Trim(); // Use Value instead of Text for HtmlInputPassword

            // Sample validation (replace with actual user authentication logic)
            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password))
            {
                lblMessage.Text = "Please fill in both username and password.";
            }
            else if (username == username && password == password)
            {
                lblMessage.CssClass = "success-message";
                lblMessage.Text = "Login successful!";
                // Redirect to the home page or dashboard
                Response.Redirect("Default.aspx");
            }
            else
            {
                lblMessage.Text = "Invalid credentials, please try again.";
            }
        }
    }
}

