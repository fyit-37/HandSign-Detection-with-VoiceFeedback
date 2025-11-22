<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="HandSignDetection.aspx.cs" Inherits="WebApplication1.HandSignDetection" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Hand Sign Detection</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/@mediapipe/hands/hands.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@mediapipe/drawing_utils/drawing_utils.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@mediapipe/camera_utils/camera_utils.js"></script>

    <!-- Custom Styling -->
    <style>
       /* General Body Styling */
body {
    background-color: #f8f9fa;
    font-family: 'Segoe UI', sans-serif;
    animation: fadeInBody 0.8s ease-in;
}

/* Navbar Brand */
.navbar-brand {
    font-size: 1.75rem;
    font-weight: 600;
    transition: color 0.3s ease;
}

.navbar-brand:hover {
    color: #007bff;
}

/* Section Headings */
.section-heading {
    color: #333;
    font-weight: 700;
    text-align: center;
    margin-bottom: 30px;
    animation: fadeInUp 1s ease;
}

/* Card Effects */
.card {
    transition: transform 0.3s ease, box-shadow 0.3s ease;
    border-radius: 10px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
}

.card:hover {
    transform: translateY(-5px) scale(1.02);
    box-shadow: 0 6px 18px rgba(0, 0, 0, 0.15);
}

/* Output Canvas Styling */
#output_canvas {
    border-radius: 10px;
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
    border: 2px solid #6c757d;
    transition: box-shadow 0.3s ease, transform 0.3s ease;
}

#output_canvas:hover {
    transform: scale(1.01);
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
}

/* Footer */
footer p {
    margin: 0;
    font-size: 0.95rem;
    color: #6c757d;
    text-align: center;
    animation: fadeIn 2s ease;
}

/* Keyframe Animations */
@keyframes fadeInBody {
    from {
        opacity: 0;
    }
    to {
        opacity: 1;
    }
}

