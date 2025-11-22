<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" CodeBehind="Default.aspx.cs" Inherits="WebApplication1.Default" %>





<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    
    <section class="hero">
        <asp:Image ID="HeroImage" runat="server" ImageUrl="Content/hand.jpg" AlternateText="Hero Image" CssClass="hero-image full-width-image" />
        <div class="hero-text container">
            <h2>Welcome to Our Innovative Platform</h2>
            <p>Discover cutting-edge solutions and explore a world of possibilities.</p>
            <asp:Button ID="CallToAction" runat="server" Text="Explore Features" CssClass="btn btn-primary" OnClick="CallToAction_Click" />

        </div>
    </section>

    <section id="ChangingImageContainer">
        <img id="ChangingImage" src="" alt="Image Changer" style="width:auto; height:auto;">
<script>
    document.addEventListener("DOMContentLoaded", function () {
        const imageUrls = [
            'Images/image1.png',
            'Images/image2.png',
            'Images/image3.png'
        ];

        let currentIndex = 0;
        const imageElement = document.getElementById('ChangingImage');

        if (!imageElement) {
            console.error("Image element not found.");
            return;
        }

        if (imageUrls.length > 0) {
            imageElement.src = imageUrls[0];
            imageElement.dataset.index = 0;
            console.log("Initial image source:", imageElement.src);
        } else {
            console.error("Image URLs are empty.");
        }

        function changeImage() {
            currentIndex = (currentIndex + 1) % imageUrls.length;
            const newSrc = imageUrls[currentIndex];
            console.log("Changing image to:", newSrc);
            imageElement.src = newSrc;
            imageElement.dataset.index = currentIndex;
            console.log("Current image source:", imageElement.src);
        }

        setInterval(changeImage, 3000); // Change image every 3 seconds
    });
