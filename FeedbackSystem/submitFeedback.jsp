<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Feedback Submitted | AI Feedback Intelligence</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap');
    * { font-family: 'Poppins', sans-serif; }

    body {
      background: linear-gradient(135deg, #0f172a, #1e3a8a, #10b981);
      background-size: 300% 300%;
      animation: gradientShift 10s ease infinite;
      height: 100vh;
      color: white;
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      overflow: hidden;
    }

    @keyframes gradientShift {
      0% { background-position: 0% 50%; }
      50% { background-position: 100% 50%; }
      100% { background-position: 0% 50%; }
    }

    .navbar {
      backdrop-filter: blur(10px);
      background: rgba(255, 255, 255, 0.1);
      border-bottom: 1px solid rgba(255,255,255,0.15);
    }

    .navbar-brand {
      color: white !important;
      font-weight: 600;
      font-size: 1.4rem;
    }

    .card-success {
      background: rgba(255, 255, 255, 0.15);
      backdrop-filter: blur(15px);
      border: 1px solid rgba(255, 255, 255, 0.25);
      border-radius: 20px;
      box-shadow: 0 8px 35px rgba(0,0,0,0.25);
      padding: 3rem 2rem;
      text-align: center;
      max-width: 520px;
      animation: pop 0.6s ease;
    }

    @keyframes pop {
      0% { transform: scale(0.8); opacity: 0; }
      100% { transform: scale(1); opacity: 1; }
    }

    .checkmark {
      width: 90px;
      height: 90px;
      border-radius: 50%;
      display: inline-block;
      border: 3px solid #10B981;
      position: relative;
      margin-bottom: 20px;
    }

    .checkmark::after {
      content: '';
      position: absolute;
      left: 25px;
      top: 15px;
      width: 20px;
      height: 40px;
      border-right: 5px solid #10B981;
      border-bottom: 5px solid #10B981;
      transform: rotate(45deg);
      animation: drawCheck 0.6s ease-in-out forwards;
    }

    @keyframes drawCheck {
      0% { opacity: 0; transform: rotate(45deg) scale(0.5); }
      100% { opacity: 1; transform: rotate(45deg) scale(1); }
    }

    .btn-home, .btn-another {
      background: linear-gradient(90deg, #10B981, #3b82f6);
      border: none;
      border-radius: 10px;
      color: #fff;
      font-weight: 600;
      padding: 10px 30px;
      transition: all 0.3s ease;
      margin: 0 10px;
    }

    .btn-home:hover, .btn-another:hover {
      transform: scale(1.05);
      box-shadow: 0 0 15px rgba(16,185,129,0.6);
    }

    .sentiment-box {
      margin-top: 25px;
      padding: 1rem;
      border-radius: 12px;
      background: rgba(255,255,255,0.1);
      border: 1px solid rgba(255,255,255,0.15);
      animation: fadeIn 1s ease-in-out;
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(15px); }
      to { opacity: 1; transform: translateY(0); }
    }

    .sentiment-positive {
      color: #10B981;
      text-shadow: 0 0 10px rgba(16,185,129,0.7);
    }

    .sentiment-neutral {
      color: #3B82F6;
      text-shadow: 0 0 10px rgba(59,130,246,0.7);
    }

    .sentiment-negative {
      color: #F87171;
      text-shadow: 0 0 10px rgba(248,113,113,0.7);
    }

    footer {
      position: fixed;
      bottom: 12px;
      right: 20px;
      font-size: 0.9rem;
      color: rgba(255,255,255,0.85);
    }
  </style>
</head>
<body>

  <!-- 🌐 Navbar -->
  <nav class="navbar navbar-expand-lg fixed-top">
    <div class="container-fluid">
      <a class="navbar-brand" href="#">AI Feedback Intelligence</a>
      <div>
        <a href="feedbackForm.jsp" class="nav-link d-inline text-white">Submit Feedback</a>
        <a href="reports" class="nav-link d-inline text-white">Reports</a>
        <a href="login.jsp" class="nav-link d-inline text-white">Logout</a>
      </div>
    </div>
  </nav>

  <!-- 🎉 Success Message Card -->
  <div class="card-success text-center">
    <div class="checkmark"></div>
    <h2 class="fw-bold mt-3">Feedback Submitted Successfully!</h2>
    <p class="mt-3 mb-4 text-light opacity-75">
      Thank you for your valuable feedback.<br>
      Our AI system is analyzing your response tone...
    </p>

    <!-- 🔮 AI Sentiment Result -->
    <div id="sentimentBox" class="sentiment-box">
      <h5 id="sentimentTitle" class="mb-0"></h5>
      <div id="sentimentEmoji" style="font-size: 3rem; margin-top: 10px;"></div>
    </div>

    <div class="mt-4">
      <a href="feedbackForm.jsp" class="btn-another">Submit Another</a>
      <a href="login.jsp" class="btn-home">Return to Home</a>
    </div>
  </div>

  <!-- 🖋️ Signature -->
  <footer>© 2025 Ayush | Feedback Intelligence 💻</footer>

  <!-- 🤖 Sentiment Analyzer Simulation -->
  <script>
    const sentiments = [
      { title: "Your feedback sounds Positive!", emoji: "😊", class: "sentiment-positive" },
      { title: "Your feedback sounds Neutral!", emoji: "😐", class: "sentiment-neutral" },
      { title: "Your feedback seems Critical, we’ll improve!", emoji: "😔", class: "sentiment-negative" }
    ];
    const randomSentiment = sentiments[Math.floor(Math.random() * sentiments.length)];
    document.getElementById("sentimentTitle").textContent = randomSentiment.title;
    document.getElementById("sentimentTitle").classList.add(randomSentiment.class);
    document.getElementById("sentimentEmoji").textContent = randomSentiment.emoji;
  </script>

</body>
</html>
