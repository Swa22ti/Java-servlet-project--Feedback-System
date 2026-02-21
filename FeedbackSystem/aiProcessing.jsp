<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>AI Analyzing Feedback...</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap');
    * { font-family: 'Poppins', sans-serif; margin: 0; padding: 0; }

    body {
      background: linear-gradient(135deg, #0f172a, #1e3a8a, #10b981);
      background-size: 300% 300%;
      animation: gradientShift 8s ease infinite;
      height: 100vh;
      overflow: hidden;
      display: flex;
      align-items: center;
      justify-content: center;
      flex-direction: column;
      color: #fff;
      text-align: center;
      position: relative;
    }

    @keyframes gradientShift {
      0% { background-position: 0% 50%; }
      50% { background-position: 100% 50%; }
      100% { background-position: 0% 50%; }
    }

    /* Floating bubble particles */
    .particle {
      position: absolute;
      border-radius: 50%;
      background: rgba(255, 255, 255, 0.2);
      animation: float 10s infinite ease-in-out;
    }

    @keyframes float {
      0% { transform: translateY(0); opacity: 0.8; }
      50% { transform: translateY(-60px); opacity: 0.4; }
      100% { transform: translateY(0); opacity: 0.8; }
    }

    /* AI Loader */
    .ai-loader {
      width: 80px;
      height: 80px;
      border: 8px solid rgba(255,255,255,0.2);
      border-top: 8px solid #10b981;
      border-radius: 50%;
      animation: spin 1.3s linear infinite;
      margin-bottom: 25px;
    }

    @keyframes spin {
      to { transform: rotate(360deg); }
    }

    .ai-text {
      font-size: 1.1rem;
      margin-top: 15px;
      animation: fadeText 2s ease-in-out infinite alternate;
      color: #A5F3FC;
      font-weight: 500;
    }

    @keyframes fadeText {
      0% { opacity: 0.6; }
      100% { opacity: 1; }
    }

    .typing {
      font-size: 1rem;
      color: rgba(255,255,255,0.85);
      min-height: 25px;
      margin-top: 20px;
      border-right: 3px solid #10b981;
      white-space: nowrap;
      overflow: hidden;
      width: 0;
      animation: typing 3s steps(30) 1s forwards, blink 1s infinite;
    }

    @keyframes typing {
      from { width: 0; }
      to { width: 28ch; }
    }

    @keyframes blink {
      50% { border-color: transparent; }
    }

    footer {
      position: fixed;
      bottom: 10px;
      right: 20px;
      font-size: 0.9rem;
      color: rgba(255,255,255,0.85);
    }
  </style>

  <!-- Auto Redirect after 4 seconds -->
  <meta http-equiv="refresh" content="4;url=aiResult.jsp" />
</head>
<body>

  <!-- ✨ Floating Bubbles -->
  <div class="particle" style="width: 60px; height: 60px; top: 20%; left: 15%; animation-delay: 0s;"></div>
  <div class="particle" style="width: 40px; height: 40px; top: 60%; left: 75%; animation-delay: 2s;"></div>
  <div class="particle" style="width: 50px; height: 50px; top: 80%; left: 25%; animation-delay: 3s;"></div>
  <div class="particle" style="width: 25px; height: 25px; top: 40%; left: 60%; animation-delay: 1s;"></div>

  <!-- 🤖 AI Processing Animation -->
  <div class="ai-loader"></div>
  <h2>🤖 AI is Analyzing Your Feedback...</h2>
  <div class="ai-text">This may take a few seconds...</div>
  <div class="typing">Extracting sentiment and generating insights...</div>

  <footer>© 2025 Ayush | AI Feedback Intelligence 💻</footer>

</body>
</html>