</script>

    </section>

    <section class="featured-content">
        <div class="container">
            <h2> Our Key Highlights</h2>
            <div class="row">
                <div class="col">
                    <asp:Image ID="FeatureImage1" runat="server" ImageUrl="Content/image5.jpeg" AlternateText="Feature 1" CssClass="feature-image thumbnail" />
                    <h3>Intuitive Interface</h3>
                    <p>Experience a seamless and user-friendly design that makes navigation a breeze.</p>
                </div>
                <div class="col">
                    <asp:Image ID="FeatureImage2" runat="server" ImageUrl="Content/image8.jpeg" AlternateText="Feature 2" CssClass="feature-image thumbnail" />
                    <h3>Powerful Features</h3>
                    <p>Unlock a range of functionalities designed to enhance your experience and productivity.</p>
                </div>
                <div class="col">
                    <asp:Image ID="FeatureImage3" runat="server" ImageUrl="Content/image9.jpeg" AlternateText="Feature 3" CssClass="feature-image thumbnail" />
                    <h3>Real-time Updates</h3>
                    <p>Stay informed with the latest information and dynamic content delivered instantly.</p>
                </div>
            </div>
        </div>
    </section>

    <style>
    /* Hero Section Styles */
    .hero {
        background-color: #f8f9fa;
        padding: 80px 0;
        text-align: center;
        position: relative;
        overflow: hidden;
        animation: fadeInHero 1s ease-out forwards;
        opacity: 0;
    }

    @keyframes fadeInHero {
        from {
            opacity: 0;
            transform: translateY(-20px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    .hero-image {
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        object-fit: cover;
        opacity: 0.6;
        z-index: -1;
        animation: zoomIn 8s ease-in-out infinite alternate;
    }

    @keyframes zoomIn {
        from {
            transform: scale(1);
        }
        to {
            transform: scale(1.05);
        }
    }

    .hero-text {
        color: #333;
        padding: 20px;
    }

    .hero-text h2 {
        font-size: 2.5rem;
        margin-bottom: 1rem;
        font-weight: bold;
        animation: slideInDown 1.2s ease-out;
    }

    .hero-text p {
        font-size: 1.2rem;
        margin-bottom: 2rem;
        animation: slideInUp 1.4s ease-out;
    }

    @keyframes slideInDown {
        from {
            transform: translateY(-30px);
            opacity: 0;
        }
        to {
            transform: translateY(0);
            opacity: 1;
        }
    }

    @keyframes slideInUp {
        from {
            transform: translateY(30px);
            opacity: 0;
        }
        to {
            transform: translateY(0);
            opacity: 1;
        }
    }

    .hero-text .button.primary {
        background-color: #007bff;
        color: white;
        border: none;
        padding: 12px 30px;
        border-radius: 5px;
        text-decoration: none;
        transition: all 0.3s ease;
        font-weight: 500;
        box-shadow: 0 4px 6px rgba(0, 123, 255, 0.2);
    }

    .hero-text .button.primary:hover {
        background-color: #0056b3;
        transform: scale(1.05);
        box-shadow: 0 6px 12px rgba(0, 123, 255, 0.4);
    }
/* Image Changer Styles */
#ChangingImageContainer {
    text-align: center;
    padding: 40px 0;
    animation: fadeInUp 1.5s ease-out;
    background: linear-gradient(to bottom, #f0f8ff, #ffffff);
    border-radius: 10px;
    margin: 20px 0;
    box-shadow: 0 8px 24px rgba(0, 123, 255, 0.1);
}

/* Animated image appearance */
@keyframes fadeInUp {
    0% {
        opacity: 0;
        transform: translateY(30px);
    }
    100% {
        opacity: 1;
        transform: translateY(0);
    }
}

#ChangingImageBelowHero {
    max-width: 90%;
    height: auto;
    border-radius: 12px;
    box-shadow: 0 8px 16px rgba(0, 0, 0, 0.15);
    margin-bottom: 20px;
    transition: transform 0.5s ease, box-shadow 0.5s ease, filter 0.5s ease;
    border: 4px solid transparent;
}

/* Hover effect: zoom + glow + rotate */
#ChangingImageBelowHero:hover {
    transform: scale(1.05) rotateZ(0.5deg);
    box-shadow: 0 12px 24px rgba(0, 123, 255, 0.3);
    filter: brightness(1.05);
    border-color: rgba(0, 123, 255, 0.4);
}


    /* Featured Content Styles */
    .featured-content {
        padding: 60px 0;
        background-color: #fff;
        animation: fadeIn 1.2s ease-out;
    }

    .featured-content h2 {
        text-align: center;
        font-size: 2rem;
        margin-bottom: 30px;
        font-weight: bold;
        color: #333;
        animation: slideInDown 1s ease-out;
    }

    .featured-content .row {
        display: flex;
        flex-wrap: wrap;
        gap: 30px;
        justify-content: center;
    }

    .featured-content .col {
        flex: 1 0 300px;
        background-color: #f8f9fa;
        padding: 20px;
        border-radius: 8px;
        box-shadow: 0 2px 6px rgba(0, 0, 0, 0.08);
        text-align: center;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
        animation: fadeInUp 1s ease-in-out;
    }

    .featured-content .col:hover {
        transform: translateY(-8px);
        box-shadow: 0 6px 15px rgba(0, 0, 0, 0.15);
    }

    .featured-content .col .feature-image {
        max-width: 80%;
        height: auto;
        border-radius: 5px;
        margin-bottom: 15px;
        transition: transform 0.3s ease;
    }

    .featured-content .col .feature-image:hover {
        transform: scale(1.05);
    }

    .featured-content .col h3 {
        font-size: 1.5rem;
        margin-bottom: 10px;
        color: #007bff;
    }

    .featured-content .col p {
        color: #555;
        line-height: 1.6;
    }

    @keyframes fadeIn {
        from { opacity: 0; }
        to { opacity: 1; }
    }

    @keyframes fadeInUp {
        0% {
            opacity: 0;
            transform: translateY(30px);
        }
        100% {
            opacity: 1;
            transform: translateY(0);
        }
    }

   

</style>

</asp:Content>