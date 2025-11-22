<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ForgotPassword.aspx.cs" Inherits="WebApplication1.ForgotPassword" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Reset Password</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0-beta2/dist/css/bootstrap.min.css" rel="stylesheet" />
   <style>
    body {
        font-family: 'Roboto', sans-serif;
        background-image: url('Content/image6.jpeg');
        background-size: cover;
        background-position: center;
        height: 100vh;
        margin: 0;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .reset-container {
        background-color: rgba(255, 255, 255, 0.85);
        border-radius: 10px;
        padding: 40px 50px;
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
        width: 350px;
        animation: fadeInUp 0.8s ease-out forwards;
        opacity: 0;
    }

    @keyframes fadeInUp {
        0% {
            opacity: 0;
            transform: translateY(40px);
        }
        100% {
            opacity: 1;
            transform: translateY(0);
        }
    }

    .reset-container h2 {
        text-align: center;
        color: #333;
        margin-bottom: 25px;
    }

    .form-control {
        margin-bottom: 15px;
    }

    .form-control:focus {
        border-color: #007bff;
        box-shadow: 0 0 0 0.2rem rgba(0, 123, 255, 0.25);
        transition: box-shadow 0.3s ease-in-out;
    }

    .btn-custom {
        background-color: #007bff;
        color: white;
        border-radius: 8px;
        transition: background-color 0.3s ease;
    }

    .btn-custom:hover {
        background-color: #0056b3;
    }

    .error-message {
        color: red;
        text-align: center;
        font-size: 14px;
    }

    .success-message {
        color: green;
        text-align: center;
        font-size: 14px;
    }

    .back-link {
        text-align: center;
        margin-top: 10px;
    }

    .back-link a {
        color: #007bff;
        text-decoration: none;
    }

    .back-link a:hover {
        text-decoration: underline;
    }
</style>

</head>
<body>
    <form id="form1" runat="server">
        <div class="reset-container">
            <h2>Reset Password</h2>
            <asp:Label ID="lblMessage" runat="server" CssClass="error-message" /><br />

            <div class="form-group">
                <input type="text" id="txtEmail" runat="server" class="form-control" placeholder="Username or Email" required />
            </div>
            <div class="form-group">
                <input type="password" id="txtNewPassword" runat="server" class="form-control" placeholder="New Password" required />
            </div>
            <div class="form-group">
                <input type="password" id="txtConfirmPassword" runat="server" class="form-control" placeholder="Confirm Password" required />
            </div>
            <div class="form-group">
                <asp:Button ID="btnReset" runat="server" Text="Reset Password" CssClass="btn btn-custom w-100" OnClick="btnReset_Click" />
            </div>

            <div class="back-link">
                <a href="Login.aspx">Back to Login</a>
            </div>
        </div>
    </form>
</body>
</html>