@keyframes fadeIn {
    from {
        opacity: 0;
        transform: translateY(20px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@keyframes fadeInUp {
    from {
        opacity: 0;
        transform: translateY(40px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}
</style>
</head>
<body>

    <!-- Header -->
    <nav class="navbar navbar-dark  bg-primary">
        <div class="container justify-content-center">
            <a class="navbar-brand" href="#">✋ Hand Sign Detection</a>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="container mt-5">
        <h2 class="text-center section-heading display-5 fw-semibold mb-4">🎯 Real-Time Hand Sign Detection</h2>

        <!-- Cards Section -->
        <div class="row mb-5">
            <div class="col-md-4 mb-4">
                <div class="card h-100 shadow-sm border-0 rounded-4">
                    <img src="Content/hand.jpg" class="card-img-top rounded-top-4" alt="...">
                    <div class="card-body">
                        <h5 class="card-title fw-bold">Real-time Recognition</h5>
                        <p class="card-text text-muted">Detect hand signs instantly using your device camera. View the sign and hear it spoken aloud.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4 mb-4">
                <div class="card h-100 shadow-sm border-0 rounded-4">
                    <img src="Content/image5.jpeg" class="card-img-top rounded-top-4" alt="...">
                    <div class="card-body">
                        <h5 class="card-title fw-bold">User-Friendly Interface</h5>
                        <p class="card-text text-muted">Simple and intuitive UI, just open the camera and start signing. No extra setup required.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4 mb-4">
                <div class="card h-100 shadow-sm border-0 rounded-4">
                    <img src="Content/hand3.jpg" class="card-img-top rounded-top-4" alt="...">
                    <div class="card-body">
                        <h5 class="card-title fw-bold">Voice Feedback</h5>
                        <p class="card-text text-muted">Recognized signs are spoken aloud using speech synthesis after detection.</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Camera Section -->
        <div class="text-center mb-5">
            <video id="input_video" style="display:none;" playsinline></video>
            <canvas id="output_canvas" width="640" height="480"></canvas>
        </div>

        <!-- About Section -->
        <section id="about" class="mb-5">
            <h3 class="fw-semibold mb-3">ℹ️ About This Application</h3>
            <p class="text-muted">This Hand Sign Detection app uses your webcam to detect hand signs and translate them into text and speech. It’s designed for accessibility and helps people with hearing impairments communicate using simple, intuitive hand gestures. Built with real-time ML vision using MediaPipe and JavaScript.</p>
        </section>
    </div>

    <!-- Footer -->
    <footer class="bg-dark text-white text-center py-4 shadow-sm">
        <div class="container">
            <p>&copy; 2025 ✋ Hand Sign Detection App | All Rights Reserved</p>
        </div>
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>

    <!-- Camera & Detection Script -->
   <script type="text/javascript">
       const videoElement = document.getElementById('input_video');
       const canvasElement = document.getElementById('output_canvas');
       const canvasCtx = canvasElement.getContext('2d');

       const hands = new Hands({
           locateFile: (file) => `https://cdn.jsdelivr.net/npm/@mediapipe/hands/${file}`
       });

       hands.setOptions({
           maxNumHands: 1,
           modelComplexity: 1,
           minDetectionConfidence: 0.7,
           minTrackingConfidence: 0.5
       });

       let lastDetectionTime = 0;

       hands.onResults(results => {
           canvasCtx.save();
           canvasCtx.clearRect(0, 0, canvasElement.width, canvasElement.height);
           canvasCtx.drawImage(results.image, 0, 0, canvasElement.width, canvasElement.height);

           if (results.multiHandLandmarks && results.multiHandLandmarks.length > 0) {
               for (const landmarks of results.multiHandLandmarks) {
                   drawConnectors(canvasCtx, landmarks, HAND_CONNECTIONS, { color: '#00FF00', lineWidth: 5 });
                   drawLandmarks(canvasCtx, landmarks, { color: '#FF0000', lineWidth: 2 });

                   const now = new Date().getTime();
                   if (now - lastDetectionTime > 3000) {
                       lastDetectionTime = now;

                       const detectedGesture = detectGesture(landmarks);
                       if (detectedGesture) {
                           alert("Detected Gesture: " + detectedGesture);

                           const utterance = new SpeechSynthesisUtterance(detectedGesture);
                           speechSynthesis.speak(utterance);
                       }
                   }
               }
           }

           canvasCtx.restore();
       });

       navigator.mediaDevices.getUserMedia({ video: { facingMode: "user" }, audio: false })
           .then(stream => {
               videoElement.srcObject = stream;
               videoElement.play();

               const camera = new Camera(videoElement, {
                   onFrame: async () => await hands.send({ image: videoElement }),
                   width: 640,
                   height: 480
               });

               camera.start();
           })
           .catch(error => {
               console.error('Camera error:', error);
               alert('Camera access denied or unavailable.');
           });

       // 👇 Full gesture detection logic
       function detectGesture(landmarks) {
           const thumbTip = landmarks[4];
           const thumbIP = landmarks[3];
           const thumbMCP = landmarks[2];
           const thumbCMC = landmarks[1];

           const indexTip = landmarks[8];
           const indexPIP = landmarks[6];
           const indexMCP = landmarks[5];

           const middleTip = landmarks[12];
           const ringTip = landmarks[16];
           const pinkyTip = landmarks[20];

           const wrist = landmarks[0];

         
           const distanceIndexThumb = Math.hypot(indexTip.x - thumbTip.x, indexTip.y - thumbTip.y);

           if (thumbTip.y < thumbIP.y && thumbIP.y < thumbMCP.y && thumbMCP.y < thumbCMC.y &&
               indexTip.y > wrist.y && middleTip.y > wrist.y) return "Thumb Up";

           if (thumbTip.y > thumbIP.y && thumbIP.y > thumbMCP.y && thumbMCP.y > thumbCMC.y &&
               indexTip.y > wrist.y && middleTip.y > wrist.y) return "Thumb Down";

           if (indexTip.y > indexPIP.y && middleTip.y > landmarks[10].y &&
               ringTip.y > landmarks[14].y && pinkyTip.y > landmarks[18].y) return "Fist";

           if (indexTip.y < indexPIP.y && middleTip.y < landmarks[10].y &&
               ringTip.y < landmarks[14].y && pinkyTip.y < landmarks[18].y &&
               thumbTip.x < thumbCMC.x) return "Open Palm";

           if (indexTip.y < indexPIP.y && middleTip.y > landmarks[10].y &&
               ringTip.y > landmarks[14].y && pinkyTip.y > landmarks[18].y) return "Pointing";

           if (indexTip.y < indexPIP.y && middleTip.y < landmarks[10].y &&
               ringTip.y > landmarks[14].y && pinkyTip.y > landmarks[18].y) return "Victory ✌️";

           if (thumbTip.x < thumbIP.x && indexTip.y < indexPIP.y &&
               middleTip.y > landmarks[10].y && ringTip.y > landmarks[14].y &&
               pinkyTip.y < landmarks[18].y) return "I Love You 🤟";

           if (indexTip.y < indexPIP.y && middleTip.y > landmarks[10].y &&
               ringTip.y > landmarks[14].y && pinkyTip.y < landmarks[18].y) return "Rock On 🤘";

           if (distanceIndexThumb < 0.05 && middleTip.y < landmarks[10].y &&
               ringTip.y < landmarks[14].y && pinkyTip.y < landmarks[18].y) return "OK 👌";

           if (thumbTip.x < thumbCMC.x && pinkyTip.y < landmarks[18].y &&
               indexTip.y > indexPIP.y && middleTip.y > landmarks[10].y && ringTip.y > landmarks[14].y) return "Call Me 🤙";

           if (indexTip.y < indexPIP.y && middleTip.y < landmarks[10].y &&
               ringTip.y < landmarks[14].y && pinkyTip.y > landmarks[18].y) return "Three Fingers Up";

           if (indexTip.y < indexPIP.y && middleTip.y < landmarks[10].y &&
               ringTip.y < landmarks[14].y && pinkyTip.y < landmarks[18].y) return "Four Fingers Up";

           if (Math.abs(thumbTip.y - thumbIP.y) < 0.03 &&
               thumbTip.x < thumbCMC.x && indexTip.y > wrist.y) return "Thumb Sideways";

           if (indexTip.y < indexPIP.y && middleTip.y < landmarks[10].y &&
               ringTip.y < landmarks[14].y && pinkyTip.y > landmarks[18].y) return "Three Fingers Vertical";

           if (Math.abs(indexTip.y - middleTip.y) < 0.02 &&
               Math.abs(middleTip.y - ringTip.y) < 0.02 &&
               Math.abs(ringTip.y - pinkyTip.y) < 0.02) return "Flat Hand 🖐️";

           return null;
       }
   </script>


</body>
</html>
