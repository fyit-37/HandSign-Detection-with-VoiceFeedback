using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            string username = txtEmail.Value.Trim();
            string newPassword = txtNewPassword.Value.Trim();
            string confirmPassword = txtConfirmPassword.Value.Trim();

            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(newPassword) || string.IsNullOrEmpty(confirmPassword))
            {
                lblMessage.CssClass = "error-message";
                lblMessage.Text = "All fields are required.";
                return;
            }

            if (newPassword != confirmPassword)
            {
                lblMessage.CssClass = "error-message";
                lblMessage.Text = "Passwords do not match.";
                return;
            }

            string connectionString = ConfigurationManager.ConnectionStrings["conStr"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();

                // Check if user exists
                string checkQuery = "SELECT COUNT(*) FROM Users WHERE Username = @Username";
                SqlCommand checkCmd = new SqlCommand(checkQuery, con);
                checkCmd.Parameters.AddWithValue("@Username", username);

                int userExists = (int)checkCmd.ExecuteScalar();

                if (userExists == 0)
                {
                    lblMessage.CssClass = "error-message";
                    lblMessage.Text = "Account not found.";
                    return;
                }

                // Update password
                string updateQuery = "UPDATE Users SET Password = @Password WHERE Username = @Username";
                SqlCommand updateCmd = new SqlCommand(updateQuery, con);
                updateCmd.Parameters.AddWithValue("@Password", newPassword);
                updateCmd.Parameters.AddWithValue("@Username", username);

                int rowsAffected = updateCmd.ExecuteNonQuery();

                if (rowsAffected > 0)
                {
                    lblMessage.CssClass = "success-message";
                    lblMessage.Text = "Password has been updated successfully.";
                }
                else
                {
                    lblMessage.CssClass = "error-message";
                    lblMessage.Text = "Something went wrong. Please try again.";
                }
            }
        }
    }
}