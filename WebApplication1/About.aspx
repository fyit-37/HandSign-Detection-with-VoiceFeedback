<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="WebApplication1.About" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>About Us</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-YCJus3xqZcVA4HJ0AgjMhJ4ZDz7nJQXD9VjX2P8K/XA5z+7lW4n7K/8w5/efE/6n" crossorigin="anonymous">
    <style>
    body {
        background-color: #d3d3d3;
        font-family: 'Roboto', sans-serif;
    }

    .about-section {
        padding: 4rem 0;
        animation: fadeIn 1.2s ease-out;
    }

    .navbar-brand {
        font-size: 1.75rem;
        font-weight: 600;
    }

    .section-heading {
        color: #333;
    }

    /* Hero Section Animation */
    .about-hero {
        background-image: url('Content/Technology.png');
        background-size: cover;
        background-position: center;
        color: white;
        text-align: center;
        padding: 8rem 0;
        border-radius: 10px;
        margin-bottom: 3rem;
        opacity: 0;
        transform: scale(0.95);
        animation: fadeZoomIn 1.5s ease-out forwards;
    }

    @keyframes fadeZoomIn {
        to {
            opacity: 1;
            transform: scale(1);
        }
    }

    .about-hero h1 {
        font-size: 3.5rem;
        font-weight: bold;
        margin-bottom: 1rem;
        animation: slideDown 1s ease-out;
    }

    .about-hero p {
        font-size: 1.2rem;
        opacity: 0.8;
        animation: slideUp 1.2s ease-out;
    }

    @keyframes slideDown {
        from { opacity: 0; transform: translateY(-20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    @keyframes slideUp {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .about-content {
        background-color: #fff;
        padding: 3rem;
        border-radius: 10px;
        box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.15);
        margin-bottom: 3rem;
        animation: slideInUp 1s ease-out;
    }

    @keyframes slideInUp {
        from { opacity: 0; transform: translateY(30px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .about-content h2 {
        color: #007bff;
        margin-bottom: 1.5rem;
        font-weight: bold;
    }

    .about-content h3 {
        color: #007bff;
        margin-top: 2rem;
        margin-bottom: 1rem;
        font-weight: 600;
    }

    .about-content p {
        color: #555;
        line-height: 1.7;
        margin-bottom: 1rem;
    }

    .team-member {
        text-align: center;
        margin-bottom: 2rem;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .team-member:hover {
        transform: translateY(-8px) scale(1.03);
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
    }

    .team-member img {
        width: 150px;
        height: 150px;
        border-radius: 50%;
        object-fit: cover;
        margin-bottom: 1rem;
        box-shadow: 0 0.25rem 0.5rem rgba(0, 0, 0, 0.1);
        transition: transform 0.3s ease;
    }

    .team-member h4 {
        font-weight: bold;
        color: #333;
        margin-bottom: 0.5rem;
    }

    .team-member p.title {
        color: #777;
        font-size: 0.9rem;
        margin-bottom: 0.75rem;
    }

    .values-list {
        list-style: none;
        padding-left: 0;
        animation: fadeIn 1s ease-out;
    }

    .values-list li {
        display: flex;
        align-items: center;
        margin-bottom: 1rem;
        animation: fadeBounce 1.2s ease-out;
    }

    .values-list li i {
        font-size: 1.5rem;
        color: #007bff;
        margin-right: 1rem;
        animation: bounceIn 1.5s infinite alternate;
    }

    @keyframes bounceIn {
        from { transform: translateY(0); }
        to { transform: translateY(-5px); }
    }

    .call-to-action {
        text-align: center;
        padding: 2rem 0;
        background-color: #e9ecef;
        border-radius: 8px;
        margin-bottom: 3rem;
        animation: fadeInUp 1.2s ease-in;
    }

    .call-to-action h2 {
        color: #333;
        margin-bottom: 1.5rem;
    }

    footer {
        background-color: #343a40;
        color: white;
        padding: 1rem 0;
        text-align: center;
        margin-top: 3rem;
    }

    footer .container {
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    footer nav ul {
        list-style: none;
        padding: 0;
        margin: 0;
        display: flex;
    }

    footer nav li {
        margin-left: 1rem;
    }

    footer nav a {
        color: #ccc;
        text-decoration: none;
        transition: color 0.3s ease;
    }

    footer nav a:hover {
        color: white;
    }

    @keyframes fadeIn {
        from { opacity: 0; }
        to { opacity: 1; }
    }

    @keyframes fadeInUp {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>

    <style>
    .call-to-action {
        background: linear-gradient(135deg, #4e54c8, #8f94fb);
        color: #fff;
        padding: 60px 0;
        text-align: center;
        overflow: hidden;
    }

    .call-to-action h2 {
        font-size: 2.5rem;
        margin-bottom: 20px;
        animation: fadeInDown 1s ease-out;
    }

    .call-to-action .lead {
        font-size: 1.25rem;
        margin-bottom: 30px;
        animation: fadeInUp 1s ease-out;
    }

    .btn-primary {
        transition: background-color 0.3s, transform 0.3s;
    }

    .btn-primary:hover {
        background-color: #3d41b1;
        transform: scale(1.05);
    }

    @keyframes fadeInDown {
        from {
            opacity: 0;
            transform: translateY(-20px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    @keyframes fadeInUp {
        from {
            opacity: 0;
            transform: translateY(20px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    /* Footer Styling */
footer {
    background-color: #212529;
    color: #ffffff;
    text-align: center;
    padding: 20px 0;
    font-size: 0.95rem;
    animation: fadeInUp 1s ease-out;
}

footer p {
    margin: 0;
    letter-spacing: 0.5px;
    opacity: 0;
    animation: fadeIn 2s ease-out 0.5s forwards;
}

/* Navigation Link Effects */
footer .footer-link {
    color: #adb5bd;
    transition: color 0.3s ease, transform 0.3s ease;
}

footer .footer-link:hover {
    color: #ffecb3;
    transform: translateY(-3px);
}

/* List Item Hover Effects */
footer .list-inline-item:hover .footer-link {
    color: #ffecb3;
    transform: scale(1.05);
}

/* Keyframe Animations */
@keyframes fadeIn {
    from {
        opacity: 0;
    }
    to {
        opacity: 1;
    }
}

@keyframes fadeInUp {
    from {
        opacity: 0;
        transform: translateY(20px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}


</style>

 
</head>
<body>
    <nav class="navbar navbar-dark  bg-primary">
     <div class="container justify-content-center">
         <a class="navbar-brand" href="#">About us</a>
     </div>
 </nav>
    
    <form id="form1" runat="server">
        <main class="container py-5 about-section">
            <section class="about-hero">
                <div class="container">
                    <h1>Our Mission: Bridging Communication</h1>
                    <p class="lead">Empowering connection through innovative hand sign detection technology.</p>
                </div>
            </section>

            <section class="about-content">
                <h2>Our Story</h2>
                <p>We are a passionate group of individuals who have faith in the revolutionary ability of technology to design simple, accessible communication solutions. The Hand Sign Detection application was created as a result of a common vision to simplify communication for those with hearing disabilities. Seeing the pain and potential of technology motivated us to take this leap.</p>

                <p>Our initial efforts focused on understanding the Details of sign language and exploring the capabilities of real-time machine learning. Taking advantage of the MediaPipe library allowed us to bring our vision to life, executing complex hand tracking directly within the user's web browser. This client-side approach ensures a seamless and responsive experience, putting the power of communication directly in the hands of our users.</p>

                <p>From our early prototypes to the refined application you see today, building a tool that’s easy to use and effective. We believe everyone should be able to communicate easily, and the Hand Sign Detection app is a significant step towards that goal.</p>

                <h3>Our Team</h3>
                <div class="row">
                    <div class="col-md-4 team-member">
                        <img src="Content/omkar.jpg" alt="Pradeep Yadav" />
                        <h4>Pradeep Yadav</h4>
                        <p class="title">FrontEnd Developer</p>
                        <p class="text-muted">Passionate about creating innovative and accessible software solutions.</p>
                    </div>
                    <div class="col-md-4 team-member">
                        <img src="Content/priyanka.jpeg" alt="Priyanka Yadav" />
                        <h4>Priyanka Yadav</h4>
                        <p class="title">UX/UI Designer</p>
                        <p class="text-muted">Dedicated to crafting user-friendly and intuitive interfaces.</p>
                    </div>
                    <div class="col-md-4 team-member">
                        <img src="Content/omkar.jpg" alt="Omkar Yadav" />
                        <h4>Omkar Yadav</h4>
                        <p class="title">BackEnd Developer </p>
                        <p class="text-muted">Focused on developing robust and accurate hand sign recognition models.</p>
                    </div>
                    </div>

                <h3>Our Core Values</h3>
                <ul class="values-list">
                    <li><i class="bi bi-accessibility"></i> Accessibility: We believe in creating technology that empowers everyone.</li>
                    <li><i class="bi bi-lightbulb-fill"></i> Innovation: We are committed to pushing the boundaries of what's possible.</li>
                    <li><i class="bi bi-people-fill"></i> Empathy: We strive to understand and address the needs of our users.</li>
                    <li><i class="bi bi-check-circle-fill"></i> Quality: We are dedicated to delivering reliable and high-performing solutions.</li>
                </ul>
            </section>

           <section class="call-to-action" data-aos="fade-up">
    <div class="container">
        <h2>Ready to Experience Seamless Communication?</h2>
        <p class="lead">Try our Hand Sign Detection app today and discover a new way to connect.</p>
        <asp:HyperLink CssClass="btn btn-primary btn-lg" runat="server" NavigateUrl="~/HandSignDetection.aspx">
            Get Started
        </asp:HyperLink>
    </div>
</section>
        </main>

       <footer class="bg-dark text-white text-center py-3">
    <div class="container">
        <p class="mb-0">&copy; <%= DateTime.Now.Year %> Hand Sign Detection App. All rights reserved.</p>
        <nav class="mt-2">
            <ul class="list-inline mb-0">
                <li class="list-inline-item"><a href="#" class="text-muted footer-link">Privacy Policy</a></li>
                <li class="list-inline-item ms-3"><a href="#" class="text-muted footer-link">Terms of Service</a></li>
                <li class="list-inline-item ms-3"><a href="#" class="footer-link">Contact Us</a></li>
            </ul>
        </nav>
    </div>
</footer>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDxyJxEI2PjoAV5czHkjoUyBmU6" crossorigin="anonymous"></script>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.18.0/font/bootstrap-icons.css">
</body>
</html>