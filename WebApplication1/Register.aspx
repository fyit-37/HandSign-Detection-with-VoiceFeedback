<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="WebApplication1.Register" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register</title>

    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0-beta2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Custom Styling -->
   <style>
    body {
        font-family: 'Roboto', sans-serif;
        background-image: url('Content/image6.jpeg'); /* Background image URL */
        background-size: cover;
        background-position: center;
        height: 100vh;
        margin: 0;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .register-container {
        background-color: rgba(255, 255, 255, 0.8);
        border-radius: 10px;
        padding: 40px 50px;
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
        width: 350px;
        max-width: 100%;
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

    .register-container h2 {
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

    .forgot-password {
        text-align: center;
        margin-top: 10px;
    }

    .forgot-password a {
        color: #007bff;
        text-decoration: none;
    }

    .forgot-password a:hover {
        text-decoration: underline;
    }

    .error-message {
        color: red;
        text-align: center;
        font-size: 14px;
    }

    .success-message {
        color: #007bff; /* Optional: blue success message */
        text-align: center;
        font-size: 14px;
    }
</style>

</head>

<body>

  
    <form id="form1" runat="server">
        <div class="register-container">
            <h2>Create Account</h2>

            <!-- Error or Success Message -->
            <asp:Label ID="lblMessage" runat="server" CssClass="error-message" /><br />

            <!-- Username Field -->
            <div class="form-group">
                <input type="text" id="txtUsername" class="form-control" placeholder="Username" runat="server" required />
            </div>

            <!-- Email Field -->
            <div class="form-group">
                <input type="email" id="txtEmail" class="form-control" placeholder="Email" runat="server" required />
            </div>

            <!-- Password Field -->
            <div class="form-group">
                <input type="password" id="txtPassword" class="form-control" placeholder="Password" runat="server" required />
            </div>

            <!-- Confirm Password Field -->
            <div class="form-group">
                <input type="password" id="txtConfirmPassword" class="form-control" placeholder="Confirm Password" runat="server" required />
            </div>

            <!-- Register Button -->
            <div class="form-group">
                <asp:Button ID="btnRegister" runat="server" Text="Register" OnClick="btnRegister_Click" CssClass="btn btn-custom w-100" />
            </div>

            <!-- Login Link -->
            <div class="forgot-password">
                <p>Already have an account? <a href="Login.aspx">Login</a></p>
            </div>
        </div>
    </form>

    <!-- Bootstrap JS, Popper.js, and jQuery -->
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.3/dist/umd/popper.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0-beta2/dist/js/bootstrap.min.js"></script>

</body>

</html>

